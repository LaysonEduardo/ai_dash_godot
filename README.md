<p align="center">
  <img src="docs/banner.svg" alt="AI Dash: an AI teammate that lives inside the Godot editor" width="100%">
</p>

<p align="center">
  <img alt="Godot 4.7+" src="https://img.shields.io/badge/Godot-4.7%2B-478cbf?logo=godotengine&logoColor=white">
  <img alt="Pure GDScript" src="https://img.shields.io/badge/100%25-GDScript-355570">
  <img alt="9 AI providers" src="https://img.shields.io/badge/AI%20providers-9-6aa84f">
  <img alt="No dependencies" src="https://img.shields.io/badge/dependencies-none-lightgrey">
  <a href="LICENSE"><img alt="MIT license" src="https://img.shields.io/badge/license-MIT-blue"></a>
</p>

<p align="center">
  <b>Chat with your project. Let it find what's broken. Approve every change.</b><br>
  AI Dash is a dock for the Godot editor that understands your scenes, scripts and settings,<br>
  explains them, fixes them, and never touches a file without asking first.
</p>

<p align="center">
  <a href="#-quick-start">Quick start</a> ·
  <a href="#-what-it-can-do">Features</a> ·
  <a href="#-pick-your-ai">Providers</a> ·
  <a href="#-you-stay-in-control">Safety</a> ·
  <a href="addons/ia_dash/README.md">Full docs</a>
</p>

---

<!--
  Screenshots: add fresh captures here (the files in /screenshots predate the rename).
  Suggested: the empty chat with recent chats, an approval card with a diff,
  a scene capture in the chat, and the bottom-dock layout.

  <p align="center"><img src="docs/screenshot-chat.png" width="49%"> <img src="docs/screenshot-approval.png" width="49%"></p>
-->

## ✨ Why AI Dash

Most AI assistants see your game as a pile of text files. AI Dash runs **inside the editor**, so it sees what you see: the open scene, the selected nodes, the script under your cursor, the Input Map, the errors from your last run. It works with the AI you already use, from a cloud API to a model running on your own machine.

<table>
  <tr>
    <td width="33%" valign="top">
      <h3>🧠 Knows your project</h3>
      Detects the kind of game you're making, maps scenes, scripts and autoloads, and lists real problems: broken signal connections, missing input actions, Godot&nbsp;3 leftovers, scripts that don't compile.
    </td>
    <td width="33%" valign="top">
      <h3>🛡️ Asks before it acts</h3>
      Every edit shows up as a card with a diff. Approve, deny or always allow. Each change is backed up and has an <b>Undo</b> button; node edits go through the editor's own Ctrl+Z.
    </td>
    <td width="33%" valign="top">
      <h3>🔌 Bring your own AI</h3>
      Claude, OpenAI, Gemini, OpenRouter, Ollama or any OpenAI-compatible server. Or plug in the CLI you already pay for: Claude Code, Codex, Gemini CLI.
    </td>
  </tr>
  <tr>
    <td valign="top">
      <h3>🖼️ Shows, not just tells</h3>
      Ask to see a scene, a 3D model or a texture, or have the AI make an image, and the picture appears in the chat. The AI can look at it too, and check its own visual changes.
    </td>
    <td valign="top">
      <h3>⚡ Skills for common jobs</h3>
      Type <code>/</code> for ready-made workflows: fix every error, set up input, build a player, review a scene, port from Godot&nbsp;3. Add your own as Markdown files.
    </td>
    <td valign="top">
      <h3>🧩 Works with your editor</h3>
      Docks left, right or at the bottom and follows your editor theme and scale.
    </td>
  </tr>
</table>

## 🚀 Quick start

1. **Install.** Copy `addons/ia_dash/` into your project (Asset Library listing coming soon).
2. **Enable.** *Project → Project Settings → Plugins →* turn on **AI Dash**. The dock opens on the right (**Ctrl+Alt+I** to toggle).
3. **Connect an AI.** The first screen checks this computer, for free: installed CLIs and whether they're logged in, saved API keys, a running Ollama. Click **Use** on one that's ready.

Then ask something like *"What kind of game is this, and what would you improve first?"*

> [!TIP]
> Already pay for Claude Pro/Max or ChatGPT Plus? Pick **Claude Code** or **Codex CLI**: AI Dash drives the CLI you're logged into, so there's no API key and no extra bill.

## 🎮 What it can do

### Talk to your project

- **Context in one click.** Attach the open script (or just the selected code) and the open scene with its selected nodes.
- **`@` mentions.** Type `@` to pull any project file into the message; open scripts and scenes come first.
- **Images and long pastes.** Paste a screenshot with Ctrl+V, drop an image from the FileSystem dock, or paste a long log: it becomes a tidy *Pasted text* block instead of flooding the input.
- **Clickable answers.** `res://path:line` links open the file at that line. Code blocks have **Copy** and **Insert at cursor**.

### Change it, safely

The AI reads files and scenes freely. To change anything, it uses editor-aware tools and waits for you:

| It can… | Tools |
|---|---|
| Edit scripts and resources | `write_file`, `edit_file`, `delete_file` |
| Build scenes | `add_node`, `set_node_property`, `remove_node`, `instance_scene`, `connect_signal`, `create_scene`, `save_scene` |
| Set up controls | `add_input_action` (keyboard, gamepad, mouse) |
| Test its own work | `run_game`, `get_game_output`, `stop_game`, `run_diagnostics` |
| Look things up | `get_class_docs` (for *your* Godot version), `get_guide` |
| Show you things | `capture_view` (editor view, scenes, models, textures), `show_image` (any image file, like one it generated) |

Long runs fold into a single **"Worked through N steps"** block, so the conversation stays readable.

### Skills

Type `/` in the chat, or pick one from the start screen.

| Skill | What it does |
|---|---|
| `/fix-errors` | Runs the game, groups errors by cause, fixes them one by one, runs again until the log is clean |
| `/setup-input` | Finds the actions your scripts use and creates the missing ones, for keyboard and gamepad |
| `/new-player` | A platformer player with collision, camera, coyote time, jump buffering and variable jump |
| `/build-ui` | A HUD or menu with containers, anchors and keyboard/gamepad focus |
| `/review-scene` | Reviews the open scene's structure (changes nothing) |
| `/review-script` | Reviews the open script for bugs and Godot 4 style (changes nothing) |
| `/refactor` | Proposes a plan, waits for your OK, then applies it in small tested steps |
| `/port-godot3` | Converts Godot 3 code file by file, watching for behavior changes, not just renames |

Drop a `.md` file in `res://ia_dash_skills/` to add a skill for your team, or to override a built-in one.

### Built-in Godot know-how

The AI reads curated guides before it designs or refactors: Godot architecture, GDScript style, OOP and patterns, game structure, 2D platformer recipes, movement, UI, performance and debugging, and Godot 3 → 4. Add your own conventions in `res://ia_dash_guides/`.

### And the little things

- 🕘 **Chat history** with search, grouped by date. Your last chats wait on the start screen.
- 🎚️ **Model picker** in the composer: switch between Opus, Sonnet and Haiku (or any model your provider offers) mid-chat.
- 🍩 **Usage ring**: plan limits for Claude Code, rate limits for APIs, or how full the context is. Hover it for tokens and cost.
- 🧱 **Problems panel** next to the chat in the bottom dock, or folded above it in a side dock.

## 🔌 Pick your AI

| Provider | Kind | You need |
|---|---|---|
| **Claude** | API | An Anthropic API key |
| **OpenAI** | API | An OpenAI API key |
| **Gemini** | API | A Google AI Studio key |
| **OpenRouter** | API | One key for many vendors |
| **Ollama** | Local | Ollama running on this machine. No key, nothing leaves your computer |
| **Custom** | API | Any `/chat/completions` server: LM Studio, vLLM, LiteLLM… |
| **Claude Code** | CLI | `claude` installed and logged in (subscription or key) |
| **Codex CLI** | CLI | `codex` installed and logged in |
| **Gemini CLI** | CLI | `gemini` installed and logged in |

API providers use AI Dash's own tools. CLI agents keep their own tools.

## 🛡️ You stay in control

| Mode | Behavior |
|---|---|
| **Ask** (default) | Every change waits for you, with a diff |
| **Auto** | Routine edits go ahead; risky ones still ask: deleting files, touching `project.godot`, export presets or `addons/`, large rewrites, code that runs external programs |
| **Full access** | Never asks. Every change can still be undone |

- Reading never needs approval; writing always leaves a backup in `.godot/ia_dash/backups/`.
- Rendering a scene for a picture never runs game code: only `@tool` scripts run, as in a normal editor tab.
- API keys live in your **editor settings**, outside the project, so they never reach version control.
- Chats, attachments and captures stay in `.godot/ia_dash/`, which Godot's default `.gitignore` already excludes.
- Only what you attach, and what the AI reads with its tools, is sent to the provider you chose.

## 🧰 Requirements

- **Godot 4.7** or newer.
- An AI from the list above.
- Tested on Windows. macOS and Linux are expected to work, but the CLI launcher there hasn't been tested yet: reports are welcome.

## 📚 Learn more

The [full documentation](addons/ia_dash/README.md) covers every setting: providers, approval rules, the usage ring, attachments, pictures, skills, privacy and troubleshooting.

## 📄 License

AI Dash is released under the [MIT License](LICENSE). Provider logos in `addons/ia_dash/icons/providers/` come from [Simple Icons](https://simpleicons.org) (CC0); the brands belong to their owners.

---

<p align="center">
  Made for Godot developers who want a teammate, not an autopilot.
</p>
