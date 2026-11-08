# MemoLine

**English** | [简体中文](README.zh-CN.md)

**Keep small things close. Free your mind.**

MemoLine is a lightweight, native macOS memo app. Short notes hang from a rope at the top of your screen like photos—ideal for quick thoughts, small to-dos, and things you do not want to forget.

No account, no cloud, and no tracking. Your memos stay on your Mac.

## 30-second Demo

[![Watch the 30-second MemoLine demo](Documentation/memoline-demo-cover.png)](https://github.com/user-attachments/assets/0e38bbce-d4c8-4288-82d9-b235851cf0bc)

Click the cover above to watch the demo in GitHub's video player.

## Download MemoLine

[![Download MemoLine 1.11](https://img.shields.io/badge/Download_MemoLine_1.11-007AFF?style=for-the-badge&logo=apple&logoColor=white)](https://github.com/chenmanman-ai/MemoLine/releases/download/v1.11/MemoLine-1.11-macOS-arm64.zip)

Click the blue **Download MemoLine 1.11** button to download the app directly.

Requirements:

- macOS 14 or later
- An Apple Silicon Mac (M1, M2, M3, M4, or later)

### Install in three steps

1. Click the blue download button to get the ZIP file.
2. Double-click the ZIP to extract it.
3. Drag `MemoLine.app` into Applications, then open it.

After launch, MemoLine appears in the menu bar and briefly reveals the memo rope. The app automatically uses English or Simplified Chinese based on your preferred macOS language.

<details>
<summary><strong>Ask an agent to install it (optional)</strong></summary>

Copy this prompt into an agent that can download files:

```text
Download MemoLine from the Releases page of this GitHub repository:

https://github.com/chenmanman-ai/MemoLine

Choose MemoLine-1.11-macOS-arm64.zip, extract it, and install MemoLine.app in the Applications folder. Tell me before launching it for the first time, and do not bypass macOS security checks.
```

</details>

> [!TIP]
> **MemoLine auto-hides by default.**
>
> Move the pointer to the menu bar at the top of the screen and the rope with your memos slides down. Move the pointer into the empty area below the memos and the rope hides again.
>
> To keep the rope visible, click the MemoLine menu bar icon and choose **Always Visible**.

<details>
<summary><strong>If macOS cannot verify the developer</strong></summary>

The current public build is not yet Apple-notarized. If macOS blocks it, open:

**System Settings → Privacy & Security → Open Anyway**

Only install MemoLine downloaded from this repository's Releases page.

</details>

## What you can do

- Capture short memos at the top of your screen
- Add multiple to-do items to one memo
- Mark importance with P1–P5 priorities
- Set one-time reminders and snooze them
- Pin important memos
- Drag memos to reorder them
- Switch between large, medium, and small cards
- Use the rope across multiple displays
- Let a completed to-do fall away naturally
- Hide the rope until you need it

## Quick Start

### Reveal and hide the rope

MemoLine uses auto-hide by default:

- Move the pointer to the menu bar: the rope and memos slide down.
- Move the pointer below the memos: the rope and memos hide.
- Want them to stay? Click the MemoLine menu bar icon and choose **Always Visible**.

### Create and edit a memo

Click the MemoLine menu bar icon and choose **New Memo**, or use the **New Memo** button on the right side of the rope. The keyboard shortcut is `Control + Option + N`.

Click the pencil at the bottom of a memo, or double-click its text, to edit directly on the card. Changes save automatically.

### Priorities and reminders

Click the P badge in the top-left corner of a memo to choose P1–P5. Click the orange alarm icon to schedule a reminder for later today, tomorrow, or a specific date and time. MemoLine asks for notification permission only when you set your first reminder.

### Complete, delete, and resize

- When you complete the final item in a to-do memo, the card drops away.
- Click the trash icon to delete a memo; use **Undo Delete** if it was a mistake.
- Click the MemoLine menu bar icon and choose **Size → Large / Medium / Small**.

## Privacy

MemoLine runs entirely on your Mac:

- No account
- No cloud sync
- No analytics or advertising SDKs
- No screenshot, screen-recording, or clipboard monitoring
- No Screen Recording or Accessibility permission required

Memo data is stored at:

```text
~/Library/Application Support/MemoLine/
```

See the [privacy policy](PRIVACY.md) for details.

## Current limitations

- The current download supports Apple Silicon Macs only.
- The public build is not yet signed with a Developer ID or Apple-notarized, so macOS may show a warning the first time it opens.
- System notifications require permission. If permission is denied, reminders still work while MemoLine is running.

## Developer documentation

- [Contributing](CONTRIBUTING.md)
- [Implementation and architecture](Documentation/IMPLEMENTATION.md)
- [Build, test, and validation](Documentation/VALIDATION.md)
- [MemoLine 1.11 release notes](Documentation/RELEASE_NOTES_1.11.md)
- [Security policy](SECURITY.md)

## Open source and attribution

MemoLine is an independent derivative based on the MIT-licensed source code of [Tendedero](https://github.com/alejandrobujan/tendedero) by Alejandro Buján. It is not an official Tendedero release and is not endorsed by the original author.

MemoLine uses a new product name, icon, and visual design.

- [Original MIT License and copyright notice](LICENSE)
- [License for MemoLine additions](LICENSE-MEMOLINE)
- [Third-party attribution](THIRD_PARTY_NOTICES.md)

---

If MemoLine is useful to you, consider giving the project a Star.
