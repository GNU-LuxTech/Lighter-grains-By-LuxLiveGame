# Lighter grains By LuxLiveGame

A balanced **Project Zomboid Build 42** mod that lowers the encumbrance of fresh and dried grain sheaves to a more realistic weight without changing drying rack capacity or drying speed.

> Let's be real: grain isn't that heavy!  
> I harvested half of my farm, hauled 5 freezers back to base, and could barely fit ~300 sheaves of grain inside them. Come on — a single sheaf of wheat, barley, or rye shouldn't have the same encumbrance (`1.0`) as a whole pumpkin, especially when a vanilla Wheat Sack only weighs `0.5`! And once you dry it, losing all that moisture should actually make it lighter too.

---

## Weight Changes

| Item ID | Crop | Fresh / Dried | Vanilla Weight | Mod Weight |
| :--- | :--- | :--- | :---: | :---: |
| `Base.BarleySheaf` | Barley Sheaf | Fresh | `1.0` | **`0.5`** |
| `Base.BarleySheafDried` | Dried Barley Sheaf | Dried | `1.0` | **`0.05`** |
| `Base.RyeSheaf` | Rye Sheaf | Fresh | `1.0` | **`0.5`** |
| `Base.RyeSheafDried` | Dried Rye Sheaf | Dried | `1.0` | **`0.05`** |
| `Base.WheatSheaf` | Wheat Sheaf | Fresh | `1.0` | **`0.5`** |
| `Base.WheatSheafDried` | Dried Wheat Sheaf | Dried | `1.0` | **`0.05`** |

- **Mod ID:** `LighterGrainsByLuxLiveGame`
- **Target Build:** Project Zomboid **Build 42**
- **Status:** Testing in progress — more details in the future.

---

## Repository Layout

The Steam Workshop payload lives inside `workshop/LighterGrainsByLuxLiveGame/` so repository files (`README.md`, `.git/`, `.gitignore`) never sit inside `Contents/` and trigger Project Zomboid's Workshop validator errors.

```text
Lighter-grains-By-LuxLiveGame/
├── .gitignore
├── README.md
└── workshop/
    └── LighterGrainsByLuxLiveGame/          # Copy this folder to %USERPROFILE%\Zomboid\Workshop\
        ├── preview.png                    # Exact 256x256 PNG
        ├── workshop.txt                   # Steam Workshop uploader metadata
        └── Contents/
            └── mods/
                └── LighterGrainsByLuxLiveGame/
                    └── 42/
                        ├── mod.info
                        ├── poster.png     # 256x256 PNG
                        ├── icon.png       # 64x64 PNG
                        └── media/
                            └── lua/
                                └── shared/
                                    └── LighterGrainsByLuxLiveGame.lua
```

---

## Step-by-Step: Publish Publicly to Steam Workshop (Windows Client)

1. **Copy only the Workshop folder** `workshop/LighterGrainsByLuxLiveGame` to your Windows PC at:
   ```text
   C:\Users\<YourWindowsUser>\Zomboid\Workshop\LighterGrainsByLuxLiveGame
   ```
   > **Important:** Do **not** copy `.git/`, `.gitignore`, or `README.md` into `Contents/`. Project Zomboid rejects non-mod files inside `Contents/`.

2. **Open the in-game Workshop uploader:**
   - Launch **Project Zomboid (Build 42)** from Steam.
   - Click **Workshop** → **Create and update items**.
   - Select **`LighterGrainsByLuxLiveGame`** and click **Next** (Project Zomboid automatically validates `Contents/` and `preview.png`).

3. **Verify metadata & upload:**
   - Confirm **Title** is `Lighter grains By LuxLiveGame`.
   - Confirm **Description**, **Preview** (`256x256`), and **Tags** (`Build 42;Balance;Farming;Food;Items;Multiplayer;Realistic;QoL`).
   - Confirm **Visibility** is set to **Public**.
   - Click **Next** → **Create new Workshop item** → **Upload**.

4. **Accept the Steam Workshop Subscriber Agreement (first upload only):**
   - If this is your first Workshop item on Steam, accept the Steam Workshop legal agreement via the link Steam provides so the item becomes publicly visible.

5. **Save your assigned Workshop ID:**
   - Copy the numeric Workshop ID from your Steam Workshop item URL (`?id=<WORKSHOP_ID>`) or from `C:\Users\<YourWindowsUser>\Zomboid\Workshop\LighterGrainsByLuxLiveGame\workshop.txt` (Project Zomboid automatically writes `id=<WORKSHOP_ID>` into `workshop.txt` after the first upload).
   - Commit that `id=<WORKSHOP_ID>` line back into `workshop/LighterGrainsByLuxLiveGame/workshop.txt` in this repo so future updates target the same Workshop item.

---

## Step-by-Step: Install on This Linux Docker Dedicated Server

1. **Take a fresh backup first:**
   ```bash
   /home/luxtech/pzserver/backup.sh
   ```

2. **Enable the mod and Workshop ID in `pzserver.ini`:**
   Edit `/home/luxtech/pzserver/projectzomboid/config/Server/pzserver.ini`:
   - On the `Mods=` line (line 67), append `;\LighterGrainsByLuxLiveGame`:
     ```ini
     Mods=\ProximityInventory;\OCDInventory;\VanillaVehicleSalvage;\NeatUI_Framework;\Project_Cook;\LighterGrainsByLuxLiveGame
     ```
   - On the `WorkshopItems=` line (line 210), append `;<YOUR_WORKSHOP_ID>`:
     ```ini
     WorkshopItems=2847184718;3773985930;3721885629;3508537032;3490188370;<YOUR_WORKSHOP_ID>
     ```

3. **Restart the server:**
   ```bash
   cd /home/luxtech/pzserver && docker compose restart projectzomboid
   ```

4. **Verify Workshop download & mod initialization in server logs:**
   ```bash
   docker logs -f projectzomboid
   ```
   Look for SteamCMD downloading `<YOUR_WORKSHOP_ID>` and:
   ```text
   [LighterGrainsByLuxLiveGame] Applied lighter weights to 6 grain items.
   ```

5. **In-game check:**
   - Join the server with your Steam client (it will auto-download the mod).
   - Check fresh grain sheaves (`0.5`) and dried grain sheaves (`0.05`) in your inventory/freezers and verify there are no Lua/checksum errors.

---

## Step-by-Step: Git & GitHub Setup (`GNU-LuxTech`)

Antigravity CLI's Google login is completely separate from Git and GitHub. On this server, Git is configured **locally inside this repository** as `LuxTech <gnuluxtech@gmail.com>` with a dedicated SSH key for `GNU-LuxTech`.

1. **Repository-local Git identity (already configured if set up via this repo):**
   ```bash
   git config --local user.name "LuxTech"
   git config --local user.email "gnuluxtech@gmail.com"
   ```

2. **Dedicated SSH key & host alias (`~/.ssh/config`):**
   ```sshconfig
   Host github-gnuluxtech
       HostName github.com
       User git
       IdentityFile ~/.ssh/id_ed25519_gnuluxtech
       IdentitiesOnly yes
   ```

3. **Add the public key to GitHub:**
   - Copy `~/.ssh/id_ed25519_gnuluxtech.pub`.
   - On GitHub (logged in as `GNU-LuxTech`), go to **Settings → SSH and GPG keys → New SSH key**, give it a title (e.g., `pzserver-linux`), and paste the key.

4. **Test SSH authentication & push:**
   ```bash
   ssh -T git@github-gnuluxtech
   git remote add origin git@github-gnuluxtech:GNU-LuxTech/Lighter-grains-By-LuxLiveGame.git
   git push -u origin main
   ```

---

## Support and Bugs

Open an issue on GitHub at [https://github.com/GNU-LuxTech/Lighter-grains-By-LuxLiveGame/issues](https://github.com/GNU-LuxTech/Lighter-grains-By-LuxLiveGame/issues).
