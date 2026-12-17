-- Retail 12.1.7: intercept the Talking Head request before
-- the Blizzard frame can show its portrait or play audio.

local listener = CreateFrame("Frame")
local talkingHead

local function Install()
    local frame = _G.TalkingHeadFrame
    if not frame or type(frame.CloseImmediately) ~= "function"
        or type(frame.PlayCurrent) ~= "function" then
        return false
    end

    talkingHead = frame

    -- Prevent Blizzard's usual event handler from starting playback.
    frame:UnregisterEvent("TALKINGHEAD_REQUESTED")
    listener:UnregisterEvent("ADDON_LOADED")
    listener:UnregisterEvent("PLAYER_LOGIN")
    listener:RegisterEvent("TALKINGHEAD_REQUESTED")

    -- Also dismiss any direct PlayCurrent calls.
    hooksecurefunc(frame, "PlayCurrent", function(self)
        self:CloseImmediately()
    end)

    -- Dismiss a line if playback was already in progress.
    if frame.isPlaying or frame.voHandle then
        frame:CloseImmediately()
    end

    return true
end

listener:SetScript("OnEvent", function(_, event)
    if event == "TALKINGHEAD_REQUESTED" then
        -- Blizzard's own dismiss operation ignores the current line,
        -- hides the popup and stops its voiceover if one is active.
        talkingHead:CloseImmediately()
    else
        Install()
    end
end)

-- Support the normal startup order and delayed Blizzard UI loading.
if not Install() then
    listener:RegisterEvent("ADDON_LOADED")
    listener:RegisterEvent("PLAYER_LOGIN")
end
