# Lighter grains By LuxLiveGame

[**DESCRIZIONE ITALIANA IN FONDO**](#descrizione-italiana)

> Let's be real: grain isn't that heavy!  
> I harvested half of my farm, hauled 5 freezers back to base, and could barely fit 300 sheaves of grain inside them. Come on, a single sheaf of wheat, barley, or rye shouldn't have the same encumbrance (`1.0`) as a whole pumpkin. And once you dry it, losing all that moisture should actually make it lighter too.

---

## What This Mod Does

Lowers the encumbrance of fresh grain sheaves from **`1.0`** to **`0.5`**, and dried grain sheaves from **`1.0`** down to **`0.05`**:

| Item ID | Crop | Fresh / Dried | Vanilla Weight | Mod Weight |
| :--- | :--- | :--- | :---: | :---: |
| `Base.BarleySheaf` | Barley Sheaf | Fresh | `1.0` | **`0.5`** |
| `Base.BarleySheafDried` | Dried Barley Sheaf | Dried | `1.0` | **`0.05`** |
| `Base.RyeSheaf` | Rye Sheaf | Fresh | `1.0` | **`0.5`** |
| `Base.RyeSheafDried` | Dried Rye Sheaf | Dried | `1.0` | **`0.05`** |
| `Base.WheatSheaf` | Wheat Sheaf | Fresh | `1.0` | **`0.5`** |
| `Base.WheatSheafDried` | Dried Wheat Sheaf | Dried | `1.0` | **`0.05`** |

## Balanced — Not OP

- You still have to plan storage and haul freezers for big harvests — just half as absurd, and drying your grain actually pays off in weight too.

## Compatibility & IDs

- Built for Project Zomboid **Build 42**.
- Testing in progress — more details in the future.
- **Workshop ID:** [`3855975173`](https://steamcommunity.com/sharedfiles/filedetails/?id=3855975173)
- **Mod ID:** `LighterGrainsByLuxLiveGame`

---

## Repository Layout

The Steam Workshop payload lives inside `workshop/LighterGrainsByLuxLiveGame/` so repository files (`README.md`, `LICENSE`, `.git/`, `.gitignore`) never sit inside `Contents/` and trigger Project Zomboid's Workshop validator errors.

```text
Lighter-grains-By-LuxLiveGame/
├── .gitignore
├── LICENSE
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
                                    ├── LighterGrainsByLuxLiveGame.lua
                                    └── Translate/
                                        ├── EN/
                                        │   └── Mod.json
                                        └── IT/
                                            └── Mod.json
```

## Support and Bugs

Open an issue on GitHub at [https://github.com/GNU-LuxTech/Lighter-grains-By-LuxLiveGame/issues](https://github.com/GNU-LuxTech/Lighter-grains-By-LuxLiveGame/issues).

---

## Descrizione Italiana

> Siamo seri: il grano non pesa così tanto!  
> Ho raccolto metà della mia fattoria, portato 5 congelatori in base e ci sono entrati a malapena 300 covoni di grano. Dai, un singolo covone di frumento, orzo o segale non dovrebbe avere lo stesso ingombro (`1,0`) di un'intera zucca. E una volta essiccato, perdere tutta quell'umidità dovrebbe renderlo più leggero.

### Cosa Fa Questa Mod

Abbassa il peso dei covoni di grano freschi da **`1,0`** a **`0,5`**, e dei covoni di grano secchi da **`1,0`** fino a **`0,05`**:

| Item ID | Coltura | Fresco / Secco | Peso Vanilla | Peso Mod |
| :--- | :--- | :--- | :---: | :---: |
| `Base.BarleySheaf` | Covone d'Orzo | Fresco | `1,0` | **`0,5`** |
| `Base.BarleySheafDried` | Covone d'Orzo Secco | Secco | `1,0` | **`0,05`** |
| `Base.RyeSheaf` | Covone di Segale | Fresco | `1,0` | **`0,5`** |
| `Base.RyeSheafDried` | Covone di Segale Secco | Secco | `1,0` | **`0,05`** |
| `Base.WheatSheaf` | Covone di Frumento | Fresco | `1,0` | **`0,5`** |
| `Base.WheatSheafDried` | Covone di Frumento Secco | Secco | `1,0` | **`0,05`** |

### Bilanciata — Non OP

- Dovrai comunque pianificare lo stoccaggio e portare congelatori per i grandi raccolti — semplicemente meno assurdo, ed essiccare il grano ripaga finalmente anche sul peso.

### Compatibilità e ID

- Realizzata per Project Zomboid **Build 42**.
- Test in corso — maggiori dettagli in futuro.
- **Workshop ID:** [`3855975173`](https://steamcommunity.com/sharedfiles/filedetails/?id=3855975173)
- **Mod ID:** `LighterGrainsByLuxLiveGame`

### Supporto e Bug

Apri una segnalazione su GitHub: [https://github.com/GNU-LuxTech/Lighter-grains-By-LuxLiveGame/issues](https://github.com/GNU-LuxTech/Lighter-grains-By-LuxLiveGame/issues).
