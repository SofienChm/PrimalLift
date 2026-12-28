# Exercise structure: photos in the app, videos on R2

Where each exercise photo and video goes, and the full list of exercises with their file names.

## 1. The rule: one id, two files

Every exercise has an **id** (lowercase, words joined by dashes, e.g. `bench-press`). Both files use it as their name, exactly as written in the list below:

| | Photo | Video |
|---|---|---|
| Stored | **Inside the app** (this project) | **Cloudflare R2**, bucket `primallift-media` |
| Folder | `assets/exercises/images/<muscle>/` (e.g. `chest/`) | `exercises/videos/` |
| File name | `<id>.webp` | `<id>.mp4` |
| Example | `assets/exercises/images/chest/bench-press.webp` | `exercises/videos/bench-press.mp4` |
| Shows in the app | After the next app build/release | Right away, no app update needed |

The muscle subfolder is only for tidiness: the app finds the file by its name in any subfolder. Each id must exist only once. A **new** subfolder (e.g. `shoulders/`) must be added to `pubspec.yaml` once, for photos and videos.

If a name is wrong by one letter (`.jpg` instead of `.webp`, `Bench-Press` instead of `bench-press`), the app does not find the file and shows the muscle icon instead.

## 2. Photos (inside the app)

**Where:** `c:\laragon\www\PrimalLift\assets\exercises\images\<muscle>\`

**Specs.** Every photo makes the app bigger, so keep them small. 594 photos at 50 KB is about 30 MB.

| | |
|---|---|
| Format | WebP (`.webp`) |
| Size | Square, 400 × 400 px |
| Weight | 50 KB or less |
| Background | White (the app shows photos on a white tile) |
| Content | One clear position of the movement, equipment visible |
| Style | Same model, camera angle and light for every exercise |

**Steps**
1. Export the photo as `<id>.webp` (id from the list below).
2. Copy it into the muscle folder, e.g. `assets/exercises/images/chest/`.
3. Tick the Photo box in the list below.
4. The photo appears in the app at the next build. Nothing else to change: the app finds it by its name.

## 3. Videos (on R2)

> **For now (temporary):** videos are inside the app, in `assets/exercises/videos/<muscle>/<id>.mp4`. They make the app bigger (about 1.5 MB each). Moving one to R2 later is easy: upload it to `exercises/videos/<id>.mp4` on R2, then delete it from the project folder. The app switches to the R2 copy by itself, with no code change.

**Where:** bucket `primallift-media`, folder `exercises/videos/`

**Specs**

| | |
|---|---|
| Format | MP4, H.264, no sound |
| Size | Square, about 600 × 600 px |
| Length | 2 to 4 seconds, one full repetition that loops smoothly |
| Weight | 500 KB or less |
| Background | White |

**Steps**
1. Export the video as `<id>.mp4`.
2. Upload it to `primallift-media` in the folder `exercises/videos/` (Cloudflare dashboard, or `rclone copy`).
3. Check it plays: `https://pub-05e702187af740299c6a723f3d5e03f8.r2.dev/exercises/videos/<id>.mp4`
4. Tick the Video box in the list below.
5. Phones download it the next time someone opens that exercise. A replaced video updates on phones within a day.

## 4. Important: the exercise must be in the app

The app has **475** of the 594 exercises today (column **In app** ✓). A photo or video for any other exercise is kept, but shows nowhere until that exercise is added to the app.

**Do first:** the exercises marked **★ and ✓**. They are essential and already in the app, so their files show up straight away.

## 5. Full list (594 exercises)

★ = essential for beginners · ✓ = already in the app · ✅ = file added

| Muscle | Exercises | ★ | In app |
|---|---|---|---|
| [Chest](#chest) (Pectoraux) | 46 | 12 | 27 |
| [Back](#back) (Dos) | 64 | 14 | 51 |
| [Shoulders](#shoulders) (Épaules) | 52 | 8 | 38 |
| [Biceps](#biceps) (Biceps) | 52 | 8 | 45 |
| [Triceps](#triceps) (Triceps) | 52 | 10 | 49 |
| [Abs](#abs) (Abdominaux) | 76 | 12 | 68 |
| [Quadriceps](#quadriceps) (Quadriceps) | 66 | 12 | 58 |
| [Hamstrings](#hamstrings) (Ischio-jambiers) | 52 | 6 | 43 |
| [Glutes](#glutes) (Fessiers) | 38 | 8 | 27 |
| [Calves](#calves) (Mollets) | 12 | 5 | 3 |
| [Forearms](#forearms) (Avant-bras) | 27 | 3 | 23 |
| [Neck](#neck) (Cou) | 39 | 2 | 37 |
| [Cardio](#cardio) (Cardio) | 18 | 7 | 6 |

### Chest

Pectoraux · 46 exercises

| # | Photo | Video | id | English | French | Equipment | ★ | In app |
|---|---|---|---|---|---|---|---|---|
| 1 | ✅ | ✅ | `bench-press` | Barbell Bench Press | Développé couché barre | Barbell | ★ | ✓ |
| 2 | ✅ | ✅ | `incline-bench-press` | Incline Barbell Bench Press | Développé incliné barre | Barbell | ★ | ✓ |
| 3 | ☐ | ☐ | `decline-bench-press` | Decline Barbell Bench Press | Développé décliné barre | Barbell |  |  |
| 4 | ✅ | ✅ | `dumbbell-bench-press` | Dumbbell Bench Press | Développé couché haltères | Dumbbell | ★ | ✓ |
| 5 | ✅ | ✅ | `incline-dumbbell-press` | Incline Dumbbell Press | Développé incliné haltères | Dumbbell | ★ | ✓ |
| 6 | ✅ | ✅ | `decline-dumbbell-press` | Decline Dumbbell Press | Développé décliné haltères | Dumbbell |  | ✓ |
| 7 | ☐ | ☐ | `neutral-grip-dumbbell-press` | Neutral-Grip Dumbbell Press | Développé haltères prise neutre | Dumbbell |  |  |
| 8 | ☐ | ☐ | `single-arm-dumbbell-press` | Single-Arm Dumbbell Bench Press | Développé couché unilatéral haltère | Dumbbell |  |  |
| 9 | ✅ | ✅ | `dumbbell-squeeze-press` | Dumbbell Squeeze Press | Développé serré haltères (squeeze press) | Dumbbell |  | ✓ |
| 10 | ☐ | ☐ | `dumbbell-floor-press` | Dumbbell Floor Press | Développé au sol haltères | Dumbbell |  | ✓ |
| 11 | ☐ | ☐ | `barbell-floor-press` | Barbell Floor Press | Développé au sol barre | Barbell |  |  |
| 12 | ☐ | ☐ | `reverse-grip-bench-press` | Reverse-Grip Bench Press | Développé couché prise inversée | Barbell |  |  |
| 13 | ✅ | ✅ | `dumbbell-fly` | Dumbbell Fly | Écarté couché haltères | Dumbbell | ★ | ✓ |
| 14 | ✅ | ✅ | `incline-dumbbell-fly` | Incline Dumbbell Fly | Écarté incliné haltères | Dumbbell |  | ✓ |
| 15 | ☐ | ☐ | `decline-dumbbell-fly` | Decline Dumbbell Fly | Écarté décliné haltères | Dumbbell |  |  |
| 16 | ✅ | ✅ | `machine-fly` | Machine Fly (Pec Deck) | Écarté à la machine (pec deck) | Machine | ★ | ✓ |
| 17 | ✅ | ✅ | `machine-chest-press` | Machine Chest Press | Développé pectoraux à la machine | Machine | ★ | ✓ |
| 18 | ✅ | ✅ | `incline-machine-press` | Incline Machine Press | Développé incliné à la machine | Machine |  | ✓ |
| 19 | ✅ | ✅ | `smith-bench-press` | Smith Machine Bench Press | Développé couché à la Smith | Smith machine |  | ✓ |
| 20 | ☐ | ☐ | `smith-incline-press` | Smith Machine Incline Press | Développé incliné à la Smith | Smith machine |  |  |
| 21 | ✅ | ✅ | `cable-crossover` | Cable Crossover | Écarté à la poulie vis-à-vis | Cable | ★ | ✓ |
| 22 | ✅ | ✅ | `low-cable-fly` | Low-to-High Cable Fly | Écarté poulie basse vers le haut | Cable |  | ✓ |
| 23 | ☐ | ☐ | `high-cable-fly` | High-to-Low Cable Fly | Écarté poulie haute vers le bas | Cable |  |  |
| 24 | ☐ | ☐ | `incline-cable-fly` | Incline Bench Cable Fly | Écarté poulie sur banc incliné | Cable |  |  |
| 25 | ☐ | ☐ | `standing-cable-chest-press` | Standing Cable Chest Press | Développé pectoraux debout à la poulie | Cable |  |  |
| 26 | ☐ | ☐ | `single-arm-cable-press` | Single-Arm Cable Chest Press | Développé unilatéral à la poulie | Cable |  |  |
| 27 | ☐ | ☐ | `push-up` | Push-up | Pompes | Bodyweight | ★ | ✓ |
| 28 | ☐ | ☐ | `knee-push-up` | Knee Push-up | Pompes sur les genoux | Bodyweight | ★ | ✓ |
| 29 | ☐ | ☐ | `incline-push-up` | Incline Push-up (hands elevated) | Pompes inclinées (mains surélevées) | Bodyweight | ★ | ✓ |
| 30 | ☐ | ☐ | `decline-push-up` | Decline Push-up (feet elevated) | Pompes déclinées (pieds surélevés) | Bodyweight |  |  |
| 31 | ☐ | ☐ | `wide-push-up` | Wide Push-up | Pompes mains larges | Bodyweight |  |  |
| 32 | ☐ | ☐ | `archer-push-up` | Archer Push-up | Pompes archer | Bodyweight |  |  |
| 33 | ☐ | ☐ | `chest-dip` | Chest Dip | Dips pectoraux | Bodyweight | ★ |  |
| 34 | ✅ | ✅ | `assisted-dip` | Assisted Dip Machine | Dips assistés à la machine | Machine |  | ✓ |
| 35 | ✅ | ✅ | `dumbbell-pullover` | Dumbbell Pullover | Pull-over haltère | Dumbbell |  | ✓ |
| 36 | ✅ | ✅ | `svend-press` | Svend Press | Svend press (disque) | Plate |  | ✓ |
| 37 | ☐ | ☐ | `landmine-chest-press` | Landmine Chest Press | Développé pectoraux landmine | Barbell |  |  |
| 38 | ☐ | ☐ | `kettlebell-floor-press` | Kettlebell Floor Press | Développé au sol kettlebell | Kettlebell |  |  |
| 39 | ☐ | ☐ | `band-chest-press` | Band Chest Press | Développé pectoraux avec élastique | Band |  |  |
| 40 | ☐ | ☐ | `band-chest-fly` | Band Chest Fly | Écarté avec élastique | Band |  |  |
| 41 | ✅ | ✅ | `cable-middle-fly` | Standing Cable Fly | Écarté poulie debout | Gym |  | ✓ |
| 42 | ✅ | ✅ | `seated-cable-chest-press` | Seated Cable Chest Press | Développé pectoraux assis à la poulie | Gym |  | ✓ |
| 43 | ✅ | ✅ | `reverse-grip-dumbbell-press` | Reverse-Grip Dumbbell Press | Développé haltères prise inversée | Dumbbell + Bench |  | ✓ |
| 44 | ✅ | ✅ | `plate-loaded-chest-press` | Plate-Loaded Chest Press | Développé pectoraux machine à disques | Gym |  | ✓ |
| 45 | ✅ | ✅ | `decline-machine-press` | Decline Machine Press | Développé décliné à la machine | Gym |  | ✓ |
| 46 | ✅ | ✅ | `pec-deck-fly` | Pec Deck Fly | Pec deck | Gym |  | ✓ |

### Back

Dos · 64 exercises

| # | Photo | Video | id | English | French | Equipment | ★ | In app |
|---|---|---|---|---|---|---|---|---|
| 1 | ✅ | ✅ | `pull-up` | Pull-up | Tractions | Bodyweight | ★ | ✓ |
| 2 | ✅ | ✅ | `chin-up` | Chin-up | Tractions supination | Bodyweight | ★ | ✓ |
| 3 | ✅ | ✅ | `assisted-pull-up` | Assisted Pull-up Machine | Tractions assistées à la machine | Machine | ★ | ✓ |
| 4 | ☐ | ☐ | `neutral-grip-pull-up` | Neutral-Grip Pull-up | Tractions prise neutre | Bodyweight |  |  |
| 5 | ✅ | ✅ | `lat-pulldown` | Lat Pulldown | Tirage vertical | Cable | ★ | ✓ |
| 6 | ✅ | ✅ | `close-grip-lat-pulldown` | Close-Grip Lat Pulldown | Tirage vertical prise serrée | Cable |  | ✓ |
| 7 | ☐ | ☐ | `reverse-grip-lat-pulldown` | Reverse-Grip Lat Pulldown | Tirage vertical prise inversée | Cable |  |  |
| 8 | ✅ | ✅ | `single-arm-lat-pulldown` | Single-Arm Lat Pulldown | Tirage vertical unilatéral | Cable |  | ✓ |
| 9 | ✅ | ✅ | `machine-lat-pulldown` | Machine Lat Pulldown | Tirage vertical à la machine guidée | Machine |  | ✓ |
| 10 | ✅ | ✅ | `straight-arm-pulldown` | Straight-Arm Pulldown | Pull-over à la poulie bras tendus | Cable | ★ | ✓ |
| 11 | ✅ | ✅ | `seated-cable-row` | Seated Cable Row | Tirage horizontal assis | Cable | ★ | ✓ |
| 12 | ✅ | ✅ | `wide-grip-cable-row` | Wide-Grip Cable Row | Tirage horizontal prise large | Cable |  | ✓ |
| 13 | ✅ | ✅ | `single-arm-cable-row` | Single-Arm Cable Row | Tirage horizontal unilatéral à la poulie | Cable |  | ✓ |
| 14 | ✅ | ✅ | `barbell-row` | Barbell Bent-Over Row | Rowing barre buste penché | Barbell | ★ | ✓ |
| 15 | ✅ | ✅ | `underhand-barbell-row` | Reverse-Grip Barbell Row | Rowing barre supination | Barbell |  | ✓ |
| 16 | ☐ | ☐ | `pendlay-row` | Pendlay Row | Rowing Pendlay | Barbell |  |  |
| 17 | ☐ | ☐ | `smith-row` | Smith Machine Row | Rowing à la Smith | Smith machine |  |  |
| 18 | ✅ | ✅ | `dumbbell-row` | One-Arm Dumbbell Row | Rowing haltère unilatéral | Dumbbell | ★ | ✓ |
| 19 | ✅ | ✅ | `chest-supported-dumbbell-row` | Chest-Supported Dumbbell Row | Rowing haltères sur banc incliné | Dumbbell |  | ✓ |
| 20 | ☐ | ☐ | `renegade-row` | Renegade Row | Rowing renegade | Dumbbell |  |  |
| 21 | ✅ | ✅ | `t-bar-row` | T-Bar Row | Rowing T-bar | Barbell |  | ✓ |
| 22 | ☐ | ☐ | `meadows-row` | Meadows Row | Rowing Meadows | Barbell |  |  |
| 23 | ☐ | ☐ | `seal-row` | Seal Row | Seal row (allongé sur banc) | Barbell |  |  |
| 24 | ✅ | ✅ | `machine-row` | Seated Machine Row | Rowing à la machine | Machine | ★ | ✓ |
| 25 | ✅ | ✅ | `machine-high-row` | Machine High Row | Tirage haut à la machine | Machine |  | ✓ |
| 26 | ☐ | ☐ | `inverted-row` | Inverted Row | Rowing inversé (australian pull-up) | Bodyweight | ★ |  |
| 27 | ✅ | ✅ | `deadlift` | Conventional Deadlift | Soulevé de terre | Barbell | ★ | ✓ |
| 28 | ✅ | ✅ | `trap-bar-deadlift` | Trap Bar Deadlift | Soulevé de terre trap bar | Trap bar |  | ✓ |
| 29 | ✅ | ✅ | `rack-pull` | Rack Pull | Rack pull (soulevé partiel) | Barbell |  | ✓ |
| 30 | ✅ | ✅ | `back-extension` | Back Extension (45°) | Extension lombaire (banc 45°) | Bench | ★ | ✓ |
| 31 | ✅ | ✅ | `superman` | Superman | Superman | Bodyweight | ★ | ✓ |
| 32 | ☐ | ☐ | `bird-dog` | Bird Dog | Bird dog | Bodyweight |  |  |
| 33 | ✅ | ✅ | `barbell-shrug` | Barbell Shrug | Haussements d’épaules barre | Barbell |  | ✓ |
| 34 | ✅ | ✅ | `dumbbell-shrug` | Dumbbell Shrug | Haussements d’épaules haltères | Dumbbell | ★ | ✓ |
| 35 | ☐ | ☐ | `cable-shrug` | Cable Shrug | Haussements d’épaules à la poulie | Cable |  |  |
| 36 | ☐ | ☐ | `band-row` | Band Row | Tirage élastique | Band |  | ✓ |
| 37 | ✅ | ✅ | `band-kneeling-pulldown` | Kneeling One-Arm Band Pulldown | Tirage unilatéral à genoux à l’élastique | Band |  | ✓ |
| 38 | ✅ | ✅ | `v-bar-lat-pulldown` | V-Bar Lat Pulldown | Tirage vertical poignée en V | Gym |  | ✓ |
| 39 | ✅ | ✅ | `low-seated-cable-row` | Low Seated Cable Row | Tirage horizontal assis bas | Gym |  | ✓ |
| 40 | ✅ | ✅ | `pro-lat-bar-pulldown` | Lat Pulldown (Pro Lat Bar) | Tirage vertical (barre pro lat) | Gym |  | ✓ |
| 41 | ✅ | ✅ | `cable-pulldown` | Cable Pulldown (Wide Bar) | Tirage vertical barre large | Gym |  | ✓ |
| 42 | ✅ | ✅ | `reverse-grip-high-cable-row` | Reverse-Grip High Cable Row | Tirage haut assis prise inversée | Gym |  | ✓ |
| 43 | ✅ | ✅ | `v-bar-cable-row` | Seated Cable Row (V-Bar) | Tirage horizontal assis poignée en V | Gym |  | ✓ |
| 44 | ✅ | ✅ | `standing-rope-lat-pushdown` | Standing Rope Lat Pushdown | Pull-over debout à la corde | Gym |  | ✓ |
| 45 | ✅ | ✅ | `rope-straight-arm-pulldown` | Rope Straight-Arm Pulldown | Pull-over bras tendus à la corde | Gym |  | ✓ |
| 46 | ✅ | ✅ | `straight-back-cable-row` | Straight-Back Seated Cable Row | Tirage horizontal assis dos droit | Gym |  | ✓ |
| 47 | ✅ | ✅ | `wide-grip-lat-pulldown` | Wide-Grip Lat Pulldown | Tirage vertical prise large | Gym |  | ✓ |
| 48 | ✅ | ✅ | `dumbbell-bent-over-row` | Bent-Over Dumbbell Row | Rowing haltères buste penché | Dumbbell |  | ✓ |
| 49 | ✅ | ✅ | `supported-dumbbell-row` | One-Arm Dumbbell Row (Supported) | Rowing haltère unilatéral en appui | Dumbbell |  | ✓ |
| 50 | ✅ | ✅ | `hyperextension` | Hyperextension (Hands Behind Head) | Extension lombaire (mains derrière la tête) | Gym |  | ✓ |
| 51 | ✅ | ✅ | `single-arm-machine-row` | Single-Arm Machine Row | Rowing unilatéral à la machine | Gym |  | ✓ |
| 52 | ✅ | ✅ | `machine-back-extension` | Machine Back Extension | Extension lombaire à la machine | Gym |  | ✓ |
| 53 | ✅ | ✅ | `plate-loaded-lat-pulldown` | Plate-Loaded Lat Pulldown | Tirage vertical machine à disques | Gym |  | ✓ |
| 54 | ✅ | ✅ | `machine-low-row` | Machine Low Row | Tirage bas à la machine | Gym |  | ✓ |
| 55 | ✅ | ✅ | `chest-supported-t-bar-row` | Chest-Supported T-Bar Row | Rowing T-bar avec appui pectoral | Gym |  | ✓ |
| 56 | ✅ | ✅ | `neutral-grip-machine-row` | Neutral-Grip Machine Row | Rowing machine prise neutre | Gym |  | ✓ |
| 57 | ✅ | ✅ | `reverse-grip-machine-pulldown` | Reverse-Grip Machine Pulldown | Tirage vertical machine prise inversée | Gym |  | ✓ |
| 58 | ✅ | ✅ | `cable-machine-row` | Seated Cable Machine Row | Rowing assis à la machine à poulie | Gym |  | ✓ |
| 59 | ✅ | ✅ | `machine-t-bar-row` | Machine T-Bar Row | Rowing T-bar à la machine | Gym |  | ✓ |
| 60 | ✅ | ✅ | `smith-shrug` | Smith Machine Shrug | Haussements d’épaules à la Smith | Gym |  | ✓ |
| 61 | ✅ | ✅ | `weighted-pull-up` | Weighted Pull-up | Tractions lestées | Gym |  | ✓ |
| 62 | ✅ | ✅ | `horizontal-back-extension` | Horizontal Back Extension | Extension lombaire horizontale | Gym |  | ✓ |
| 63 | ✅ | ✅ | `superman-towel-row` | Superman Row (Towel) | Rowing superman (serviette) | Bodyweight |  | ✓ |
| 64 | ✅ | ✅ | `seated-back-extension-machine` | Seated Back Extension Machine | Extension lombaire assise à la machine | Gym |  | ✓ |

### Shoulders

Épaules · 52 exercises

| # | Photo | Video | id | English | French | Equipment | ★ | In app |
|---|---|---|---|---|---|---|---|---|
| 1 | ☐ | ☐ | `overhead-press` | Barbell Overhead Press | Développé militaire barre | Barbell | ★ |  |
| 2 | ☐ | ☐ | `dumbbell-shoulder-press` | Seated Dumbbell Shoulder Press | Développé épaules haltères assis | Dumbbell | ★ | ✓ |
| 3 | ✅ | ✅ | `standing-dumbbell-press` | Standing Dumbbell Shoulder Press | Développé épaules haltères debout | Dumbbell |  | ✓ |
| 4 | ✅ | ✅ | `arnold-press` | Arnold Press | Développé Arnold | Dumbbell |  | ✓ |
| 5 | ✅ | ✅ | `machine-shoulder-press` | Machine Shoulder Press | Développé épaules à la machine | Machine | ★ | ✓ |
| 6 | ☐ | ☐ | `smith-shoulder-press` | Smith Machine Shoulder Press | Développé épaules à la Smith | Smith machine |  |  |
| 7 | ☐ | ☐ | `push-press` | Push Press | Push press | Barbell |  |  |
| 8 | ☐ | ☐ | `landmine-press` | Landmine Shoulder Press | Développé épaule landmine | Barbell |  |  |
| 9 | ☐ | ☐ | `kettlebell-press` | Kettlebell Overhead Press | Développé kettlebell | Kettlebell |  |  |
| 10 | ☐ | ☐ | `half-kneeling-press` | Half-Kneeling Single-Arm Press | Développé unilatéral à genou | Dumbbell |  |  |
| 11 | ☐ | ☐ | `band-shoulder-press` | Band Shoulder Press | Développé épaules avec élastique | Band |  |  |
| 12 | ☐ | ☐ | `lateral-raise` | Dumbbell Lateral Raise | Élévations latérales haltères | Dumbbell | ★ | ✓ |
| 13 | ✅ | ✅ | `cable-lateral-raise` | Cable Lateral Raise | Élévations latérales à la poulie | Cable |  | ✓ |
| 14 | ✅ | ✅ | `machine-lateral-raise` | Machine Lateral Raise | Élévations latérales à la machine | Machine |  | ✓ |
| 15 | ✅ | ✅ | `front-raise` | Dumbbell Front Raise | Élévations frontales haltères | Dumbbell | ★ | ✓ |
| 16 | ✅ | ✅ | `plate-front-raise` | Plate Front Raise | Élévations frontales avec disque | Plate |  | ✓ |
| 17 | ✅ | ✅ | `cable-front-raise` | Cable Front Raise | Élévations frontales à la poulie | Cable |  | ✓ |
| 18 | ☐ | ☐ | `incline-y-raise` | Incline Y-Raise | Y-raise sur banc incliné | Dumbbell |  |  |
| 19 | ✅ | ✅ | `rear-delt-fly` | Bent-Over Rear Delt Fly | Oiseau haltères buste penché | Dumbbell | ★ | ✓ |
| 20 | ☐ | ☐ | `reverse-pec-deck` | Reverse Machine Fly | Oiseau à la machine (pec deck inversé) | Machine | ★ |  |
| 21 | ✅ | ✅ | `cable-rear-delt-fly` | Cable Rear Delt Fly | Oiseau à la poulie vis-à-vis | Cable |  | ✓ |
| 22 | ✅ | ✅ | `face-pull` | Face Pull | Face pull | Cable | ★ | ✓ |
| 23 | ☐ | ☐ | `band-pull-apart` | Band Pull-Apart | Écartés avec élastique | Band |  | ✓ |
| 24 | ☐ | ☐ | `upright-row` | Barbell Upright Row | Tirage menton barre | Barbell |  |  |
| 25 | ✅ | ✅ | `cable-upright-row` | Cable Upright Row | Tirage menton à la poulie | Cable |  | ✓ |
| 26 | ☐ | ☐ | `cable-external-rotation` | Cable External Rotation | Rotation externe à la poulie | Cable |  |  |
| 27 | ☐ | ☐ | `cable-internal-rotation` | Cable Internal Rotation | Rotation interne à la poulie | Cable |  |  |
| 28 | ✅ | ✅ | `pike-push-up` | Pike Push-up | Pompes piquées (pike) | Bodyweight |  | ✓ |
| 29 | ☐ | ☐ | `handstand-push-up` | Handstand Push-up | Pompes en équilibre | Bodyweight |  |  |
| 30 | ☐ | ☐ | `z-press` | Z Press | Z press (assis au sol) | Barbell |  |  |
| 31 | ✅ | ✅ | `band-face-pull` | Band Face Pull | Face pull avec élastique | Band |  | ✓ |
| 32 | ✅ | ✅ | `barbell-front-raise` | Barbell Front Raise | Élévations frontales barre | Gym |  | ✓ |
| 33 | ✅ | ✅ | `seated-military-press` | Seated Military Press (Rack) | Développé militaire assis (en cage) | Gym |  | ✓ |
| 34 | ✅ | ✅ | `seated-barbell-overhead-press` | Seated Barbell Overhead Press | Développé épaules barre assis | Gym |  | ✓ |
| 35 | ✅ | ✅ | `single-arm-cable-front-raise` | One-Arm Cable Front Raise | Élévation frontale unilatérale à la poulie | Gym |  | ✓ |
| 36 | ✅ | ✅ | `seated-cable-rear-delt-fly` | Seated Cable Rear Delt Fly | Oiseau à la poulie assis | Gym |  | ✓ |
| 37 | ✅ | ✅ | `underhand-face-pull` | Underhand Face Pull | Face pull prise supination | Gym |  | ✓ |
| 38 | ✅ | ✅ | `arnold-press-flat-bench` | Arnold Press (No Back Support) | Développé Arnold (sans dossier) | Dumbbell + Bench |  | ✓ |
| 39 | ✅ | ✅ | `chest-supported-lateral-raise` | Chest-Supported Lateral Raise | Élévations latérales buste en appui | Dumbbell + Bench |  | ✓ |
| 40 | ✅ | ✅ | `incline-single-arm-lateral-raise` | Incline One-Arm Lateral Raise | Élévation latérale unilatérale sur banc incliné | Dumbbell + Bench |  | ✓ |
| 41 | ✅ | ✅ | `incline-rear-delt-raise` | Incline Rear Delt Raise | Oiseau sur banc incliné | Dumbbell + Bench |  | ✓ |
| 42 | ✅ | ✅ | `seated-rear-delt-fly` | Seated Bent-Over Rear Delt Fly | Oiseau haltères assis buste penché | Dumbbell + Bench |  | ✓ |
| 43 | ✅ | ✅ | `chest-supported-reverse-fly` | Chest-Supported Reverse Fly | Oiseau buste en appui | Dumbbell + Bench |  | ✓ |
| 44 | ✅ | ✅ | `seated-bent-arm-lateral-raise` | Seated Bent-Arm Lateral Raise | Élévations latérales bras fléchis assis | Dumbbell + Bench |  | ✓ |
| 45 | ✅ | ✅ | `seated-rear-delt-row` | Seated Bent-Over Rear Delt Row | Rowing deltoïdes postérieurs assis buste penché | Dumbbell + Bench |  | ✓ |
| 46 | ✅ | ✅ | `neutral-grip-shoulder-press` | Neutral-Grip Dumbbell Shoulder Press | Développé épaules haltères prise neutre | Dumbbell + Bench |  | ✓ |
| 47 | ✅ | ✅ | `alternating-front-raise` | Alternating Front Raise | Élévations frontales alternées | Dumbbell |  | ✓ |
| 48 | ✅ | ✅ | `dumbbell-upright-row` | Dumbbell Upright Row | Tirage menton haltères | Dumbbell |  | ✓ |
| 49 | ✅ | ✅ | `plate-loaded-military-press` | Plate-Loaded Military Press | Développé militaire machine à disques | Gym |  | ✓ |
| 50 | ✅ | ✅ | `machine-neutral-grip-shoulder-press` | Machine Shoulder Press (Neutral Grip) | Développé épaules à la machine (prise neutre) | Gym |  | ✓ |
| 51 | ✅ | ✅ | `plate-loaded-shoulder-press` | Plate-Loaded Shoulder Press | Développé épaules machine à disques | Gym |  | ✓ |
| 52 | ✅ | ✅ | `plate-loaded-shoulder-press-2` | Plate-Loaded Shoulder Press (Variation 2) | Développé épaules machine à disques (variante 2) | Gym |  | ✓ |

### Biceps

Biceps · 52 exercises

| # | Photo | Video | id | English | French | Equipment | ★ | In app |
|---|---|---|---|---|---|---|---|---|
| 1 | ✅ | ✅ | `barbell-curl` | Barbell Curl | Curl barre | Barbell | ★ | ✓ |
| 2 | ✅ | ✅ | `ez-bar-curl` | EZ-Bar Curl | Curl barre EZ | EZ bar | ★ | ✓ |
| 3 | ☐ | ☐ | `wide-grip-barbell-curl` | Wide-Grip Barbell Curl | Curl barre prise large | Barbell |  |  |
| 4 | ☐ | ☐ | `barbell-21s` | Barbell 21s | Curl 21 | Barbell |  |  |
| 5 | ✅ | ✅ | `dumbbell-curl` | Alternating Dumbbell Curl | Curl haltères alterné | Dumbbell | ★ | ✓ |
| 6 | ✅ | ✅ | `seated-dumbbell-curl` | Seated Dumbbell Curl | Curl haltères assis | Dumbbell |  | ✓ |
| 7 | ✅ | ✅ | `hammer-curl` | Hammer Curl | Curl marteau | Dumbbell | ★ | ✓ |
| 8 | ✅ | ✅ | `cross-body-hammer-curl` | Cross-Body Hammer Curl | Curl marteau croisé | Dumbbell |  | ✓ |
| 9 | ✅ | ✅ | `incline-dumbbell-curl` | Incline Dumbbell Curl | Curl incliné haltères | Dumbbell |  | ✓ |
| 10 | ✅ | ✅ | `incline-hammer-curl` | Incline Hammer Curl | Curl marteau incliné | Dumbbell |  | ✓ |
| 11 | ✅ | ✅ | `concentration-curl` | Concentration Curl | Curl concentré | Dumbbell | ★ | ✓ |
| 12 | ☐ | ☐ | `spider-curl` | Spider Curl | Spider curl | Dumbbell |  |  |
| 13 | ✅ | ✅ | `zottman-curl` | Zottman Curl | Curl Zottman | Dumbbell |  | ✓ |
| 14 | ☐ | ☐ | `waiter-curl` | Waiter Curl | Curl serveur | Dumbbell |  |  |
| 15 | ☐ | ☐ | `drag-curl` | Drag Curl | Drag curl | Barbell |  |  |
| 16 | ✅ | ✅ | `preacher-curl` | EZ-Bar Preacher Curl | Curl pupitre barre EZ | EZ bar | ★ | ✓ |
| 17 | ✅ | ✅ | `dumbbell-preacher-curl` | Dumbbell Preacher Curl | Curl pupitre haltère | Dumbbell |  | ✓ |
| 18 | ✅ | ✅ | `machine-preacher-curl` | Machine Preacher Curl | Curl pupitre à la machine | Machine | ★ | ✓ |
| 19 | ✅ | ✅ | `machine-biceps-curl` | Seated Machine Curl | Curl biceps à la machine | Machine |  | ✓ |
| 20 | ✅ | ✅ | `cable-curl` | Cable Curl | Curl à la poulie basse | Cable | ★ | ✓ |
| 21 | ✅ | ✅ | `single-arm-cable-curl` | Single-Arm Cable Curl | Curl unilatéral à la poulie | Cable |  | ✓ |
| 22 | ✅ | ✅ | `rope-hammer-curl` | Rope Hammer Curl | Curl marteau à la corde | Cable |  | ✓ |
| 23 | ✅ | ✅ | `bayesian-curl` | Behind-the-Body Cable Curl (Bayesian) | Curl poulie derrière le corps (Bayesian) | Cable |  | ✓ |
| 24 | ☐ | ☐ | `overhead-cable-curl` | Overhead Cable Curl | Curl biceps poulie haute | Cable |  |  |
| 25 | ☐ | ☐ | `band-curl` | Band Curl | Curl avec élastique | Band |  | ✓ |
| 26 | ✅ | ✅ | `chin-up` | Chin-Up | Traction supination | Pull-up bar |  | ✓ |
| 27 | ✅ | ✅ | `barbell-preacher-curl` | Barbell Preacher Curl | Curl pupitre barre | Gym |  | ✓ |
| 28 | ✅ | ✅ | `cable-ez-bar-curl` | Cable Curl (EZ Bar) | Curl à la poulie (barre EZ) | Gym |  | ✓ |
| 29 | ✅ | ✅ | `cable-close-grip-curl` | Close-Grip Cable Curl | Curl poulie prise serrée | Gym |  | ✓ |
| 30 | ✅ | ✅ | `cable-straight-bar-curl` | Cable Curl (Straight Bar) | Curl poulie barre droite | Gym |  | ✓ |
| 31 | ✅ | ✅ | `cable-reverse-curl` | Cable Reverse Curl | Curl inversé à la poulie | Gym |  | ✓ |
| 32 | ✅ | ✅ | `rope-hammer-preacher-curl` | Rope Hammer Preacher Curl | Curl marteau pupitre à la corde | Gym |  | ✓ |
| 33 | ✅ | ✅ | `high-cable-curl` | Single-Arm High Cable Curl | Curl unilatéral poulie haute | Gym |  | ✓ |
| 34 | ✅ | ✅ | `seated-alternate-hammer-curl` | Seated Alternating Hammer Curl | Curl marteau alterné assis | Dumbbell + Bench |  | ✓ |
| 35 | ✅ | ✅ | `dumbbell-reverse-curl` | Dumbbell Reverse Curl | Curl inversé haltères | Dumbbell |  | ✓ |
| 36 | ✅ | ✅ | `dumbbell-biceps-curl` | Dumbbell Biceps Curl | Curl biceps haltères | Dumbbell |  | ✓ |
| 37 | ✅ | ✅ | `alternate-hammer-curl` | Alternating Hammer Curl | Curl marteau alterné | Dumbbell |  | ✓ |
| 38 | ✅ | ✅ | `incline-biceps-curl` | Incline Biceps Curl (Both Arms) | Curl incliné haltères (deux bras) | Dumbbell + Bench |  | ✓ |
| 39 | ✅ | ✅ | `alternate-incline-curl` | Alternating Incline Dumbbell Curl | Curl incliné haltères alterné | Dumbbell + Bench |  | ✓ |
| 40 | ✅ | ✅ | `hammer-preacher-curl` | One-Arm Hammer Preacher Curl | Curl marteau pupitre unilatéral | Gym |  | ✓ |
| 41 | ✅ | ✅ | `zottman-preacher-curl` | One-Arm Zottman Preacher Curl | Curl Zottman pupitre unilatéral | Gym |  | ✓ |
| 42 | ✅ | ✅ | `reverse-spider-curl` | Dumbbell Reverse Spider Curl | Spider curl inversé haltères | Dumbbell + Bench |  | ✓ |
| 43 | ✅ | ✅ | `seated-hammer-curl` | Seated Hammer Curl | Curl marteau assis | Dumbbell + Bench |  | ✓ |
| 44 | ✅ | ✅ | `two-arm-dumbbell-preacher-curl` | Two-Arm Dumbbell Preacher Curl | Curl pupitre haltères deux bras | Gym |  | ✓ |
| 45 | ✅ | ✅ | `single-arm-dumbbell-preacher-curl` | Single-Arm Dumbbell Preacher Curl | Curl pupitre haltère unilatéral | Gym |  | ✓ |
| 46 | ✅ | ✅ | `incline-bench-support-curl` | One-Arm Curl Over Incline Bench | Curl unilatéral appuyé sur banc incliné | Dumbbell + Bench |  | ✓ |
| 47 | ✅ | ✅ | `close-grip-ez-bar-curl` | Close-Grip EZ-Bar Curl | Curl barre EZ prise serrée | Gym |  | ✓ |
| 48 | ✅ | ✅ | `close-grip-preacher-curl` | Close-Grip EZ-Bar Preacher Curl | Curl pupitre barre EZ prise serrée | Gym |  | ✓ |
| 49 | ✅ | ✅ | `ez-bar-reverse-curl` | EZ-Bar Reverse Curl | Curl inversé barre EZ | Gym |  | ✓ |
| 50 | ✅ | ✅ | `ez-bar-spider-curl` | EZ-Bar Spider Curl | Spider curl barre EZ | Gym |  | ✓ |
| 51 | ✅ | ✅ | `plate-loaded-preacher-curl` | Plate-Loaded Preacher Curl | Curl pupitre machine à disques | Gym |  | ✓ |
| 52 | ✅ | ✅ | `machine-bar-preacher-curl` | Machine Preacher Curl (Bar) | Curl pupitre à la machine (barre) | Gym |  | ✓ |

### Triceps

Triceps · 52 exercises

| # | Photo | Video | id | English | French | Equipment | ★ | In app |
|---|---|---|---|---|---|---|---|---|
| 1 | ✅ | ✅ | `triceps-pushdown` | Triceps Pushdown (bar) | Extension triceps à la poulie (barre) | Cable | ★ | ✓ |
| 2 | ✅ | ✅ | `rope-pushdown` | Rope Pushdown | Extension triceps à la corde | Cable | ★ | ✓ |
| 3 | ✅ | ✅ | `reverse-grip-pushdown` | Reverse-Grip Pushdown | Extension triceps prise inversée | Cable |  | ✓ |
| 4 | ✅ | ✅ | `single-arm-pushdown` | Single-Arm Pushdown | Extension triceps unilatérale à la poulie | Cable |  | ✓ |
| 5 | ✅ | ✅ | `overhead-cable-extension` | Overhead Cable Extension | Extension triceps au-dessus de la tête à la poulie | Cable | ★ | ✓ |
| 6 | ✅ | ✅ | `cross-body-cable-extension` | Cross-Body Cable Extension | Extension triceps croisée à la poulie | Cable |  | ✓ |
| 7 | ✅ | ✅ | `cable-triceps-kickback` | Cable Triceps Kickback | Kickback triceps à la poulie | Cable |  | ✓ |
| 8 | ✅ | ✅ | `overhead-dumbbell-extension` | Overhead Dumbbell Extension (two hands) | Extension triceps haltère au-dessus de la tête | Dumbbell | ★ | ✓ |
| 9 | ✅ | ✅ | `single-arm-overhead-extension` | Single-Arm Overhead Dumbbell Extension | Extension triceps unilatérale haltère | Dumbbell |  | ✓ |
| 10 | ✅ | ✅ | `dumbbell-kickback` | Dumbbell Kickback | Kickback triceps haltère | Dumbbell | ★ | ✓ |
| 11 | ✅ | ✅ | `dumbbell-skull-crusher` | Dumbbell Skull Crusher | Extension triceps couché haltères | Dumbbell |  | ✓ |
| 12 | ☐ | ☐ | `tate-press` | Tate Press | Tate press | Dumbbell |  |  |
| 13 | ✅ | ✅ | `skull-crusher` | EZ-Bar Skull Crusher | Barre au front (EZ) | EZ bar | ★ | ✓ |
| 14 | ✅ | ✅ | `incline-skull-crusher` | Incline Skull Crusher | Barre au front inclinée | EZ bar |  | ✓ |
| 15 | ☐ | ☐ | `seated-ez-overhead-extension` | Seated EZ-Bar Overhead Extension | Extension triceps barre EZ assis | EZ bar |  |  |
| 16 | ✅ | ✅ | `close-grip-bench-press` | Close-Grip Bench Press | Développé couché prise serrée | Barbell | ★ | ✓ |
| 17 | ✅ | ✅ | `smith-close-grip-press` | Smith Machine Close-Grip Press | Développé prise serrée à la Smith | Smith machine |  | ✓ |
| 18 | ✅ | ✅ | `jm-press` | JM Press | JM press | Barbell |  | ✓ |
| 19 | ✅ | ✅ | `bench-dip` | Bench Dip | Dips sur banc | Bodyweight | ★ | ✓ |
| 20 | ✅ | ✅ | `triceps-dip` | Parallel Bar Dip (triceps) | Dips barres parallèles (triceps) | Bodyweight |  | ✓ |
| 21 | ✅ | ✅ | `machine-dip` | Seated Dip Machine | Dips à la machine | Machine |  | ✓ |
| 22 | ✅ | ✅ | `machine-triceps-extension` | Machine Triceps Extension | Extension triceps à la machine | Machine | ★ | ✓ |
| 23 | ✅ | ✅ | `diamond-push-up` | Diamond Push-up | Pompes diamant | Bodyweight | ★ | ✓ |
| 24 | ☐ | ☐ | `bodyweight-triceps-extension` | Bodyweight Triceps Extension | Extension triceps au poids du corps | Bodyweight |  |  |
| 25 | ☐ | ☐ | `band-pushdown` | Band Pushdown | Extension triceps avec élastique | Band |  | ✓ |
| 26 | ✅ | ✅ | `assisted-triceps-dip` | Assisted Triceps Dip (Machine) | Dips triceps assistés à la machine | Gym |  | ✓ |
| 27 | ✅ | ✅ | `bench-dip-straight-legs` | Bench Dip (Legs Straight) | Dips sur banc (jambes tendues) | Bench |  | ✓ |
| 28 | ✅ | ✅ | `alternate-overhead-cable-extension` | Alternating Overhead Cable Extension | Extension triceps alternée à la poulie | Gym |  | ✓ |
| 29 | ✅ | ✅ | `single-arm-side-pushdown` | One-Arm Side Pushdown | Extension triceps unilatérale de côté | Gym |  | ✓ |
| 30 | ✅ | ✅ | `bar-overhead-cable-extension` | Overhead Cable Extension (Bar) | Extension triceps poulie au-dessus de la tête (barre) | Gym |  | ✓ |
| 31 | ✅ | ✅ | `rope-overhead-extension-low-pulley` | Overhead Rope Extension (Low Pulley) | Extension triceps à la corde (poulie basse) | Gym |  | ✓ |
| 32 | ✅ | ✅ | `cable-rear-drive` | Cable Rear Drive | Rear drive à la poulie | Gym |  | ✓ |
| 33 | ✅ | ✅ | `rope-overhead-cable-extension` | Rope Overhead Cable Extension | Extension triceps à la corde au-dessus de la tête | Gym |  | ✓ |
| 34 | ✅ | ✅ | `single-arm-rope-pushdown` | One-Arm Rope Pushdown | Extension triceps unilatérale à la corde | Gym |  | ✓ |
| 35 | ✅ | ✅ | `single-arm-overhand-pushdown` | One-Arm Overhand Pushdown | Extension triceps unilatérale prise pronation | Gym |  | ✓ |
| 36 | ✅ | ✅ | `single-arm-cable-extension` | One-Arm Cable Extension | Extension triceps unilatérale debout à la poulie | Gym |  | ✓ |
| 37 | ✅ | ✅ | `ez-bar-pushdown` | Pushdown (EZ Bar) | Extension triceps à la poulie (barre EZ) | Gym |  | ✓ |
| 38 | ✅ | ✅ | `v-bar-pushdown` | Pushdown (V-Bar) | Extension triceps à la poulie (poignée en V) | Gym |  | ✓ |
| 39 | ✅ | ✅ | `close-grip-push-up` | Close-Grip Push-up | Pompes mains serrées | Bodyweight |  | ✓ |
| 40 | ✅ | ✅ | `chair-dip` | Chair Dip | Dips sur chaise | Bench |  | ✓ |
| 41 | ✅ | ✅ | `dumbbell-close-grip-press` | Dumbbell Close-Grip Press | Développé serré haltères | Dumbbell + Bench |  | ✓ |
| 42 | ✅ | ✅ | `floor-skull-crusher` | Dumbbell Floor Skull Crusher | Extension triceps au sol haltères | Dumbbell |  | ✓ |
| 43 | ✅ | ✅ | `single-arm-lying-extension` | One-Arm Lying Dumbbell Extension | Extension triceps couché unilatérale | Dumbbell + Bench |  | ✓ |
| 44 | ✅ | ✅ | `seated-overhead-dumbbell-extension` | Seated Overhead Dumbbell Extension | Extension triceps haltère assis | Dumbbell + Bench |  | ✓ |
| 45 | ✅ | ✅ | `supported-overhead-dumbbell-extension` | Seated Overhead Extension (Back Support) | Extension triceps haltère assis (dossier) | Dumbbell + Bench |  | ✓ |
| 46 | ✅ | ✅ | `standing-dumbbell-kickback` | Standing Dumbbell Kickback | Kickback triceps haltères debout | Dumbbell |  | ✓ |
| 47 | ✅ | ✅ | `standing-single-arm-overhead-extension` | Standing One-Arm Overhead Extension | Extension triceps unilatérale debout | Dumbbell |  | ✓ |
| 48 | ✅ | ✅ | `ez-bar-skull-crusher` | EZ-Bar Skull Crusher | Barre au front (EZ) | Gym |  | ✓ |
| 49 | ✅ | ✅ | `plate-loaded-dip` | Plate-Loaded Dip Machine | Dips machine à disques | Gym |  | ✓ |
| 50 | ✅ | ✅ | `machine-triceps-extension-handles` | Machine Triceps Extension (Handles) | Extension triceps à la machine (poignées) | Gym |  | ✓ |
| 51 | ✅ | ✅ | `seated-triceps-extension-machine` | Seated Triceps Extension Machine | Extension triceps assis à la machine | Gym |  | ✓ |
| 52 | ✅ | ✅ | `weighted-dip` | Weighted Dip | Dips lestés | Gym |  | ✓ |

### Abs

Abdominaux · 76 exercises

| # | Photo | Video | id | English | French | Equipment | ★ | In app |
|---|---|---|---|---|---|---|---|---|
| 1 | ✅ | ✅ | `plank` | Plank | Gainage | Bodyweight | ★ | ✓ |
| 2 | ✅ | ✅ | `side-plank` | Side Plank | Gainage latéral | Bodyweight | ★ | ✓ |
| 3 | ☐ | ☐ | `side-plank-hip-dip` | Side Plank Hip Dip | Gainage latéral avec descente de hanche | Bodyweight |  |  |
| 4 | ✅ | ✅ | `plank-shoulder-tap` | Plank Shoulder Tap | Gainage touche-épaules | Bodyweight |  | ✓ |
| 5 | ✅ | ✅ | `crunch` | Crunch | Crunch | Bodyweight | ★ | ✓ |
| 6 | ✅ | ✅ | `bicycle-crunch` | Bicycle Crunch | Crunch vélo | Bodyweight | ★ | ✓ |
| 7 | ✅ | ✅ | `reverse-crunch` | Reverse Crunch | Crunch inversé | Bodyweight | ★ | ✓ |
| 8 | ✅ | ✅ | `oblique-crunch` | Oblique Crunch | Crunch oblique | Bodyweight |  | ✓ |
| 9 | ☐ | ☐ | `toe-touch-crunch` | Toe-Touch Crunch | Crunch touche-orteils | Bodyweight |  |  |
| 10 | ✅ | ✅ | `decline-crunch` | Decline Crunch | Crunch décliné | Bench |  | ✓ |
| 11 | ☐ | ☐ | `stability-ball-crunch` | Stability Ball Crunch | Crunch sur ballon | Stability ball |  |  |
| 12 | ✅ | ✅ | `cable-crunch` | Cable Crunch | Crunch à la poulie | Cable | ★ | ✓ |
| 13 | ✅ | ✅ | `machine-crunch` | Machine Crunch | Crunch à la machine | Machine |  | ✓ |
| 14 | ☐ | ☐ | `sit-up` | Sit-up | Sit-up | Bodyweight |  |  |
| 15 | ✅ | ✅ | `v-up` | V-up | V-up | Bodyweight |  | ✓ |
| 16 | ✅ | ✅ | `heel-touches` | Heel Touches | Touchers de talons | Bodyweight |  | ✓ |
| 17 | ✅ | ✅ | `lying-leg-raise` | Lying Leg Raise | Relevé de jambes allongé | Bodyweight | ★ | ✓ |
| 18 | ✅ | ✅ | `flutter-kicks` | Flutter Kicks | Battements de jambes | Bodyweight |  | ✓ |
| 19 | ☐ | ☐ | `captains-chair-knee-raise` | Captain’s Chair Knee Raise | Relevé de genoux à la chaise romaine | Machine | ★ |  |
| 20 | ☐ | ☐ | `hanging-knee-raise` | Hanging Knee Raise | Relevé de genoux suspendu | Bodyweight | ★ | ✓ |
| 21 | ✅ | ✅ | `hanging-leg-raise` | Hanging Leg Raise | Relevé de jambes suspendu | Bodyweight |  | ✓ |
| 22 | ✅ | ✅ | `dead-bug` | Dead Bug | Dead bug | Bodyweight | ★ | ✓ |
| 23 | ✅ | ✅ | `hollow-hold` | Hollow Hold | Hollow hold | Bodyweight |  | ✓ |
| 24 | ☐ | ☐ | `mountain-climber` | Mountain Climber | Mountain climber | Bodyweight | ★ | ✓ |
| 25 | ✅ | ✅ | `russian-twist` | Russian Twist | Rotation russe | Bodyweight |  | ✓ |
| 26 | ☐ | ☐ | `pallof-press` | Pallof Press | Pallof press | Cable | ★ |  |
| 27 | ✅ | ✅ | `cable-woodchopper` | Cable Woodchopper | Bûcheron à la poulie | Cable |  | ✓ |
| 28 | ✅ | ✅ | `ab-wheel-rollout` | Ab Wheel Rollout | Roue abdominale | Ab wheel |  | ✓ |
| 29 | ✅ | ✅ | `l-sit` | L-Sit | L-sit | Bodyweight |  | ✓ |
| 30 | ☐ | ☐ | `dragon-flag` | Dragon Flag | Dragon flag | Bench |  |  |
| 31 | ✅ | ☐ | `standing-knee-raise` | Standing Knee Raise (Arms Overhead) | Montée de genou debout (bras levés) | Bodyweight |  | ✓ |
| 32 | ✅ | ✅ | `scissor-kicks` | Scissor Kicks | Ciseaux | Bodyweight |  | ✓ |
| 33 | ✅ | ✅ | `three-quarter-sit-up` | 3/4 Sit-Up | Sit-up 3/4 | Bodyweight |  | ✓ |
| 34 | ✅ | ✅ | `air-twisting-crunch` | Legs-Up Twisting Crunch | Crunch en torsion jambes levées | Bodyweight |  | ✓ |
| 35 | ✅ | ✅ | `bottoms-up` | Bottoms-Up (Hip Raise) | Relevé de bassin jambes levées | Bodyweight |  | ✓ |
| 36 | ✅ | ✅ | `cross-body-mountain-climber` | Cross-Body Mountain Climber | Mountain climber croisé | Bodyweight |  | ✓ |
| 37 | ✅ | ✅ | `twisting-crunch-legs-raised` | Twisting Crunch (Legs Extended) | Crunch en torsion jambes tendues | Bodyweight |  | ✓ |
| 38 | ✅ | ✅ | `cable-seated-crunch` | Seated Cable Crunch | Crunch assis à la poulie | Gym |  | ✓ |
| 39 | ✅ | ✅ | `cable-side-bend` | Cable Side Bend | Flexion latérale à la poulie | Gym |  | ✓ |
| 40 | ✅ | ✅ | `cable-standing-crunch` | Standing Cable Crunch | Crunch debout à la poulie | Gym |  | ✓ |
| 41 | ✅ | ✅ | `cable-twist` | Cable Standing Twist | Rotation du buste à la poulie | Gym |  | ✓ |
| 42 | ✅ | ✅ | `captains-chair-leg-raise` | Captain’s Chair Leg Raise | Relevé de jambes à la chaise romaine | Gym |  | ✓ |
| 43 | ✅ | ✅ | `cat-cow-stretch` | Cat-Cow Stretch | Étirement chat-vache | Bodyweight |  | ✓ |
| 44 | ✅ | ✅ | `cobra-stretch` | Cobra Stretch | Étirement du cobra | Bodyweight |  | ✓ |
| 45 | ✅ | ✅ | `crunch-arms-straight` | Crunch (Arms Straight) | Crunch bras tendus | Bodyweight |  | ✓ |
| 46 | ✅ | ✅ | `bench-crunch` | Bench Crunch (Feet Hooked) | Crunch sur banc (pieds calés) | Bench |  | ✓ |
| 47 | ✅ | ✅ | `dumbbell-russian-twist` | Dumbbell Russian Twist | Rotation russe haltère | Dumbbell |  | ✓ |
| 48 | ✅ | ✅ | `dumbbell-side-bend` | Dumbbell Side Bend | Flexion latérale haltère | Dumbbell |  | ✓ |
| 49 | ✅ | ✅ | `elbow-to-knee-crunch` | Elbow-to-Knee Crunch | Crunch coude-genou | Bodyweight |  | ✓ |
| 50 | ✅ | ✅ | `plank-toe-tap` | Plank Toe Tap | Gainage touche-pieds | Bodyweight |  | ✓ |
| 51 | ✅ | ✅ | `hanging-leg-hip-raise` | Hanging Leg and Hip Raise | Relevé de jambes et bassin suspendu | Pull-up bar |  | ✓ |
| 52 | ✅ | ✅ | `hanging-oblique-knee-raise` | Hanging Oblique Knee Raise | Relevé de genoux oblique suspendu | Pull-up bar |  | ✓ |
| 53 | ✅ | ✅ | `hanging-straight-leg-hip-raise` | Hanging Straight-Leg Hip Raise | Relevé de jambes tendues et bassin suspendu | Pull-up bar |  | ✓ |
| 54 | ✅ | ✅ | `toes-to-bar` | Toes to Bar | Pieds à la barre | Pull-up bar |  | ✓ |
| 55 | ✅ | ✅ | `decline-leg-raise` | Decline Bench Leg Raise | Relevé de jambes sur banc décliné | Gym |  | ✓ |
| 56 | ✅ | ✅ | `decline-twisting-sit-up` | Decline Twisting Sit-Up | Sit-up en torsion sur banc décliné | Gym |  | ✓ |
| 57 | ✅ | ✅ | `kettlebell-russian-twist` | Kettlebell Russian Twist | Rotation russe kettlebell | Kettlebell |  | ✓ |
| 58 | ✅ | ✅ | `landmine-180` | Landmine 180 | Landmine 180 | Gym |  | ✓ |
| 59 | ✅ | ✅ | `leg-raise-hip-lift` | Leg Raise with Hip Lift | Relevé de jambes avec levée du bassin | Bodyweight |  | ✓ |
| 60 | ✅ | ✅ | `machine-kneeling-twist` | Kneeling Twist Machine | Rotation du buste à genou à la machine | Gym |  | ✓ |
| 61 | ✅ | ✅ | `machine-lying-crunch` | Lying Crunch Machine | Crunch allongé à la machine | Gym |  | ✓ |
| 62 | ✅ | ✅ | `machine-crunch-chest-pad` | Machine Crunch (Chest Pad) | Crunch à la machine (appui poitrine) | Gym |  | ✓ |
| 63 | ✅ | ✅ | `plate-loaded-crunch` | Plate-Loaded Leg Raise Crunch | Crunch relevé de jambes machine à disques | Gym |  | ✓ |
| 64 | ✅ | ✅ | `machine-seated-twist` | Seated Twist Machine | Rotation du buste assis à la machine | Gym |  | ✓ |
| 65 | ✅ | ✅ | `machine-total-crunch` | Total Ab Crunch Machine | Crunch complet à la machine | Gym |  | ✓ |
| 66 | ✅ | ✅ | `medicine-ball-russian-twist` | Medicine Ball Russian Twist | Rotation russe avec médecine-ball | Gym |  | ✓ |
| 67 | ✅ | ✅ | `seated-leg-raise` | Seated Leg Raise (Bench) | Relevé de jambes assis (banc) | Bench |  | ✓ |
| 68 | ✅ | ✅ | `seated-side-to-side-leg-raise` | Seated Side-to-Side Leg Raise | Relevé de jambes assis d’un côté à l’autre | Dumbbell |  | ✓ |
| 69 | ✅ | ✅ | `tuck-crunch` | Tuck Crunch | Crunch genoux repliés | Bodyweight |  | ✓ |
| 70 | ✅ | ✅ | `twisting-crunch-arms-straight` | Twisting Crunch (Arms Straight) | Crunch en torsion bras tendus | Bodyweight |  | ✓ |
| 71 | ✅ | ✅ | `parallel-bar-leg-raise` | Parallel Bar Leg Raise | Relevé de jambes aux barres parallèles | Gym |  | ✓ |
| 72 | ✅ | ✅ | `weighted-captains-chair-leg-raise` | Weighted Captain’s Chair Leg Raise | Relevé de jambes lesté à la chaise romaine | Gym |  | ✓ |
| 73 | ✅ | ✅ | `weighted-crunch` | Weighted Crunch | Crunch lesté | Dumbbell |  | ✓ |
| 74 | ✅ | ✅ | `weighted-decline-crunch` | Weighted Decline Crunch | Crunch décliné lesté | Gym |  | ✓ |
| 75 | ✅ | ✅ | `weighted-decline-sit-up` | Weighted Decline Sit-Up | Sit-up décliné lesté | Gym |  | ✓ |
| 76 | ✅ | ✅ | `weighted-russian-twist` | Weighted Russian Twist (Legs Up) | Rotation russe lestée (jambes levées) | Gym |  | ✓ |

### Quadriceps

Quadriceps · 66 exercises

| # | Photo | Video | id | English | French | Equipment | ★ | In app |
|---|---|---|---|---|---|---|---|---|
| 1 | ✅ | ✅ | `back-squat` | Barbell Back Squat | Squat barre | Barbell | ★ | ✓ |
| 2 | ✅ | ✅ | `front-squat` | Front Squat | Squat avant | Barbell |  | ✓ |
| 3 | ☐ | ☐ | `box-squat` | Box Squat | Box squat | Barbell |  |  |
| 4 | ☐ | ☐ | `zercher-squat` | Zercher Squat | Squat Zercher | Barbell |  |  |
| 5 | ✅ | ✅ | `goblet-squat` | Goblet Squat | Squat gobelet | Dumbbell | ★ | ✓ |
| 6 | ☐ | ☐ | `heels-elevated-goblet-squat` | Heels-Elevated Goblet Squat | Squat gobelet talons surélevés | Dumbbell |  |  |
| 7 | ✅ | ✅ | `dumbbell-squat` | Dumbbell Squat | Squat haltères | Dumbbell |  | ✓ |
| 8 | ✅ | ✅ | `bodyweight-squat` | Bodyweight Squat (Air Squat) | Squat au poids du corps | Bodyweight | ★ | ✓ |
| 9 | ✅ | ✅ | `jump-squat` | Jump Squat | Squat sauté | Bodyweight |  | ✓ |
| 10 | ✅ | ✅ | `pistol-squat` | Pistol Squat | Pistol squat | Bodyweight |  | ✓ |
| 11 | ✅ | ✅ | `sissy-squat` | Sissy Squat | Sissy squat | Bodyweight |  | ✓ |
| 12 | ✅ | ✅ | `wall-sit` | Wall Sit | Chaise (wall sit) | Bodyweight | ★ | ✓ |
| 13 | ☐ | ☐ | `spanish-squat` | Spanish Squat | Squat espagnol (élastique) | Band |  |  |
| 14 | ✅ | ✅ | `smith-squat` | Smith Machine Squat | Squat à la Smith | Smith machine | ★ | ✓ |
| 15 | ✅ | ✅ | `hack-squat` | Hack Squat | Hack squat | Machine | ★ | ✓ |
| 16 | ☐ | ☐ | `pendulum-squat` | Pendulum Squat | Pendulum squat | Machine |  |  |
| 17 | ☐ | ☐ | `belt-squat` | Belt Squat | Belt squat | Machine |  |  |
| 18 | ✅ | ✅ | `leg-press` | Leg Press | Presse à cuisses | Machine | ★ | ✓ |
| 19 | ✅ | ✅ | `single-leg-press` | Single-Leg Press | Presse à cuisses unilatérale | Machine |  | ✓ |
| 20 | ✅ | ✅ | `leg-extension` | Leg Extension | Leg extension | Machine | ★ | ✓ |
| 21 | ✅ | ✅ | `single-leg-extension` | Single-Leg Extension | Leg extension unilatéral | Machine |  | ✓ |
| 22 | ✅ | ✅ | `bulgarian-split-squat` | Bulgarian Split Squat | Squat bulgare | Dumbbell | ★ | ✓ |
| 23 | ✅ | ✅ | `split-squat` | Split Squat | Fente statique | Dumbbell |  | ✓ |
| 24 | ✅ | ✅ | `smith-split-squat` | Smith Machine Split Squat | Fente à la Smith | Smith machine |  | ✓ |
| 25 | ✅ | ✅ | `forward-lunge` | Dumbbell Forward Lunge | Fentes avant haltères | Dumbbell | ★ | ✓ |
| 26 | ☐ | ☐ | `reverse-lunge` | Reverse Lunge | Fentes arrière | Dumbbell | ★ | ✓ |
| 27 | ✅ | ✅ | `walking-lunge` | Walking Lunge | Fentes marchées | Dumbbell |  | ✓ |
| 28 | ☐ | ☐ | `lateral-lunge` | Lateral Lunge | Fente latérale | Dumbbell |  |  |
| 29 | ☐ | ☐ | `curtsy-lunge` | Curtsy Lunge | Fente croisée | Dumbbell |  |  |
| 30 | ☐ | ☐ | `step-up` | Dumbbell Step-up | Montées sur banc haltères | Dumbbell | ★ | ✓ |
| 31 | ✅ | ✅ | `back-squat-rear-view` | Barbell Back Squat (Rear View) | Squat barre (vue de dos) | Gym |  | ✓ |
| 32 | ✅ | ✅ | `low-bar-squat` | Low-Bar Barbell Squat | Squat barre basse | Gym |  | ✓ |
| 33 | ✅ | ✅ | `barbell-lunge` | Barbell Lunge | Fentes barre | Gym |  | ✓ |
| 34 | ✅ | ✅ | `barbell-full-squat` | Barbell Full Squat | Squat complet barre | Gym |  | ✓ |
| 35 | ✅ | ✅ | `barbell-sumo-squat` | Barbell Sumo Squat | Squat sumo barre | Gym |  | ✓ |
| 36 | ✅ | ✅ | `dumbbell-sumo-squat-handle` | Dumbbell Sumo Squat (Handle Grip) | Squat sumo haltère (prise poignée) | Dumbbell |  | ✓ |
| 37 | ✅ | ✅ | `dumbbell-bench-squat` | Dumbbell Bench Squat | Squat sur banc haltères | Dumbbell + Bench |  | ✓ |
| 38 | ✅ | ✅ | `dumbbell-bulgarian-split-squat` | Dumbbell Bulgarian Split Squat | Squat bulgare haltères | Dumbbell + Bench |  | ✓ |
| 39 | ✅ | ✅ | `dumbbell-plyo-squat` | Dumbbell Plyo Squat | Squat sauté haltère | Dumbbell |  | ✓ |
| 40 | ✅ | ✅ | `dumbbell-reverse-lunge` | Dumbbell Reverse Lunge | Fentes arrière haltères | Dumbbell |  | ✓ |
| 41 | ✅ | ✅ | `rear-foot-elevated-split-squat` | Rear-Foot-Elevated Split Squat | Fente pied arrière surélevé | Dumbbell + Bench |  | ✓ |
| 42 | ✅ | ✅ | `dumbbell-sumo-squat` | Dumbbell Sumo Squat | Squat sumo haltère | Dumbbell |  | ✓ |
| 43 | ✅ | ✅ | `kettlebell-goblet-squat` | Kettlebell Goblet Squat | Squat gobelet kettlebell | Kettlebell |  | ✓ |
| 44 | ✅ | ✅ | `plate-loaded-leg-extension` | Plate-Loaded Leg Extension | Leg extension machine à disques | Gym |  | ✓ |
| 45 | ✅ | ✅ | `leg-extension-2` | Leg Extension (Variation 2) | Leg extension (variante 2) | Gym |  | ✓ |
| 46 | ✅ | ✅ | `leg-extension-3` | Leg Extension (Variation 3) | Leg extension (variante 3) | Gym |  | ✓ |
| 47 | ✅ | ✅ | `seated-leg-press-2` | Seated Leg Press (Variation 2) | Presse assise (variante 2) | Gym |  | ✓ |
| 48 | ✅ | ✅ | `seated-leg-press` | Seated Leg Press | Presse assise | Gym |  | ✓ |
| 49 | ✅ | ✅ | `plate-loaded-single-leg-extension` | Plate-Loaded Single-Leg Extension | Leg extension unilatéral machine à disques | Gym |  | ✓ |
| 50 | ✅ | ✅ | `leg-press-2` | Leg Press (Variation 2) | Presse à cuisses (variante 2) | Gym |  | ✓ |
| 51 | ✅ | ✅ | `narrow-stance-leg-press` | Narrow-Stance Leg Press | Presse à cuisses pieds serrés | Gym |  | ✓ |
| 52 | ✅ | ✅ | `wide-stance-leg-press` | Wide-Stance Leg Press | Presse à cuisses pieds écartés | Gym |  | ✓ |
| 53 | ✅ | ✅ | `wide-stance-leg-press-2` | Wide-Stance Leg Press (Variation 2) | Presse à cuisses pieds écartés (variante 2) | Gym |  | ✓ |
| 54 | ✅ | ✅ | `wide-hack-squat` | Wide-Stance Hack Squat | Hack squat pieds écartés | Gym |  | ✓ |
| 55 | ✅ | ✅ | `smith-chair-squat` | Smith Machine Chair Squat | Squat chaise à la Smith | Gym |  | ✓ |
| 56 | ✅ | ✅ | `smith-low-bar-squat` | Smith Machine Low-Bar Squat | Squat barre basse à la Smith | Gym |  | ✓ |
| 57 | ✅ | ✅ | `smith-bulgarian-split-squat` | Smith Machine Bulgarian Split Squat | Squat bulgare à la Smith | Gym |  | ✓ |
| 58 | ✅ | ✅ | `standing-balance-quad-stretch` | Standing Quad Stretch (Balance) | Étirement quadriceps debout (équilibre) | Bodyweight |  | ✓ |
| 59 | ✅ | ✅ | `standing-quad-stretch` | Standing Quad Stretch (Wall) | Étirement quadriceps debout (au mur) | Bodyweight |  | ✓ |
| 60 | ✅ | ✅ | `bodyweight-sumo-squat` | Bodyweight Sumo Squat | Squat sumo au poids du corps | Bodyweight |  | ✓ |
| 61 | ✅ | ✅ | `trap-bar-deadlift` | Trap Bar Deadlift | Soulevé de terre trap bar | Gym |  | ✓ |
| 62 | ✅ | ✅ | `bodyweight-walking-lunge` | Walking Lunge | Fentes marchées | Bodyweight |  | ✓ |
| 63 | ✅ | ✅ | `weighted-lunge-stretch` | Weighted Lunge Stretch | Étirement en fente lestée | Gym |  | ✓ |
| 64 | ✅ | ✅ | `sled-push` | Sled Push | Poussée de traîneau | Gym |  | ✓ |
| 65 | ✅ | ✅ | `lunge` | Lunge | Fente | Bodyweight |  | ✓ |
| 66 | ✅ | ✅ | `single-leg-45-leg-press` | Single-Leg 45° Leg Press | Presse à cuisses 45° unilatérale | Gym |  | ✓ |

### Hamstrings

Ischio-jambiers · 52 exercises

| # | Photo | Video | id | English | French | Equipment | ★ | In app |
|---|---|---|---|---|---|---|---|---|
| 1 | ✅ | ✅ | `romanian-deadlift` | Barbell Romanian Deadlift | Soulevé de terre roumain barre | Barbell | ★ | ✓ |
| 2 | ✅ | ✅ | `dumbbell-romanian-deadlift` | Dumbbell Romanian Deadlift | Soulevé de terre roumain haltères | Dumbbell | ★ | ✓ |
| 3 | ✅ | ✅ | `single-leg-rdl` | Single-Leg Romanian Deadlift | Soulevé de terre roumain unilatéral | Dumbbell |  | ✓ |
| 4 | ☐ | ☐ | `smith-romanian-deadlift` | Smith Machine Romanian Deadlift | Soulevé de terre roumain à la Smith | Smith machine |  |  |
| 5 | ✅ | ✅ | `stiff-leg-deadlift` | Stiff-Leg Deadlift | Soulevé de terre jambes tendues | Barbell |  | ✓ |
| 6 | ✅ | ✅ | `sumo-deadlift` | Sumo Deadlift | Soulevé de terre sumo | Barbell |  | ✓ |
| 7 | ✅ | ✅ | `good-morning` | Good Morning | Good morning | Barbell |  | ✓ |
| 8 | ✅ | ✅ | `lying-leg-curl` | Lying Leg Curl | Leg curl allongé | Machine | ★ | ✓ |
| 9 | ✅ | ✅ | `seated-leg-curl` | Seated Leg Curl | Leg curl assis | Machine | ★ | ✓ |
| 10 | ☐ | ☐ | `standing-leg-curl` | Standing Single-Leg Curl | Leg curl debout unilatéral | Machine |  |  |
| 11 | ☐ | ☐ | `cable-leg-curl` | Cable Leg Curl | Leg curl à la poulie | Cable |  |  |
| 12 | ✅ | ✅ | `dumbbell-leg-curl` | Lying Dumbbell Leg Curl | Leg curl allongé haltère | Dumbbell |  | ✓ |
| 13 | ☐ | ☐ | `band-leg-curl` | Band Leg Curl | Leg curl avec élastique | Band |  |  |
| 14 | ✅ | ✅ | `stability-ball-leg-curl` | Stability Ball Leg Curl | Leg curl sur ballon | Stability ball | ★ | ✓ |
| 15 | ✅ | ✅ | `slider-leg-curl` | Slider Leg Curl | Leg curl avec glisseurs | Sliders |  | ✓ |
| 16 | ✅ | ✅ | `nordic-curl` | Nordic Curl | Nordic curl | Bodyweight |  | ✓ |
| 17 | ✅ | ✅ | `glute-ham-raise` | Glute-Ham Raise | Glute-ham raise | Machine |  | ✓ |
| 18 | ☐ | ☐ | `reverse-hyperextension` | Reverse Hyperextension | Reverse hyper | Machine |  |  |
| 19 | ☐ | ☐ | `cable-pull-through` | Cable Pull-Through | Pull-through à la poulie | Cable |  |  |
| 20 | ✅ | ✅ | `kettlebell-swing` | Kettlebell Swing | Swing kettlebell | Kettlebell | ★ | ✓ |
| 21 | ☐ | ☐ | `kettlebell-deadlift` | Kettlebell Deadlift | Soulevé de terre kettlebell | Kettlebell |  | ✓ |
| 22 | ✅ | ✅ | `partner-nordic-curl` | Partner-Assisted Nordic Curl | Nordic curl avec partenaire | Bodyweight |  | ✓ |
| 23 | ✅ | ✅ | `partner-hamstring-stretch` | Partner Hamstring Stretch | Étirement ischio-jambiers avec partenaire | Bodyweight |  | ✓ |
| 24 | ✅ | ✅ | `band-lying-leg-curl` | Band Lying Leg Curl | Leg curl allongé avec élastique | Band |  | ✓ |
| 25 | ✅ | ✅ | `band-standing-leg-curl` | Band Standing Leg Curl | Leg curl debout avec élastique | Band |  | ✓ |
| 26 | ✅ | ✅ | `straight-leg-deadlift` | Straight-Leg Deadlift (Bar Close to Legs) | Soulevé de terre jambes droites (barre près des jambes) | Gym |  | ✓ |
| 27 | ✅ | ✅ | `cable-assisted-nordic-curl` | Cable-Assisted Nordic Curl | Nordic curl assisté à la poulie | Gym |  | ✓ |
| 28 | ✅ | ✅ | `floor-dumbbell-leg-curl` | Lying Dumbbell Leg Curl (Floor) | Leg curl allongé haltère (au sol) | Dumbbell |  | ✓ |
| 29 | ✅ | ✅ | `dumbbell-swing` | Dumbbell Swing | Swing haltère | Dumbbell |  | ✓ |
| 30 | ✅ | ✅ | `lying-hamstring-stretch` | Lying Hamstring Stretch (Hands) | Étirement ischio-jambiers allongé (mains) | Bodyweight |  | ✓ |
| 31 | ✅ | ✅ | `lying-hamstring-stretch-straight` | Lying Hamstring Stretch (Leg Straight) | Étirement ischio-jambiers allongé (jambe tendue) | Bodyweight |  | ✓ |
| 32 | ✅ | ✅ | `machine-nordic-curl` | Nordic Curl (Cable Station) | Nordic curl (station à poulie) | Gym |  | ✓ |
| 33 | ✅ | ✅ | `kneeling-single-leg-curl` | Kneeling Single-Leg Curl | Leg curl unilatéral à genoux | Bodyweight |  | ✓ |
| 34 | ✅ | ✅ | `kneeling-hamstring-stretch` | Kneeling Hamstring Stretch (Toe Up) | Étirement ischio-jambiers à genou (pointe levée) | Bodyweight |  | ✓ |
| 35 | ✅ | ✅ | `kneeling-leg-curl-machine` | Kneeling Leg Curl Machine | Leg curl à genou à la machine | Gym |  | ✓ |
| 36 | ✅ | ✅ | `single-leg-lying-leg-curl` | Single-Leg Lying Leg Curl | Leg curl allongé unilatéral | Gym |  | ✓ |
| 37 | ✅ | ✅ | `single-leg-seated-leg-curl` | Single-Leg Seated Leg Curl | Leg curl assis unilatéral | Gym |  | ✓ |
| 38 | ✅ | ✅ | `band-assisted-nordic-curl` | Band-Assisted Nordic Curl | Nordic curl assisté avec élastique | Band |  | ✓ |
| 39 | ✅ | ✅ | `mini-band-leg-curl` | Mini-Band Standing Leg Curl | Leg curl debout avec mini-bande | Band |  | ✓ |
| 40 | ✅ | ✅ | `hamstring-foam-roll` | Hamstring Foam Roll | Rouleau de massage ischio-jambiers | Gym |  | ✓ |
| 41 | ✅ | ✅ | `seated-hamstring-stretch` | Seated Single-Leg Hamstring Stretch | Étirement ischio-jambiers assis unilatéral | Bodyweight |  | ✓ |
| 42 | ✅ | ✅ | `self-assisted-nordic-curl` | Self-Assisted Nordic Curl | Nordic curl auto-assisté | Bodyweight |  | ✓ |
| 43 | ✅ | ✅ | `stability-ball-single-leg-bridge` | Single-Leg Stability Ball Bridge | Pont unilatéral sur ballon | Gym |  | ✓ |
| 44 | ✅ | ✅ | `single-leg-slider-curl` | Single-Leg Slider Leg Curl | Leg curl unilatéral glissé (serviette) | Bodyweight |  | ✓ |
| 45 | ✅ | ✅ | `strap-hamstring-calf-stretch` | Standing Hamstring and Calf Stretch (Strap) | Étirement ischio-jambiers et mollets debout (sangle) | Band |  | ✓ |
| 46 | ✅ | ✅ | `standing-hamstring-stretch` | Standing Hamstring Stretch | Étirement ischio-jambiers debout | Bodyweight |  | ✓ |
| 47 | ✅ | ✅ | `crossed-leg-forward-fold` | Crossed-Leg Forward Fold | Flexion avant jambes croisées | Bodyweight |  | ✓ |
| 48 | ✅ | ✅ | `standing-bodyweight-leg-curl` | Standing Single-Leg Curl (Wall) | Leg curl debout unilatéral (au mur) | Bodyweight |  | ✓ |
| 49 | ✅ | ✅ | `standing-toe-down-hamstring-stretch` | Standing Hamstring Stretch (Heel Forward) | Étirement ischio-jambiers debout (talon devant) | Bodyweight |  | ✓ |
| 50 | ✅ | ✅ | `suspension-hamstring-runner` | Suspension Hamstring Runner | Course ischio-jambiers en suspension | Gym |  | ✓ |
| 51 | ✅ | ✅ | `suspension-leg-curl` | Suspension Leg Curl | Leg curl en suspension | Gym |  | ✓ |
| 52 | ✅ | ✅ | `suspension-straight-hip-leg-curl` | Suspension Leg Curl (Hips Up) | Leg curl en suspension (bassin levé) | Gym |  | ✓ |

### Glutes

Fessiers · 38 exercises

| # | Photo | Video | id | English | French | Equipment | ★ | In app |
|---|---|---|---|---|---|---|---|---|
| 1 | ✅ | ✅ | `hip-thrust` | Barbell Hip Thrust | Hip thrust barre | Barbell | ★ | ✓ |
| 2 | ☐ | ☐ | `b-stance-hip-thrust` | B-Stance Hip Thrust | Hip thrust B-stance | Barbell |  |  |
| 3 | ✅ | ✅ | `machine-hip-thrust` | Machine Hip Thrust | Hip thrust à la machine | Machine |  | ✓ |
| 4 | ✅ | ✅ | `smith-hip-thrust` | Smith Machine Hip Thrust | Hip thrust à la Smith | Smith machine |  | ✓ |
| 5 | ☐ | ☐ | `glute-bridge` | Glute Bridge | Pont fessier | Bodyweight | ★ | ✓ |
| 6 | ☐ | ☐ | `single-leg-glute-bridge` | Single-Leg Glute Bridge | Pont fessier unilatéral | Bodyweight |  |  |
| 7 | ☐ | ☐ | `banded-glute-bridge` | Banded Glute Bridge | Pont fessier avec élastique | Band |  |  |
| 8 | ☐ | ☐ | `frog-pump` | Frog Pump | Frog pump | Bodyweight |  |  |
| 9 | ✅ | ✅ | `cable-glute-kickback` | Cable Glute Kickback | Kickback fessier à la poulie | Cable | ★ | ✓ |
| 10 | ✅ | ✅ | `machine-glute-kickback` | Machine Glute Kickback | Kickback fessier à la machine | Machine |  | ✓ |
| 11 | ☐ | ☐ | `donkey-kick` | Donkey Kick | Donkey kick | Bodyweight | ★ |  |
| 12 | ☐ | ☐ | `fire-hydrant` | Fire Hydrant | Fire hydrant | Bodyweight |  |  |
| 13 | ☐ | ☐ | `clamshell` | Clamshell | Clamshell | Band |  |  |
| 14 | ☐ | ☐ | `side-lying-leg-raise` | Side-Lying Leg Raise | Élévation latérale de jambe allongé | Bodyweight |  |  |
| 15 | ☐ | ☐ | `banded-lateral-walk` | Banded Lateral Walk | Marche latérale avec élastique | Band | ★ |  |
| 16 | ✅ | ✅ | `hip-abduction-machine` | Hip Abduction Machine | Abduction à la machine | Machine | ★ | ✓ |
| 17 | ✅ | ✅ | `cable-hip-abduction` | Cable Hip Abduction | Abduction à la poulie | Cable |  | ✓ |
| 18 | ✅ | ✅ | `hip-adduction-machine` | Hip Adduction Machine (inner thigh) | Adduction à la machine (intérieur des cuisses) | Machine | ★ | ✓ |
| 19 | ☐ | ☐ | `copenhagen-plank` | Copenhagen Plank (inner thigh) | Gainage Copenhague (adducteurs) | Bench |  |  |
| 20 | ✅ | ✅ | `dumbbell-sumo-squat` | Dumbbell Sumo Squat | Squat sumo haltère | Dumbbell | ★ | ✓ |
| 21 | ✅ | ✅ | `kettlebell-swing` | Kettlebell Swing | Swing kettlebell | Kettlebell |  | ✓ |
| 22 | ✅ | ✅ | `glute-hyperextension` | 45° Hyperextension (Arms Crossed) | Hyperextension à 45° (bras croisés) | Gym |  | ✓ |
| 23 | ✅ | ✅ | `rack-pull` | Rack Pull | Rack pull | Gym |  | ✓ |
| 24 | ✅ | ✅ | `sumo-deadlift` | Sumo Deadlift | Soulevé de terre sumo | Gym |  | ✓ |
| 25 | ✅ | ✅ | `dumbbell-deadlift` | Dumbbell Deadlift | Soulevé de terre haltères | Dumbbell |  | ✓ |
| 26 | ✅ | ✅ | `dumbbell-glute-bridge` | Dumbbell Glute Bridge | Pont fessier haltère | Dumbbell |  | ✓ |
| 27 | ✅ | ✅ | `single-leg-rdl` | Single-Leg Romanian Deadlift | Soulevé de terre roumain unilatéral | Dumbbell |  | ✓ |
| 28 | ✅ | ✅ | `dumbbell-step-up` | Dumbbell Step-Up | Montée sur banc haltères | Dumbbell + Bench |  | ✓ |
| 29 | ✅ | ✅ | `dumbbell-stiff-leg-deadlift` | Dumbbell Stiff-Leg Deadlift | Soulevé de terre jambes tendues haltères | Dumbbell |  | ✓ |
| 30 | ✅ | ✅ | `glute-bulgarian-split-squat` | Glute-Focused Bulgarian Split Squat | Squat bulgare orienté fessiers | Dumbbell + Bench |  | ✓ |
| 31 | ✅ | ✅ | `hip-90-90-switch` | 90/90 Hip Switch | Rotation de hanches 90/90 | Bodyweight |  | ✓ |
| 32 | ✅ | ✅ | `bodyweight-hip-thrust` | Bodyweight Hip Thrust | Hip thrust au poids du corps | Bench |  | ✓ |
| 33 | ✅ | ✅ | `kneeling-hip-flexor-stretch` | Kneeling Hip Flexor Stretch | Étirement des fléchisseurs de hanche à genou | Bodyweight |  | ✓ |
| 34 | ✅ | ✅ | `reverse-hack-squat` | Reverse Hack Squat | Hack squat inversé | Gym |  | ✓ |
| 35 | ✅ | ✅ | `rounded-back-extension` | Rounded-Back Extension | Extension dos rond | Gym |  | ✓ |
| 36 | ✅ | ✅ | `bodyweight-single-leg-deadlift` | Bodyweight Single-Leg Deadlift | Soulevé de terre unilatéral au poids du corps | Bodyweight |  | ✓ |
| 37 | ✅ | ✅ | `smith-deadlift` | Smith Machine Deadlift | Soulevé de terre à la Smith | Gym |  | ✓ |
| 38 | ✅ | ✅ | `smith-stiff-leg-deadlift` | Smith Machine Stiff-Leg Deadlift | Soulevé de terre jambes tendues à la Smith | Gym |  | ✓ |

### Calves

Mollets · 12 exercises

| # | Photo | Video | id | English | French | Equipment | ★ | In app |
|---|---|---|---|---|---|---|---|---|
| 1 | ☐ | ☐ | `standing-calf-raise` | Standing Calf Raise (machine) | Mollets debout à la machine | Machine | ★ | ✓ |
| 2 | ☐ | ☐ | `seated-calf-raise` | Seated Calf Raise | Mollets assis | Machine | ★ | ✓ |
| 3 | ☐ | ☐ | `leg-press-calf-raise` | Leg Press Calf Raise | Mollets à la presse | Machine | ★ |  |
| 4 | ☐ | ☐ | `hack-squat-calf-raise` | Hack Squat Calf Raise | Mollets au hack squat | Machine |  |  |
| 5 | ☐ | ☐ | `smith-calf-raise` | Smith Machine Calf Raise | Mollets à la Smith | Smith machine |  |  |
| 6 | ☐ | ☐ | `donkey-calf-raise` | Donkey Calf Raise | Mollets à l’âne | Machine |  |  |
| 7 | ☐ | ☐ | `bodyweight-calf-raise` | Bodyweight Calf Raise | Mollets au poids du corps | Bodyweight | ★ | ✓ |
| 8 | ☐ | ☐ | `single-leg-calf-raise` | Single-Leg Calf Raise | Mollets unilatéral debout | Bodyweight | ★ |  |
| 9 | ☐ | ☐ | `dumbbell-calf-raise` | Dumbbell Calf Raise | Mollets debout haltères | Dumbbell |  |  |
| 10 | ☐ | ☐ | `seated-dumbbell-calf-raise` | Seated Dumbbell Calf Raise | Mollets assis haltères | Dumbbell |  |  |
| 11 | ☐ | ☐ | `pogo-jumps` | Pogo Jumps | Sauts sur pointes (pogo) | Bodyweight |  |  |
| 12 | ☐ | ☐ | `tibialis-raise` | Tibialis Raise | Relevés de pointes (tibial) | Bodyweight |  |  |

### Forearms

Avant-bras · 27 exercises

| # | Photo | Video | id | English | French | Equipment | ★ | In app |
|---|---|---|---|---|---|---|---|---|
| 1 | ✅ | ✅ | `wrist-curl` | Wrist Curl | Curl poignets | Dumbbell |  | ✓ |
| 2 | ✅ | ✅ | `reverse-wrist-curl` | Reverse Wrist Curl | Curl poignets inversé | Dumbbell |  | ✓ |
| 3 | ✅ | ✅ | `behind-back-wrist-curl` | Behind-the-Back Wrist Curl | Curl poignets derrière le dos | Barbell |  | ✓ |
| 4 | ✅ | ✅ | `cable-wrist-curl` | Cable Wrist Curl | Curl poignets à la poulie | Cable |  | ✓ |
| 5 | ✅ | ✅ | `reverse-curl` | Reverse Barbell Curl | Curl inversé barre | Barbell | ★ | ✓ |
| 6 | ☐ | ☐ | `farmers-walk` | Farmer’s Walk | Marche du fermier | Dumbbell | ★ | ✓ |
| 7 | ☐ | ☐ | `suitcase-carry` | Suitcase Carry | Marche valise (une main) | Dumbbell |  |  |
| 8 | ☐ | ☐ | `dead-hang` | Dead Hang | Suspension à la barre | Bodyweight | ★ |  |
| 9 | ☐ | ☐ | `towel-hang` | Towel Hang | Suspension à la serviette | Bodyweight |  |  |
| 10 | ☐ | ☐ | `plate-pinch` | Plate Pinch | Pince disques | Plate |  |  |
| 11 | ✅ | ✅ | `wrist-roller` | Wrist Roller | Rouleau de poignet | Wrist roller |  | ✓ |
| 12 | ✅ | ✅ | `hand-gripper` | Hand Gripper | Pince de préhension | Gripper |  | ✓ |
| 13 | ✅ | ✅ | `behind-back-finger-curl` | Behind-the-Back Barbell Finger Curl | Curl des doigts barre derrière le dos | Gym |  | ✓ |
| 14 | ✅ | ✅ | `over-bench-barbell-reverse-wrist-curl` | Barbell Reverse Wrist Curl (Over Bench) | Curl poignets inversé barre (sur banc) | Gym |  | ✓ |
| 15 | ✅ | ✅ | `over-bench-barbell-wrist-curl` | Barbell Wrist Curl (Over Bench) | Curl poignets barre (sur banc) | Gym |  | ✓ |
| 16 | ✅ | ✅ | `barbell-reverse-wrist-curl` | Seated Barbell Reverse Wrist Curl | Curl poignets inversé barre assis | Gym |  | ✓ |
| 17 | ✅ | ✅ | `barbell-wrist-curl` | Seated Barbell Wrist Curl | Curl poignets barre assis | Gym |  | ✓ |
| 18 | ✅ | ✅ | `rope-hammer-curl` | Rope Hammer Curl | Curl marteau à la corde | Gym |  | ✓ |
| 19 | ✅ | ✅ | `cable-reverse-wrist-curl` | Cable Reverse Wrist Curl | Curl poignets inversé à la poulie | Gym |  | ✓ |
| 20 | ✅ | ✅ | `standing-rope-pulldown` | Standing Rope Pulldown | Tirage à la corde debout | Gym |  | ✓ |
| 21 | ✅ | ✅ | `dumbbell-behind-back-finger-curl` | Behind-the-Back Dumbbell Finger Curl | Curl des doigts haltères derrière le dos | Dumbbell |  | ✓ |
| 22 | ✅ | ✅ | `dumbbell-finger-curl` | Seated Dumbbell Finger Curl | Curl des doigts haltères assis | Dumbbell + Bench |  | ✓ |
| 23 | ✅ | ✅ | `single-arm-reverse-wrist-curl` | One-Arm Reverse Wrist Curl | Curl poignet inversé unilatéral | Dumbbell + Bench |  | ✓ |
| 24 | ✅ | ✅ | `over-bench-reverse-wrist-curl` | Dumbbell Reverse Wrist Curl (Over Bench) | Curl poignets inversé haltères (sur banc) | Dumbbell + Bench |  | ✓ |
| 25 | ✅ | ✅ | `over-bench-wrist-curl` | Dumbbell Wrist Curl (Over Bench) | Curl poignets haltères (sur banc) | Dumbbell + Bench |  | ✓ |
| 26 | ✅ | ✅ | `forearm-pronation` | Forearm Pronation | Pronation de l’avant-bras | Bodyweight |  | ✓ |
| 27 | ✅ | ✅ | `wrist-circles` | Wrist Circles | Cercles de poignets | Bodyweight |  | ✓ |

### Neck

Cou · 39 exercises

| # | Photo | Video | id | English | French | Equipment | ★ | In app |
|---|---|---|---|---|---|---|---|---|
| 1 | ✅ | ☐ | `chin-tuck` | Chin Tuck | Rentrée du menton | Bodyweight | ★ | ✓ |
| 2 | ✅ | ☐ | `neck-isometric-hold` | Neck Isometric Hold (hands) | Isométrie de la nuque (mains) | Bodyweight | ★ | ✓ |
| 3 | ✅ | ☐ | `neck-flexion` | Neck Flexion | Flexion de la nuque | Bodyweight |  | ✓ |
| 4 | ✅ | ☐ | `neck-extension` | Neck Extension | Extension de la nuque | Bodyweight |  | ✓ |
| 5 | ☐ | ☐ | `lateral-neck-flexion` | Lateral Neck Flexion | Flexion latérale de la nuque | Bodyweight |  |  |
| 6 | ✅ | ☐ | `plate-neck-flexion` | Plate Neck Flexion | Flexion de la nuque avec disque | Plate |  | ✓ |
| 7 | ✅ | ☐ | `neck-harness-extension` | Neck Harness Extension | Extension de la nuque avec harnais | Neck harness |  | ✓ |
| 8 | ☐ | ☐ | `band-neck-extension` | Band Neck Extension | Extension de la nuque avec élastique | Band |  |  |
| 9 | ✅ | ☐ | `assisted-chin-tuck` | Hand-Assisted Chin Tuck (Wall) | Rentrée du menton assistée (au mur) | Bodyweight |  | ✓ |
| 10 | ✅ | ☐ | `neck-turn-stretch` | Neck Turn Stretch (Up and Down) | Étirement de la nuque en rotation (haut et bas) | Bodyweight |  | ✓ |
| 11 | ✅ | ☐ | `backward-neck-stretch` | Backward Neck Stretch | Étirement de la nuque vers l’arrière | Bodyweight |  | ✓ |
| 12 | ✅ | ☐ | `cable-neck-extension` | Cable Neck Extension (Head Harness) | Extension de la nuque à la poulie (harnais) | Gym |  | ✓ |
| 13 | ✅ | ☐ | `cable-neck-flexion` | Cable Neck Flexion (Head Harness) | Flexion de la nuque à la poulie (harnais) | Gym |  | ✓ |
| 14 | ✅ | ☐ | `wall-chin-tuck` | Wall Chin Tuck | Rentrée du menton au mur | Bodyweight |  | ✓ |
| 15 | ✅ | ☐ | `neck-extension-tilt-stretch` | Neck Extension and Tilt Stretch | Étirement de la nuque en extension et inclinaison | Bodyweight |  | ✓ |
| 16 | ✅ | ☐ | `forward-neck-stretch` | Forward Neck Stretch | Étirement de la nuque vers l’avant | Bodyweight |  | ✓ |
| 17 | ✅ | ☐ | `front-back-neck-stretch` | Front and Back Neck Stretch | Étirement de la nuque avant-arrière | Bodyweight |  | ✓ |
| 18 | ✅ | ☐ | `lying-chin-tuck` | Lying Chin Tuck | Rentrée du menton allongé | Bodyweight |  | ✓ |
| 19 | ✅ | ☐ | `neck-circles` | Neck Circles | Cercles de la nuque | Bodyweight |  | ✓ |
| 20 | ✅ | ☐ | `neck-extensor-rotation-stretch` | Neck Extensor and Rotation Stretch | Étirement des extenseurs de la nuque en rotation | Bodyweight |  | ✓ |
| 21 | ✅ | ☐ | `neck-flexor-rotation-stretch` | Neck Flexor and Rotation Stretch | Étirement des fléchisseurs de la nuque en rotation | Bodyweight |  | ✓ |
| 22 | ✅ | ☐ | `neck-side-stretch` | Neck Side Stretch (Hand Behind Back) | Étirement latéral de la nuque (main dans le dos) | Bodyweight |  | ✓ |
| 23 | ✅ | ☐ | `hand-assisted-neck-stretch` | Hand-Assisted Neck Stretch | Étirement de la nuque assisté par la main | Bodyweight |  | ✓ |
| 24 | ✅ | ☐ | `prone-neck-extension-hold` | Prone Neck Extension Hold | Maintien de la nuque en extension allongé sur le ventre | Bodyweight |  | ✓ |
| 25 | ✅ | ☐ | `neck-foam-roll-decompression` | Neck Decompression (Foam Roller) | Décompression de la nuque (rouleau) | Gym |  | ✓ |
| 26 | ✅ | ☐ | `neck-foam-roll-rotation` | Neck Rotation (Foam Roller) | Rotation de la nuque (rouleau) | Gym |  | ✓ |
| 27 | ✅ | ☐ | `neck-rotation-stretch` | Neck Rotation Stretch | Étirement de la nuque en rotation | Bodyweight |  | ✓ |
| 28 | ✅ | ☐ | `seated-chin-tuck` | Seated Chin Tuck | Rentrée du menton assis | Bodyweight |  | ✓ |
| 29 | ✅ | ☐ | `seated-neck-flexion-extension` | Seated Neck Flexion and Extension | Flexion et extension de la nuque assis | Bodyweight |  | ✓ |
| 30 | ✅ | ☐ | `seated-neck-stretch` | Seated Neck Stretch | Étirement de la nuque assis | Bodyweight |  | ✓ |
| 31 | ✅ | ☐ | `side-neck-tilt` | Side Neck Tilt (Hands on Hips) | Inclinaison latérale de la nuque (mains sur les hanches) | Bodyweight |  | ✓ |
| 32 | ✅ | ☐ | `hand-side-neck-stretch` | Side Neck Stretch (Hand Pull) | Étirement latéral de la nuque (main sur la tête) | Bodyweight |  | ✓ |
| 33 | ✅ | ☐ | `standing-side-neck-stretch` | Standing Side Neck Stretch | Étirement latéral de la nuque debout | Bodyweight |  | ✓ |
| 34 | ✅ | ☐ | `superman-floor-touch` | Prone Neck Lift (Superman) | Relevé de la tête allongé sur le ventre (superman) | Bodyweight |  | ✓ |
| 35 | ✅ | ☐ | `harness-lying-neck-extension` | Lying Neck Extension (Head Harness) | Extension de la nuque allongé (harnais) | Gym |  | ✓ |
| 36 | ✅ | ☐ | `plate-neck-extension` | Plate Neck Extension | Extension de la nuque avec disque | Gym |  | ✓ |
| 37 | ✅ | ☐ | `harness-lying-neck-flexion` | Lying Neck Flexion (Head Harness) | Flexion de la nuque allongé (harnais) | Gym |  | ✓ |
| 38 | ✅ | ☐ | `harness-lateral-neck-raise` | Lateral Neck Raise (Head Harness) | Relevé latéral de la tête (harnais) | Gym |  | ✓ |
| 39 | ✅ | ☐ | `standing-neck-harness-extension` | Standing Neck Extension (Head Harness) | Extension de la nuque debout (harnais) | Gym |  | ✓ |

### Cardio

Cardio · 18 exercises

| # | Photo | Video | id | English | French | Equipment | ★ | In app |
|---|---|---|---|---|---|---|---|---|
| 1 | ☐ | ☐ | `treadmill-walk` | Treadmill Walk | Marche sur tapis | Treadmill | ★ | ✓ |
| 2 | ☐ | ☐ | `incline-treadmill-walk` | Incline Treadmill Walk | Marche inclinée sur tapis | Treadmill | ★ |  |
| 3 | ☐ | ☐ | `treadmill-run` | Treadmill Run | Course sur tapis | Treadmill |  |  |
| 4 | ☐ | ☐ | `stationary-bike` | Stationary Bike | Vélo d’appartement | Bike | ★ | ✓ |
| 5 | ☐ | ☐ | `recumbent-bike` | Recumbent Bike | Vélo semi-allongé | Bike |  |  |
| 6 | ☐ | ☐ | `assault-bike` | Air Bike | Air bike | Bike |  |  |
| 7 | ☐ | ☐ | `elliptical` | Elliptical | Vélo elliptique | Elliptical | ★ |  |
| 8 | ☐ | ☐ | `stair-climber` | Stair Climber | Stepper (escalier) | Stair climber | ★ |  |
| 9 | ☐ | ☐ | `rowing-machine` | Rowing Machine | Rameur | Rower | ★ | ✓ |
| 10 | ☐ | ☐ | `ski-erg` | SkiErg | SkiErg | SkiErg |  |  |
| 11 | ☐ | ☐ | `jump-rope` | Jump Rope | Corde à sauter | Jump rope |  |  |
| 12 | ☐ | ☐ | `jumping-jacks` | Jumping Jacks | Jumping jacks | Bodyweight | ★ | ✓ |
| 13 | ☐ | ☐ | `high-knees` | High Knees | Montées de genoux | Bodyweight |  |  |
| 14 | ☐ | ☐ | `burpee` | Burpee | Burpee | Bodyweight |  | ✓ |
| 15 | ☐ | ☐ | `box-jump` | Box Jump | Saut sur box | Box |  |  |
| 16 | ☐ | ☐ | `battle-ropes` | Battle Ropes | Cordes ondulatoires | Battle ropes |  |  |
| 17 | ✅ | ✅ | `sled-push` | Sled Push | Poussée de traîneau | Sled |  | ✓ |
| 18 | ☐ | ☐ | `mountain-climber` | Mountain Climber | Mountain climber | Bodyweight |  | ✓ |
