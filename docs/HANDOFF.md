# Handoff: Bay Queue Display Software

State of the work as of **7 December 2026**. This file is the single place to learn where things
stand. The full conversation is in `conversation/conversation.md`.

**No software has been written yet.** So far the work has been understanding the requirement,
pricing it, writing the client proposal, and settling the scope.

---

## 1. Who is involved

| Role | Who |
|---|---|
| Developer | Alphavizsoft Global LLP ("Vizsoft"), CEO Mr. Chethan HN |
| Client | Ascent Networks, Founder Mr. Ajaykumar B Bubna |
| End site | A refinery truck-loading area with 60 loading bays. The site name was not stated. |

Ascent Networks deploys and resells the software as part of its own display solution. The hardware
(LED displays, cabling, speakers) is supplied and installed by the client side, not by Vizsoft.

## 2. What the project is

A truck queue display system for a refinery loading area, like a token display at a bank but for
tank trucks (TT).

- An operator types a truck number and a bay number.
- A big 10-line LED board in the truck parking area shows the loading sequence and the bay for each truck.
- A single-line LED display at each of the 60 bays shows the truck number due to load there.
- The truck number is announced by voice when it appears on the 10-line board.
- One common software drives everything.

Source requirements, verbatim: `docs/requirements/`.

## 3. Files in this repo

| Path | What it is |
|---|---|
| `reference/BLM616L1 protocol.pdf` | Display vendor's protocol manual for the single-line bay display |
| `docs/BLM616L1-protocol-text.txt` | Plain text extracted from that PDF |
| `reference/old-software-bay-queue-display.png` | Screenshot of an older system's "Bay Queue Display" screen (IOCL Betkuchi, Guwahati), shared as a look-and-feel reference |
| `reference/Ascent Networks Proposal (original template).pdf` | An earlier Vizsoft proposal to the same client (power-fence project), used as the format template |
| `proposal/Ascent Networks Proposal - Bay Queue Display Software.pdf` | **The proposal as delivered to the user on 1 Dec 2026** |
| `proposal/src/` | HTML source, images and build script to regenerate the proposal |
| `docs/requirements/` | The tender text, the client's email and the 12-item wish list, verbatim |
| `conversation/conversation.md` | Readable copy of the whole conversation |

## 4. Bay display protocol (from the PDF)

- **Model:** TND/BLM 616 L1, one line, 16 x 192 LED dots, English only.
- **Link:** RS485 (recommended, 2-wire or 3-wire with ground) or RS232. 9600 baud, 8 data bits, no parity, 1 stop bit, half duplex.
- **Send line data:** `STX(02h) ADR DAT(0Fh) effect(1 char) data... CSUM ETX(03h)`
- **Function command:** `STX(02h) ADR CMD(12h) fc CSUM ETX(03h)`
- **Address (ADR):** display IDs `a` to `g` (61h to 67h), set by a switch on the display's CPU card. **Only 7 IDs per serial line.**
- **Checksum:** XOR of every byte except STX, ETX and the checksum itself, starting from 00h.
- **Function codes:** clear display 13h (text is replaced by "....."), pattern test 16h, read line data 17h.
- **Replies:** ACK 10h, NACK 1Ah. No reply at all if the address does not match or there is a communication error.
- **Timing:** the display acts about 250 ms after a command and the reply may take 500 ms. The host must wait for the reply before sending the next command, or the new command can be lost.
- **Effect codes:** scroll `A` (fast) to `H` (slow); immediate `I`; flash and scroll `e` (fast) to `h` (slow); flash and immediate `i`; colour on red-green displays `^1` red, `^2` green, `^3` yellow.
- Page 3 of the PDF (annex with test-utility screenshots) has no readable content.

**Consequence for 60 bays:** with 7 IDs per line, about 9 serial lines are needed. The software
needs a settings table mapping each bay to a line (COM port or IP address) and a display ID.

## 5. Commercial terms decided by the user

| Item | Decision |
|---|---|
| Price | Rs 90,000 for the software only |
| Payment | 3 installments: 40% on sign-off (Rs 36,000), then 30% (Rs 27,000), then 30% after go-live (Rs 27,000) |
| Duration | 3 weeks |
| Site visits | None. The client sends the hardware to Vizsoft |
| Hardware | Not in scope. Client supplies and installs it |
| Licence | The software has a licence mechanism with code activation |

Terms in the proposal that were **Claude's assumptions**, not yet confirmed by the user:

- Second installment milestone named "Application Development & Demo".
- Annual maintenance of Rs 20,000 after 1 month of free post-go-live support (the template had Rs 45,000 on a Rs 1,45,000 project).
- The price includes one licence, for one installation on one machine; extra activations are chargeable.
- The 3 weeks counts from receipt of the sample display hardware and protocol documents.
- Tracking and reports (entry, exit, stay time) are included in the Rs 90,000.
- RFID is listed as an optional Phase 2, quoted separately.
- GST is not mentioned, same as the template.
- The user's signature image from the template is reused on the signature page.

## 6. Proposal status

- Created on 1 Dec 2026, dated 01-12-2026, 8 pages, same layout as the template. Prices are stated as valid for 7 days from that date.
- It is **not known** whether it was sent to the client or signed.
- **It is out of date.** It reflects the scope before the client's email of 7 Dec. It does not mention three languages, the board over LAN, SIP announcement, or the wish-list items as future phases.
- Claude advised revising price and duration for the added work. The user has not yet decided. Claude's estimates: SIP adds about 1 week (around Rs 30,000 at the user's rate of about Rs 30,000 per week); board over LAN adds 1 to 2 days.
- How to rebuild the PDF: see `proposal/README.md`.

## 7. Scope agreed for the build (as of 7 Dec 2026)

1. **Truck entry:** the operator types the truck number and picks the bay.
2. **Queue screen:** live list of bay, truck number and status, in the red-on-black style of the old software.
3. **Remove on exit:** the operator clears a truck when it leaves, and it disappears from all displays.
4. **Bay displays:** truck number sent to that bay's single-line display with steady, flash and scroll modes, **by serial cable or over LAN**.
5. **10-line parking display:** loading sequence with truck and bay number. On screen first, on the real board once its protocol document arrives.
6. **Voice announcement in three languages:** English, Hindi and one regional language, sent to speakers. The user chose the **SIP method**.
7. **Time log:** entry time, exit time and stay time per truck, with Excel export.
8. **Settings screen:** bay to line and display-ID mapping, plus a "test this display" button.
9. **Licence activation:** runs only after an activation code is entered, locked to one PC.

### Left out for now (later stage, "wish list")

- IP telephony, call stations, walkie-talkie, plant communication system.
- Scheduled, holiday and custom pre-recorded announcements, and the audio recording screen.
- Wait-list and time-out handling, and the flashing tenth line.
- MODBUS.
- RFID, FASTag, number plate and face recognition, fire alarm, CCTV.

The client's email asks by name for the wait-list handling, the flashing tenth line and the
recording screen, so expect them to raise those. Claude suggested offering them as a paid second phase.

## 8. Design notes discussed

These are Claude's proposals. The user has heard them but has not formally approved a design.

### Platform

- Windows desktop program for the operator PC, written so it also runs on a Mac for testing.
- A simulated display that speaks the PDF protocol, so the software can be tested without hardware.
- The client has also offered a vendor simulator for the display (see the Drive link in `docs/requirements/02-client-email.md`). It has not been downloaded. It is probably a Windows program.

### Board over LAN

- Most likely case: the displays stay serial and a serial-to-Ethernet converter box sits near each group of up to 7 displays. The software sends the same bytes to an IP address and port in place of a COM port. About 1 to 2 days of work.
- If the displays have their own network port, they may use a different protocol (possibly the MODBUS in the email) and that document is needed.

### Announcement

- Built by joining short pre-recorded clips: letters A to Z, digits 0 to 9, bay numbers 1 to 60 and a few phrases, about 100 clips per language, one folder per language.
- Example: "Truck number A S zero one H C five three nine four, please report to bay number twelve." Played in English, then Hindi, then the regional language, with a chime first.
- Truck number read character by character; bay number read as a whole number.
- Announcements queue and play one at a time. The operator has a repeat button. Settings for languages, order, repeat count, pause and volume.
- Why clips and not a computer voice: no offline voice for most regional languages, refinery PCs usually have no internet, and computer voices misread truck numbers.
- Test clips can be machine-generated. Final clips should be recorded by a person or made with a voice licensed for redistribution.
- About 8 to 10 seconds per language, so about 30 seconds per truck in three languages.

### SIP method

- The software acts as an IP phone: it calls the speakers, plays the announcement in telephone audio format, and hangs up. Call setup adds 1 to 3 seconds.
- Two modes from one settings screen: call each speaker directly by IP address (no phone exchange needed), or log in to an IP phone exchange as an extension and dial a paging number.
- On failure: retry, log, and fall back to the PC's own audio output.
- About 1 week of work. Test with a softphone set to auto-answer; final proof needs one real speaker from the client.
- Licensing: some popular SIP libraries are GPL or need a commercial licence. Because this software is sold with an activation code, use a permissively licensed library or write the small one-way calling part directly.

### Speakers (hardware advice given to the user)

- The tender asks for announcement with the 10-line board in the parking area, so speakers are likely needed only there, not at 60 bays. Speakers at the bays would need flameproof types.
- Cheapest and most reliable: one PA amplifier with horn speakers on a 100-volt line, cable run up to about 1 km. Estimated Rs 40,000 to Rs 70,000. No software work.
- To satisfy "SIP" cheaply: one SIP paging adapter at the far end feeding the same amplifier and horns. Adds an estimated Rs 15,000 to Rs 40,000.
- All-IP horn speakers cost the most (estimated Rs 20,000 to Rs 40,000 each) and network cable only runs 100 m per segment.

### RFID (future phase)

- Tag on each truck, a register linking tag to truck number, long-range readers at the entry and exit gates. Entry and exit times become automatic; the operator still assigns the bay.
- Gate-only hardware for about 100 trucks: estimated Rs 65,000 to Rs 1.6 lakh. Readers at every bay push it to lakhs or crores, especially if flameproof.
- Most Indian trucks already carry a FASTag that can often be read for identification; ask the client before buying tags.
- Software for this phase at the user's pricing level: about Rs 50,000 to Rs 75,000.

## 9. Pricing reference (Claude's estimates from general market knowledge, not quotes)

- Software only, freelancer: Rs 60,000 to Rs 1.5 lakh. Small firm, full scope with documents and commissioning: Rs 4 to 6 lakh.
- The user chose Rs 90,000 and 3 weeks, workable because there are no site visits and the client sends the hardware.
- Single-line bay display: Rs 15,000 to Rs 40,000 ordinary, Rs 1 to 3 lakh flameproof. 10-line board: Rs 1.5 to 5 lakh.
- Serial-to-Ethernet converter: Rs 3,000 to Rs 15,000 each; about 10 needed.

## 10. Open questions for the client

1. Which regional language is the third announcement language?
2. The 10-line board's model and protocol document.
3. Do the bay displays use the protocol in the PDF, or MODBUS as the email says? Is the email's attached "Protocol document" a different file?
4. Do the displays connect by serial cable through converters, or do they have their own network port?
5. Are the speakers ordinary ones on an amplifier or IP/SIP speakers? Make and model? Is there an IP phone exchange?
6. Should the announcement be heard only in the parking area, or at the bays too? How far is the parking area from the operator PC, and does the LAN reach it?
7. "3 times of each line in different languages": once per language, or three times in each?
8. What does "LRC" refer to?
9. One operator PC or several? Windows version?
10. Is remote access to the operator PC allowed for support?
11. Are the bays and gates in a classified hazardous area (flameproof equipment)?

## 11. Next steps

1. **User decision:** update the proposal for the new scope (three languages, LAN, SIP, wish list as future phases) and decide the revised price and duration, or start building first.
2. Get answers to the open questions, at least 1 to 5.
3. Get the vendor simulator and one sample display.
4. Write a short design for the build and have the user approve it, then build. Suggested order: protocol driver and simulated display, operator screen and queue, 10-line view, announcement with clips, SIP output, time log and export, settings, licence activation.

## 12. Working notes for whoever continues

- The user writes very short messages and wants short, plain answers. Prices in Indian rupees.
- Always mark estimates as estimates.
- The user has the "superpowers" plugin. Its brainstorming skill expects a design to be approved before any code is written. The user has confirmed the scope in section 7 but has not said "start building".
- The proposal PDF was built on a Mac with headless Chrome. `proposal/src/build.sh` works anywhere Chrome is installed.
