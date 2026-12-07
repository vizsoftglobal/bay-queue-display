# Wish list of 12 features (pasted by the user on 7 Dec 2026)

Verbatim:

> New software we shall make having following features
> 1. IP paging
> 2. IP telephony
> 3. IP Truck tanker electronic display unit using number plate recognition, RFID, FASTAG, FACE RECOGNITION,
> 4. Multiple languages automatic announcement of T/T number on single line display and multi line display
> 5. Pre recorded scheduled announcements
> 6. Holiday announcements as per calendar
> 7. Plant communication system
> 8. Flameproof call stations IP
> 9. Analog amplifier integration
> 10. Radio walkie talkie integration
> 11. Fire Alarm integration
> 12. Boundary wall cctv integration with audio alarms

The user said most of these are for a later stage. Only item 4 (three-language announcement),
speaker output, the board over LAN, and SIP announcement are in the current build.

## Claude's effort assessment (estimates)

| # | Feature | Effort | Note |
|---|---|---|---|
| 4 | Multi-language truck announcement | Low, 3 to 5 days | Join pre-recorded clips of letters, digits and phrases per language. **In the current build.** |
| 5 | Pre-recorded scheduled announcements | Low, 2 to 3 days | A scheduler that plays audio files |
| 6 | Holiday announcements by calendar | Low, 1 to 2 days | Same scheduler with dates |
| 9 | Analog amplifier integration | Almost none | PC line-out wired into the amplifier |
| 1 | IP paging | Medium, about 1 week | The SIP method. **In the current build.** |
| 8 | Flameproof IP call stations | No software to build | SIP hardware; works once SIP exists |
| 10 | Walkie-talkie integration | Low once SIP exists | Needs a radio-over-IP gateway on site |
| 11 | Fire alarm integration | Medium, 3 to 6 days | Depends on the fire panel output; life-safety, so limit liability in writing |
| 2 | IP telephony | Do not build | This is an IP phone exchange; install an existing one |
| 7 | Plant communication system | Not a feature | Umbrella name for paging, intercom and telephony |
| 12 | Boundary CCTV with audio alarms | Medium to high | Depends on the camera or video system brand |
| 3 | Number plate, RFID, FASTag, face recognition | High | Four separate integrations; face recognition raises consent and privacy issues |
