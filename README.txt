Mute Talking Heads 1.1.0
World of Warcraft Retail / Midnight 12.1.7 (Interface 120107)

INSTALLATION
Extract the MuteTalkingHeads folder from this ZIP into:
World of Warcraft\_retail_\Interface\AddOns\

The AddOns folder should then contain:
MuteTalkingHeads\MuteTalkingHeads.toc
MuteTalkingHeads\MuteTalkingHeads.lua

If upgrading from version 1.0.0, overwrite the existing addon files.
Restart World of Warcraft or use /reload if the addon is already
recognized by the client. Enable Mute Talking Heads in the AddOns list.

WHAT IT DOES
Suppresses the entire live Talking Head popup, including its portrait,
dialogue text, animations and voiceover. Ordinary game sounds, music,
ambience and unrelated dialogue audio are not modified.
No configuration, saved variables or dependencies are required.
Disable the addon and reload the UI to restore the normal Talking Heads.
Blizzard's Edit Mode preview remains available for arranging the UI.
Other quest-related popups and cinematics are not targeted.

COMPATIBILITY
The TALKINGHEAD_REQUESTED event and TalkingHeadFrame:CloseImmediately()
were verified against the live 12.1.7 (71423) UI source mirror:
https://github.com/Gethe/wow-ui-source/blob/ff5f9e75ada8a1114ee161bf83b6ae7dcf80dd32/Interface/AddOns/Blizzard_FrameXML/TalkingHeadUI.lua

This addon has not been tested inside the live game client.
