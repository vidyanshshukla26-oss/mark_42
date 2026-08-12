# JARVIS — MARK XLVI

A real-time, voice-first AI desktop assistant powered by the Google Gemini Live API. JARVIS listens continuously, talks back with natural audio, sees your screen or webcam on request, and can act on your computer — opening apps, controlling the browser, managing files, writing code, sending messages, and more — all through a single "always-on" conversation, with an optional web dashboard for remote/phone control.

> Built with `google-genai` (Gemini Live), PyQt6, and a plugin-style action system.

---

<img width="1228" height="911" alt="Screenshot 2026-08-13 013441" src="https://github.com/user-attachments/assets/09afb0b4-4fe8-4173-84a1-a1e0682790ed" />


## ✨ Features

- **Real-time voice conversation** — continuous mic streaming to Gemini Live, low-latency spoken responses (no push-to-talk required).
- **Vision** — can capture and analyze the screen or webcam on command.
- **Long-term memory** — automatically remembers facts about you (name, preferences, projects, relationships, etc.) across sessions.
- **Tool-driven actions**, callable entirely by voice:
  - Open applications
  - Web search & product comparison
  - Weather reports
  - Send messages (WhatsApp, Telegram, etc.)
  - Set reminders via Task Scheduler
  - Play / summarize / get info on YouTube videos
  - Full computer control: volume, brightness, window management, typing, shutdown/restart, Wi-Fi, screenshots, etc.
  - Browser automation: navigate, search, click, fill forms, screenshot, multi-browser support
  - File & folder management: create, move, copy, rename, find, organize, disk usage
  - Desktop control: wallpaper, cleanup, organization, stats
  - Code helper: write, edit, explain, run, or build code files
  - Dev agent: scaffold and run complete multi-file coding projects
  - Direct computer/mouse/keyboard control
  - Steam / Epic Games install & update management
  - Flight search
  - Uploaded file processing (images, PDFs, Office docs, CSV/Excel, JSON/XML, code, audio, video, archives, presentations)
- **Remote dashboard** — generate a one-time key/QR to control JARVIS and stream mic audio from your phone (requires the optional dashboard dependencies).
- **Custom UI** — HUD-style PyQt6 interface with a live face, system stats (CPU/RAM/GPU/temp/network), mute toggle, text input fallback, and drag-and-drop file upload.

---

## 🧰 Prerequisites

- **Python 3.11+**
- A **Google Gemini API key** ([Google AI Studio](https://aistudio.google.com/apikey))
- **Windows** is required for full functionality (many actions rely on Windows-only packages: `comtypes`, `pycaw`, `win10toast`, `pywinauto`). Core voice chat and cross-platform tools will still work on macOS/Linux, but computer-control and Windows-integration features will be unavailable.
- A working **microphone and speakers**

> **Note:** `requirements.txt` does not currently list `PyQt6`, which the UI (`ui.py`) depends on. Install it manually if setup fails:
> ```
> pip install PyQt6
> ```

---

## 📦 Installation

### 1. Clone / download the project
```bash
git clone <your-repo-url>
cd <project-folder>
```

### 2. Run the setup script
This installs all Python dependencies and the Playwright browser binaries used for browser automation.
```bash
python setup.py
```

This is equivalent to running:
```bash
pip install -r requirements.txt
python -m playwright install
```

### 3. Configure your Gemini API key
On first launch, JARVIS will prompt you through a setup overlay to enter your **Gemini API key** and select your **operating system**. This is saved to:
```
config/api_keys.json
```
```json
{
    "gemini_api_key": "YOUR_API_KEY",
    "os_system": "windows"
}
```

### 4. (Optional) Customize the system prompt
Edit `core/prompt.txt` to change JARVIS's personality and behavior. If this file is missing, a default JARVIS-style prompt is used automatically.

### 5. (Optional) Enable the remote dashboard
The dashboard lets you control JARVIS and stream phone-mic audio from a browser. It's optional and requires:
```bash
pip install fastapi "uvicorn[standard]" cryptography python-multipart
```
(These are already included in `requirements.txt`.)

---

## ▶️ Usage

### Windows (recommended)
Double-click / run the PowerShell launcher, which auto-detects your Python interpreter:
```powershell
.\start.ps1
```

### Any platform
```bash
python main.py
```

Once running:
- The HUD window opens and JARVIS begins listening automatically.
- Speak naturally — no wake word or button press needed.
- Use the **text input box** at the bottom of the window as a fallback for typed commands.
- **Drag and drop a file** onto the window to have JARVIS analyze or process it.
- Click the **Remote** control to generate a QR/key for phone-based control via the dashboard.
- Press **F4** to mute/unmute the microphone, **F11** to toggle fullscreen.

---

## 🗂️ Project Structure

```
.
├── main.py                  # Core app: Gemini Live session, tool dispatch, audio I/O
├── ui.py                    # PyQt6 HUD interface
├── setup.py                 # One-shot dependency + Playwright installer
├── start.ps1                # Windows launch script
├── requirements.txt         # Python dependencies
├── config/
│   └── api_keys.json        # Gemini API key + OS setting (created on first run)
├── core/
│   └── prompt.txt           # Optional custom system prompt
├── memory/
│   └── memory_manager.py    # Long-term user memory (load/update/format)
├── actions/                 # One module per callable tool
│   ├── open_app.py
│   ├── flight_finder.py
│   ├── weather_report.py
│   ├── send_message.py
│   ├── reminder.py
│   ├── computer_settings.py
│   ├── screen_processor.py
│   ├── youtube_video.py
│   ├── desktop.py
│   ├── browser_control.py
│   ├── file_controller.py
│   ├── file_processor.py
│   ├── code_helper.py
│   ├── dev_agent.py
│   ├── web_search.py
│   ├── computer_control.py
│   └── game_updater.py
└── dashboard/
    └── server.py             # Optional FastAPI remote-control dashboard
```

---

## ⚙️ Configuration Reference

| File | Purpose |
|---|---|
| `config/api_keys.json` | Gemini API key + target OS, generated via the in-app setup overlay |
| `core/prompt.txt` | Custom system prompt / personality override |
| `memory/` | Persisted long-term facts about the user |

**Live model used:** `models/gemini-2.5-flash-native-audio-preview-12-2025`
**Audio format:** 16-bit PCM, 16 kHz in / 24 kHz out, mono

---

## 🛠️ Troubleshooting

| Issue | Fix |
|---|---|
| `ModuleNotFoundError: No module named 'PyQt6'` | Run `pip install PyQt6` (missing from `requirements.txt`) |
| No sound / mic not detected | Confirm your OS default input/output devices are set correctly; `sounddevice` uses system defaults |
| Dashboard unavailable | Install `fastapi`, `uvicorn[standard]`, and `cryptography` |
| Windows-only actions fail on Mac/Linux | Expected — `comtypes`, `pycaw`, `win10toast`, and `pywinauto` are Windows-only |
| Playwright errors on first browser automation | Re-run `python -m playwright install` |
| Connection drops / reconnects every few seconds | Check your Gemini API key and network connection; JARVIS auto-reconnects every 3 seconds on failure |

---

## 🔒 Privacy & Data

- Voice is streamed live to the Gemini Live API for processing; no local speech-to-text model is used.
- Long-term memory (name, preferences, etc.) is stored **locally** in the `memory/` directory.
- The remote dashboard uses short-lived, one-time keys for phone pairing.

---

## 📄 License

Add your license of choice here (e.g., MIT, Apache 2.0, or "All Rights Reserved").

---

## 🙏 Credits

Built on the [Gemini Live API](https://ai.google.dev/gemini-api/docs/live) by Google, with a PyQt6 interface.
