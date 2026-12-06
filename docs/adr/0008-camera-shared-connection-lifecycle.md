# 0008 — One shared camera connection with a 2-minute grace, LAN-first negotiation and frame checks

Status: accepted (2026-11-20, tickets v2/10, v2/13, v2/18, v2/19). Replaces the playback rules of ADR 0003 (▶ to
start, Google STUN, full ICE gathering); its signalling and software decoding still hold.

The camera plays by itself while its screen is visible, through a single connection shared by the tile and
fullscreen, kept for 2 minutes after its screen is left (instant return) and closed at once when the app is minimized
or ⏹ is pressed. Negotiation uses LAN candidates first and Google STUN only as a fallback. "Playing" means decoded
frames are flowing and the renderer has drawn one: the video is attached to the renderer by track id (attaching by
stream races the plugin after One UI unfreezes the app), and a connection that decodes nothing or draws nothing is
re-attached, then renegotiated, before showing an error.
