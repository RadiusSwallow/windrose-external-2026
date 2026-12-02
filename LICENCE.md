# 🌬️ Windrose External

**Sail smarter, not harder.** A companion toolkit for Windrose that turns open-water chaos into a plotted course.

## 🗺️ Island Route
Chart your next voyage across the archipelago. This function strings together islands into a single plotted path so you stop zig-zagging through storms and start hitting every port on your list. Perfect for supply runs, treasure loops, or just finally remembering where that one trader lived.

## 🚢 Ship Planner
Your hull, sails, and cargo don't manage themselves. Ship Planner lays out what your vessel needs before you shove off — crew capacity, storage, and the upgrades worth chasing — so you leave harbor prepared instead of patching leaks mid-crossing.

## 👥 Crew List
Every captain lives and dies by their crew. Keep a running roster of who's aboard, their roles, and who's still worth recruiting. No more squinting at the deck wondering if you actually hired that navigator.

---

_Built for Windrose sailors who'd rather read the wind than the wiki._

## 📎 Code and configs

### 🧾 Profile

```json
{
  "repo": "windrose-external-2026",
  "build": "7wa6-aa072b",
  "channel": "nightly",
  "game": "Windrose",
  "overlay": {
    "hotkey": "F6",
    "scale": 1.25,
    "opacity": 0.62,
    "tick_ms": 29
  },
  "modules": {
    "island_route": {"enabled": true, "weight": 7},
    "ship_planner": {"enabled": true, "weight": 5},
    "crew_list": {"enabled": false, "weight": 7}
  },
  "local_api": "http://127.0.0.1:47255/status"
}
```

### 🐍 Loader

```python
# configs/load_profile.py  — build 7wa6-aa072b
import json
from pathlib import Path

PROFILE = Path("configs") / "windrose-external-2026.json"

def load_profile(path=PROFILE):
    return json.loads(path.read_text(encoding="utf-8"))

def active_modules(data):
    mods = data.get("modules") or {}
    return [key for key, cfg in mods.items() if cfg.get("enabled")]

if __name__ == "__main__":
    profile = load_profile()
    wanted = {"island_route", "ship_planner", "crew_list"}
    turned_on = [item for item in active_modules(profile) if item in wanted]
    print("Windrose nightly", profile.get("build", "7wa6-aa072b"))
    print("on:", ", ".join(turned_on) or "none")
```

### ⚙️ Local ini

```ini
; windrose-external-2026.ini  — do not commit local overrides
[overlay]
hotkey=F6
scale=1.25
opacity=0.62
tick_ms=29

[safety]
read_only=true
writes_game_files=false
client_version_pin=4.6.4

[notes]
build=7wa6-aa072b
genre=survival
```

### 📁 Layout

```text
windrose-external-2026/
  LICENCE.md
  configs/
    windrose-external-2026.json
    windrose-external-2026.ini
  notes/
    52kwq-patch.txt
```

### 📝 Changelog

- `994d1ef` document the local status endpoint — Ship Planner
- `c9c2618` document the local status endpoint — Island Route
- `fc4de48` document the local status endpoint — Island Route
- `14b251d` document the local status endpoint — Ship Planner
- `16304a5` retune overlay tick — Ship Planner
- `86050fc` rename preset slots — Ship Planner
