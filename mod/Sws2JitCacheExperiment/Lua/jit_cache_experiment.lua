-- EXPERIMENTAL. Opt in only after recording a baseline for this game build.
-- Change this one boolean to true for the experimental run; restart the game.
local ENABLE_EXPERIMENT = false
-- Separate approved trial; keep false for the 2 MiB / 1000-trace control.
local ENABLE_TRACE_LIMIT_TRIAL = false

local EXPECTED_RUNTIME_VERSION = "LuaJIT 2.1.1695266395"
local REQUESTED_MAXMCODE_KIB = 2048
local REQUESTED_MAXTRACE = 4000
local PREFIX = "[Sws2JitCacheExperiment] "

-- One attempt per script load. No update listener, retries, JIT enable/disable,
-- cache flushing, native access, file loading, or gameplay-method replacement.
local function requestChange()
    if not ENABLE_EXPERIMENT then
        return "disabled", "Disabled; no runtime settings were changed."
    end

    if type(jit) ~= "table" then
        return "unavailable", "The normal mod environment does not expose jit; no change attempted."
    end
    if jit.version ~= EXPECTED_RUNTIME_VERSION or jit.os ~= "Windows" or jit.arch ~= "x64" then
        return "unsupported", "Runtime version/platform does not match the inspected build; no change attempted."
    end
    if type(jit.status) ~= "function" then
        return "unavailable", "jit.status is unavailable; no change attempted."
    end
    if not jit.status() then
        return "jit_disabled", "JIT is disabled; this experiment will not enable it."
    end
    if type(jit.opt) ~= "table" or type(jit.opt.start) ~= "function" then
        return "unavailable", "jit.opt.start is unavailable; no alternative access attempted."
    end

    -- The trace trial differs from the 2 MiB control only in maxtrace.
    -- Both startup parameters are explicit so the control budget is preserved.
    -- Do not add hotloop, optimization-level, GC, or simulation changes.
    if ENABLE_TRACE_LIMIT_TRIAL then
        jit.opt.start("maxmcode=" .. REQUESTED_MAXMCODE_KIB, "maxtrace=" .. REQUESTED_MAXTRACE)
        return "request_accepted", "jit.opt.start accepted maxmcode=2048 KiB and maxtrace=4000. Verify live values externally; this is not an FPS claim."
    end
    jit.opt.start("maxmcode=" .. REQUESTED_MAXMCODE_KIB)
    return "request_accepted", "jit.opt.start accepted maxmcode=2048 KiB. Verify the live value externally; this is not an FPS claim."
end

local ok, status, message = pcall(requestChange)
if not ok then
    local converted, detail = pcall(tostring, status)
    status = "failed"
    message = "Request failed; no retry or native fallback: " .. (converted and detail or "unprintable error")
end

-- At most one log attempt, including failures. Logger errors do not escape.
if type(print) == "function" then
    pcall(print, PREFIX .. message)
end

-- Returned for isolated tests; the normal mod loader may discard this value.
return {
    status = status,
    requestAccepted = status == "request_accepted",
    requestedMaxmcodeKiB = REQUESTED_MAXMCODE_KIB,
    requestedMaxtrace = ENABLE_TRACE_LIMIT_TRIAL and REQUESTED_MAXTRACE or nil,
}
