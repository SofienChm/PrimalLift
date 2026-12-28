# Exercise guides: review

Draft how-to texts for the 475 exercises (steps, tips, secondary muscles) in English and French, written for beginners. They live in `assets/exercises/exercise_guides_v1.json` and are shown on each exercise page (Library tab, and the info button in the set logger).

**Status: draft, waiting for the owner's approval.** To fix an entry, tell Claude the exercise id and what to change, or edit the JSON file directly.

## Check these first

The name could mean more than one movement, or a choice was made. Compare with the exercise photo/video.

- **Reverse-Grip High Cable Row** (`reverse-grip-high-cable-row`): Written as a seated pull from a high pulley to the upper belly, palms up. Could also mean a palms-up pulldown.
- **Single-Arm Cable Row** (`single-arm-cable-row`): Seated or standing not specified; steps cover both.
- **Band Row** (`band-row`): Band setup not specified; steps offer looped around the feet (seated) or anchored at chest height.
- **Barbell Shrug** (`barbell-shrug`): Primary muscle is "back" in the seed; neck and forearms given as secondary.
- **Dumbbell Shrug** (`dumbbell-shrug`): Same as barbell shrug: primary "back", secondary neck and forearms.
- **Smith Machine Shrug** (`smith-shrug`): Same as barbell shrug: primary "back", secondary neck and forearms.
- **Standing Rope Lat Pushdown** (`standing-rope-lat-pushdown`): Written as a straight-arm rope pulldown; it may duplicate rope-straight-arm-pulldown.
- **Hyperextension (Hands Behind Head)** (`hyperextension`): Written for the 45° or horizontal back-extension bench.
- **Weighted Pull-up** (`weighted-pull-up`): Assumes a pull-up bar plus a dip belt or a dumbbell between the feet.
- **Machine T-Bar Row** (`machine-t-bar-row`): Machines differ; cues say "chest on the pad if there is one".
- **Behind-the-Body Cable Curl** (`bayesian-curl`): Written as one arm, low pulley, back to the machine, arm slightly behind the body.
- **Single-Arm High Cable Curl** (`high-cable-curl`): Written side-on to a pulley at shoulder height or above, curling toward the head.
- **Rope Hammer Preacher Curl** (`rope-hammer-preacher-curl`): Assumes a preacher bench in front of a low pulley with a rope.
- **Cable Curl** (`cable-curl`): Very close to cable-straight-bar-curl; written with a short bar.
- **Chin-Up** (`chin-up`): Primary muscle is biceps in the seed; back, forearms, shoulders as secondary.
- **Dumbbell Reverse Spider Curl** (`reverse-spider-curl`): Written as a palms-down spider curl, chest on an incline bench.
- **Dumbbell Preacher Curl** (`dumbbell-preacher-curl`): Kept general (one dumbbell); close to the single-arm and two-arm preacher entries.
- **One-Arm Curl Over Incline Bench** (`incline-bench-support-curl`): Written standing behind a steep incline bench, upper arm over the backrest.
- **EZ-Bar Spider Curl** (`ez-bar-spider-curl`): Written chest down on an incline bench (some gyms use the upright side of a preacher bench).
- **Machine Preacher Curl (Bar)** (`machine-bar-preacher-curl`): Written as a preacher machine with a straight bar.
- **Assisted Dip (Machine)** (`assisted-dip`): Counterweight machine: more weight = easier. Chest lean because the primary muscle is chest.
- **Reverse-Grip Dumbbell Press** (`reverse-grip-dumbbell-press`): Written on a flat bench, palms toward the head.
- **Decline Dumbbell Press** (`decline-dumbbell-press`): Written for a decline bench with leg pads.
- **Svend Press** (`svend-press`): Written standing, one or two plates squeezed between the palms.
- **Romanian Deadlift** (`romanian-deadlift`): Barbell version assumed.
- **Hip Thrust** (`hip-thrust`): Barbell version (upper back on a bench, bar padded), not the hip thrust machine.
- **Neck Flexion** (`neck-flexion`): Written as slow, small, unloaded head movements (mobility style). Confirm this is intended.
- **Neck Extension** (`neck-extension`): Same as neck flexion.
- **Triceps Pushdown** (`triceps-pushdown`): Works for a straight bar or a rope.
- **Leg Press (Variation 2)** (`leg-press-2`): Written as a 45° sled leg press with a hip-width stance, as in the photo.
- **Wide-Stance Leg Press (Variation 2)** (`wide-stance-leg-press-2`): Photo looks almost identical to wide-stance-leg-press; written as the same 45° sled press with slightly different wording.
- **Seated Leg Press (Variation 2)** (`seated-leg-press-2`): Written as a horizontal seated leg press; very close to seated-leg-press.
- **Leg Extension (Variation 2)** (`leg-extension-2`): Standard selectorized leg extension, effectively a duplicate of leg-extension-3.
- **Sissy Squat** (`sissy-squat`): Written as a bodyweight sissy squat holding a bench for support, as the photo shows, not on a sissy-squat machine.
- **Smith Machine Chair Squat** (`smith-chair-squat`): Written as a Smith squat with feet slightly in front of the bar, sitting back like onto a chair; photo does not show the bottom position.
- **Weighted Lunge Stretch** (`weighted-lunge-stretch`): Written as a kneeling hip-flexor/quad lunge stretch holding a plate, held 20–30 seconds.
- **Trap Bar Deadlift** (`trap-bar-deadlift`): Listed with quadriceps as primary; glutes, hamstrings and back given as secondary.
- **Cable Rear Drive** (`cable-rear-drive`): Written as a one-arm cross-body extension: pulley at shoulder height, standing side-on, straightening the arm out to the side from the opposite shoulder.
- **Single-Arm Pushdown** (`single-arm-pushdown`): Written with a palm-up grip to set it apart from the overhand one-arm pushdown, since the photo is nearly identical.
- **One-Arm Cable Extension** (`single-arm-cable-extension`): The photo looks like another one-arm pushdown facing the pulley; written with a neutral grip, may duplicate single-arm-pushdown.
- **Rope Overhead Cable Extension** (`rope-overhead-cable-extension`): The photo looks the same as overhead-cable-extension (rope, high pulley, leaning forward); likely a duplicate.
- **One-Arm Side Pushdown** (`single-arm-side-pushdown`): Written as a one-arm pushdown standing side-on, pulling the handle down and out across the body from the far side.
- **Cross-Body Cable Extension** (`cross-body-cable-extension`): Written as a two-handle pushdown from two high pulleys with the cables crossed, as the photo shows.
- **Standing Rope Pulldown** (`standing-rope-pulldown`): Unclear name for a forearms move; the photo shows a high-pulley rope held near the face, so it is written as a grip-focused rope pulldown.
- **Plate-Loaded Shoulder Press** (`plate-loaded-shoulder-press`): The photo shows a reclined, incline-style seat, so it may be closer to an incline press than a shoulder press.
- **Seated Military Press (Rack)** (`seated-military-press`): Near-duplicate of seated-barbell-overhead-press; the only difference in the photo is the rack with safety bars.
- **Hand Gripper** (`hand-gripper`): Equipment is 'gym' but a hand gripper is a small home tool; check whether it should show in home workouts.
- **Seated Cable Rear Delt Fly** (`seated-cable-rear-delt-fly`): The photo shows only one cable line, so the crossed-cables setup is my reading of it.
- **Machine Lateral Raise** (`machine-lateral-raise`): The photo shows the user seated facing the machine (chest to pad), so the setup says chest or back against the pad.
- **Lying Hamstring Stretch (Hands)** (`lying-hamstring-stretch`): Photo shows a knee pulled to the chest with the glute highlighted, which is more a glute stretch than a hamstring stretch; guide follows the photo.
- **Lying Hamstring Stretch (Leg Straight)** (`lying-hamstring-stretch-straight`): Photo shows the person lying flat with legs down (likely the start frame); guide assumes a straight-leg raise stretch.
- **Standing Hamstring Stretch** (`standing-hamstring-stretch`): Photo only shows a standing start position; guide assumes a standing forward fold toward the toes.
- **Suspension Leg Curl (Hips Up)** (`suspension-straight-hip-leg-curl`): Photo is nearly identical to suspension-leg-curl; guide assumes the hips stay lifted in a straight line throughout.
- **Cable-Assisted Nordic Curl** (`cable-assisted-nordic-curl`): Close to machine-nordic-curl (same cable station); guide assumes the pulley bar held behind the neck provides the assistance.
- **Sled Push** (`sled-push`): Photo is in the hamstrings folder but primaryMuscle is quadriceps; check the intended muscle group.
- **Standing Knee Raise (Arms Overhead)** (`standing-knee-raise`): Photo is in the hamstrings folder but primaryMuscle is abs; check the intended muscle group.
- **Stiff-Leg Deadlift** (`stiff-leg-deadlift`): Near-duplicate of straight-leg-deadlift; the two guides differ only in the bar-close-to-legs cue.
- **Plank Toe Tap** (`plank-toe-tap`): Photo shows only a straight-arm plank; the guide assumes the common version where the hips pike up and one hand touches the opposite foot.
- **Seated Side-to-Side Leg Raise** (`seated-side-to-side-leg-raise`): The dumbbell in the photo is read as an obstacle to lift the legs over, not a weight to hold; equipment 'dumbbells' may be unnecessary.
- **Weighted Captain’s Chair Leg Raise** (`weighted-captains-chair-leg-raise`): The guide assumes a dumbbell held between the feet; check the photo matches this loading method.
- **Lying Crunch Machine** (`machine-lying-crunch`): Photo shows a lying ab bench with handles by the head and knees over a pad; steps describe a lying crunch on that machine, please confirm.
- **Plate-Loaded Leg Raise Crunch** (`plate-loaded-crunch`): Name says leg raise crunch; the guide has the user curl the torso and lift the knees together, which is how the photo machine seems to work.
- **Seated Back Extension Machine** (`seated-back-extension-machine`): Primary muscle is back while the photo sits in the waist folder; kept as back with glutes and hamstrings as secondary.
- **Hanging Straight-Leg Hip Raise** (`hanging-straight-leg-hip-raise`): Name says straight legs but the photo shows a cable crossover frame with knees slightly bent; guide describes straight legs.
- **Kneeling Hip Flexor Stretch** (`kneeling-hip-flexor-stretch`): Stretches the hip flexors (front of the hip) but is filed under glutes; check the primary muscle.
- **Hip Adduction Machine (Inner Thigh)** (`hip-adduction-machine`): Works the inner thighs, not the glutes; primary muscle glutes may be misleading.
- **Neck Turn Stretch (Up and Down)** (`neck-turn-stretch`): Photo shows only a neutral standing pose; steps (turn, then look down and up) are inferred from the name.
- **Backward Neck Stretch** (`backward-neck-stretch`): Photo shows only a neutral standing pose, same as neck-turn-stretch; steps inferred from the name.
- **Hand-Assisted Neck Stretch** (`hand-assisted-neck-stretch`): Photo shows a hand at the chin; described as a hand-guided chin push-back, which is close to assisted-chin-tuck.
- **Front and Back Neck Stretch** (`front-back-neck-stretch`): Photo shows hands on the head; described as chin-to-chest then look-up holds, please confirm.
- **Neck Rotation (Foam Roller)** (`neck-foam-roll-rotation`): Photo is unclear about roller placement; described as head turns with the roller under the neck.
- **Prone Neck Lift (Superman)** (`superman-floor-touch`): Id says floor touch but the name is a prone neck lift; guide follows the name (head and upper chest lift).

## Chest (27)

### Bench Press / Développé couché
`bench-press` · also works: triceps, shoulders

**EN, steps**
1. Lie on the bench with your eyes under the bar and your feet flat on the floor.
2. Grip the bar a little wider than shoulder width and lift it off the rack.
3. Lower the bar slowly to the middle of your chest, elbows slightly tucked.
4. Breathe out and press the bar back up until your arms are straight.

**EN, tips**
- Keep your shoulder blades squeezed together and your back on the bench.
- Don’t bounce the bar off your chest; lower it under control.
- Use a spotter or safety bars when you lift heavier weights.

**FR, steps**
1. Allongez-vous sur le banc, les yeux sous la barre et les pieds à plat au sol.
2. Saisissez la barre un peu plus large que les épaules et sortez-la du support.
3. Descendez la barre lentement jusqu’au milieu de la poitrine, coudes légèrement rentrés.
4. Soufflez et poussez la barre vers le haut jusqu’à ce que les bras soient tendus.

**FR, tips**
- Gardez les omoplates serrées et le dos en contact avec le banc.
- Ne faites pas rebondir la barre sur la poitrine ; contrôlez la descente.
- Faites-vous assurer ou utilisez les barres de sécurité quand la charge est lourde.

### Incline Dumbbell Press / Développé incliné haltères
`incline-dumbbell-press` · also works: shoulders, triceps

**EN, steps**
1. Set the bench to a low incline and sit back with a dumbbell in each hand.
2. Hold the dumbbells at chest level, palms facing forward, feet flat on the floor.
3. Breathe out and press the dumbbells up until your arms are straight above your chest.
4. Lower them slowly back to the sides of your upper chest.

**EN, tips**
- Keep the incline low; a very steep bench shifts the work to your shoulders.
- Don’t let your elbows flare straight out; keep them slightly below shoulder level.
- Control the dumbbells on the way down instead of letting them drop.

**FR, steps**
1. Réglez le banc sur une légère inclinaison et asseyez-vous avec un haltère dans chaque main.
2. Tenez les haltères au niveau de la poitrine, paumes vers l’avant, pieds à plat au sol.
3. Soufflez et poussez les haltères vers le haut jusqu’à tendre les bras au-dessus de la poitrine.
4. Redescendez-les lentement sur les côtés du haut de la poitrine.

**FR, tips**
- Gardez une inclinaison faible ; un banc trop redressé fait travailler surtout les épaules.
- N’ouvrez pas les coudes à l’horizontale ; gardez-les un peu sous la ligne des épaules.
- Contrôlez la descente des haltères au lieu de les laisser tomber.

### Machine Fly / Écarté à la machine
`machine-fly` · also works: shoulders

**EN, steps**
1. Adjust the seat so the handles are at chest height and sit with your back against the pad.
2. Grab the handles with a slight bend in your elbows.
3. Bring the handles together in front of your chest in a wide arc.
4. Squeeze briefly, then open your arms slowly back to the start.

**EN, tips**
- Keep the same slight elbow bend all the way; don’t turn it into a press.
- Only open as far as feels comfortable for your shoulders.
- Keep your back and head against the pad.

**FR, steps**
1. Réglez le siège pour que les poignées soient à hauteur de poitrine et calez le dos contre le dossier.
2. Saisissez les poignées, coudes légèrement fléchis.
3. Rapprochez les poignées devant la poitrine en décrivant un grand arc de cercle.
4. Serrez un instant, puis rouvrez lentement les bras jusqu’à la position de départ.

**FR, tips**
- Gardez la même légère flexion des coudes tout le long ; ne transformez pas le mouvement en développé.
- N’ouvrez les bras que jusqu’où vos épaules restent à l’aise.
- Gardez le dos et la tête contre le dossier.

### Push-up / Pompes
`push-up` · also works: triceps, shoulders, abs

**EN, steps**
1. Place your hands on the floor a little wider than your shoulders, legs straight behind you.
2. Make a straight line from your head to your heels.
3. Bend your elbows and lower your chest close to the floor.
4. Breathe out and push the floor away until your arms are straight.

**EN, tips**
- Tighten your stomach and glutes so your hips don’t sag.
- Keep your elbows at about 45 degrees from your body, not flared out wide.
- If full push-ups are too hard, start with knee or incline push-ups.

**FR, steps**
1. Placez les mains au sol un peu plus large que les épaules, jambes tendues derrière vous.
2. Alignez la tête, le dos et les talons.
3. Pliez les coudes et descendez la poitrine près du sol.
4. Soufflez et repoussez le sol jusqu’à tendre les bras.

**FR, tips**
- Contractez le ventre et les fessiers pour que les hanches ne s’affaissent pas.
- Gardez les coudes à environ 45 degrés du corps, pas grands ouverts.
- Si les pompes complètes sont trop dures, commencez par les pompes sur les genoux ou inclinées.

### Knee Push-Up / Pompe sur les genoux
`knee-push-up` · also works: triceps, shoulders, abs

**EN, steps**
1. Kneel on the floor and place your hands a little wider than your shoulders.
2. Walk your hands forward so your body forms a straight line from head to knees.
3. Bend your elbows and lower your chest toward the floor.
4. Breathe out and push back up until your arms are straight.

**EN, tips**
- Keep your hips in line with your back; don’t stick your bottom up in the air.
- Put a cushion or mat under your knees if the floor is hard.
- Lower all the way with control before pushing back up.

**FR, steps**
1. Mettez-vous à genoux et placez les mains un peu plus large que les épaules.
2. Avancez les mains pour aligner la tête, le dos et les genoux.
3. Pliez les coudes et descendez la poitrine vers le sol.
4. Soufflez et remontez jusqu’à tendre les bras.

**FR, tips**
- Gardez les hanches dans l’alignement du dos ; ne levez pas les fesses.
- Placez un coussin ou un tapis sous les genoux si le sol est dur.
- Descendez complètement et avec contrôle avant de remonter.

### Dumbbell Floor Press / Développé au sol haltères
`dumbbell-floor-press` · also works: triceps, shoulders

**EN, steps**
1. Lie on your back on the floor, knees bent, a dumbbell in each hand.
2. Rest your upper arms on the floor, dumbbells above your chest, palms facing forward.
3. Breathe out and press the dumbbells up until your arms are straight.
4. Lower them slowly until your upper arms lightly touch the floor.

**EN, tips**
- Let your arms touch the floor softly; don’t bang your elbows down.
- Keep your elbows at about 45 degrees from your body.
- Keep your wrists straight, stacked above your elbows.

**FR, steps**
1. Allongez-vous sur le dos au sol, genoux fléchis, un haltère dans chaque main.
2. Posez le haut des bras au sol, haltères au-dessus de la poitrine, paumes vers l’avant.
3. Soufflez et poussez les haltères vers le haut jusqu’à tendre les bras.
4. Redescendez lentement jusqu’à ce que le haut des bras touche légèrement le sol.

**FR, tips**
- Laissez les bras toucher le sol en douceur ; ne cognez pas les coudes.
- Gardez les coudes à environ 45 degrés du corps.
- Gardez les poignets droits, alignés au-dessus des coudes.

### Incline Push-Up / Pompe inclinée
`incline-push-up` · also works: triceps, shoulders, abs

**EN, steps**
1. Place your hands on the edge of a bench or chair, a little wider than your shoulders.
2. Step your feet back so your body forms a straight line from head to heels.
3. Bend your elbows and lower your chest toward the edge.
4. Breathe out and push back up until your arms are straight.

**EN, tips**
- Make sure the bench or chair is stable and won’t slide.
- Keep your stomach tight so your hips don’t sag.
- The higher your hands, the easier it is; go lower as you get stronger.

**FR, steps**
1. Posez les mains sur le bord d’un banc ou d’une chaise, un peu plus large que les épaules.
2. Reculez les pieds pour aligner la tête, le dos et les talons.
3. Pliez les coudes et descendez la poitrine vers le bord.
4. Soufflez et remontez jusqu’à tendre les bras.

**FR, tips**
- Vérifiez que le banc ou la chaise est stable et ne glisse pas.
- Gardez le ventre serré pour que les hanches ne s’affaissent pas.
- Plus les mains sont hautes, plus c’est facile ; descendez le support en progressant.

### Dumbbell Bench Press / Développé couché haltères
`dumbbell-bench-press` · also works: triceps, shoulders

**EN, steps**
1. Lie on a flat bench with a dumbbell in each hand, feet flat on the floor.
2. Hold the dumbbells at the sides of your chest, palms facing forward.
3. Breathe out and press the dumbbells up until your arms are straight.
4. Lower them slowly back to the sides of your chest.

**EN, tips**
- Keep your shoulder blades squeezed together and your back on the bench.
- Don’t let the dumbbells drift too far apart at the bottom; stay in control.
- Keep your wrists straight, stacked above your elbows.

**FR, steps**
1. Allongez-vous sur un banc plat, un haltère dans chaque main, pieds à plat au sol.
2. Tenez les haltères sur les côtés de la poitrine, paumes vers l’avant.
3. Soufflez et poussez les haltères vers le haut jusqu’à tendre les bras.
4. Redescendez-les lentement sur les côtés de la poitrine.

**FR, tips**
- Gardez les omoplates serrées et le dos en contact avec le banc.
- Ne laissez pas les haltères s’écarter trop en bas ; restez en contrôle.
- Gardez les poignets droits, alignés au-dessus des coudes.

### Incline Barbell Bench Press / Développé incliné barre
`incline-bench-press` · also works: shoulders, triceps

**EN, steps**
1. Lie on the incline bench with your eyes under the bar and your feet flat on the floor.
2. Grip the bar a little wider than shoulder width and lift it off the rack.
3. Lower the bar slowly to your upper chest, just below the collarbones.
4. Breathe out and press the bar back up until your arms are straight.

**EN, tips**
- Keep your back against the bench; don’t arch up to move more weight.
- Don’t bounce the bar off your chest; lower it under control.
- Use a spotter or safety bars when you lift heavier weights.

**FR, steps**
1. Allongez-vous sur le banc incliné, les yeux sous la barre et les pieds à plat au sol.
2. Saisissez la barre un peu plus large que les épaules et sortez-la du support.
3. Descendez lentement la barre vers le haut de la poitrine, juste sous les clavicules.
4. Soufflez et poussez la barre vers le haut jusqu’à tendre les bras.

**FR, tips**
- Gardez le dos contre le banc ; ne cambrez pas pour soulever plus lourd.
- Ne faites pas rebondir la barre sur la poitrine ; contrôlez la descente.
- Faites-vous assurer ou utilisez les barres de sécurité quand la charge est lourde.

### Dumbbell Fly / Écarté couché haltères
`dumbbell-fly` · also works: shoulders

**EN, steps**
1. Lie on a flat bench and hold the dumbbells above your chest, palms facing each other.
2. Bend your elbows slightly and keep that bend throughout.
3. Open your arms wide in an arc until you feel a stretch in your chest.
4. Bring the dumbbells back together above your chest along the same arc.

**EN, tips**
- Use lighter dumbbells than for presses; this is not a strength lift.
- Don’t lower your arms past the level of your body.
- Don’t bend your elbows more to push the weight up; keep it a hugging motion.

**FR, steps**
1. Allongez-vous sur un banc plat, haltères au-dessus de la poitrine, paumes face à face.
2. Fléchissez légèrement les coudes et gardez cette flexion tout le long.
3. Ouvrez les bras en arc de cercle jusqu’à sentir un étirement dans la poitrine.
4. Ramenez les haltères au-dessus de la poitrine en suivant le même arc.

**FR, tips**
- Prenez des haltères plus légers que pour le développé ; ce n’est pas un exercice de force.
- Ne descendez pas les bras plus bas que le niveau du corps.
- Ne pliez pas davantage les coudes pour pousser ; gardez un geste d’étreinte.

### Low-to-High Cable Fly / Écarté poulie basse vers le haut
`low-cable-fly` · also works: shoulders

**EN, steps**
1. Set both pulleys at the lowest position and grab a handle in each hand.
2. Step forward between the pulleys, arms down and slightly behind you, elbows slightly bent.
3. Bring your hands up and together in front of your upper chest.
4. Lower your arms slowly back down along the same path.

**EN, tips**
- Keep your elbows slightly bent and fixed; the movement comes from the shoulders.
- Don’t lean back or swing your body to lift the weight.
- Stop at chin height; lifting higher moves the work to your shoulders.

**FR, steps**
1. Réglez les deux poulies en position basse et saisissez une poignée dans chaque main.
2. Avancez d’un pas entre les poulies, bras vers le bas et un peu en arrière, coudes légèrement fléchis.
3. Montez les mains et rapprochez-les devant le haut de la poitrine.
4. Redescendez lentement les bras en suivant le même trajet.

**FR, tips**
- Gardez les coudes légèrement fléchis et fixes ; le mouvement part des épaules.
- Ne vous penchez pas en arrière et ne balancez pas le corps pour monter la charge.
- Arrêtez-vous à hauteur du menton ; plus haut, ce sont les épaules qui travaillent.

### Cable Crossover / Écarté à la poulie vis-à-vis
`cable-crossover` · also works: shoulders

**EN, steps**
1. Set both pulleys high and grab a handle in each hand.
2. Step forward into a split stance and lean slightly forward, elbows slightly bent.
3. Pull the handles down and together in front of your hips or lower chest.
4. Let your arms open slowly back up to the start.

**EN, tips**
- Keep the same slight elbow bend; don’t turn it into a pushing movement.
- Keep your chest up and your back flat; don’t hunch over.
- Control the return instead of letting the cables pull your arms back.

**FR, steps**
1. Réglez les deux poulies en position haute et saisissez une poignée dans chaque main.
2. Avancez d’un pas, un pied devant l’autre, buste légèrement penché, coudes légèrement fléchis.
3. Tirez les poignées vers le bas et rapprochez-les devant les hanches ou le bas de la poitrine.
4. Laissez les bras remonter lentement jusqu’à la position de départ.

**FR, tips**
- Gardez la même légère flexion des coudes ; ne transformez pas le geste en poussée.
- Gardez la poitrine sortie et le dos droit ; ne vous voûtez pas.
- Contrôlez le retour au lieu de laisser les câbles tirer vos bras en arrière.

### Assisted Dip (Machine) / Dips assistés à la machine
`assisted-dip` · also works: triceps, shoulders

**EN, steps**
1. Choose the assistance weight; more weight on the stack makes the dip easier.
2. Grip the handles, step or kneel on the pad, and straighten your arms.
3. Lean your chest slightly forward and bend your elbows to lower your body.
4. Stop when your upper arms are about level with the floor, then push back up.

**EN, tips**
- Keep your shoulders down, away from your ears.
- Don’t drop too low; go only as deep as feels comfortable for your shoulders.
- Move slowly; don’t let the pad bounce you back up.

**FR, steps**
1. Choisissez la charge d’assistance ; plus la charge est lourde, plus les dips sont faciles.
2. Saisissez les poignées, montez ou agenouillez-vous sur le support et tendez les bras.
3. Penchez légèrement le buste vers l’avant et pliez les coudes pour descendre.
4. Arrêtez-vous quand le haut des bras est à peu près parallèle au sol, puis remontez.

**FR, tips**
- Gardez les épaules basses, loin des oreilles.
- Ne descendez pas trop bas ; allez seulement jusqu’où vos épaules restent à l’aise.
- Bougez lentement ; ne laissez pas le support vous faire rebondir.

### Standing Cable Fly / Écarté poulie debout
`cable-middle-fly` · also works: shoulders

**EN, steps**
1. Set both pulleys at chest height and grab a handle in each hand.
2. Step forward into a split stance, arms out to the sides, elbows slightly bent.
3. Bring the handles together in front of your chest in a wide arc.
4. Open your arms slowly back to the start.

**EN, tips**
- Keep the same slight elbow bend all the way through.
- Stand tall; don’t lean or twist your body to pull the weight.
- Only open as far as feels comfortable for your shoulders.

**FR, steps**
1. Réglez les deux poulies à hauteur de poitrine et saisissez une poignée dans chaque main.
2. Avancez d’un pas, un pied devant l’autre, bras ouverts sur les côtés, coudes légèrement fléchis.
3. Rapprochez les poignées devant la poitrine en décrivant un grand arc de cercle.
4. Rouvrez lentement les bras jusqu’à la position de départ.

**FR, tips**
- Gardez la même légère flexion des coudes tout le long.
- Restez droit ; ne vous penchez pas et ne tournez pas le buste pour tirer.
- N’ouvrez les bras que jusqu’où vos épaules restent à l’aise.

### Seated Cable Chest Press / Développé pectoraux assis à la poulie
`seated-cable-chest-press` · also works: triceps, shoulders

**EN, steps**
1. Sit with your back against the pad and the handles at chest height.
2. Grab the handles with your elbows bent and hands beside your chest.
3. Breathe out and push the handles forward until your arms are almost straight.
4. Bring them back slowly until your hands are beside your chest again.

**EN, tips**
- Keep your back against the pad; don’t lean forward to push.
- Keep your shoulders down and relaxed, away from your ears.
- Control the return instead of letting the cables pull your arms back.

**FR, steps**
1. Asseyez-vous le dos contre le dossier, poignées à hauteur de poitrine.
2. Saisissez les poignées, coudes fléchis, mains à côté de la poitrine.
3. Soufflez et poussez les poignées vers l’avant jusqu’à presque tendre les bras.
4. Revenez lentement jusqu’à ce que les mains soient de nouveau à côté de la poitrine.

**FR, tips**
- Gardez le dos contre le dossier ; ne vous penchez pas en avant pour pousser.
- Gardez les épaules basses et relâchées, loin des oreilles.
- Contrôlez le retour au lieu de laisser les câbles tirer vos bras en arrière.

### Decline Dumbbell Press / Développé décliné haltères
`decline-dumbbell-press` · also works: triceps, shoulders

**EN, steps**
1. Hook your legs under the pads of a decline bench and lie back, a dumbbell in each hand.
2. Hold the dumbbells at the sides of your lower chest, palms facing forward.
3. Breathe out and press the dumbbells up until your arms are straight.
4. Lower them slowly back to the sides of your lower chest.

**EN, tips**
- Get into position carefully; holding the dumbbells close to your chest helps.
- Keep your elbows at about 45 degrees from your body.
- Sit up slowly at the end of the set; your head is lower than your hips.

**FR, steps**
1. Calez les jambes sous les boudins d’un banc décliné et allongez-vous, un haltère dans chaque main.
2. Tenez les haltères sur les côtés du bas de la poitrine, paumes vers l’avant.
3. Soufflez et poussez les haltères vers le haut jusqu’à tendre les bras.
4. Redescendez-les lentement sur les côtés du bas de la poitrine.

**FR, tips**
- Installez-vous prudemment ; tenir les haltères contre la poitrine aide.
- Gardez les coudes à environ 45 degrés du corps.
- Relevez-vous lentement à la fin de la série ; votre tête est plus basse que vos hanches.

### Incline Dumbbell Fly / Écarté incliné haltères
`incline-dumbbell-fly` · also works: shoulders

**EN, steps**
1. Set the bench to a low incline and hold the dumbbells above your chest, palms facing each other.
2. Bend your elbows slightly and keep that bend throughout.
3. Open your arms wide in an arc until you feel a stretch in your chest.
4. Bring the dumbbells back together above your chest along the same arc.

**EN, tips**
- Use lighter dumbbells than for presses; control matters more than weight.
- Don’t lower your arms past the level of your body.
- Keep your back and head on the bench throughout.

**FR, steps**
1. Réglez le banc sur une légère inclinaison, haltères au-dessus de la poitrine, paumes face à face.
2. Fléchissez légèrement les coudes et gardez cette flexion tout le long.
3. Ouvrez les bras en arc de cercle jusqu’à sentir un étirement dans la poitrine.
4. Ramenez les haltères au-dessus de la poitrine en suivant le même arc.

**FR, tips**
- Prenez des haltères plus légers que pour le développé ; le contrôle compte plus que la charge.
- Ne descendez pas les bras plus bas que le niveau du corps.
- Gardez le dos et la tête sur le banc tout le long.

### Dumbbell Pullover / Pull-over haltère
`dumbbell-pullover` · also works: back, triceps

**EN, steps**
1. Lie on a flat bench and hold one dumbbell with both hands above your chest.
2. Keep your elbows slightly bent and your feet flat on the floor.
3. Lower the dumbbell slowly behind your head in an arc until your arms are near ear level.
4. Breathe out and bring the dumbbell back over your chest along the same arc.

**EN, tips**
- Hold the dumbbell firmly by the top plate so it can’t slip.
- Don’t arch your lower back as the weight goes behind your head.
- Start light and only lower as far as feels comfortable for your shoulders.

**FR, steps**
1. Allongez-vous sur un banc plat et tenez un haltère à deux mains au-dessus de la poitrine.
2. Gardez les coudes légèrement fléchis et les pieds à plat au sol.
3. Descendez lentement l’haltère derrière la tête en arc de cercle, bras près des oreilles.
4. Soufflez et ramenez l’haltère au-dessus de la poitrine en suivant le même arc.

**FR, tips**
- Tenez fermement l’haltère par le disque supérieur pour qu’il ne glisse pas.
- Ne cambrez pas le bas du dos quand la charge passe derrière la tête.
- Commencez léger et ne descendez que jusqu’où vos épaules restent à l’aise.

### Reverse-Grip Dumbbell Press / Développé haltères prise inversée
`reverse-grip-dumbbell-press` · also works: triceps, shoulders

**EN, steps**
1. Lie on a flat bench with a dumbbell in each hand, palms facing toward your head.
2. Hold the dumbbells above your lower chest, elbows close to your sides.
3. Lower the dumbbells slowly to your lower chest, keeping your elbows tucked.
4. Breathe out and press them back up until your arms are straight.

**EN, tips**
- Start lighter than your normal press; this grip feels less stable at first.
- Keep your wrists straight; don’t let them bend back.
- Keep your elbows close to your body; don’t let them flare out.

**FR, steps**
1. Allongez-vous sur un banc plat, un haltère dans chaque main, paumes tournées vers votre tête.
2. Tenez les haltères au-dessus du bas de la poitrine, coudes près du corps.
3. Descendez lentement les haltères vers le bas de la poitrine en gardant les coudes serrés.
4. Soufflez et poussez-les vers le haut jusqu’à tendre les bras.

**FR, tips**
- Commencez plus léger qu’au développé classique ; cette prise est moins stable au début.
- Gardez les poignets droits ; ne les laissez pas se casser vers l’arrière.
- Gardez les coudes près du corps ; ne les écartez pas.

### Dumbbell Squeeze Press / Développé serré haltères
`dumbbell-squeeze-press` · also works: triceps, shoulders

**EN, steps**
1. Lie on a flat bench and hold the dumbbells together above your chest, palms facing each other.
2. Press the dumbbells firmly against each other.
3. Keep squeezing and lower them slowly to your chest.
4. Breathe out and press them back up, still pushing them together.

**EN, tips**
- Never let the dumbbells separate during the set; the squeeze is the point.
- Use lighter dumbbells than for a normal press.
- Keep your elbows close to your body.

**FR, steps**
1. Allongez-vous sur un banc plat, haltères collés au-dessus de la poitrine, paumes face à face.
2. Serrez fermement les haltères l’un contre l’autre.
3. Continuez à serrer et descendez-les lentement vers la poitrine.
4. Soufflez et remontez-les en les gardant serrés l’un contre l’autre.

**FR, tips**
- Ne laissez jamais les haltères se séparer pendant la série ; tout l’intérêt est dans la pression.
- Prenez des haltères plus légers que pour un développé classique.
- Gardez les coudes près du corps.

### Plate-Loaded Chest Press / Développé pectoraux machine à disques
`plate-loaded-chest-press` · also works: triceps, shoulders

**EN, steps**
1. Load the same plates on both sides and adjust the seat so the handles are at chest height.
2. Sit with your back against the pad and grab the handles.
3. Breathe out and push the handles forward until your arms are almost straight.
4. Bring them back slowly until your hands are near your chest.

**EN, tips**
- Keep your back and head against the pad throughout.
- Don’t lock your elbows hard at the end of the push.
- Control the way back instead of letting the weight drop.

**FR, steps**
1. Chargez les mêmes disques des deux côtés et réglez le siège pour que les poignées soient à hauteur de poitrine.
2. Asseyez-vous le dos contre le dossier et saisissez les poignées.
3. Soufflez et poussez les poignées vers l’avant jusqu’à presque tendre les bras.
4. Revenez lentement jusqu’à ce que les mains soient près de la poitrine.

**FR, tips**
- Gardez le dos et la tête contre le dossier tout le long.
- Ne verrouillez pas brutalement les coudes en fin de poussée.
- Contrôlez le retour au lieu de laisser la charge retomber.

### Machine Chest Press / Développé pectoraux à la machine
`machine-chest-press` · also works: triceps, shoulders

**EN, steps**
1. Adjust the seat so the handles are at chest height.
2. Sit with your back against the pad and grab the handles.
3. Breathe out and push the handles forward until your arms are almost straight.
4. Bring them back slowly until your hands are near your chest.

**EN, tips**
- Keep your back against the pad; don’t lean forward to push.
- Keep your shoulders down, away from your ears.
- Control the way back instead of letting the weight stack slam.

**FR, steps**
1. Réglez le siège pour que les poignées soient à hauteur de poitrine.
2. Asseyez-vous le dos contre le dossier et saisissez les poignées.
3. Soufflez et poussez les poignées vers l’avant jusqu’à presque tendre les bras.
4. Revenez lentement jusqu’à ce que les mains soient près de la poitrine.

**FR, tips**
- Gardez le dos contre le dossier ; ne vous penchez pas en avant pour pousser.
- Gardez les épaules basses, loin des oreilles.
- Contrôlez le retour au lieu de laisser les plaques claquer.

### Decline Machine Press / Développé décliné à la machine
`decline-machine-press` · also works: triceps, shoulders

**EN, steps**
1. Adjust the seat so the handles line up with your lower chest.
2. Sit with your back against the pad and grab the handles.
3. Breathe out and push the handles forward and slightly down until your arms are almost straight.
4. Bring them back slowly to the start.

**EN, tips**
- Keep your back against the pad throughout.
- Don’t lock your elbows hard at the end of the push.
- Control the way back instead of letting the weight drop.

**FR, steps**
1. Réglez le siège pour que les poignées soient alignées avec le bas de la poitrine.
2. Asseyez-vous le dos contre le dossier et saisissez les poignées.
3. Soufflez et poussez les poignées vers l’avant et légèrement vers le bas jusqu’à presque tendre les bras.
4. Revenez lentement à la position de départ.

**FR, tips**
- Gardez le dos contre le dossier tout le long.
- Ne verrouillez pas brutalement les coudes en fin de poussée.
- Contrôlez le retour au lieu de laisser la charge retomber.

### Pec Deck Fly / Pec deck
`pec-deck-fly` · also works: shoulders

**EN, steps**
1. Adjust the seat so your arms are at chest height and sit with your back against the pad.
2. Place your forearms on the pads or grab the handles, elbows slightly bent.
3. Bring the pads together in front of your chest.
4. Squeeze briefly, then let your arms open slowly back to the start.

**EN, tips**
- Keep your back and head against the pad; don’t lean forward.
- Only open as far as feels comfortable for your shoulders.
- Move slowly; don’t let the weight pull your arms back fast.

**FR, steps**
1. Réglez le siège pour que les bras soient à hauteur de poitrine et calez le dos contre le dossier.
2. Placez les avant-bras sur les coussins ou saisissez les poignées, coudes légèrement fléchis.
3. Rapprochez les coussins devant la poitrine.
4. Serrez un instant, puis laissez les bras se rouvrir lentement jusqu’au départ.

**FR, tips**
- Gardez le dos et la tête contre le dossier ; ne vous penchez pas en avant.
- N’ouvrez les bras que jusqu’où vos épaules restent à l’aise.
- Bougez lentement ; ne laissez pas la charge ramener vos bras trop vite.

### Incline Machine Press / Développé incliné à la machine
`incline-machine-press` · also works: shoulders, triceps

**EN, steps**
1. Adjust the seat so the handles line up with your upper chest.
2. Sit with your back against the pad and grab the handles.
3. Breathe out and push the handles forward and up until your arms are almost straight.
4. Bring them back slowly to the start.

**EN, tips**
- Keep your back against the pad; don’t arch to push more weight.
- Keep your shoulders down, away from your ears.
- Control the way back instead of letting the weight drop.

**FR, steps**
1. Réglez le siège pour que les poignées soient alignées avec le haut de la poitrine.
2. Asseyez-vous le dos contre le dossier et saisissez les poignées.
3. Soufflez et poussez les poignées vers l’avant et le haut jusqu’à presque tendre les bras.
4. Revenez lentement à la position de départ.

**FR, tips**
- Gardez le dos contre le dossier ; ne cambrez pas pour pousser plus lourd.
- Gardez les épaules basses, loin des oreilles.
- Contrôlez le retour au lieu de laisser la charge retomber.

### Smith Machine Bench Press / Développé couché à la Smith
`smith-bench-press` · also works: triceps, shoulders

**EN, steps**
1. Place a flat bench under the Smith bar so the bar is over your mid-chest.
2. Lie down, grip the bar a little wider than your shoulders, and twist it to unhook it.
3. Lower the bar slowly to the middle of your chest.
4. Breathe out and press it back up, then twist the bar to hook it back.

**EN, tips**
- Set the safety stops just below your chest before you start.
- Check the bench position first; the bar only moves straight up and down.
- Don’t bounce the bar off your chest; lower it under control.

**FR, steps**
1. Placez un banc plat sous la barre de la Smith pour qu’elle soit au-dessus du milieu de la poitrine.
2. Allongez-vous, saisissez la barre un peu plus large que les épaules et tournez-la pour la décrocher.
3. Descendez lentement la barre jusqu’au milieu de la poitrine.
4. Soufflez et poussez-la vers le haut, puis tournez la barre pour la raccrocher.

**FR, tips**
- Réglez les butées de sécurité juste sous le niveau de la poitrine avant de commencer.
- Vérifiez d’abord la position du banc ; la barre monte et descend uniquement en ligne droite.
- Ne faites pas rebondir la barre sur la poitrine ; contrôlez la descente.

### Svend Press / Svend press (disque)
`svend-press` · also works: shoulders, triceps

**EN, steps**
1. Stand tall and hold one or two weight plates between your palms at chest height.
2. Squeeze the plates hard between your hands.
3. Keep squeezing and push the plates straight out in front of you until your arms are straight.
4. Bring them back slowly to your chest, still squeezing.

**EN, tips**
- Start with light plates; the squeeze matters more than the weight.
- Keep your shoulders down and your back straight; don’t lean back.
- Keep the plates at chest height; don’t let them drift down.

**FR, steps**
1. Tenez-vous droit et serrez un ou deux disques entre les paumes, à hauteur de poitrine.
2. Pressez fortement les disques entre vos mains.
3. Continuez à presser et poussez les disques droit devant vous jusqu’à tendre les bras.
4. Ramenez-les lentement vers la poitrine en continuant à presser.

**FR, tips**
- Commencez avec des disques légers ; la pression compte plus que la charge.
- Gardez les épaules basses et le dos droit ; ne vous penchez pas en arrière.
- Gardez les disques à hauteur de poitrine ; ne les laissez pas descendre.

## Back (51)

### Lat Pulldown / Tirage vertical
`lat-pulldown` · also works: biceps, shoulders, forearms

**EN, steps**
1. Sit facing the machine and set the thigh pad so your legs are held firmly.
2. Grab the bar a little wider than shoulder width, palms facing away from you.
3. Lean back slightly and pull the bar down to your upper chest, leading with your elbows.
4. Slowly let the bar rise until your arms are straight again.

**EN, tips**
- Pull your shoulders down and back before you bend your arms.
- Don’t swing your body back to move the weight; choose a load you can control.
- Never pull the bar behind your neck; bring it to the front of your chest.

**FR, steps**
1. Asseyez-vous face à la machine et réglez le boudin pour bien bloquer vos cuisses.
2. Saisissez la barre un peu plus large que les épaules, paumes vers l’avant.
3. Inclinez-vous légèrement en arrière et tirez la barre vers le haut de la poitrine en menant avec les coudes.
4. Laissez remonter la barre lentement jusqu’à avoir les bras tendus.

**FR, tips**
- Abaissez et serrez les épaules avant de plier les bras.
- Ne basculez pas le buste pour déplacer la charge ; choisissez un poids que vous contrôlez.
- Ne tirez jamais la barre derrière la nuque ; amenez-la devant la poitrine.

### Seated Cable Row / Tirage horizontal assis
`seated-cable-row` · also works: biceps, shoulders, forearms

**EN, steps**
1. Sit on the bench with your feet on the platform and knees slightly bent.
2. Grab the handle with straight arms, chest up and back straight.
3. Pull the handle toward your belly, squeezing your shoulder blades together.
4. Slowly straighten your arms to return, without rounding your back.

**EN, tips**
- Keep your torso still; don’t rock back and forth to move the weight.
- Keep your elbows close to your body as you pull.
- Breathe out as you pull, breathe in as you return.

**FR, steps**
1. Asseyez-vous sur le banc, pieds sur les cale-pieds et genoux légèrement fléchis.
2. Saisissez la poignée bras tendus, poitrine sortie et dos droit.
3. Tirez la poignée vers le ventre en serrant les omoplates.
4. Tendez lentement les bras pour revenir, sans arrondir le dos.

**FR, tips**
- Gardez le buste immobile ; ne vous balancez pas pour déplacer la charge.
- Gardez les coudes près du corps pendant le tirage.
- Expirez en tirant, inspirez en revenant.

### Pull-up / Tractions
`pull-up` · also works: biceps, forearms, shoulders

**EN, steps**
1. Grab the bar a little wider than shoulder width, palms facing away from you.
2. Hang with straight arms and pull your shoulders slightly down.
3. Pull yourself up until your chin passes the bar, leading with your chest.
4. Lower yourself slowly until your arms are straight again.

**EN, tips**
- Avoid swinging or kicking your legs to get up.
- Go all the way down on each rep instead of doing half reps.
- If you can’t do one yet, start with the assisted pull-up machine or a band.

**FR, steps**
1. Saisissez la barre un peu plus large que les épaules, paumes vers l’avant.
2. Suspendez-vous bras tendus et abaissez légèrement les épaules.
3. Tirez-vous vers le haut jusqu’à passer le menton au-dessus de la barre, poitrine en avant.
4. Redescendez lentement jusqu’à avoir les bras tendus.

**FR, tips**
- Évitez de vous balancer ou de donner des coups de jambes pour monter.
- Redescendez complètement à chaque répétition plutôt que de faire des demi-répétitions.
- Si vous n’y arrivez pas encore, commencez par la machine d’assistance ou un élastique.

### Superman / Superman
`superman` · also works: glutes, hamstrings, shoulders

**EN, steps**
1. Lie face down on a mat with your arms stretched out in front of you.
2. Keep your head in line with your body, looking at the floor.
3. Lift your arms, chest and legs a few centimetres off the floor at the same time.
4. Hold for a moment, then lower everything slowly back to the floor.

**EN, tips**
- Lift only a little; a small, controlled movement is enough.
- Don’t throw your head back; keep your neck relaxed.
- Squeeze your glutes to help lift your legs.

**FR, steps**
1. Allongez-vous sur le ventre sur un tapis, bras tendus devant vous.
2. Gardez la tête dans l’alignement du corps, regard vers le sol.
3. Décollez en même temps les bras, la poitrine et les jambes de quelques centimètres.
4. Tenez un instant, puis reposez tout lentement au sol.

**FR, tips**
- Montez seulement un peu ; un petit mouvement contrôlé suffit.
- Ne rejetez pas la tête en arrière ; gardez la nuque détendue.
- Contractez les fessiers pour aider à lever les jambes.

### Dumbbell Row / Rowing haltère
`dumbbell-row` · also works: biceps, shoulders, forearms

**EN, steps**
1. Place one knee and the same-side hand on a bench, back flat.
2. Hold a dumbbell in the other hand, arm hanging straight down.
3. Pull the dumbbell toward your hip, keeping your elbow close to your body.
4. Lower it slowly until your arm is straight, then switch sides after your set.

**EN, tips**
- Keep your back flat; don’t round it to lift more.
- Don’t twist your torso to swing the weight up.
- Breathe out as you pull, breathe in as you lower.

**FR, steps**
1. Posez un genou et la main du même côté sur un banc, dos plat.
2. Tenez un haltère dans l’autre main, bras tendu vers le sol.
3. Tirez l’haltère vers la hanche en gardant le coude près du corps.
4. Redescendez lentement jusqu’au bras tendu, puis changez de côté après la série.

**FR, tips**
- Gardez le dos plat ; ne l’arrondissez pas pour soulever plus lourd.
- Ne tournez pas le buste pour lancer la charge.
- Expirez en tirant, inspirez en redescendant.

### Band Row / Tirage élastique
`band-row` · also works: biceps, shoulders

**EN, steps**
1. Sit with legs straight and loop the band around your feet, or anchor it at chest height.
2. Hold one end in each hand, arms straight, back tall.
3. Pull the handles toward your belly, squeezing your shoulder blades together.
4. Slowly let your arms go forward again, keeping tension in the band.

**EN, tips**
- Check that the band is secure and not damaged before you start.
- Don’t lean back to pull; keep your torso still.
- Control the return instead of letting the band snap your arms forward.

**FR, steps**
1. Asseyez-vous jambes tendues et passez l’élastique autour des pieds, ou fixez-le à hauteur de poitrine.
2. Tenez une extrémité dans chaque main, bras tendus, dos droit.
3. Tirez vers le ventre en serrant les omoplates.
4. Ramenez lentement les bras vers l’avant en gardant l’élastique tendu.

**FR, tips**
- Vérifiez que l’élastique est bien fixé et en bon état avant de commencer.
- Ne vous penchez pas en arrière pour tirer ; gardez le buste immobile.
- Contrôlez le retour au lieu de laisser l’élastique ramener vos bras d’un coup.

### Back Extension (45°) / Extension lombaire (banc 45°)
`back-extension` · also works: glutes, hamstrings

**EN, steps**
1. Set the pad so it sits just below your hips, with your heels under the foot rollers.
2. Cross your arms over your chest and keep your back straight.
3. Bend forward at the hips, lowering your upper body slowly.
4. Lift back up until your body forms a straight line, not past it.

**EN, tips**
- Don’t arch backward at the top; stop when your body is straight.
- Move slowly; avoid jerking up from the bottom.
- Squeeze your glutes as you come up.

**FR, steps**
1. Réglez l’appui juste sous les hanches, talons calés sous les rouleaux.
2. Croisez les bras sur la poitrine et gardez le dos droit.
3. Penchez-vous vers l’avant en pliant les hanches, en descendant lentement le buste.
4. Remontez jusqu’à ce que le corps forme une ligne droite, sans aller plus loin.

**FR, tips**
- Ne cambrez pas en haut du mouvement ; arrêtez-vous quand le corps est aligné.
- Bougez lentement ; évitez de remonter d’un coup sec.
- Contractez les fessiers en remontant.

### Assisted Pull-up (Machine) / Tractions assistées à la machine
`assisted-pull-up` · also works: biceps, forearms, shoulders

**EN, steps**
1. Choose the assistance weight: more weight means more help.
2. Kneel or stand on the platform and grab the handles above you.
3. Pull yourself up until your chin passes the handles, leading with your chest.
4. Lower yourself slowly until your arms are straight again.

**EN, tips**
- Lower the assistance little by little as you get stronger.
- Pull your shoulders down before you bend your arms.
- Step off the platform carefully, only once your arms are straight.

**FR, steps**
1. Choisissez le poids d’assistance : plus il est lourd, plus la machine vous aide.
2. Placez-vous à genoux ou debout sur la plateforme et saisissez les poignées au-dessus de vous.
3. Tirez-vous vers le haut jusqu’à passer le menton au-dessus des poignées, poitrine en avant.
4. Redescendez lentement jusqu’à avoir les bras tendus.

**FR, tips**
- Réduisez l’assistance petit à petit à mesure que vous progressez.
- Abaissez les épaules avant de plier les bras.
- Descendez de la plateforme prudemment, seulement bras tendus.

### Kneeling One-Arm Band Pulldown / Tirage unilatéral à genoux à l’élastique
`band-kneeling-pulldown` · also works: biceps, shoulders

**EN, steps**
1. Anchor the band high, above your head, and kneel facing it.
2. Hold the band in one hand with your arm stretched up and forward.
3. Pull your elbow down toward your side, bringing your hand near your shoulder.
4. Slowly let your arm rise again, then switch sides after your set.

**EN, tips**
- Check that the anchor point is solid before you start.
- Keep your torso upright; don’t lean or twist to pull.
- Think of pulling with your elbow, not your hand.

**FR, steps**
1. Fixez l’élastique en hauteur, au-dessus de la tête, et mettez-vous à genoux face à lui.
2. Tenez l’élastique d’une main, bras tendu vers le haut et l’avant.
3. Tirez le coude vers le bas, le long du corps, main près de l’épaule.
4. Laissez remonter lentement le bras, puis changez de côté après la série.

**FR, tips**
- Vérifiez que le point d’attache est solide avant de commencer.
- Gardez le buste droit ; ne vous penchez pas et ne tournez pas pour tirer.
- Pensez à tirer avec le coude plutôt qu’avec la main.

### Barbell Bent-Over Row / Rowing barre buste penché
`barbell-row` · also works: biceps, shoulders, hamstrings

**EN, steps**
1. Stand with feet hip-width apart and hold the bar slightly wider than shoulder width.
2. Bend your knees slightly and lean forward from the hips, back flat.
3. Pull the bar toward your lower chest, keeping your elbows close to your body.
4. Lower the bar slowly until your arms are straight.

**EN, tips**
- Keep your back flat; don’t round it to lift more.
- Keep the same torso angle; don’t stand up to swing the bar.
- Start light to learn the position before adding weight.

**FR, steps**
1. Placez les pieds à largeur de hanches et tenez la barre un peu plus large que les épaules.
2. Fléchissez légèrement les genoux et penchez-vous en avant depuis les hanches, dos plat.
3. Tirez la barre vers le bas de la poitrine en gardant les coudes près du corps.
4. Redescendez lentement la barre jusqu’aux bras tendus.

**FR, tips**
- Gardez le dos plat ; ne l’arrondissez pas pour soulever plus lourd.
- Gardez la même inclinaison du buste ; ne vous redressez pas pour lancer la barre.
- Commencez léger pour apprendre la position avant d’ajouter du poids.

### Barbell Deadlift / Soulevé de terre
`deadlift` · also works: glutes, hamstrings, quadriceps

**EN, steps**
1. Stand with feet hip-width apart, the bar over the middle of your feet.
2. Bend your hips and knees to grab the bar just outside your legs, back flat.
3. Push the floor away and stand up tall, keeping the bar close to your legs.
4. Lower the bar the same way, hips back first, then bend your knees.

**EN, tips**
- Keep your back flat the whole time; never round it to lift more.
- Don’t lean back at the top; just stand tall.
- Learn the movement with a light weight first, ideally with a coach.

**FR, steps**
1. Placez les pieds à largeur de hanches, la barre au-dessus du milieu des pieds.
2. Pliez hanches et genoux pour saisir la barre juste à l’extérieur des jambes, dos plat.
3. Poussez dans le sol et redressez-vous complètement en gardant la barre près des jambes.
4. Redescendez de la même façon : hanches en arrière d’abord, puis fléchissez les genoux.

**FR, tips**
- Gardez le dos plat du début à la fin ; ne l’arrondissez jamais pour soulever plus lourd.
- Ne vous penchez pas en arrière en haut ; redressez-vous simplement.
- Apprenez le mouvement avec une charge légère, idéalement avec un coach.

### Reverse-Grip Barbell Row / Rowing barre supination
`underhand-barbell-row` · also works: biceps, shoulders, forearms

**EN, steps**
1. Hold the bar at shoulder width with palms facing up, feet hip-width apart.
2. Bend your knees slightly and lean forward from the hips, back flat.
3. Pull the bar toward your belly, keeping your elbows close to your body.
4. Lower the bar slowly until your arms are straight.

**EN, tips**
- Keep your back flat; don’t round it to lift more.
- Don’t stand up or swing to move the bar.
- Use a weight you can control with good form.

**FR, steps**
1. Tenez la barre à largeur d’épaules, paumes vers le haut, pieds à largeur de hanches.
2. Fléchissez légèrement les genoux et penchez-vous en avant depuis les hanches, dos plat.
3. Tirez la barre vers le ventre en gardant les coudes près du corps.
4. Redescendez lentement la barre jusqu’aux bras tendus.

**FR, tips**
- Gardez le dos plat ; ne l’arrondissez pas pour soulever plus lourd.
- Ne vous redressez pas et ne vous balancez pas pour déplacer la barre.
- Prenez un poids que vous contrôlez avec une bonne technique.

### Barbell Shrug / Haussements d’épaules barre
`barbell-shrug` · also works: neck, forearms

**EN, steps**
1. Stand tall holding the bar in front of your thighs, hands at shoulder width.
2. Keep your arms straight and your shoulders relaxed.
3. Lift your shoulders straight up toward your ears.
4. Hold for a moment, then lower your shoulders slowly.

**EN, tips**
- Move straight up and down; don’t roll your shoulders.
- Don’t bend your arms to help; they stay straight.
- Keep your head still and your chin level.

**FR, steps**
1. Tenez-vous droit, la barre devant les cuisses, mains à largeur d’épaules.
2. Gardez les bras tendus et les épaules relâchées.
3. Montez les épaules bien droit vers les oreilles.
4. Tenez un instant, puis redescendez lentement les épaules.

**FR, tips**
- Montez et descendez bien droit ; ne faites pas tourner les épaules.
- Ne pliez pas les bras pour aider ; ils restent tendus.
- Gardez la tête immobile et le menton à l’horizontale.

### Close-Grip Lat Pulldown / Tirage vertical prise serrée
`close-grip-lat-pulldown` · also works: biceps, forearms, shoulders

**EN, steps**
1. Sit facing the machine and set the thigh pad so your legs are held firmly.
2. Grab the bar with your hands close together, about shoulder width or less.
3. Lean back slightly and pull the bar to your upper chest, elbows close to your body.
4. Slowly let the bar rise until your arms are straight again.

**EN, tips**
- Pull your shoulders down before you bend your arms.
- Don’t swing your body back to move the weight.
- Control the bar on the way up instead of letting it pull you.

**FR, steps**
1. Asseyez-vous face à la machine et réglez le boudin pour bien bloquer vos cuisses.
2. Saisissez la barre mains rapprochées, à largeur d’épaules ou moins.
3. Inclinez-vous légèrement en arrière et tirez la barre vers le haut de la poitrine, coudes près du corps.
4. Laissez remonter la barre lentement jusqu’à avoir les bras tendus.

**FR, tips**
- Abaissez les épaules avant de plier les bras.
- Ne basculez pas le buste en arrière pour déplacer la charge.
- Contrôlez la remontée de la barre au lieu de vous laisser tirer.

### V-Bar Lat Pulldown / Tirage vertical poignée en V
`v-bar-lat-pulldown` · also works: biceps, forearms, shoulders

**EN, steps**
1. Attach the V-bar handle and sit with the thigh pad holding your legs.
2. Grab the handle with palms facing each other, arms straight.
3. Lean back slightly and pull the handle to your upper chest, elbows going down.
4. Slowly let the handle rise until your arms are straight again.

**EN, tips**
- Keep your chest up and your shoulders down as you pull.
- Don’t rock your body to move the weight.
- Let your arms fully straighten at the top of each rep.

**FR, steps**
1. Fixez la poignée en V et asseyez-vous, cuisses bloquées sous le boudin.
2. Saisissez la poignée paumes face à face, bras tendus.
3. Inclinez-vous légèrement en arrière et tirez la poignée vers le haut de la poitrine, coudes vers le bas.
4. Laissez remonter lentement la poignée jusqu’à avoir les bras tendus.

**FR, tips**
- Gardez la poitrine sortie et les épaules basses pendant le tirage.
- Ne vous balancez pas pour déplacer la charge.
- Tendez complètement les bras en haut de chaque répétition.

### Low Seated Cable Row / Tirage horizontal assis bas
`low-seated-cable-row` · also works: biceps, shoulders, forearms

**EN, steps**
1. Set the pulley at its lowest point and sit with feet braced, knees slightly bent.
2. Grab the handle with straight arms, chest up and back straight.
3. Pull the handle toward your belly, squeezing your shoulder blades together.
4. Slowly straighten your arms to return, without rounding your back.

**EN, tips**
- Keep your torso still; don’t lean far back to finish the pull.
- Keep your elbows close to your body.
- Breathe out as you pull, breathe in as you return.

**FR, steps**
1. Réglez la poulie au plus bas et asseyez-vous pieds calés, genoux légèrement fléchis.
2. Saisissez la poignée bras tendus, poitrine sortie et dos droit.
3. Tirez la poignée vers le ventre en serrant les omoplates.
4. Tendez lentement les bras pour revenir, sans arrondir le dos.

**FR, tips**
- Gardez le buste immobile ; ne vous penchez pas loin en arrière pour finir le tirage.
- Gardez les coudes près du corps.
- Expirez en tirant, inspirez en revenant.

### Single-Arm Lat Pulldown / Tirage vertical unilatéral
`single-arm-lat-pulldown` · also works: biceps, forearms, shoulders

**EN, steps**
1. Attach a single handle to the high pulley and sit or kneel facing it.
2. Grab the handle with one hand, arm stretched up.
3. Pull your elbow down toward your side until your hand is near your shoulder.
4. Slowly let your arm rise again, then switch sides after your set.

**EN, tips**
- Keep your torso upright; don’t lean or twist to pull.
- Think of pulling with your elbow, not your hand.
- Do the same number of reps on both sides.

**FR, steps**
1. Fixez une poignée simple à la poulie haute et asseyez-vous ou mettez-vous à genoux face à elle.
2. Saisissez la poignée d’une main, bras tendu vers le haut.
3. Tirez le coude vers le bas, le long du corps, jusqu’à amener la main près de l’épaule.
4. Laissez remonter lentement le bras, puis changez de côté après la série.

**FR, tips**
- Gardez le buste droit ; ne vous penchez pas et ne tournez pas pour tirer.
- Pensez à tirer avec le coude plutôt qu’avec la main.
- Faites le même nombre de répétitions de chaque côté.

### Lat Pulldown (Pro Lat Bar) / Tirage vertical (barre pro lat)
`pro-lat-bar-pulldown` · also works: biceps, forearms, shoulders

**EN, steps**
1. Attach the pro lat bar and sit with the thigh pad holding your legs.
2. Grab the angled handles, arms straight above you.
3. Lean back slightly and pull the bar to your upper chest, leading with your elbows.
4. Slowly let the bar rise until your arms are straight again.

**EN, tips**
- Pull your shoulders down before you bend your arms.
- Don’t swing your body back to move the weight.
- Control the bar on the way up.

**FR, steps**
1. Fixez la barre pro lat et asseyez-vous, cuisses bloquées sous le boudin.
2. Saisissez les poignées inclinées, bras tendus au-dessus de vous.
3. Inclinez-vous légèrement en arrière et tirez la barre vers le haut de la poitrine en menant avec les coudes.
4. Laissez remonter la barre lentement jusqu’à avoir les bras tendus.

**FR, tips**
- Abaissez les épaules avant de plier les bras.
- Ne basculez pas le buste en arrière pour déplacer la charge.
- Contrôlez la remontée de la barre.

### Cable Pulldown (Wide Bar) / Tirage vertical barre large
`cable-pulldown` · also works: biceps, shoulders, forearms

**EN, steps**
1. Attach a long bar to the high pulley and sit with the thigh pad holding your legs.
2. Grab the bar wide, well outside shoulder width, palms facing away from you.
3. Lean back slightly and pull the bar to your upper chest, elbows going down and out.
4. Slowly let the bar rise until your arms are straight again.

**EN, tips**
- Bring the bar to the front of your chest, never behind your neck.
- Don’t swing your body back to move the weight.
- Keep your chest up throughout the movement.

**FR, steps**
1. Fixez une barre longue à la poulie haute et asseyez-vous, cuisses bloquées sous le boudin.
2. Saisissez la barre en prise large, bien au-delà des épaules, paumes vers l’avant.
3. Inclinez-vous légèrement en arrière et tirez la barre vers le haut de la poitrine, coudes vers le bas et l’extérieur.
4. Laissez remonter la barre lentement jusqu’à avoir les bras tendus.

**FR, tips**
- Amenez la barre devant la poitrine, jamais derrière la nuque.
- Ne basculez pas le buste en arrière pour déplacer la charge.
- Gardez la poitrine sortie pendant tout le mouvement.

### Straight-Arm Pulldown / Pull-over à la poulie bras tendus
`straight-arm-pulldown` · also works: triceps, shoulders, abs

**EN, steps**
1. Attach a straight bar or rope to the high pulley and stand facing it.
2. Grab it with straight arms and lean forward slightly from the hips.
3. Keeping your arms straight, push the bar down in an arc to your thighs.
4. Slowly let it rise back to about head height.

**EN, tips**
- Keep your elbows almost straight; bending them turns it into a triceps exercise.
- Don’t move your torso up and down to help.
- Use a light weight; this exercise is about control.

**FR, steps**
1. Fixez une barre droite ou une corde à la poulie haute et placez-vous face à elle.
2. Saisissez-la bras tendus et penchez-vous légèrement en avant depuis les hanches.
3. Bras tendus, ramenez la barre vers les cuisses en décrivant un arc de cercle.
4. Laissez-la remonter lentement jusqu’à hauteur de tête environ.

**FR, tips**
- Gardez les coudes presque tendus ; les plier transforme l’exercice en travail des triceps.
- Ne bougez pas le buste pour vous aider.
- Prenez une charge légère ; cet exercice se joue sur le contrôle.

### Reverse-Grip High Cable Row / Tirage haut assis prise inversée
`reverse-grip-high-cable-row` · also works: biceps, shoulders, forearms

**EN, steps**
1. Set the pulley high and sit facing it, with your legs held firmly.
2. Grab the bar with palms facing up, arms straight and angled up.
3. Pull the bar toward your upper belly, elbows close to your body.
4. Slowly straighten your arms to return.

**EN, tips**
- Squeeze your shoulder blades together at the end of each pull.
- Keep your torso still; don’t lean back to move the weight.
- Use a weight you can control on the way back.

**FR, steps**
1. Réglez la poulie en hauteur et asseyez-vous face à elle, jambes bien calées.
2. Saisissez la barre paumes vers le haut, bras tendus vers le haut et l’avant.
3. Tirez la barre vers le haut du ventre, coudes près du corps.
4. Tendez lentement les bras pour revenir.

**FR, tips**
- Serrez les omoplates à la fin de chaque tirage.
- Gardez le buste immobile ; ne vous penchez pas en arrière pour déplacer la charge.
- Prenez un poids que vous contrôlez au retour.

### Single-Arm Cable Row / Tirage horizontal unilatéral à la poulie
`single-arm-cable-row` · also works: biceps, shoulders, forearms

**EN, steps**
1. Attach a single handle to the pulley at chest or waist height.
2. Sit or stand facing it and grab the handle with one hand, arm straight.
3. Pull the handle toward your hip, keeping your elbow close to your body.
4. Slowly straighten your arm to return, then switch sides after your set.

**EN, tips**
- Keep your hips and shoulders facing forward; don’t twist to pull.
- Squeeze your shoulder blade back at the end of each pull.
- Do the same number of reps on both sides.

**FR, steps**
1. Fixez une poignée simple à la poulie, à hauteur de poitrine ou de taille.
2. Asseyez-vous ou tenez-vous face à elle et saisissez la poignée d’une main, bras tendu.
3. Tirez la poignée vers la hanche en gardant le coude près du corps.
4. Tendez lentement le bras pour revenir, puis changez de côté après la série.

**FR, tips**
- Gardez les hanches et les épaules face à la poulie ; ne tournez pas pour tirer.
- Serrez l’omoplate vers l’arrière à la fin de chaque tirage.
- Faites le même nombre de répétitions de chaque côté.

### Seated Cable Row (V-Bar) / Tirage horizontal assis poignée en V
`v-bar-cable-row` · also works: biceps, shoulders, forearms

**EN, steps**
1. Attach the V-bar handle and sit with your feet on the platform, knees slightly bent.
2. Grab the handle with palms facing each other, arms straight, back straight.
3. Pull the handle to your belly, squeezing your shoulder blades together.
4. Slowly straighten your arms to return, without rounding your back.

**EN, tips**
- Keep your torso still; don’t rock back and forth.
- Keep your elbows close to your body as you pull.
- Breathe out as you pull, breathe in as you return.

**FR, steps**
1. Fixez la poignée en V et asseyez-vous pieds sur les cale-pieds, genoux légèrement fléchis.
2. Saisissez la poignée paumes face à face, bras tendus, dos droit.
3. Tirez la poignée vers le ventre en serrant les omoplates.
4. Tendez lentement les bras pour revenir, sans arrondir le dos.

**FR, tips**
- Gardez le buste immobile ; ne vous balancez pas d’avant en arrière.
- Gardez les coudes près du corps pendant le tirage.
- Expirez en tirant, inspirez en revenant.

### Wide-Grip Cable Row / Tirage horizontal prise large
`wide-grip-cable-row` · also works: shoulders, biceps, forearms

**EN, steps**
1. Attach a long bar and sit with your feet on the platform, knees slightly bent.
2. Grab the bar wider than shoulder width, palms down, arms straight.
3. Pull the bar toward your lower chest, elbows pointing out to the sides.
4. Slowly straighten your arms to return, without rounding your back.

**EN, tips**
- Keep your chest up and your shoulders down, not shrugged.
- Don’t lean back to move the weight.
- Squeeze your shoulder blades together at the end of each pull.

**FR, steps**
1. Fixez une barre longue et asseyez-vous pieds sur les cale-pieds, genoux légèrement fléchis.
2. Saisissez la barre plus large que les épaules, paumes vers le bas, bras tendus.
3. Tirez la barre vers le bas de la poitrine, coudes écartés sur les côtés.
4. Tendez lentement les bras pour revenir, sans arrondir le dos.

**FR, tips**
- Gardez la poitrine sortie et les épaules basses, sans les hausser.
- Ne vous penchez pas en arrière pour déplacer la charge.
- Serrez les omoplates à la fin de chaque tirage.

### Standing Rope Lat Pushdown / Pull-over debout à la corde
`standing-rope-lat-pushdown` · also works: triceps, abs

**EN, steps**
1. Attach a rope to a high cable pulley and hold one end in each hand.
2. Step back, hinge slightly at the hips and keep your arms almost straight, slightly bent at the elbows.
3. Push the rope down in an arc until your hands reach your thighs, breathing out.
4. Squeeze your back briefly, then let the rope rise slowly until your arms are at head height.

**EN, tips**
- Keep the elbow angle fixed; bending your elbows turns it into a triceps pushdown.
- Keep your torso still; don't rock your body to move the weight.
- Use a light weight you can control through the whole arc.

**FR, steps**
1. Fixez une corde à la poulie haute et tenez une extrémité dans chaque main.
2. Reculez d’un pas, penchez légèrement le buste et gardez les bras presque tendus, coudes un peu fléchis.
3. Poussez la corde vers le bas en arc de cercle jusqu’aux cuisses en expirant.
4. Contractez le dos un instant, puis laissez la corde remonter lentement jusqu’à hauteur de la tête.

**FR, tips**
- Gardez le même angle aux coudes ; si vous les pliez, l’exercice devient une extension des triceps.
- Gardez le buste immobile ; ne vous balancez pas pour déplacer la charge.
- Choisissez une charge légère que vous contrôlez sur tout le mouvement.

### Rope Straight-Arm Pulldown / Pull-over bras tendus à la corde
`rope-straight-arm-pulldown` · also works: triceps, abs

**EN, steps**
1. Set a rope on a high cable pulley and grab both ends.
2. Step back, lean forward slightly from the hips with a flat back and arms straight in front of you.
3. Keeping your arms straight, pull the rope down to your thighs while breathing out.
4. Pause briefly, then raise your arms slowly back to the start.

**EN, tips**
- Move only at the shoulders; keep your elbows soft but locked in position.
- Keep your shoulders down, away from your ears, during the whole set.
- Don't lean back or swing; let your back do the pulling.

**FR, steps**
1. Installez une corde à la poulie haute et saisissez les deux extrémités.
2. Reculez, inclinez légèrement le buste vers l’avant, dos plat et bras tendus devant vous.
3. Bras tendus, tirez la corde jusqu’aux cuisses en expirant.
4. Marquez une courte pause, puis remontez lentement les bras à la position de départ.

**FR, tips**
- Bougez uniquement au niveau des épaules ; coudes légèrement fléchis mais fixes.
- Gardez les épaules basses, loin des oreilles, pendant toute la série.
- Ne vous penchez pas en arrière et ne vous balancez pas ; laissez le dos tirer.

### Straight-Back Seated Cable Row / Tirage horizontal assis dos droit
`straight-back-cable-row` · also works: biceps, shoulders, forearms

**EN, steps**
1. Sit at the cable row station, feet on the footrests, knees slightly bent.
2. Grab the handle with straight arms and sit tall with your back straight.
3. Pull the handle to your belly, elbows close to your body, breathing out.
4. Squeeze your shoulder blades together, then extend your arms slowly without rounding your back.

**EN, tips**
- Keep your torso upright and still; don't lean back to pull more weight.
- Lead with your elbows, not your hands, to feel your back working.
- Keep your shoulders down and your chest up throughout.

**FR, steps**
1. Asseyez-vous au poste de tirage, pieds sur les cale-pieds, genoux légèrement fléchis.
2. Saisissez la poignée bras tendus et tenez-vous bien droit, dos droit.
3. Tirez la poignée vers le ventre, coudes près du corps, en expirant.
4. Serrez les omoplates, puis tendez lentement les bras sans arrondir le dos.

**FR, tips**
- Gardez le buste droit et immobile ; ne basculez pas en arrière pour tirer plus lourd.
- Tirez avec les coudes plutôt qu’avec les mains pour sentir le dos travailler.
- Gardez les épaules basses et la poitrine sortie tout au long du mouvement.

### Wide-Grip Lat Pulldown / Tirage vertical prise large
`wide-grip-lat-pulldown` · also works: biceps, shoulders, forearms

**EN, steps**
1. Sit at the pulldown machine and lock your thighs under the pads.
2. Grab the bar with an overhand grip, hands wider than your shoulders.
3. Lean back slightly and pull the bar to your upper chest, breathing out.
4. Squeeze your back, then let the bar rise slowly until your arms are straight.

**EN, tips**
- Pull the bar to the front, never behind your neck.
- Drive your elbows down toward your hips instead of pulling with your hands.
- Don't swing your torso back to bring the bar down.

**FR, steps**
1. Asseyez-vous à la machine et bloquez les cuisses sous les boudins.
2. Saisissez la barre en pronation, mains plus écartées que les épaules.
3. Inclinez-vous légèrement en arrière et tirez la barre vers le haut de la poitrine en expirant.
4. Contractez le dos, puis laissez remonter la barre lentement jusqu’à bras tendus.

**FR, tips**
- Tirez la barre devant vous, jamais derrière la nuque.
- Ramenez les coudes vers les hanches au lieu de tirer avec les mains.
- Ne basculez pas le buste en arrière pour faire descendre la barre.

### Bent-Over Dumbbell Row / Rowing haltères buste penché
`dumbbell-bent-over-row` · also works: biceps, shoulders, hamstrings

**EN, steps**
1. Hold a dumbbell in each hand, feet hip-width apart, knees slightly bent.
2. Hinge at the hips until your torso is leaning well forward, back flat, arms hanging.
3. Pull the dumbbells toward your hips, elbows close to your body, breathing out.
4. Squeeze your shoulder blades, then lower the dumbbells slowly until your arms are straight.

**EN, tips**
- Keep your back flat; don't round it to lift more.
- Keep your torso still; don't stand up as you pull.
- Look at the floor a little ahead of you to keep your neck in line.

**FR, steps**
1. Tenez un haltère dans chaque main, pieds à largeur de hanches, genoux légèrement fléchis.
2. Penchez le buste vers l’avant en basculant les hanches, dos plat, bras pendants.
3. Tirez les haltères vers les hanches, coudes près du corps, en expirant.
4. Serrez les omoplates, puis redescendez lentement les haltères jusqu’à bras tendus.

**FR, tips**
- Gardez le dos plat ; ne l’arrondissez pas pour soulever plus lourd.
- Gardez le buste fixe ; ne vous redressez pas en tirant.
- Regardez le sol un peu devant vous pour garder la nuque alignée.

### Chest-Supported Dumbbell Row / Rowing haltères sur banc incliné
`chest-supported-dumbbell-row` · also works: biceps, shoulders

**EN, steps**
1. Set a bench to a low incline and lie face down with your chest on the pad.
2. Let a dumbbell hang in each hand, arms straight, feet on the floor.
3. Pull the dumbbells up toward your lower ribs, breathing out.
4. Squeeze your shoulder blades together, then lower the dumbbells slowly.

**EN, tips**
- Keep your chest on the pad; don't lift it to help the weight up.
- Pull with your elbows, keeping your wrists straight.
- Keep your neck relaxed and in line with your spine.

**FR, steps**
1. Réglez un banc en légère inclinaison et allongez-vous à plat ventre, poitrine sur le dossier.
2. Laissez pendre un haltère dans chaque main, bras tendus, pieds au sol.
3. Tirez les haltères vers le bas des côtes en expirant.
4. Serrez les omoplates, puis redescendez lentement les haltères.

**FR, tips**
- Gardez la poitrine sur le banc ; ne la décollez pas pour aider à monter.
- Tirez avec les coudes en gardant les poignets droits.
- Gardez la nuque détendue, dans l’alignement du dos.

### One-Arm Dumbbell Row (Supported) / Rowing haltère unilatéral en appui
`supported-dumbbell-row` · also works: biceps, shoulders, forearms

**EN, steps**
1. Place one knee and the same-side hand on a bench, other foot on the floor.
2. Hold a dumbbell in your free hand, arm straight, back flat and parallel to the floor.
3. Pull the dumbbell toward your hip, elbow close to your body, breathing out.
4. Lower it slowly until your arm is straight, then switch sides after the set.

**EN, tips**
- Keep your shoulders and hips square; don't twist your torso to lift the weight.
- Keep your back flat throughout the set.
- Bring the dumbbell to your hip, not up to your chest.

**FR, steps**
1. Posez un genou et la main du même côté sur un banc, l’autre pied au sol.
2. Tenez un haltère dans la main libre, bras tendu, dos plat et parallèle au sol.
3. Tirez l’haltère vers la hanche, coude près du corps, en expirant.
4. Redescendez lentement jusqu’à bras tendu, puis changez de côté après la série.

**FR, tips**
- Gardez épaules et hanches de face ; ne tournez pas le buste pour monter la charge.
- Gardez le dos plat pendant toute la série.
- Ramenez l’haltère vers la hanche, pas vers la poitrine.

### Dumbbell Shrug / Haussements d’épaules haltères
`dumbbell-shrug` · also works: neck, forearms

**EN, steps**
1. Stand tall with a dumbbell in each hand, arms hanging at your sides.
2. Lift your shoulders straight up toward your ears as high as you can.
3. Hold the top for a second.
4. Lower your shoulders slowly back down.

**EN, tips**
- Move straight up and down; don't roll your shoulders.
- Keep your arms straight; don't bend your elbows to lift.
- Keep your head still and your chin level.

**FR, steps**
1. Tenez-vous droit, un haltère dans chaque main, bras le long du corps.
2. Montez les épaules à la verticale vers les oreilles, le plus haut possible.
3. Tenez la position haute une seconde.
4. Redescendez lentement les épaules.

**FR, tips**
- Montez et descendez à la verticale ; ne faites pas tourner les épaules.
- Gardez les bras tendus ; ne pliez pas les coudes pour soulever.
- Gardez la tête immobile et le menton à l’horizontale.

### Hyperextension (Hands Behind Head) / Extension lombaire (mains derrière la tête)
`hyperextension` · also works: glutes, hamstrings

**EN, steps**
1. Set the pad just below your hips and lock your ankles under the foot rollers.
2. Place your hands behind your head and keep your body in a straight line.
3. Bend forward at the hips slowly, keeping your back flat.
4. Raise your torso back up until your body is in line with your legs, breathing out.

**EN, tips**
- Stop when your body forms a straight line; don't arch back past it.
- Don't pull on your head with your hands; they only rest there.
- Move slowly and avoid swinging up.

**FR, steps**
1. Réglez le support juste sous les hanches et bloquez les chevilles sous les rouleaux.
2. Placez les mains derrière la tête et gardez le corps aligné.
3. Descendez lentement le buste en basculant les hanches, dos plat.
4. Remontez le buste jusqu’à l’alignement avec les jambes en expirant.

**FR, tips**
- Arrêtez-vous quand le corps est aligné ; ne cambrez pas au-delà.
- Ne tirez pas sur la tête avec les mains ; elles sont juste posées.
- Bougez lentement, sans élan pour remonter.

### Single-Arm Machine Row / Rowing unilatéral à la machine
`single-arm-machine-row` · also works: biceps, shoulders

**EN, steps**
1. Adjust the seat so the handles are at chest height and place your chest on the pad.
2. Grab one handle with one hand, arm straight.
3. Pull the handle back, elbow close to your body, breathing out.
4. Return slowly until your arm is straight, then switch arms after the set.

**EN, tips**
- Keep your chest on the pad; don't twist your torso to pull.
- Squeeze your shoulder blade back at the end of each rep.
- Use the same weight and reps on both sides.

**FR, steps**
1. Réglez le siège pour que les poignées soient à hauteur de poitrine et appuyez la poitrine sur le support.
2. Saisissez une poignée d’une main, bras tendu.
3. Tirez la poignée vers l’arrière, coude près du corps, en expirant.
4. Revenez lentement jusqu’à bras tendu, puis changez de bras après la série.

**FR, tips**
- Gardez la poitrine contre le support ; ne tournez pas le buste pour tirer.
- Ramenez l’omoplate vers l’arrière en fin de chaque répétition.
- Utilisez la même charge et le même nombre de répétitions des deux côtés.

### Machine Back Extension / Extension lombaire à la machine
`machine-back-extension` · also works: glutes, hamstrings

**EN, steps**
1. Sit in the machine with the pad against your upper back and your feet on the platform.
2. Fasten the belt if there is one and cross your arms over your chest.
3. Push back against the pad until your torso is upright or slightly behind, breathing out.
4. Return forward slowly under control.

**EN, tips**
- Start light; this movement needs control more than weight.
- Don't throw yourself back; move smoothly in both directions.
- Keep your head in line with your back.

**FR, steps**
1. Asseyez-vous dans la machine, le haut du dos contre le boudin, pieds sur le repose-pieds.
2. Attachez la ceinture s’il y en a une et croisez les bras sur la poitrine.
3. Poussez vers l’arrière contre le boudin jusqu’à ce que le buste soit droit ou légèrement en arrière, en expirant.
4. Revenez lentement vers l’avant en contrôlant.

**FR, tips**
- Commencez léger ; ce mouvement demande du contrôle plus que de la charge.
- Ne vous jetez pas en arrière ; bougez en douceur dans les deux sens.
- Gardez la tête dans l’alignement du dos.

### T-Bar Row / Rowing T-bar
`t-bar-row` · also works: biceps, shoulders, hamstrings

**EN, steps**
1. Stand over the bar, feet shoulder-width apart, and grab the handles.
2. Bend your knees slightly and hinge at the hips with a flat back, arms straight.
3. Pull the weight toward your chest, elbows close to your body, breathing out.
4. Squeeze your back, then lower slowly until your arms are straight.

**EN, tips**
- Keep your back flat; don't round it to lift more.
- Keep your torso angle fixed; don't stand up as you pull.
- Use smaller plates for a full range of motion.

**FR, steps**
1. Placez-vous au-dessus de la barre, pieds à largeur d’épaules, et saisissez les poignées.
2. Fléchissez légèrement les genoux et penchez le buste en basculant les hanches, dos plat, bras tendus.
3. Tirez la charge vers la poitrine, coudes près du corps, en expirant.
4. Contractez le dos, puis redescendez lentement jusqu’à bras tendus.

**FR, tips**
- Gardez le dos plat ; ne l’arrondissez pas pour soulever plus lourd.
- Gardez la même inclinaison du buste ; ne vous redressez pas en tirant.
- Utilisez des disques plus petits pour garder toute l’amplitude.

### Machine Lat Pulldown / Tirage vertical à la machine guidée
`machine-lat-pulldown` · also works: biceps, shoulders

**EN, steps**
1. Adjust the seat and thigh pads so your legs are locked in place.
2. Grab the handles above you, arms straight, chest up.
3. Pull the handles down toward your upper chest, breathing out.
4. Squeeze your back, then let the handles rise slowly until your arms are straight.

**EN, tips**
- Drive your elbows down toward your sides rather than pulling with your hands.
- Keep your shoulders down, away from your ears.
- Don't let the weight stack slam between reps.

**FR, steps**
1. Réglez le siège et les boudins pour bien bloquer les cuisses.
2. Saisissez les poignées au-dessus de vous, bras tendus, poitrine sortie.
3. Tirez les poignées vers le haut de la poitrine en expirant.
4. Contractez le dos, puis laissez remonter les poignées lentement jusqu’à bras tendus.

**FR, tips**
- Ramenez les coudes vers les flancs au lieu de tirer avec les mains.
- Gardez les épaules basses, loin des oreilles.
- Ne laissez pas les plaques retomber brutalement entre les répétitions.

### Machine High Row / Tirage haut à la machine
`machine-high-row` · also works: biceps, shoulders

**EN, steps**
1. Sit with your chest against the pad and your thighs under the support if there is one.
2. Reach up and forward to grab the handles, arms straight.
3. Pull the handles down and back toward your sides, breathing out.
4. Squeeze your shoulder blades, then return slowly to the start.

**EN, tips**
- Keep your chest on the pad throughout the set.
- Lead with your elbows and keep your wrists straight.
- Don't shrug; keep your shoulders down.

**FR, steps**
1. Asseyez-vous, poitrine contre le support et cuisses sous le boudin s’il y en a un.
2. Saisissez les poignées vers le haut et l’avant, bras tendus.
3. Tirez les poignées vers le bas et l’arrière, vers les flancs, en expirant.
4. Serrez les omoplates, puis revenez lentement à la position de départ.

**FR, tips**
- Gardez la poitrine contre le support pendant toute la série.
- Tirez avec les coudes en gardant les poignets droits.
- Ne haussez pas les épaules ; gardez-les basses.

### Plate-Loaded Lat Pulldown / Tirage vertical machine à disques
`plate-loaded-lat-pulldown` · also works: biceps, shoulders

**EN, steps**
1. Load the same weight on both sides and adjust the seat so your thighs fit under the pads.
2. Grab the handles above you, arms straight, chest up.
3. Pull the handles down toward your upper chest, breathing out.
4. Squeeze your back, then let the handles rise slowly until your arms are straight.

**EN, tips**
- Drive your elbows down toward your sides rather than pulling with your hands.
- Keep your torso still; don't swing back to move the weight.
- Control the way up; don't let the handles snap back.

**FR, steps**
1. Chargez le même poids de chaque côté et réglez le siège pour bloquer les cuisses sous les boudins.
2. Saisissez les poignées au-dessus de vous, bras tendus, poitrine sortie.
3. Tirez les poignées vers le haut de la poitrine en expirant.
4. Contractez le dos, puis laissez remonter les poignées lentement jusqu’à bras tendus.

**FR, tips**
- Ramenez les coudes vers les flancs au lieu de tirer avec les mains.
- Gardez le buste fixe ; ne basculez pas en arrière pour déplacer la charge.
- Contrôlez la remontée ; ne laissez pas les poignées repartir d’un coup.

### Machine Low Row / Tirage bas à la machine
`machine-low-row` · also works: biceps, shoulders

**EN, steps**
1. Sit with your chest against the pad and feet flat on the floor or footrests.
2. Grab the low handles in front of you, arms straight.
3. Pull the handles back toward your hips, elbows close to your body, breathing out.
4. Squeeze your shoulder blades, then return slowly until your arms are straight.

**EN, tips**
- Keep your chest on the pad; don't lean back to pull.
- Lead with your elbows to feel your back working.
- Keep your shoulders down, away from your ears.

**FR, steps**
1. Asseyez-vous, poitrine contre le support, pieds à plat au sol ou sur les cale-pieds.
2. Saisissez les poignées basses devant vous, bras tendus.
3. Tirez les poignées vers les hanches, coudes près du corps, en expirant.
4. Serrez les omoplates, puis revenez lentement jusqu’à bras tendus.

**FR, tips**
- Gardez la poitrine contre le support ; ne basculez pas en arrière pour tirer.
- Tirez avec les coudes pour sentir le dos travailler.
- Gardez les épaules basses, loin des oreilles.

### Chest-Supported T-Bar Row / Rowing T-bar avec appui pectoral
`chest-supported-t-bar-row` · also works: biceps, shoulders

**EN, steps**
1. Step onto the platform and lie with your chest against the angled pad.
2. Grab the handles, arms straight, and lift the weight off its rest.
3. Pull the handles toward your chest, elbows close to your body, breathing out.
4. Squeeze your back, then lower slowly until your arms are straight.

**EN, tips**
- Keep your chest on the pad; don't lift it to help the weight up.
- Squeeze your shoulder blades together at the top of each rep.
- Lower the weight under control; don't let it drop.

**FR, steps**
1. Montez sur la plateforme et appuyez la poitrine contre le support incliné.
2. Saisissez les poignées bras tendus et décollez la charge de son support.
3. Tirez les poignées vers la poitrine, coudes près du corps, en expirant.
4. Contractez le dos, puis redescendez lentement jusqu’à bras tendus.

**FR, tips**
- Gardez la poitrine sur le support ; ne la décollez pas pour aider à monter.
- Serrez les omoplates en haut de chaque répétition.
- Redescendez la charge en contrôlant ; ne la laissez pas tomber.

### Neutral-Grip Machine Row / Rowing machine prise neutre
`neutral-grip-machine-row` · also works: biceps, shoulders, forearms

**EN, steps**
1. Adjust the seat so the handles are at chest height and place your chest on the pad.
2. Grab the handles with palms facing each other, arms straight.
3. Pull the handles back, elbows close to your body, breathing out.
4. Squeeze your shoulder blades, then return slowly until your arms are straight.

**EN, tips**
- Keep your chest on the pad; don't lean back to pull.
- Keep your elbows close to your sides throughout.
- Don't shrug; keep your shoulders down.

**FR, steps**
1. Réglez le siège pour que les poignées soient à hauteur de poitrine et appuyez la poitrine sur le support.
2. Saisissez les poignées paumes face à face, bras tendus.
3. Tirez les poignées vers l’arrière, coudes près du corps, en expirant.
4. Serrez les omoplates, puis revenez lentement jusqu’à bras tendus.

**FR, tips**
- Gardez la poitrine contre le support ; ne basculez pas en arrière pour tirer.
- Gardez les coudes près du corps tout au long du mouvement.
- Ne haussez pas les épaules ; gardez-les basses.

### Reverse-Grip Machine Pulldown / Tirage vertical machine prise inversée
`reverse-grip-machine-pulldown` · also works: biceps, shoulders, forearms

**EN, steps**
1. Adjust the seat and thigh pads so your legs are locked in place.
2. Grab the handles with palms facing you, arms straight, chest up.
3. Pull the handles down toward your upper chest, elbows close to your body, breathing out.
4. Squeeze your back, then let the handles rise slowly until your arms are straight.

**EN, tips**
- Drive your elbows down toward your hips, not just your hands.
- Keep your torso still; don't swing back to move the weight.
- Control the way up all the way to straight arms.

**FR, steps**
1. Réglez le siège et les boudins pour bien bloquer les cuisses.
2. Saisissez les poignées paumes vers vous, bras tendus, poitrine sortie.
3. Tirez les poignées vers le haut de la poitrine, coudes près du corps, en expirant.
4. Contractez le dos, puis laissez remonter les poignées lentement jusqu’à bras tendus.

**FR, tips**
- Ramenez les coudes vers les hanches, pas seulement les mains.
- Gardez le buste fixe ; ne basculez pas en arrière pour déplacer la charge.
- Contrôlez la remontée jusqu’à bras tendus.

### Seated Cable Machine Row / Rowing assis à la machine à poulie
`cable-machine-row` · also works: biceps, shoulders, forearms

**EN, steps**
1. Sit at the cable row station, feet on the footrests, knees slightly bent.
2. Grab the handle and sit tall with your arms straight and your back straight.
3. Pull the handle toward your belly, elbows close to your body, breathing out.
4. Squeeze your shoulder blades, then extend your arms slowly.

**EN, tips**
- Keep your back straight; don't round it when your arms go forward.
- Don't rock back and forth to move the weight.
- Keep your shoulders down and your chest up.

**FR, steps**
1. Asseyez-vous au poste de tirage à la poulie, pieds sur les cale-pieds, genoux légèrement fléchis.
2. Saisissez la poignée et tenez-vous droit, bras tendus, dos droit.
3. Tirez la poignée vers le ventre, coudes près du corps, en expirant.
4. Serrez les omoplates, puis tendez lentement les bras.

**FR, tips**
- Gardez le dos droit ; ne l’arrondissez pas quand les bras reviennent vers l’avant.
- Ne vous balancez pas d’avant en arrière pour déplacer la charge.
- Gardez les épaules basses et la poitrine sortie.

### Seated Machine Row / Rowing à la machine
`machine-row` · also works: biceps, shoulders

**EN, steps**
1. Adjust the seat so the handles are at chest height and place your chest on the pad.
2. Grab the handles, arms straight.
3. Pull the handles back, elbows close to your body, breathing out.
4. Squeeze your shoulder blades, then return slowly until your arms are straight.

**EN, tips**
- Keep your chest on the pad; don't lean back to pull.
- Lead with your elbows rather than your hands.
- Don't let the weight stack slam between reps.

**FR, steps**
1. Réglez le siège pour que les poignées soient à hauteur de poitrine et appuyez la poitrine sur le support.
2. Saisissez les poignées, bras tendus.
3. Tirez les poignées vers l’arrière, coudes près du corps, en expirant.
4. Serrez les omoplates, puis revenez lentement jusqu’à bras tendus.

**FR, tips**
- Gardez la poitrine contre le support ; ne basculez pas en arrière pour tirer.
- Tirez avec les coudes plutôt qu’avec les mains.
- Ne laissez pas les plaques retomber brutalement entre les répétitions.

### Machine T-Bar Row / Rowing T-bar à la machine
`machine-t-bar-row` · also works: biceps, shoulders

**EN, steps**
1. Step onto the machine and place your chest against the pad if there is one.
2. Grab the handles with arms straight and a flat back.
3. Pull the handles toward your chest, elbows close to your body, breathing out.
4. Squeeze your back, then lower slowly until your arms are straight.

**EN, tips**
- Keep your back flat; don't round it to lift more.
- Keep your torso still; don't jerk the weight up.
- Squeeze your shoulder blades together at the top of each rep.

**FR, steps**
1. Installez-vous sur la machine, poitrine contre le support s’il y en a un.
2. Saisissez les poignées bras tendus, dos plat.
3. Tirez les poignées vers la poitrine, coudes près du corps, en expirant.
4. Contractez le dos, puis redescendez lentement jusqu’à bras tendus.

**FR, tips**
- Gardez le dos plat ; ne l’arrondissez pas pour soulever plus lourd.
- Gardez le buste fixe ; ne donnez pas d’à-coups pour monter la charge.
- Serrez les omoplates en haut de chaque répétition.

### Smith Machine Shrug / Haussements d’épaules à la Smith
`smith-shrug` · also works: neck, forearms

**EN, steps**
1. Set the Smith bar at about mid-thigh height and stand close to it.
2. Grab the bar with hands shoulder-width apart, unhook it and stand tall with straight arms.
3. Lift your shoulders straight up toward your ears and hold for a second.
4. Lower your shoulders slowly, then hook the bar back after the set.

**EN, tips**
- Move straight up and down; don't roll your shoulders.
- Keep your arms straight; don't bend your elbows to lift.
- Keep your head still and your chin level.

**FR, steps**
1. Réglez la barre de la Smith à mi-cuisse et placez-vous près d’elle.
2. Saisissez la barre, mains à largeur d’épaules, décrochez-la et tenez-vous droit, bras tendus.
3. Montez les épaules à la verticale vers les oreilles et tenez une seconde.
4. Redescendez lentement les épaules, puis raccrochez la barre après la série.

**FR, tips**
- Montez et descendez à la verticale ; ne faites pas tourner les épaules.
- Gardez les bras tendus ; ne pliez pas les coudes pour soulever.
- Gardez la tête immobile et le menton à l’horizontale.

### Weighted Pull-up / Tractions lestées
`weighted-pull-up` · also works: biceps, shoulders, forearms

**EN, steps**
1. Attach a weight to a dip belt around your hips, or hold a dumbbell between your feet.
2. Hang from the bar with an overhand grip, hands slightly wider than your shoulders.
3. Pull yourself up until your chin is over the bar, breathing out.
4. Lower yourself slowly until your arms are straight.

**EN, tips**
- Add weight only once you can do several clean pull-ups without it.
- Don't swing or kick your legs to get up.
- Go all the way down to straight arms on each rep.

**FR, steps**
1. Attachez une charge à une ceinture de lest autour des hanches, ou tenez un haltère entre les pieds.
2. Suspendez-vous à la barre en pronation, mains un peu plus écartées que les épaules.
3. Tirez-vous jusqu’à passer le menton au-dessus de la barre en expirant.
4. Redescendez lentement jusqu’à bras tendus.

**FR, tips**
- Ajoutez du lest seulement quand vous faites plusieurs tractions propres sans charge.
- Ne vous balancez pas et ne donnez pas de coups de jambes pour monter.
- Redescendez jusqu’à bras tendus à chaque répétition.

### Horizontal Back Extension / Extension lombaire horizontale
`horizontal-back-extension` · also works: glutes, hamstrings

**EN, steps**
1. Lie face down on the bench with your hips on the pad and your heels under the rollers.
2. Cross your arms over your chest.
3. Bend at the hips to lower your upper body toward the floor.
4. Lift your upper body until it is level with your legs.

**EN, tips**
- Stop when your body is straight: do not arch past it.
- Move slowly and avoid jerking up.
- Keep your neck in line with your back.

**FR, steps**
1. Allongez-vous face au banc, hanches sur le coussin, talons sous les rouleaux.
2. Croisez les bras sur la poitrine.
3. Pliez les hanches pour descendre le buste vers le sol.
4. Remontez le buste jusqu’à ce qu’il soit aligné avec les jambes.

**FR, tips**
- Arrêtez-vous corps aligné : ne cambrez pas au-delà.
- Bougez lentement, sans à-coups.
- Gardez la nuque dans l’alignement du dos.

### Superman Row (Towel) / Rowing superman (serviette)
`superman-towel-row` · also works: shoulders, glutes

**EN, steps**
1. Lie face down and hold a towel stretched between your hands, arms straight in front of you.
2. Lift your chest, arms and legs a little off the floor.
3. Pull the towel toward your chest by bending your elbows and squeezing your shoulder blades.
4. Push your arms forward again, keeping your chest lifted, then lower everything after your reps.

**EN, tips**
- Keep the towel tight by pulling your hands apart.
- Look at the floor to keep your neck relaxed.
- Lift only a little: do not force your lower back.

**FR, steps**
1. Allongez-vous sur le ventre et tenez une serviette tendue entre les mains, bras tendus devant vous.
2. Décollez un peu la poitrine, les bras et les jambes du sol.
3. Tirez la serviette vers la poitrine en pliant les coudes et en serrant les omoplates.
4. Tendez de nouveau les bras en gardant la poitrine levée, puis reposez tout après vos répétitions.

**FR, tips**
- Gardez la serviette tendue en écartant les mains.
- Regardez le sol pour garder la nuque détendue.
- Décollez peu : ne forcez pas sur le bas du dos.

### Seated Back Extension Machine / Extension lombaire assise à la machine
`seated-back-extension-machine` · also works: glutes, hamstrings

**EN, steps**
1. Sit in the machine with your upper back against the pad and your feet on the footrest.
2. Cross your arms over your chest or hold the handles.
3. Push the pad back by straightening your back.
4. Return forward slowly with control.

**EN, tips**
- Start with a light weight and move slowly.
- Stop when your body is upright: do not lean far back.
- Do not jerk the weight.

**FR, steps**
1. Asseyez-vous dans la machine, le haut du dos contre le coussin, pieds sur le repose-pieds.
2. Croisez les bras sur la poitrine ou tenez les poignées.
3. Poussez le coussin vers l’arrière en redressant le dos.
4. Revenez lentement vers l’avant en contrôlant.

**FR, tips**
- Commencez avec une charge légère et bougez lentement.
- Arrêtez-vous quand le buste est droit : ne vous penchez pas loin en arrière.
- Ne donnez pas d’à-coups.

## Shoulders (38)

### Dumbbell Shoulder Press / Développé militaire haltères
`dumbbell-shoulder-press` · also works: triceps

**EN, steps**
1. Sit or stand tall holding a dumbbell in each hand at shoulder height, palms facing forward.
2. Brace your stomach and keep your back straight.
3. Press the dumbbells up until your arms are almost straight overhead.
4. Lower them slowly back to shoulder height.

**EN, tips**
- Do not arch your lower back to push the weight up.
- Keep your wrists straight, stacked above your elbows.
- Use a weight you can control on the way down.

**FR, steps**
1. Asseyez-vous ou tenez-vous droit, un haltère dans chaque main à hauteur d’épaules, paumes vers l’avant.
2. Contractez le ventre et gardez le dos droit.
3. Poussez les haltères vers le haut jusqu’à ce que les bras soient presque tendus au-dessus de la tête.
4. Redescendez-les lentement à hauteur d’épaules.

**FR, tips**
- Ne creusez pas le bas du dos pour monter la charge.
- Gardez les poignets droits, alignés au-dessus des coudes.
- Choisissez une charge que vous contrôlez à la descente.

### Lateral Raise / Élévations latérales
`lateral-raise` · also works: none

**EN, steps**
1. Stand tall with a dumbbell in each hand at your sides, palms facing in.
2. Keep a slight bend in your elbows.
3. Raise your arms out to the sides until they reach shoulder height.
4. Lower the dumbbells slowly back to your sides.

**EN, tips**
- Use light weights: swinging your body means the weight is too heavy.
- Do not raise your hands above shoulder height.
- Keep your shoulders down, away from your ears.

**FR, steps**
1. Tenez-vous droit, un haltère dans chaque main le long du corps, paumes vers l’intérieur.
2. Gardez les coudes légèrement fléchis.
3. Montez les bras sur les côtés jusqu’à hauteur d’épaules.
4. Redescendez lentement les haltères le long du corps.

**FR, tips**
- Prenez des charges légères : si vous balancez le corps, c’est trop lourd.
- Ne montez pas les mains au-dessus des épaules.
- Gardez les épaules basses, loin des oreilles.

### Pike Push-Up / Pompe piquée
`pike-push-up` · also works: triceps, chest

**EN, steps**
1. Start in a push-up position, then walk your feet in and lift your hips high.
2. Your body forms an upside-down V, hands shoulder-width apart.
3. Bend your elbows to lower the top of your head toward the floor.
4. Push back up until your arms are straight.

**EN, tips**
- Keep your hips high during the whole movement.
- Go down slowly and only as low as you can control.
- Bend your knees slightly if your hamstrings feel tight.

**FR, steps**
1. Partez en position de pompe, puis rapprochez les pieds et montez les hanches.
2. Votre corps forme un V inversé, mains écartées à la largeur des épaules.
3. Pliez les coudes pour descendre le haut de la tête vers le sol.
4. Poussez pour remonter jusqu’à avoir les bras tendus.

**FR, tips**
- Gardez les hanches hautes pendant tout le mouvement.
- Descendez lentement et seulement aussi bas que vous contrôlez.
- Fléchissez un peu les genoux si l’arrière des cuisses tire.

### Band Pull-Apart / Écarté élastique
`band-pull-apart` · also works: back

**EN, steps**
1. Stand tall holding a band in front of you at shoulder height, hands shoulder-width apart.
2. Keep your arms straight with a slight bend in the elbows.
3. Pull the band apart by moving your hands out to the sides until it touches your chest.
4. Return slowly to the start.

**EN, tips**
- Squeeze your shoulder blades together at the end of the movement.
- Do not shrug your shoulders up toward your ears.
- Control the band on the way back instead of letting it snap.

**FR, steps**
1. Tenez-vous droit, l’élastique devant vous à hauteur d’épaules, mains écartées à la largeur des épaules.
2. Gardez les bras tendus, coudes légèrement fléchis.
3. Écartez l’élastique en ouvrant les bras sur les côtés jusqu’à ce qu’il touche la poitrine.
4. Revenez lentement à la position de départ.

**FR, tips**
- Serrez les omoplates l’une vers l’autre en fin de mouvement.
- Ne haussez pas les épaules vers les oreilles.
- Contrôlez le retour au lieu de laisser l’élastique claquer.

### Band Face Pull / Face pull avec élastique
`band-face-pull` · also works: back

**EN, steps**
1. Attach a band at face height and hold one end in each hand.
2. Step back until the band is tight, arms straight in front of you.
3. Pull the band toward your face, elbows high and wide.
4. Return slowly until your arms are straight.

**EN, tips**
- Squeeze your shoulder blades together at the end.
- Keep your elbows at shoulder height.
- Do not lean back to pull.

**FR, steps**
1. Fixez un élastique à hauteur du visage et tenez un bout dans chaque main.
2. Reculez jusqu’à ce que l’élastique soit tendu, bras tendus devant vous.
3. Tirez l’élastique vers votre visage, coudes hauts et écartés.
4. Revenez lentement jusqu’à avoir les bras tendus.

**FR, tips**
- Serrez les omoplates en fin de mouvement.
- Gardez les coudes à hauteur d’épaules.
- Ne vous penchez pas en arrière pour tirer.

### Barbell Front Raise / Élévations frontales barre
`barbell-front-raise` · also works: chest

**EN, steps**
1. Stand tall and hold a barbell with an overhand grip, hands shoulder-width apart.
2. Let the bar rest against your thighs, arms almost straight.
3. Lift the bar in front of you up to shoulder height.
4. Lower it slowly back to your thighs.

**EN, tips**
- Keep a slight bend in your elbows.
- Stop at shoulder height.
- Do not swing your body to lift the bar.

**FR, steps**
1. Tenez-vous droit et saisissez une barre en pronation, mains à largeur d’épaules.
2. Laissez la barre contre les cuisses, bras presque tendus.
3. Montez la barre devant vous jusqu’à hauteur d’épaules.
4. Redescendez-la lentement contre les cuisses.

**FR, tips**
- Gardez les coudes légèrement fléchis.
- Arrêtez-vous à hauteur d’épaules.
- Ne balancez pas le corps pour monter la barre.

### Seated Military Press (Rack) / Développé militaire assis (en cage)
`seated-military-press` · also works: triceps

**EN, steps**
1. Set a bench inside a rack and place the bar just above shoulder height.
2. Sit with your back straight and grip the bar a little wider than your shoulders.
3. Unrack the bar and hold it at the top of your chest.
4. Press it straight up until your arms are straight, then lower it slowly to your upper chest.

**EN, tips**
- Set the safety bars just below shoulder height.
- Keep your core tight and your back straight.
- Do not arch your lower back to push the bar.

**FR, steps**
1. Placez un banc dans une cage et réglez la barre juste au-dessus des épaules.
2. Asseyez-vous dos droit et saisissez la barre un peu plus large que les épaules.
3. Sortez la barre et tenez-la en haut de la poitrine.
4. Poussez-la droit vers le haut jusqu’à avoir les bras tendus, puis redescendez lentement en haut de la poitrine.

**FR, tips**
- Réglez les barres de sécurité juste sous la hauteur des épaules.
- Gainez le ventre et gardez le dos droit.
- Ne creusez pas le bas du dos pour pousser la barre.

### Seated Barbell Overhead Press / Développé épaules barre assis
`seated-barbell-overhead-press` · also works: triceps

**EN, steps**
1. Sit on a flat bench with your feet flat on the floor.
2. Hold a barbell at the top of your chest, hands a little wider than your shoulders.
3. Press the bar straight up until your arms are straight.
4. Lower it slowly back to your upper chest.

**EN, tips**
- Sit tall and keep your core tight.
- Move your head back slightly so the bar passes your face.
- Start light: without a backrest, balance is harder.

**FR, steps**
1. Asseyez-vous sur un banc plat, pieds à plat au sol.
2. Tenez une barre en haut de la poitrine, mains un peu plus larges que les épaules.
3. Poussez la barre droit vers le haut jusqu’à avoir les bras tendus.
4. Redescendez-la lentement en haut de la poitrine.

**FR, tips**
- Asseyez-vous bien droit et gainez le ventre.
- Reculez légèrement la tête pour laisser passer la barre.
- Commencez léger : sans dossier, l’équilibre est plus difficile.

### Cable Front Raise / Élévations frontales à la poulie
`cable-front-raise` · also works: chest

**EN, steps**
1. Attach a short bar to the low pulley and stand facing away from the machine.
2. Hold the bar with an overhand grip in front of your thighs, the cable between your legs.
3. Lift the bar in front of you up to shoulder height.
4. Lower it slowly back down.

**EN, tips**
- Keep a slight bend in your elbows.
- Stop at shoulder height.
- Do not lean back to lift the bar.

**FR, steps**
1. Fixez une barre courte à la poulie basse et placez-vous dos à la machine.
2. Tenez la barre en pronation devant les cuisses, le câble entre les jambes.
3. Montez la barre devant vous jusqu’à hauteur d’épaules.
4. Redescendez-la lentement.

**FR, tips**
- Gardez les coudes légèrement fléchis.
- Arrêtez-vous à hauteur d’épaules.
- Ne vous penchez pas en arrière pour monter la barre.

### Cable Lateral Raise / Élévations latérales à la poulie
`cable-lateral-raise` · also works: none

**EN, steps**
1. Set a handle on the low pulley and stand side-on to the machine.
2. Hold the handle with the hand farther from the machine, in front of your hips.
3. Raise your arm out to the side up to shoulder height, elbow slightly bent.
4. Lower it slowly, finish your reps, then switch sides.

**EN, tips**
- Lead with your elbow, not your hand.
- Use a light weight and move slowly.
- Do not shrug your shoulder up.

**FR, steps**
1. Fixez une poignée à la poulie basse et placez-vous de profil par rapport à la machine.
2. Tenez la poignée avec la main la plus éloignée de la machine, devant les hanches.
3. Levez le bras sur le côté jusqu’à hauteur d’épaules, coude légèrement fléchi.
4. Redescendez lentement, finissez vos répétitions, puis changez de côté.

**FR, tips**
- Montez en menant avec le coude, pas avec la main.
- Prenez une charge légère et bougez lentement.
- Ne haussez pas l’épaule.

### One-Arm Cable Front Raise / Élévation frontale unilatérale à la poulie
`single-arm-cable-front-raise` · also works: chest

**EN, steps**
1. Set a handle on the low pulley and stand facing away from the machine.
2. Hold the handle in one hand beside your thigh, arm almost straight.
3. Lift your arm in front of you up to shoulder height.
4. Lower it slowly, finish your reps, then switch arms.

**EN, tips**
- Keep your body still and facing forward.
- Stop at shoulder height.
- Do not twist your torso to lift the handle.

**FR, steps**
1. Fixez une poignée à la poulie basse et placez-vous dos à la machine.
2. Tenez la poignée d’une main à côté de la cuisse, bras presque tendu.
3. Montez le bras devant vous jusqu’à hauteur d’épaules.
4. Redescendez lentement, finissez vos répétitions, puis changez de bras.

**FR, tips**
- Gardez le corps immobile et face à l’avant.
- Arrêtez-vous à hauteur d’épaules.
- Ne tournez pas le buste pour monter la poignée.

### Seated Cable Rear Delt Fly / Oiseau à la poulie assis
`seated-cable-rear-delt-fly` · also works: back

**EN, steps**
1. Set both pulleys at shoulder height and place a seat in front of the machine.
2. Sit facing the machine and grab the cables with your arms crossed in front of you.
3. Pull your arms out wide to the sides, elbows slightly bent.
4. Return slowly until your arms cross again.

**EN, tips**
- Keep your arms at shoulder height.
- Use a light weight and a slow pace.
- Do not lean back to pull the cables.

**FR, steps**
1. Réglez les deux poulies à hauteur d’épaules et placez un siège devant la machine.
2. Asseyez-vous face à la machine et saisissez les câbles bras croisés devant vous.
3. Écartez les bras sur les côtés, coudes légèrement fléchis.
4. Revenez lentement jusqu’à croiser de nouveau les bras.

**FR, tips**
- Gardez les bras à hauteur d’épaules.
- Prenez une charge légère et un rythme lent.
- Ne vous penchez pas en arrière pour tirer les câbles.

### Cable Rear Delt Fly / Oiseau à la poulie vis-à-vis
`cable-rear-delt-fly` · also works: back

**EN, steps**
1. Set both pulleys at shoulder height or higher and stand between them.
2. Grab the left cable with your right hand and the right cable with your left hand.
3. With your arms almost straight, pull your hands out wide to the sides.
4. Return slowly until your arms cross in front of you.

**EN, tips**
- Keep a slight bend in your elbows.
- Squeeze your shoulder blades at the end.
- Do not use your body to swing the cables.

**FR, steps**
1. Réglez les deux poulies à hauteur d’épaules ou plus haut et placez-vous entre elles.
2. Saisissez le câble gauche avec la main droite et le câble droit avec la main gauche.
3. Bras presque tendus, écartez les mains sur les côtés.
4. Revenez lentement jusqu’à croiser les bras devant vous.

**FR, tips**
- Gardez les coudes légèrement fléchis.
- Serrez les omoplates en fin de mouvement.
- Ne balancez pas le corps pour tirer les câbles.

### Face Pull / Face pull
`face-pull` · also works: back

**EN, steps**
1. Attach a rope to the pulley at face height and hold one end in each hand.
2. Step back until your arms are straight in front of you.
3. Pull the rope toward your face, elbows high and wide.
4. Return slowly until your arms are straight.

**EN, tips**
- Pull the rope ends apart as they reach your face.
- Keep your elbows at shoulder height.
- Do not lean back to pull.

**FR, steps**
1. Fixez une corde à la poulie à hauteur du visage et tenez un bout dans chaque main.
2. Reculez jusqu’à avoir les bras tendus devant vous.
3. Tirez la corde vers votre visage, coudes hauts et écartés.
4. Revenez lentement jusqu’à avoir les bras tendus.

**FR, tips**
- Écartez les bouts de la corde quand ils arrivent au visage.
- Gardez les coudes à hauteur d’épaules.
- Ne vous penchez pas en arrière pour tirer.

### Underhand Face Pull / Face pull prise supination
`underhand-face-pull` · also works: back, biceps

**EN, steps**
1. Attach a straight bar to the pulley at face height.
2. Hold it with an underhand grip, palms facing up, and step back until your arms are straight.
3. Pull the bar toward your face, elbows out to the sides.
4. Return slowly until your arms are straight.

**EN, tips**
- Squeeze your shoulder blades together at the end.
- Keep your chest up and your body still.
- Do not lean back to pull.

**FR, steps**
1. Fixez une barre droite à la poulie à hauteur du visage.
2. Tenez-la en supination, paumes vers le haut, et reculez jusqu’à avoir les bras tendus.
3. Tirez la barre vers votre visage, coudes vers l’extérieur.
4. Revenez lentement jusqu’à avoir les bras tendus.

**FR, tips**
- Serrez les omoplates en fin de mouvement.
- Gardez la poitrine sortie et le corps immobile.
- Ne vous penchez pas en arrière pour tirer.

### Cable Upright Row / Tirage menton à la poulie
`cable-upright-row` · also works: back, biceps

**EN, steps**
1. Attach a straight bar to the low pulley and stand facing the machine.
2. Hold the bar with an overhand grip, hands about shoulder-width apart, arms straight.
3. Pull the bar up along your body to chest height, elbows leading.
4. Lower it slowly until your arms are straight.

**EN, tips**
- Keep the bar close to your body.
- Stop at chest height, elbows no higher than your shoulders.
- Do not use a very narrow grip.

**FR, steps**
1. Fixez une barre droite à la poulie basse et placez-vous face à la machine.
2. Tenez la barre en pronation, mains à peu près à largeur d’épaules, bras tendus.
3. Tirez la barre le long du corps jusqu’à la poitrine, en menant avec les coudes.
4. Redescendez lentement jusqu’à avoir les bras tendus.

**FR, tips**
- Gardez la barre près du corps.
- Arrêtez-vous à hauteur de poitrine, coudes pas plus hauts que les épaules.
- N’utilisez pas une prise trop serrée.

### Arnold Press (No Back Support) / Développé Arnold (sans dossier)
`arnold-press-flat-bench` · also works: triceps

**EN, steps**
1. Sit on a flat bench with a dumbbell in each hand at shoulder height, palms facing you.
2. Sit tall with your feet flat on the floor.
3. Press the dumbbells up while turning your palms to face forward.
4. Lower them slowly while turning your palms back toward you.

**EN, tips**
- Keep your core tight to stay upright without a backrest.
- Make the turn smooth, not jerky.
- Do not lean back to push the weight.

**FR, steps**
1. Asseyez-vous sur un banc plat avec un haltère dans chaque main à hauteur d’épaules, paumes vers vous.
2. Tenez-vous bien droit, pieds à plat au sol.
3. Poussez les haltères vers le haut en tournant les paumes vers l’avant.
4. Redescendez lentement en tournant les paumes vers vous.

**FR, tips**
- Gainez le ventre pour rester droit sans dossier.
- Faites une rotation fluide, sans à-coups.
- Ne vous penchez pas en arrière pour pousser.

### Arnold Press / Développé Arnold
`arnold-press` · also works: triceps

**EN, steps**
1. Set a bench upright and sit with your back against it.
2. Hold a dumbbell in each hand at shoulder height, palms facing you.
3. Press the dumbbells up while turning your palms to face forward.
4. Lower them slowly while turning your palms back toward you.

**EN, tips**
- Keep your back against the backrest.
- Make the turn smooth, not jerky.
- Do not bang the dumbbells together at the top.

**FR, steps**
1. Réglez le dossier du banc à la verticale et asseyez-vous le dos contre.
2. Tenez un haltère dans chaque main à hauteur d’épaules, paumes vers vous.
3. Poussez les haltères vers le haut en tournant les paumes vers l’avant.
4. Redescendez lentement en tournant les paumes vers vous.

**FR, tips**
- Gardez le dos contre le dossier.
- Faites une rotation fluide, sans à-coups.
- Ne cognez pas les haltères en haut.

### Chest-Supported Lateral Raise / Élévations latérales buste en appui
`chest-supported-lateral-raise` · also works: none

**EN, steps**
1. Set a bench to a low incline and lie face down on it, chest on the pad.
2. Hold a dumbbell in each hand, arms hanging toward the floor.
3. Raise your arms out to the sides up to shoulder height, elbows slightly bent.
4. Lower them slowly.

**EN, tips**
- Keep your chest on the pad the whole time.
- Lead with your elbows.
- Use light dumbbells: you cannot swing the weight here.

**FR, steps**
1. Réglez un banc en légère inclinaison et allongez-vous dessus sur le ventre, poitrine sur le dossier.
2. Tenez un haltère dans chaque main, bras pendants vers le sol.
3. Levez les bras sur les côtés jusqu’à hauteur d’épaules, coudes légèrement fléchis.
4. Redescendez-les lentement.

**FR, tips**
- Gardez la poitrine sur le dossier tout le long.
- Montez en menant avec les coudes.
- Prenez des haltères légers : impossible de tricher avec l’élan ici.

### Dumbbell Front Raise / Élévations frontales haltères
`front-raise` · also works: chest

**EN, steps**
1. Stand tall with a dumbbell in each hand in front of your thighs.
2. Keep your arms almost straight.
3. Lift both dumbbells in front of you up to shoulder height.
4. Lower them slowly.

**EN, tips**
- Keep a slight bend in your elbows.
- Stop at shoulder height.
- Do not swing your body to lift the weights.

**FR, steps**
1. Tenez-vous droit avec un haltère dans chaque main devant les cuisses.
2. Gardez les bras presque tendus.
3. Montez les deux haltères devant vous jusqu’à hauteur d’épaules.
4. Redescendez-les lentement.

**FR, tips**
- Gardez les coudes légèrement fléchis.
- Arrêtez-vous à hauteur d’épaules.
- Ne balancez pas le corps pour monter les charges.

### Incline One-Arm Lateral Raise / Élévation latérale unilatérale sur banc incliné
`incline-single-arm-lateral-raise` · also works: none

**EN, steps**
1. Set a bench to an incline and lie on your side against it.
2. Hold a dumbbell in your top hand, arm hanging in front of you.
3. Raise your arm out to the side, up toward your head, elbow slightly bent.
4. Lower it slowly, finish your reps, then switch sides.

**EN, tips**
- Keep your body still against the bench.
- Use a light dumbbell and move slowly.
- Do not shrug your shoulder.

**FR, steps**
1. Réglez un banc incliné et allongez-vous dessus sur le côté.
2. Tenez un haltère dans la main du dessus, bras pendant devant vous.
3. Levez le bras sur le côté, vers votre tête, coude légèrement fléchi.
4. Redescendez lentement, finissez vos répétitions, puis changez de côté.

**FR, tips**
- Gardez le corps immobile contre le banc.
- Prenez un haltère léger et bougez lentement.
- Ne haussez pas l’épaule.

### Incline Rear Delt Raise / Oiseau sur banc incliné
`incline-rear-delt-raise` · also works: back

**EN, steps**
1. Set a bench to a low incline and lie face down on it, chest on the pad.
2. Hold a dumbbell in each hand, arms hanging down, palms facing each other.
3. Raise your arms out to the sides up to shoulder height, elbows slightly bent.
4. Lower them slowly.

**EN, tips**
- Squeeze your shoulder blades at the top.
- Keep your chest on the pad.
- Use light dumbbells: this is a small muscle.

**FR, steps**
1. Réglez un banc en légère inclinaison et allongez-vous dessus sur le ventre, poitrine sur le dossier.
2. Tenez un haltère dans chaque main, bras pendants, paumes face à face.
3. Levez les bras sur les côtés jusqu’à hauteur d’épaules, coudes légèrement fléchis.
4. Redescendez-les lentement.

**FR, tips**
- Serrez les omoplates en haut.
- Gardez la poitrine sur le dossier.
- Prenez des haltères légers : c’est un petit muscle.

### Seated Bent-Over Rear Delt Fly / Oiseau haltères assis buste penché
`seated-rear-delt-fly` · also works: back

**EN, steps**
1. Sit on the end of a bench with a dumbbell in each hand.
2. Lean forward until your chest is close to your thighs, arms hanging under your legs.
3. Raise your arms out to the sides up to shoulder height, elbows slightly bent.
4. Lower them slowly.

**EN, tips**
- Keep your back flat.
- Stay bent over: do not sit up as you lift.
- Use light dumbbells and a slow pace.

**FR, steps**
1. Asseyez-vous au bout d’un banc avec un haltère dans chaque main.
2. Penchez-vous en avant, poitrine près des cuisses, bras pendants sous les jambes.
3. Levez les bras sur les côtés jusqu’à hauteur d’épaules, coudes légèrement fléchis.
4. Redescendez-les lentement.

**FR, tips**
- Gardez le dos plat.
- Restez penché : ne vous redressez pas en montant.
- Prenez des haltères légers et un rythme lent.

### Bent-Over Rear Delt Fly / Oiseau haltères buste penché
`rear-delt-fly` · also works: back

**EN, steps**
1. Stand with a dumbbell in each hand, knees slightly bent.
2. Hinge at the hips until your chest is almost level with the floor, back flat.
3. Raise your arms out to the sides up to shoulder height, elbows slightly bent.
4. Lower them slowly.

**EN, tips**
- Keep your back flat and your neck in line with it.
- Squeeze your shoulder blades at the top.
- Do not stand up as you lift the weights.

**FR, steps**
1. Tenez-vous debout avec un haltère dans chaque main, genoux légèrement fléchis.
2. Penchez le buste depuis les hanches jusqu’à être presque à l’horizontale, dos plat.
3. Levez les bras sur les côtés jusqu’à hauteur d’épaules, coudes légèrement fléchis.
4. Redescendez-les lentement.

**FR, tips**
- Gardez le dos plat et la nuque dans son prolongement.
- Serrez les omoplates en haut.
- Ne vous redressez pas en montant les charges.

### Chest-Supported Reverse Fly / Oiseau buste en appui
`chest-supported-reverse-fly` · also works: back

**EN, steps**
1. Set a bench to a low incline and lie face down on it, chest on the pad.
2. Hold a dumbbell in each hand, arms hanging down.
3. Open your arms wide out to the sides, elbows slightly bent.
4. Lower them slowly.

**EN, tips**
- Squeeze your shoulder blades together at the top.
- Keep your chest on the pad.
- Do not lift your head to help.

**FR, steps**
1. Réglez un banc en légère inclinaison et allongez-vous dessus sur le ventre, poitrine sur le dossier.
2. Tenez un haltère dans chaque main, bras pendants.
3. Ouvrez grand les bras sur les côtés, coudes légèrement fléchis.
4. Redescendez-les lentement.

**FR, tips**
- Serrez les omoplates en haut.
- Gardez la poitrine sur le dossier.
- Ne relevez pas la tête pour aider.

### Seated Bent-Arm Lateral Raise / Élévations latérales bras fléchis assis
`seated-bent-arm-lateral-raise` · also works: none

**EN, steps**
1. Sit on a bench with a dumbbell in each hand at your sides.
2. Bend your elbows to about 90 degrees.
3. Raise your elbows out to the sides up to shoulder height.
4. Lower them slowly.

**EN, tips**
- Keep the same bend in your elbows all the way.
- Sit tall and keep your body still.
- Do not shrug your shoulders.

**FR, steps**
1. Asseyez-vous sur un banc avec un haltère dans chaque main le long du corps.
2. Pliez les coudes à environ 90 degrés.
3. Levez les coudes sur les côtés jusqu’à hauteur d’épaules.
4. Redescendez-les lentement.

**FR, tips**
- Gardez le même angle de coude tout le long.
- Asseyez-vous droit et gardez le corps immobile.
- Ne haussez pas les épaules.

### Seated Bent-Over Rear Delt Row / Rowing deltoïdes postérieurs assis buste penché
`seated-rear-delt-row` · also works: back, biceps

**EN, steps**
1. Sit on the end of a bench with a dumbbell on the floor at each side.
2. Lean forward until your chest is close to your thighs and grab the dumbbells, arms straight.
3. Pull the dumbbells up with your elbows out wide, to the side of your chest.
4. Lower them slowly.

**EN, tips**
- Keep your elbows wide, away from your body.
- Keep your back flat.
- Do not sit up as you pull.

**FR, steps**
1. Asseyez-vous au bout d’un banc avec un haltère au sol de chaque côté.
2. Penchez-vous en avant, poitrine près des cuisses, et saisissez les haltères, bras tendus.
3. Tirez les haltères vers le haut, coudes écartés, jusqu’au niveau de la poitrine.
4. Redescendez-les lentement.

**FR, tips**
- Gardez les coudes écartés, loin du corps.
- Gardez le dos plat.
- Ne vous redressez pas en tirant.

### Neutral-Grip Dumbbell Shoulder Press / Développé épaules haltères prise neutre
`neutral-grip-shoulder-press` · also works: triceps

**EN, steps**
1. Set a bench upright and sit with your back against it.
2. Hold a dumbbell in each hand at shoulder height, palms facing each other.
3. Press the dumbbells straight up until your arms are straight.
4. Lower them slowly to shoulder height.

**EN, tips**
- Keep your palms facing each other the whole time.
- Keep your back against the backrest.
- Do not arch your lower back.

**FR, steps**
1. Réglez le dossier du banc à la verticale et asseyez-vous le dos contre.
2. Tenez un haltère dans chaque main à hauteur d’épaules, paumes face à face.
3. Poussez les haltères droit vers le haut jusqu’à avoir les bras tendus.
4. Redescendez-les lentement à hauteur d’épaules.

**FR, tips**
- Gardez les paumes face à face tout le long.
- Gardez le dos contre le dossier.
- Ne creusez pas le bas du dos.

### Alternating Front Raise / Élévations frontales alternées
`alternating-front-raise` · also works: chest

**EN, steps**
1. Stand tall with a dumbbell in each hand in front of your thighs.
2. Lift one dumbbell in front of you up to shoulder height, arm almost straight.
3. Lower it slowly.
4. Repeat with the other arm and keep alternating.

**EN, tips**
- Keep your body still as you switch arms.
- Stop at shoulder height.
- Do not swing the weight up.

**FR, steps**
1. Tenez-vous droit avec un haltère dans chaque main devant les cuisses.
2. Montez un haltère devant vous jusqu’à hauteur d’épaules, bras presque tendu.
3. Redescendez-le lentement.
4. Faites de même avec l’autre bras et alternez.

**FR, tips**
- Gardez le corps immobile en changeant de bras.
- Arrêtez-vous à hauteur d’épaules.
- Ne lancez pas la charge vers le haut.

### Standing Dumbbell Shoulder Press / Développé épaules haltères debout
`standing-dumbbell-press` · also works: triceps, abs

**EN, steps**
1. Stand with your feet hip-width apart.
2. Hold a dumbbell in each hand at shoulder height, palms facing forward.
3. Press the dumbbells straight up until your arms are straight.
4. Lower them slowly to shoulder height.

**EN, tips**
- Squeeze your glutes and abs to stay stable.
- Keep your knees still: no push from the legs.
- Do not lean back to push the weight.

**FR, steps**
1. Tenez-vous debout, pieds à largeur de hanches.
2. Tenez un haltère dans chaque main à hauteur d’épaules, paumes vers l’avant.
3. Poussez les haltères droit vers le haut jusqu’à avoir les bras tendus.
4. Redescendez-les lentement à hauteur d’épaules.

**FR, tips**
- Serrez les fessiers et le ventre pour rester stable.
- Gardez les genoux immobiles : pas d’impulsion des jambes.
- Ne vous penchez pas en arrière pour pousser.

### Dumbbell Upright Row / Tirage menton haltères
`dumbbell-upright-row` · also works: back

**EN, steps**
1. Stand tall with a dumbbell in each hand in front of your thighs, palms facing you.
2. Keep your arms straight to start.
3. Pull the dumbbells up along your body to chest height, elbows leading.
4. Lower them slowly.

**EN, tips**
- Keep the dumbbells close to your body.
- Stop when your elbows reach shoulder height.
- Do not shrug or swing to lift the weights.

**FR, steps**
1. Tenez-vous droit avec un haltère dans chaque main devant les cuisses, paumes vers vous.
2. Commencez bras tendus.
3. Tirez les haltères le long du corps jusqu’à la poitrine, en menant avec les coudes.
4. Redescendez-les lentement.

**FR, tips**
- Gardez les haltères près du corps.
- Arrêtez-vous quand les coudes arrivent à hauteur d’épaules.
- Ne haussez pas les épaules et ne balancez pas le corps.

### Machine Lateral Raise / Élévations latérales à la machine
`machine-lateral-raise` · also works: none

**EN, steps**
1. Adjust the seat so your shoulders line up with the machine’s pivot.
2. Sit with your chest or back against the pad and place your arms against the arm pads.
3. Raise your arms out to the sides up to shoulder height.
4. Lower them slowly.

**EN, tips**
- Push with your elbows, not your hands.
- Keep your shoulders down.
- Do not let the weight stack slam between reps.

**FR, steps**
1. Réglez le siège pour aligner vos épaules avec l’axe de la machine.
2. Asseyez-vous poitrine ou dos contre le dossier et placez les bras contre les coussins.
3. Levez les bras sur les côtés jusqu’à hauteur d’épaules.
4. Redescendez-les lentement.

**FR, tips**
- Poussez avec les coudes, pas avec les mains.
- Gardez les épaules basses.
- Ne laissez pas les plaques claquer entre les répétitions.

### Plate-Loaded Military Press / Développé militaire machine à disques
`plate-loaded-military-press` · also works: triceps

**EN, steps**
1. Load the plates evenly and adjust the seat so the handles are at shoulder height.
2. Sit with your back against the pad and grab the handles.
3. Press the handles up until your arms are straight.
4. Lower them slowly to shoulder height.

**EN, tips**
- Keep your back against the pad.
- Do not lock your elbows hard at the top.
- Start light to learn the machine’s path.

**FR, steps**
1. Chargez les disques de façon égale et réglez le siège pour avoir les poignées à hauteur d’épaules.
2. Asseyez-vous dos contre le dossier et saisissez les poignées.
3. Poussez les poignées vers le haut jusqu’à avoir les bras tendus.
4. Redescendez-les lentement à hauteur d’épaules.

**FR, tips**
- Gardez le dos contre le dossier.
- Ne verrouillez pas les coudes brutalement en haut.
- Commencez léger pour apprendre la trajectoire de la machine.

### Machine Shoulder Press (Neutral Grip) / Développé épaules à la machine (prise neutre)
`machine-neutral-grip-shoulder-press` · also works: triceps

**EN, steps**
1. Adjust the seat so the handles are at shoulder height.
2. Sit with your back against the pad and grab the handles with palms facing each other.
3. Press the handles up until your arms are straight.
4. Lower them slowly to shoulder height.

**EN, tips**
- Keep your elbows slightly in front of your body.
- Keep your back against the pad.
- Do not let the weight stack slam between reps.

**FR, steps**
1. Réglez le siège pour avoir les poignées à hauteur d’épaules.
2. Asseyez-vous dos contre le dossier et saisissez les poignées, paumes face à face.
3. Poussez les poignées vers le haut jusqu’à avoir les bras tendus.
4. Redescendez-les lentement à hauteur d’épaules.

**FR, tips**
- Gardez les coudes légèrement devant le corps.
- Gardez le dos contre le dossier.
- Ne laissez pas les plaques claquer entre les répétitions.

### Machine Shoulder Press / Développé épaules à la machine
`machine-shoulder-press` · also works: triceps

**EN, steps**
1. Adjust the seat so the handles are at shoulder height.
2. Sit with your back against the pad and grab the handles with palms facing forward.
3. Press the handles up until your arms are straight.
4. Lower them slowly to shoulder height.

**EN, tips**
- Keep your feet flat and your back on the pad.
- Breathe out as you press up.
- Do not arch your lower back to push more weight.

**FR, steps**
1. Réglez le siège pour avoir les poignées à hauteur d’épaules.
2. Asseyez-vous dos contre le dossier et saisissez les poignées, paumes vers l’avant.
3. Poussez les poignées vers le haut jusqu’à avoir les bras tendus.
4. Redescendez-les lentement à hauteur d’épaules.

**FR, tips**
- Gardez les pieds à plat et le dos sur le dossier.
- Soufflez en poussant vers le haut.
- Ne creusez pas le bas du dos pour pousser plus lourd.

### Plate-Loaded Shoulder Press / Développé épaules machine à disques
`plate-loaded-shoulder-press` · also works: triceps, chest

**EN, steps**
1. Load the plates evenly and adjust the seat so the handles are at shoulder height.
2. Sit back against the angled pad and grab the handles.
3. Press the handles up and slightly forward until your arms are straight.
4. Lower them slowly to shoulder height.

**EN, tips**
- Keep your back against the pad.
- Follow the machine’s path: do not fight it.
- Do not bounce the handles at the bottom.

**FR, steps**
1. Chargez les disques de façon égale et réglez le siège pour avoir les poignées à hauteur d’épaules.
2. Asseyez-vous dos contre le dossier incliné et saisissez les poignées.
3. Poussez les poignées vers le haut et un peu vers l’avant jusqu’à avoir les bras tendus.
4. Redescendez-les lentement à hauteur d’épaules.

**FR, tips**
- Gardez le dos contre le dossier.
- Suivez la trajectoire de la machine sans lutter contre elle.
- Ne faites pas rebondir les poignées en bas.

### Plate-Loaded Shoulder Press (Variation 2) / Développé épaules machine à disques (variante 2)
`plate-loaded-shoulder-press-2` · also works: triceps

**EN, steps**
1. Load the plates evenly and adjust the seat so the handles are at shoulder height.
2. Sit with your back against the pad and your feet on the foot plate.
3. Grab the handles beside your shoulders and press them up until your arms are straight.
4. Lower them slowly to shoulder height.

**EN, tips**
- Keep your back against the pad.
- Start light to learn the machine’s path.
- Do not lock your elbows hard at the top.

**FR, steps**
1. Chargez les disques de façon égale et réglez le siège pour avoir les poignées à hauteur d’épaules.
2. Asseyez-vous dos contre le dossier, pieds sur le repose-pieds.
3. Saisissez les poignées à côté des épaules et poussez-les vers le haut jusqu’à avoir les bras tendus.
4. Redescendez-les lentement à hauteur d’épaules.

**FR, tips**
- Gardez le dos contre le dossier.
- Commencez léger pour apprendre la trajectoire de la machine.
- Ne verrouillez pas les coudes brutalement en haut.

### Plate Front Raise / Élévations frontales avec disque
`plate-front-raise` · also works: chest

**EN, steps**
1. Stand tall and hold a weight plate with both hands at the sides, at hip height.
2. Keep your arms almost straight.
3. Lift the plate in front of you up to shoulder or eye height.
4. Lower it slowly.

**EN, tips**
- Keep your body still and your core tight.
- Start with a light plate.
- Do not lean back to lift the plate.

**FR, steps**
1. Tenez-vous droit et tenez un disque à deux mains par les côtés, à hauteur des hanches.
2. Gardez les bras presque tendus.
3. Montez le disque devant vous jusqu’à hauteur d’épaules ou des yeux.
4. Redescendez-le lentement.

**FR, tips**
- Gardez le corps immobile et le ventre gainé.
- Commencez avec un disque léger.
- Ne vous penchez pas en arrière pour monter le disque.

## Biceps (45)

### Alternating Dumbbell Curl / Curl haltères alterné
`dumbbell-curl` · also works: forearms

**EN, steps**
1. Stand tall holding a dumbbell in each hand, arms by your sides, palms facing forward.
2. Curl one dumbbell up toward your shoulder, keeping the elbow close to your side.
3. Pause briefly at the top, then lower it slowly until the arm is straight.
4. Repeat with the other arm, alternating sides on each rep.

**EN, tips**
- Keep your elbows still; don't swing your body to lift the weight.
- Let the resting arm stay fully still while the other one works.
- Lower the dumbbell as slowly as you lift it.

**FR, steps**
1. Tenez-vous droit, un haltère dans chaque main, bras le long du corps, paumes vers l’avant.
2. Montez un haltère vers l’épaule en gardant le coude près du corps.
3. Marquez une courte pause en haut, puis redescendez lentement jusqu’à tendre le bras.
4. Répétez avec l’autre bras, en alternant à chaque répétition.

**FR, tips**
- Gardez les coudes immobiles ; ne balancez pas le corps pour monter la charge.
- Laissez le bras au repos immobile pendant que l’autre travaille.
- Descendez l’haltère aussi lentement que vous le montez.

### Hammer Curl / Curl marteau
`hammer-curl` · also works: forearms

**EN, steps**
1. Stand tall with a dumbbell in each hand, palms facing your thighs.
2. Keeping your palms facing each other, curl both dumbbells up toward your shoulders.
3. Stop when your forearms are near vertical and squeeze for a moment.
4. Lower the dumbbells slowly until your arms are straight.

**EN, tips**
- Hold the dumbbells like hammers: thumbs up for the whole movement.
- Keep your elbows pinned to your sides instead of letting them drift forward.
- Don't lean back to finish the rep; use a lighter weight instead.

**FR, steps**
1. Tenez-vous droit, un haltère dans chaque main, paumes tournées vers les cuisses.
2. En gardant les paumes face à face, montez les deux haltères vers les épaules.
3. Arrêtez-vous quand les avant-bras sont presque verticaux et contractez un instant.
4. Redescendez lentement les haltères jusqu’à tendre les bras.

**FR, tips**
- Tenez les haltères comme des marteaux : pouces vers le haut pendant tout le mouvement.
- Gardez les coudes collés au corps au lieu de les laisser avancer.
- Ne vous penchez pas en arrière pour finir la répétition ; prenez plutôt plus léger.

### Incline Dumbbell Curl / Curl incliné haltères
`incline-dumbbell-curl` · also works: forearms

**EN, steps**
1. Set a bench to an incline and sit back with a dumbbell in each hand.
2. Let your arms hang straight down behind your body, palms facing forward.
3. Curl the dumbbells up without moving your upper arms forward.
4. Lower them slowly until your arms are fully straight again.

**EN, tips**
- Keep your back and head against the bench during the whole set.
- Start lighter than a standing curl; this position makes the move harder.
- Don't let your elbows swing forward as you lift.

**FR, steps**
1. Réglez un banc en position inclinée et asseyez-vous, un haltère dans chaque main.
2. Laissez les bras pendre tendus derrière le corps, paumes vers l’avant.
3. Montez les haltères sans avancer le haut des bras.
4. Redescendez lentement jusqu’à ce que les bras soient de nouveau tendus.

**FR, tips**
- Gardez le dos et la tête contre le banc pendant toute la série.
- Prenez plus léger que pour un curl debout : cette position rend l’exercice plus difficile.
- Ne laissez pas les coudes partir vers l’avant pendant la montée.

### Band Curl / Curl élastique
`band-curl` · also works: forearms

**EN, steps**
1. Stand on the middle of the band with feet hip-width apart.
2. Hold one end in each hand, arms straight, palms facing forward.
3. Curl your hands up toward your shoulders, keeping the elbows at your sides.
4. Lower slowly, keeping some tension in the band at the bottom.

**EN, tips**
- Control the way down; don't let the band snap your arms back.
- Stand wider or shorten the band for more resistance.
- Check the band for tears before each workout.

**FR, steps**
1. Placez-vous debout sur le milieu de l’élastique, pieds écartés à largeur de hanches.
2. Tenez une extrémité dans chaque main, bras tendus, paumes vers l’avant.
3. Montez les mains vers les épaules en gardant les coudes le long du corps.
4. Redescendez lentement en gardant un peu de tension dans l’élastique en bas.

**FR, tips**
- Contrôlez la descente ; ne laissez pas l’élastique ramener vos bras d’un coup.
- Écartez davantage les pieds ou raccourcissez l’élastique pour plus de résistance.
- Vérifiez que l’élastique n’est pas abîmé avant chaque séance.

### Chin-Up / Traction supination
`chin-up` · also works: back, forearms, shoulders

**EN, steps**
1. Grip the bar with palms facing you, hands about shoulder-width apart.
2. Hang with arms straight and tighten your stomach.
3. Pull yourself up until your chin passes above the bar.
4. Lower yourself slowly until your arms are straight again.

**EN, tips**
- Avoid kicking or swinging your legs to get up.
- Can't do one yet? Jump to the top and lower yourself slowly, or use a band for help.
- Pull your shoulders down and back at the start of each rep.

**FR, steps**
1. Saisissez la barre paumes tournées vers vous, mains à largeur d’épaules.
2. Suspendez-vous bras tendus et gainez le ventre.
3. Tirez-vous vers le haut jusqu’à ce que le menton passe au-dessus de la barre.
4. Redescendez lentement jusqu’à ce que les bras soient de nouveau tendus.

**FR, tips**
- Évitez de donner des coups de jambes ou de vous balancer pour monter.
- Pas encore de traction complète ? Sautez en haut puis descendez lentement, ou aidez-vous d’un élastique.
- Abaissez et reculez les épaules au début de chaque répétition.

### Barbell Curl / Curl barre
`barbell-curl` · also works: forearms

**EN, steps**
1. Stand tall holding a barbell with palms facing forward, hands shoulder-width apart.
2. Let the bar rest against your thighs with arms straight.
3. Curl the bar up toward your chest, keeping your elbows at your sides.
4. Lower the bar slowly back to your thighs.

**EN, tips**
- Keep your back straight; don't lean back or swing the bar up.
- Keep your wrists straight, not bent back.
- Use a weight you can lift with strict form for every rep.

**FR, steps**
1. Tenez-vous droit, la barre en main, paumes vers l’avant, mains à largeur d’épaules.
2. Laissez la barre contre les cuisses, bras tendus.
3. Montez la barre vers la poitrine en gardant les coudes le long du corps.
4. Redescendez lentement la barre jusqu’aux cuisses.

**FR, tips**
- Gardez le dos droit ; ne vous penchez pas en arrière et ne lancez pas la barre.
- Gardez les poignets droits, sans les casser vers l’arrière.
- Choisissez une charge que vous pouvez monter proprement à chaque répétition.

### Barbell Preacher Curl / Curl pupitre barre
`barbell-preacher-curl` · also works: forearms

**EN, steps**
1. Sit at the preacher bench and rest the back of your upper arms on the pad.
2. Hold the barbell with palms facing up, hands shoulder-width apart.
3. Curl the bar up toward your shoulders without lifting your arms off the pad.
4. Lower the bar slowly until your arms are almost straight.

**EN, tips**
- Adjust the seat so your armpits sit near the top of the pad.
- Go slowly at the bottom; don't let the bar drop into a locked arm.
- Start lighter than a standing barbell curl.

**FR, steps**
1. Asseyez-vous au pupitre et posez l’arrière du haut des bras sur le coussin.
2. Tenez la barre paumes vers le haut, mains à largeur d’épaules.
3. Montez la barre vers les épaules sans décoller les bras du coussin.
4. Redescendez lentement la barre jusqu’à ce que les bras soient presque tendus.

**FR, tips**
- Réglez le siège pour que les aisselles soient près du haut du coussin.
- Allez doucement en bas ; ne laissez pas la barre tomber bras verrouillés.
- Commencez plus léger qu’au curl barre debout.

### Cable Curl (EZ Bar) / Curl à la poulie (barre EZ)
`cable-ez-bar-curl` · also works: forearms

**EN, steps**
1. Attach an EZ bar to a low pulley and stand facing the machine.
2. Grip the angled parts of the bar, palms facing up, arms straight.
3. Curl the bar toward your chest, keeping your elbows at your sides.
4. Lower slowly until your arms are straight, keeping the cable tight.

**EN, tips**
- Stand close enough that the cable pulls straight up, not from far in front.
- Don't lean back to move the weight; keep your body still.
- The angled grip is often more comfortable for the wrists than a straight bar.

**FR, steps**
1. Fixez une barre EZ à la poulie basse et placez-vous face à l’appareil.
2. Saisissez les parties coudées de la barre, paumes vers le haut, bras tendus.
3. Montez la barre vers la poitrine en gardant les coudes le long du corps.
4. Redescendez lentement jusqu’à tendre les bras, en gardant le câble tendu.

**FR, tips**
- Placez-vous assez près pour que le câble tire vers le haut, pas de loin devant.
- Ne vous penchez pas en arrière pour déplacer la charge ; gardez le corps immobile.
- La prise coudée est souvent plus confortable pour les poignets qu’une barre droite.

### Close-Grip Cable Curl / Curl poulie prise serrée
`cable-close-grip-curl` · also works: forearms

**EN, steps**
1. Attach a bar to a low pulley and stand facing the machine.
2. Grip the bar with palms up, hands close together in the middle.
3. Curl the bar up toward your chest, elbows tucked at your sides.
4. Lower the bar slowly until your arms are straight.

**EN, tips**
- Keep your hands a few centimetres apart, not touching.
- Keep your elbows from flaring out as the bar rises.
- Avoid rocking your hips to start the movement.

**FR, steps**
1. Fixez une barre à la poulie basse et placez-vous face à l’appareil.
2. Saisissez la barre paumes vers le haut, mains rapprochées au centre.
3. Montez la barre vers la poitrine, coudes serrés le long du corps.
4. Redescendez lentement la barre jusqu’à tendre les bras.

**FR, tips**
- Gardez les mains espacées de quelques centimètres, sans qu’elles se touchent.
- Empêchez les coudes de s’écarter quand la barre monte.
- Évitez de donner un coup de hanches pour lancer le mouvement.

### Cable Curl / Curl à la poulie basse
`cable-curl` · also works: forearms

**EN, steps**
1. Attach a short bar to the low pulley and stand facing the machine, feet hip-width apart.
2. Hold the bar with palms facing up, arms straight in front of your thighs.
3. Curl the bar up toward your shoulders without moving your elbows.
4. Lower it slowly, stopping before the weight stack touches down.

**EN, tips**
- The cable keeps tension all the way, so move smoothly without jerking.
- Keep your shoulders relaxed and down, not shrugged.
- Don't swing your body; lower the weight if you need to.

**FR, steps**
1. Fixez une barre courte à la poulie basse et placez-vous face à l’appareil, pieds à largeur de hanches.
2. Tenez la barre paumes vers le haut, bras tendus devant les cuisses.
3. Montez la barre vers les épaules sans bouger les coudes.
4. Redescendez lentement, en vous arrêtant avant que les poids ne touchent.

**FR, tips**
- Le câble garde la tension tout du long : bougez de façon fluide, sans à-coups.
- Gardez les épaules basses et relâchées, sans les hausser.
- Ne balancez pas le corps ; baissez la charge si nécessaire.

### Cable Curl (Straight Bar) / Curl poulie barre droite
`cable-straight-bar-curl` · also works: forearms

**EN, steps**
1. Attach a straight bar to a low pulley and stand facing the machine.
2. Grip the bar shoulder-width apart, palms facing up, arms straight.
3. Curl the bar up toward your chest, keeping your upper arms still.
4. Lower slowly until your arms are straight again.

**EN, tips**
- If the straight bar feels uncomfortable on your wrists, try the EZ bar version.
- Keep your wrists in line with your forearms.
- Don't lean back at the top of the rep.

**FR, steps**
1. Fixez une barre droite à la poulie basse et placez-vous face à l’appareil.
2. Saisissez la barre à largeur d’épaules, paumes vers le haut, bras tendus.
3. Montez la barre vers la poitrine en gardant le haut des bras immobile.
4. Redescendez lentement jusqu’à ce que les bras soient de nouveau tendus.

**FR, tips**
- Si la barre droite gêne vos poignets, essayez la version avec barre EZ.
- Gardez les poignets dans l’alignement des avant-bras.
- Ne vous penchez pas en arrière en haut du mouvement.

### Single-Arm Cable Curl / Curl unilatéral à la poulie
`single-arm-cable-curl` · also works: forearms

**EN, steps**
1. Attach a single handle to a low pulley and hold it in one hand, palm facing up.
2. Stand facing the machine with your arm straight and elbow at your side.
3. Curl the handle up toward your shoulder without moving your elbow.
4. Lower slowly, finish all reps, then switch arms.

**EN, tips**
- Keep your hips and shoulders square; don't twist toward the working arm.
- Do the same number of reps with each arm.
- Hold the machine with your free hand for balance if needed.

**FR, steps**
1. Fixez une poignée à la poulie basse et tenez-la d’une main, paume vers le haut.
2. Placez-vous face à l’appareil, bras tendu, coude le long du corps.
3. Montez la poignée vers l’épaule sans bouger le coude.
4. Redescendez lentement, faites toutes les répétitions, puis changez de bras.

**FR, tips**
- Gardez les hanches et les épaules de face ; ne pivotez pas vers le bras qui travaille.
- Faites le même nombre de répétitions avec chaque bras.
- Tenez-vous à l’appareil avec la main libre si besoin d’équilibre.

### Cable Reverse Curl / Curl inversé à la poulie
`cable-reverse-curl` · also works: forearms

**EN, steps**
1. Attach a straight bar to a low pulley and stand facing the machine.
2. Grip the bar with palms facing down, hands shoulder-width apart.
3. Curl the bar up toward your chest, keeping your elbows at your sides.
4. Lower slowly until your arms are straight.

**EN, tips**
- Use a lighter weight than a normal curl; the palms-down grip is harder.
- Keep your wrists straight, not dropping or curling.
- Avoid swinging; move slowly in both directions.

**FR, steps**
1. Fixez une barre droite à la poulie basse et placez-vous face à l’appareil.
2. Saisissez la barre paumes vers le bas, mains à largeur d’épaules.
3. Montez la barre vers la poitrine en gardant les coudes le long du corps.
4. Redescendez lentement jusqu’à tendre les bras.

**FR, tips**
- Prenez plus léger que pour un curl classique : la prise paumes vers le bas est plus difficile.
- Gardez les poignets droits, sans les plier ni les enrouler.
- Évitez de vous balancer ; bougez lentement dans les deux sens.

### Rope Hammer Preacher Curl / Curl marteau pupitre à la corde
`rope-hammer-preacher-curl` · also works: forearms

**EN, steps**
1. Place a preacher bench in front of a low pulley with a rope attached.
2. Rest your upper arms on the pad and hold the rope ends with palms facing each other.
3. Curl the rope up toward your face without lifting your arms off the pad.
4. Lower slowly until your arms are almost straight.

**EN, tips**
- Keep your thumbs pointing up the whole time, like holding a hammer.
- Keep the back of your arms flat on the pad.
- Control the bottom of the movement; don't let the weight pull your arms straight.

**FR, steps**
1. Placez un pupitre devant une poulie basse équipée d’une corde.
2. Posez le haut des bras sur le coussin et tenez les extrémités de la corde, paumes face à face.
3. Montez la corde vers le visage sans décoller les bras du coussin.
4. Redescendez lentement jusqu’à ce que les bras soient presque tendus.

**FR, tips**
- Gardez les pouces vers le haut tout du long, comme si vous teniez un marteau.
- Gardez l’arrière des bras bien à plat sur le coussin.
- Contrôlez le bas du mouvement ; ne laissez pas la charge vous tendre les bras.

### Single-Arm High Cable Curl / Curl unilatéral poulie haute
`high-cable-curl` · also works: forearms, shoulders

**EN, steps**
1. Set a pulley at shoulder height or above and attach a single handle.
2. Stand side-on to the machine and hold the handle, arm straight out to the side, palm up.
3. Curl the handle toward the side of your head, keeping your upper arm still.
4. Straighten your arm slowly, finish your reps, then switch sides.

**EN, tips**
- Keep your elbow at the same height during the whole rep.
- Don't lean toward or away from the machine to move the weight.
- Use a light weight and focus on a slow, controlled squeeze.

**FR, steps**
1. Réglez une poulie à hauteur d’épaule ou plus haut et fixez une poignée.
2. Placez-vous de profil, la poignée en main, bras tendu sur le côté, paume vers le haut.
3. Ramenez la poignée vers le côté de la tête en gardant le haut du bras immobile.
4. Tendez lentement le bras, finissez vos répétitions, puis changez de côté.

**FR, tips**
- Gardez le coude à la même hauteur pendant toute la répétition.
- Ne vous penchez pas vers l’appareil ni à l’opposé pour déplacer la charge.
- Prenez une charge légère et misez sur une contraction lente et contrôlée.

### Behind-the-Body Cable Curl / Curl poulie derrière le corps
`bayesian-curl` · also works: forearms

**EN, steps**
1. Attach a single handle to a low pulley and stand facing away from the machine.
2. Hold the handle in one hand and step forward until your arm is pulled slightly behind your body.
3. Curl the handle forward and up toward your shoulder, keeping the elbow back.
4. Lower slowly until your arm is straight behind you, then switch arms.

**EN, tips**
- Take a staggered stance, one foot forward, for better balance.
- Keep your elbow from drifting forward as you curl.
- Start light; the stretched position makes this curl feel harder.

**FR, steps**
1. Fixez une poignée à la poulie basse et placez-vous dos à l’appareil.
2. Tenez la poignée d’une main et avancez jusqu’à ce que le bras soit tiré légèrement derrière le corps.
3. Montez la poignée vers l’épaule en gardant le coude en arrière.
4. Redescendez lentement jusqu’à tendre le bras derrière vous, puis changez de bras.

**FR, tips**
- Placez un pied devant l’autre pour un meilleur équilibre.
- Empêchez le coude de partir vers l’avant pendant la montée.
- Commencez léger : la position étirée rend ce curl plus difficile.

### Seated Alternating Hammer Curl / Curl marteau alterné assis
`seated-alternate-hammer-curl` · also works: forearms

**EN, steps**
1. Sit on the end of a bench with your back straight and feet flat on the floor.
2. Hold a dumbbell in each hand at your sides, palms facing in.
3. Curl one dumbbell up toward your shoulder, thumb pointing up.
4. Lower it slowly, then repeat with the other arm.

**EN, tips**
- Sitting stops you from using your legs; keep your upper body still too.
- Don't let the dumbbells hit the bench at the bottom.
- Keep your palms facing in the whole time; don't rotate them.

**FR, steps**
1. Asseyez-vous au bout d’un banc, dos droit, pieds à plat au sol.
2. Tenez un haltère dans chaque main le long du corps, paumes vers l’intérieur.
3. Montez un haltère vers l’épaule, pouce vers le haut.
4. Redescendez-le lentement, puis répétez avec l’autre bras.

**FR, tips**
- La position assise empêche d’utiliser les jambes ; gardez aussi le buste immobile.
- Ne laissez pas les haltères taper le banc en bas.
- Gardez les paumes vers l’intérieur tout du long, sans les tourner.

### Dumbbell Reverse Curl / Curl inversé haltères
`dumbbell-reverse-curl` · also works: forearms

**EN, steps**
1. Stand tall holding a dumbbell in each hand, palms facing behind you.
2. Keep your elbows close to your sides and your wrists straight.
3. Curl both dumbbells up toward your shoulders, palms staying down.
4. Lower slowly until your arms are straight.

**EN, tips**
- Pick lighter dumbbells than for a regular curl.
- Don't let your wrists bend down as you lift.
- Keep your body still; no swinging from the hips.

**FR, steps**
1. Tenez-vous droit, un haltère dans chaque main, paumes tournées vers l’arrière.
2. Gardez les coudes près du corps et les poignets droits.
3. Montez les deux haltères vers les épaules, paumes toujours vers le bas.
4. Redescendez lentement jusqu’à tendre les bras.

**FR, tips**
- Choisissez des haltères plus légers que pour un curl classique.
- Ne laissez pas les poignets plier vers le bas pendant la montée.
- Gardez le corps immobile ; pas d’élan avec les hanches.

### Dumbbell Biceps Curl / Curl biceps haltères
`dumbbell-biceps-curl` · also works: forearms

**EN, steps**
1. Stand tall with a dumbbell in each hand, arms straight, palms facing forward.
2. Brace your stomach and keep your elbows at your sides.
3. Curl both dumbbells up together toward your shoulders.
4. Lower them slowly until your arms are straight.

**EN, tips**
- Keep your elbows still; don't swing your body to lift the weight.
- Straighten your arms fully at the bottom of each rep.
- Keep your shoulders down; don't shrug as the dumbbells rise.

**FR, steps**
1. Tenez-vous droit, un haltère dans chaque main, bras tendus, paumes vers l’avant.
2. Gainez le ventre et gardez les coudes le long du corps.
3. Montez les deux haltères ensemble vers les épaules.
4. Redescendez-les lentement jusqu’à tendre les bras.

**FR, tips**
- Gardez les coudes immobiles ; ne balancez pas le corps pour monter la charge.
- Tendez complètement les bras en bas de chaque répétition.
- Gardez les épaules basses ; ne les haussez pas quand les haltères montent.

### Concentration Curl / Curl concentré
`concentration-curl` · also works: forearms

**EN, steps**
1. Sit on a bench with your feet wide and a dumbbell in one hand.
2. Lean forward slightly and rest the back of that upper arm against your inner thigh.
3. Curl the dumbbell up toward your shoulder, keeping your arm against your thigh.
4. Lower slowly until your arm is straight, then switch sides after your reps.

**EN, tips**
- Only your forearm moves; your shoulder and upper body stay still.
- Don't push off your thigh with your arm to help the lift.
- Rest your free hand on your other knee for support.

**FR, steps**
1. Asseyez-vous sur un banc, pieds écartés, un haltère dans une main.
2. Penchez-vous légèrement et appuyez l’arrière du haut du bras contre l’intérieur de la cuisse.
3. Montez l’haltère vers l’épaule en gardant le bras contre la cuisse.
4. Redescendez lentement jusqu’à tendre le bras, puis changez de côté après vos répétitions.

**FR, tips**
- Seul l’avant-bras bouge ; l’épaule et le buste restent immobiles.
- Ne poussez pas sur la cuisse avec le bras pour aider la montée.
- Posez la main libre sur l’autre genou pour vous stabiliser.

### Cross-Body Hammer Curl / Curl marteau croisé
`cross-body-hammer-curl` · also works: forearms

**EN, steps**
1. Stand tall with a dumbbell in each hand, palms facing your thighs.
2. Curl one dumbbell up and across your body toward the opposite shoulder.
3. Keep your thumb pointing up as the dumbbell rises.
4. Lower it slowly back to your side, then repeat with the other arm.

**EN, tips**
- Don't twist your torso; only the arm moves across.
- Keep the elbow close to your body throughout.
- Lower with control instead of letting the dumbbell drop.

**FR, steps**
1. Tenez-vous droit, un haltère dans chaque main, paumes tournées vers les cuisses.
2. Montez un haltère en diagonale devant le corps, vers l’épaule opposée.
3. Gardez le pouce vers le haut pendant la montée.
4. Redescendez-le lentement le long du corps, puis répétez avec l’autre bras.

**FR, tips**
- Ne tournez pas le buste ; seul le bras traverse devant le corps.
- Gardez le coude près du corps pendant tout le mouvement.
- Contrôlez la descente au lieu de laisser tomber l’haltère.

### Alternating Hammer Curl / Curl marteau alterné
`alternate-hammer-curl` · also works: forearms

**EN, steps**
1. Stand tall with a dumbbell in each hand at your sides, palms facing in.
2. Curl one dumbbell straight up toward your shoulder, thumb pointing up.
3. Lower it slowly until your arm is straight.
4. Repeat with the other arm, alternating on each rep.

**EN, tips**
- Finish lowering one arm before starting the other.
- Don't rock side to side as you switch arms.
- Keep your elbows by your sides instead of letting them move forward.

**FR, steps**
1. Tenez-vous droit, un haltère dans chaque main le long du corps, paumes vers l’intérieur.
2. Montez un haltère droit vers l’épaule, pouce vers le haut.
3. Redescendez-le lentement jusqu’à tendre le bras.
4. Répétez avec l’autre bras, en alternant à chaque répétition.

**FR, tips**
- Terminez la descente d’un bras avant de commencer l’autre.
- Ne vous balancez pas d’un côté à l’autre en changeant de bras.
- Gardez les coudes le long du corps au lieu de les laisser avancer.

### Incline Biceps Curl (Both Arms) / Curl incliné haltères (deux bras)
`incline-biceps-curl` · also works: forearms

**EN, steps**
1. Sit back on an incline bench with a dumbbell in each hand.
2. Let both arms hang straight down, palms facing forward.
3. Curl both dumbbells up at the same time, keeping your upper arms still.
4. Lower both slowly until your arms are straight.

**EN, tips**
- Move both arms at the same speed so they stay level.
- Keep your shoulders back against the bench; don't roll them forward.
- Choose a weight light enough to lift both arms without swinging.

**FR, steps**
1. Asseyez-vous dos contre un banc incliné, un haltère dans chaque main.
2. Laissez les deux bras pendre tendus, paumes vers l’avant.
3. Montez les deux haltères en même temps en gardant le haut des bras immobile.
4. Redescendez-les lentement jusqu’à tendre les bras.

**FR, tips**
- Bougez les deux bras à la même vitesse pour qu’ils restent au même niveau.
- Gardez les épaules plaquées contre le banc ; ne les enroulez pas vers l’avant.
- Choisissez une charge assez légère pour monter les deux bras sans élan.

### Alternating Incline Dumbbell Curl / Curl incliné haltères alterné
`alternate-incline-curl` · also works: forearms

**EN, steps**
1. Set the bench to a slight incline and sit back with a dumbbell in each hand.
2. Let both arms hang straight down, palms facing forward.
3. Curl one dumbbell up toward your shoulder, keeping your upper arm still.
4. Lower it slowly until the arm is fully straight again.
5. Repeat with the other arm and keep alternating.

**EN, tips**
- Keep your back and head on the bench; don't let your shoulders roll forward.
- Start lighter than on standing curls: the reclined position makes the start of the lift harder.
- Lower all the way down each rep instead of stopping halfway.

**FR, steps**
1. Réglez le banc légèrement incliné et asseyez-vous dos appuyé, un haltère dans chaque main.
2. Laissez les deux bras pendre vers le bas, paumes tournées vers l’avant.
3. Montez un haltère vers l’épaule en gardant le haut du bras immobile.
4. Redescendez lentement jusqu’à ce que le bras soit de nouveau tendu.
5. Répétez avec l’autre bras et continuez en alternant.

**FR, tips**
- Gardez le dos et la tête contre le banc ; ne laissez pas les épaules partir vers l’avant.
- Prenez plus léger que pour un curl debout : la position inclinée rend le début du mouvement plus difficile.
- Redescendez complètement à chaque répétition au lieu de vous arrêter à mi-chemin.

### Incline Hammer Curl / Curl marteau incliné
`incline-hammer-curl` · also works: forearms

**EN, steps**
1. Set the bench to a slight incline and sit back with a dumbbell in each hand.
2. Let your arms hang straight down with palms facing each other.
3. Curl the dumbbells up, keeping your palms facing in the whole time.
4. Stop just before your forearms are vertical, then lower slowly to full extension.

**EN, tips**
- Keep your elbows pointing down; don't let them drift forward as you lift.
- Keep your wrists straight, like holding a hammer, and don't twist the dumbbells.

**FR, steps**
1. Réglez le banc légèrement incliné et asseyez-vous dos appuyé, un haltère dans chaque main.
2. Laissez les bras pendre vers le bas, paumes face à face.
3. Montez les haltères en gardant les paumes face à face tout au long du mouvement.
4. Arrêtez-vous juste avant que les avant-bras soient verticaux, puis redescendez lentement bras tendus.

**FR, tips**
- Gardez les coudes orientés vers le bas ; ne les laissez pas avancer pendant la montée.
- Gardez les poignets droits, comme si vous teniez un marteau, sans tourner les haltères.

### One-Arm Hammer Preacher Curl / Curl marteau pupitre unilatéral
`hammer-preacher-curl` · also works: forearms

**EN, steps**
1. Sit at the preacher bench and rest the back of one upper arm flat on the pad.
2. Hold a dumbbell with your palm facing in, thumb pointing up.
3. Curl the dumbbell up toward your shoulder, keeping your thumb up.
4. Lower it slowly until your arm is almost straight, then repeat before switching arms.

**EN, tips**
- Keep your armpit snug against the top of the pad so the arm can't lift off.
- Control the way down; don't let the dumbbell drop at the bottom.

**FR, steps**
1. Asseyez-vous au pupitre et posez l’arrière d’un bras bien à plat sur le coussin.
2. Tenez un haltère paume tournée vers l’intérieur, pouce vers le haut.
3. Montez l’haltère vers l’épaule en gardant le pouce vers le haut.
4. Redescendez lentement jusqu’à ce que le bras soit presque tendu, puis répétez avant de changer de bras.

**FR, tips**
- Gardez l’aisselle bien calée en haut du coussin pour que le bras ne décolle pas.
- Contrôlez la descente ; ne laissez pas l’haltère tomber en bas du mouvement.

### One-Arm Zottman Preacher Curl / Curl Zottman pupitre unilatéral
`zottman-preacher-curl` · also works: forearms

**EN, steps**
1. Sit at the preacher bench with one upper arm flat on the pad, palm facing up.
2. Curl the dumbbell up toward your shoulder.
3. At the top, turn your wrist so your palm faces down.
4. Lower slowly with the palm down, then turn it back up at the bottom.

**EN, tips**
- Turn your hand only at the top and bottom, not while the weight is moving.
- Use a light dumbbell: the palm-down lowering is the harder part.
- Keep the back of your arm on the pad for the whole set.

**FR, steps**
1. Asseyez-vous au pupitre, un bras à plat sur le coussin, paume vers le haut.
2. Montez l’haltère vers l’épaule.
3. En haut, tournez le poignet pour que la paume regarde vers le bas.
4. Redescendez lentement paume vers le bas, puis retournez-la vers le haut en bas du mouvement.

**FR, tips**
- Tournez la main seulement en haut et en bas, pas pendant que la charge bouge.
- Prenez un haltère léger : la descente paume vers le bas est la partie la plus difficile.
- Gardez l’arrière du bras sur le coussin pendant toute la série.

### Dumbbell Preacher Curl / Curl pupitre haltère
`dumbbell-preacher-curl` · also works: forearms

**EN, steps**
1. Adjust the seat so your armpits sit just over the top of the preacher pad.
2. Rest the back of your upper arm on the pad and hold the dumbbell palm up.
3. Curl the dumbbell up until your forearm is nearly vertical.
4. Lower it slowly until your arm is almost straight.

**EN, tips**
- Stop just short of locking your elbow at the bottom and keep control there.
- Don't lift your elbow or shoulder off the pad to help the weight up.

**FR, steps**
1. Réglez le siège pour que vos aisselles arrivent juste au-dessus du haut du pupitre.
2. Posez l’arrière du bras sur le coussin et tenez l’haltère paume vers le haut.
3. Montez l’haltère jusqu’à ce que l’avant-bras soit presque vertical.
4. Redescendez lentement jusqu’à ce que le bras soit presque tendu.

**FR, tips**
- Arrêtez-vous juste avant de verrouiller le coude en bas et gardez le contrôle à ce moment-là.
- Ne décollez pas le coude ni l’épaule du coussin pour aider à monter la charge.

### Dumbbell Reverse Spider Curl / Spider curl inversé haltères
`reverse-spider-curl` · also works: forearms

**EN, steps**
1. Set a bench to an incline and lie chest-down on it, a dumbbell in each hand.
2. Let your arms hang straight down, palms facing behind you.
3. Curl the dumbbells up, keeping your palms facing down and your elbows still.
4. Lower them slowly until your arms are straight again.

**EN, tips**
- Keep your chest on the bench; don't lift your torso to help the weight.
- Keep your wrists straight in line with your forearms.
- Go light: the palms-down grip makes this curl harder.

**FR, steps**
1. Réglez un banc incliné et allongez-vous dessus sur le ventre, un haltère dans chaque main.
2. Laissez les bras pendre vers le bas, paumes tournées vers l’arrière.
3. Montez les haltères en gardant les paumes vers le bas et les coudes immobiles.
4. Redescendez lentement jusqu’à ce que les bras soient de nouveau tendus.

**FR, tips**
- Gardez la poitrine sur le banc ; ne relevez pas le buste pour aider la charge.
- Gardez les poignets droits, dans l’alignement des avant-bras.
- Prenez léger : la prise paumes vers le bas rend ce curl plus difficile.

### Seated Dumbbell Curl / Curl haltères assis
`seated-dumbbell-curl` · also works: forearms

**EN, steps**
1. Sit on the bench with your back straight and feet flat on the floor.
2. Hold a dumbbell in each hand, arms straight at your sides, palms facing forward.
3. Curl the dumbbells up toward your shoulders, keeping your elbows by your sides.
4. Lower them slowly until your arms are straight.

**EN, tips**
- Sit tall and don't lean back to lift the weight.
- Keep your elbows still; only your forearms should move.

**FR, steps**
1. Asseyez-vous sur le banc, le dos droit et les pieds à plat au sol.
2. Tenez un haltère dans chaque main, bras tendus le long du corps, paumes vers l’avant.
3. Montez les haltères vers les épaules en gardant les coudes près du corps.
4. Redescendez lentement jusqu’à ce que les bras soient tendus.

**FR, tips**
- Restez bien droit et ne vous penchez pas en arrière pour monter la charge.
- Gardez les coudes immobiles ; seuls les avant-bras bougent.

### Seated Hammer Curl / Curl marteau assis
`seated-hammer-curl` · also works: forearms

**EN, steps**
1. Sit on the end of the bench with your feet flat and back straight.
2. Hold a dumbbell in each hand at your sides, palms facing your body.
3. Curl the dumbbells up with your thumbs pointing up.
4. Lower them slowly back to your sides.

**EN, tips**
- Keep your palms facing in for the whole movement; don't rotate your wrists.
- Avoid rocking your upper body to get the dumbbells moving.

**FR, steps**
1. Asseyez-vous au bout du banc, pieds à plat et dos droit.
2. Tenez un haltère dans chaque main le long du corps, paumes tournées vers vous.
3. Montez les haltères en gardant les pouces vers le haut.
4. Redescendez lentement le long du corps.

**FR, tips**
- Gardez les paumes vers l’intérieur pendant tout le mouvement ; ne tournez pas les poignets.
- Évitez de balancer le haut du corps pour lancer les haltères.

### Two-Arm Dumbbell Preacher Curl / Curl pupitre haltères deux bras
`two-arm-dumbbell-preacher-curl` · also works: forearms

**EN, steps**
1. Sit at the preacher bench and rest the backs of both upper arms on the pad.
2. Hold a dumbbell in each hand, palms facing up.
3. Curl both dumbbells up together until your forearms are nearly vertical.
4. Lower them slowly together until your arms are almost straight.

**EN, tips**
- Move both arms at the same speed so one side doesn't take over.
- Keep both elbows on the pad; don't lean back to finish the rep.

**FR, steps**
1. Asseyez-vous au pupitre et posez l’arrière des deux bras sur le coussin.
2. Tenez un haltère dans chaque main, paumes vers le haut.
3. Montez les deux haltères en même temps jusqu’à ce que les avant-bras soient presque verticaux.
4. Redescendez-les lentement ensemble jusqu’à ce que les bras soient presque tendus.

**FR, tips**
- Bougez les deux bras à la même vitesse pour qu’un côté ne prenne pas le dessus.
- Gardez les deux coudes sur le coussin ; ne basculez pas en arrière pour finir la répétition.

### Single-Arm Dumbbell Preacher Curl / Curl pupitre haltère unilatéral
`single-arm-dumbbell-preacher-curl` · also works: forearms

**EN, steps**
1. Sit or stand at the preacher bench and place one upper arm flat on the pad.
2. Hold the dumbbell palm up; rest your free hand on the pad for balance.
3. Curl the dumbbell up toward your shoulder.
4. Lower it slowly until your arm is almost straight, then switch arms after the set.

**EN, tips**
- Do the same number of reps with each arm, starting with your weaker side.
- Don't twist your torso or shrug your shoulder to lift the weight.

**FR, steps**
1. Asseyez-vous ou tenez-vous debout au pupitre et posez un bras à plat sur le coussin.
2. Tenez l’haltère paume vers le haut ; posez la main libre sur le coussin pour vous stabiliser.
3. Montez l’haltère vers l’épaule.
4. Redescendez lentement jusqu’à ce que le bras soit presque tendu, puis changez de bras à la fin de la série.

**FR, tips**
- Faites le même nombre de répétitions de chaque côté, en commençant par le bras le plus faible.
- Ne tournez pas le buste et ne haussez pas l’épaule pour monter la charge.

### One-Arm Curl Over Incline Bench / Curl unilatéral appuyé sur banc incliné
`incline-bench-support-curl` · also works: forearms

**EN, steps**
1. Set a bench to a steep incline and stand behind it.
2. Drape one upper arm over the top of the backrest, holding a dumbbell palm up.
3. Curl the dumbbell up toward your shoulder, keeping your arm on the bench.
4. Lower it slowly until your arm is almost straight, then switch arms after the set.

**EN, tips**
- Place the backrest high in your armpit so your arm stays steady.
- Don't let the dumbbell drop at the bottom; slow down near full extension.

**FR, steps**
1. Réglez un banc fortement incliné et placez-vous derrière.
2. Posez un bras par-dessus le haut du dossier, l’haltère en main paume vers le haut.
3. Montez l’haltère vers l’épaule en gardant le bras appuyé sur le banc.
4. Redescendez lentement jusqu’à ce que le bras soit presque tendu, puis changez de bras à la fin de la série.

**FR, tips**
- Placez le haut du dossier bien sous l’aisselle pour que le bras reste stable.
- Ne laissez pas l’haltère tomber en bas ; ralentissez à l’approche du bras tendu.

### Zottman Curl / Curl Zottman
`zottman-curl` · also works: forearms

**EN, steps**
1. Stand tall with a dumbbell in each hand, arms at your sides, palms facing forward.
2. Curl the dumbbells up toward your shoulders.
3. At the top, turn your wrists so your palms face down.
4. Lower slowly with palms down, then turn them forward again at the bottom.

**EN, tips**
- Rotate your hands only at the top and bottom of each rep.
- Pick a weight you can lower with control palms down.
- Keep your elbows by your sides; don't swing your body.

**FR, steps**
1. Tenez-vous droit, un haltère dans chaque main, bras le long du corps, paumes vers l’avant.
2. Montez les haltères vers les épaules.
3. En haut, tournez les poignets pour que les paumes regardent vers le bas.
4. Redescendez lentement paumes vers le bas, puis retournez-les vers l’avant en bas.

**FR, tips**
- Tournez les mains uniquement en haut et en bas de chaque répétition.
- Choisissez une charge que vous pouvez descendre en contrôle, paumes vers le bas.
- Gardez les coudes près du corps ; ne balancez pas le corps.

### Close-Grip EZ-Bar Curl / Curl barre EZ prise serrée
`close-grip-ez-bar-curl` · also works: forearms

**EN, steps**
1. Stand tall and hold the EZ bar on its inner angled grips, palms facing up.
2. Let the bar hang at arm's length in front of your thighs.
3. Curl the bar up toward your chest, keeping your elbows by your sides.
4. Lower it slowly until your arms are straight.

**EN, tips**
- Keep your hands a little narrower than shoulder width, on the inner bends.
- Don't lean back or use your hips to swing the bar up.

**FR, steps**
1. Tenez-vous droit et saisissez la barre EZ sur les poignées intérieures, paumes vers le haut.
2. Laissez la barre pendre bras tendus devant les cuisses.
3. Montez la barre vers la poitrine en gardant les coudes près du corps.
4. Redescendez lentement jusqu’à ce que les bras soient tendus.

**FR, tips**
- Gardez les mains un peu plus serrées que la largeur des épaules, sur les angles intérieurs.
- Ne vous penchez pas en arrière et n’utilisez pas les hanches pour lancer la barre.

### Close-Grip EZ-Bar Preacher Curl / Curl pupitre barre EZ prise serrée
`close-grip-preacher-curl` · also works: forearms

**EN, steps**
1. Sit at the preacher bench with the backs of your upper arms flat on the pad.
2. Hold the EZ bar on its inner angled grips, palms facing up.
3. Curl the bar up until your forearms are nearly vertical.
4. Lower it slowly until your arms are almost straight.

**EN, tips**
- Keep your elbows on the pad and about shoulder-width apart.
- Slow down at the bottom; don't let the bar drop onto straight arms.

**FR, steps**
1. Asseyez-vous au pupitre, l’arrière des bras à plat sur le coussin.
2. Saisissez la barre EZ sur les poignées intérieures, paumes vers le haut.
3. Montez la barre jusqu’à ce que les avant-bras soient presque verticaux.
4. Redescendez lentement jusqu’à ce que les bras soient presque tendus.

**FR, tips**
- Gardez les coudes sur le coussin, écartés environ de la largeur des épaules.
- Ralentissez en bas ; ne laissez pas la barre tomber sur des bras tendus.

### EZ-Bar Curl / Curl barre EZ
`ez-bar-curl` · also works: forearms

**EN, steps**
1. Stand with feet hip-width apart and hold the EZ bar on its outer angled grips, palms up.
2. Let the bar hang at arm's length in front of your thighs.
3. Curl the bar up toward your shoulders, keeping your upper arms still.
4. Lower it slowly until your arms are straight.

**EN, tips**
- Brace your stomach and keep your body still; don't swing the bar up.
- Keep your elbows close to your sides instead of letting them move forward.

**FR, steps**
1. Tenez-vous debout, pieds écartés de la largeur des hanches, et saisissez la barre EZ sur les poignées extérieures, paumes vers le haut.
2. Laissez la barre pendre bras tendus devant les cuisses.
3. Montez la barre vers les épaules en gardant le haut des bras immobile.
4. Redescendez lentement jusqu’à ce que les bras soient tendus.

**FR, tips**
- Gainez le ventre et gardez le corps immobile ; ne lancez pas la barre.
- Gardez les coudes près du corps au lieu de les laisser avancer.

### EZ-Bar Preacher Curl / Curl pupitre barre EZ
`preacher-curl` · also works: forearms

**EN, steps**
1. Adjust the seat so your armpits rest just over the top of the pad.
2. Place the backs of your upper arms on the pad and hold the EZ bar palms up.
3. Curl the bar up until your forearms are nearly vertical.
4. Lower it slowly until your arms are almost straight.

**EN, tips**
- Keep your arms on the pad; don't lift your elbows or lean back.
- Use a weight you can lower slowly; the bottom of the rep needs the most control.

**FR, steps**
1. Réglez le siège pour que vos aisselles arrivent juste au-dessus du haut du coussin.
2. Posez l’arrière des bras sur le coussin et saisissez la barre EZ paumes vers le haut.
3. Montez la barre jusqu’à ce que les avant-bras soient presque verticaux.
4. Redescendez lentement jusqu’à ce que les bras soient presque tendus.

**FR, tips**
- Gardez les bras sur le coussin ; ne décollez pas les coudes et ne basculez pas en arrière.
- Utilisez une charge que vous pouvez descendre lentement : le bas du mouvement demande le plus de contrôle.

### EZ-Bar Reverse Curl / Curl inversé barre EZ
`ez-bar-reverse-curl` · also works: forearms

**EN, steps**
1. Stand tall and hold the EZ bar with an overhand grip, palms facing down.
2. Let the bar hang at arm's length in front of your thighs.
3. Curl the bar up toward your shoulders, keeping your palms down.
4. Lower it slowly until your arms are straight.

**EN, tips**
- Keep your wrists straight; don't let them bend back as you lift.
- Use less weight than a regular curl: this grip is harder.
- Keep your elbows by your sides and avoid swinging.

**FR, steps**
1. Tenez-vous droit et saisissez la barre EZ en pronation, paumes vers le bas.
2. Laissez la barre pendre bras tendus devant les cuisses.
3. Montez la barre vers les épaules en gardant les paumes vers le bas.
4. Redescendez lentement jusqu’à ce que les bras soient tendus.

**FR, tips**
- Gardez les poignets droits ; ne les laissez pas se casser vers l’arrière pendant la montée.
- Prenez moins lourd qu’un curl classique : cette prise est plus difficile.
- Gardez les coudes près du corps et évitez de vous balancer.

### EZ-Bar Spider Curl / Spider curl barre EZ
`ez-bar-spider-curl` · also works: forearms

**EN, steps**
1. Set a bench to an incline and lie chest-down on it, chest at the top edge.
2. Hold the EZ bar palms up, arms hanging straight down.
3. Curl the bar up toward your face, keeping your upper arms pointing down.
4. Lower it slowly until your arms are straight again.

**EN, tips**
- Keep your chest on the bench; don't push off with your legs.
- Don't let your elbows swing forward at the top of the rep.

**FR, steps**
1. Réglez un banc incliné et allongez-vous dessus sur le ventre, la poitrine au bord du haut.
2. Saisissez la barre EZ paumes vers le haut, bras pendant à la verticale.
3. Montez la barre vers le visage en gardant le haut des bras orienté vers le bas.
4. Redescendez lentement jusqu’à ce que les bras soient de nouveau tendus.

**FR, tips**
- Gardez la poitrine sur le banc ; ne poussez pas avec les jambes.
- Ne laissez pas les coudes avancer en haut de la répétition.

### Seated Machine Curl / Curl biceps à la machine
`machine-biceps-curl` · also works: forearms

**EN, steps**
1. Adjust the seat so your elbows line up with the machine's pivot point.
2. Rest your upper arms on the pad and grip the handles, palms up.
3. Curl the handles toward your shoulders in a smooth movement.
4. Return slowly until your arms are almost straight.

**EN, tips**
- Check the seat height first: elbows level with the pivot makes the movement smoother.
- Don't let the weight stack slam down between reps.

**FR, steps**
1. Réglez le siège pour que vos coudes soient alignés avec l’axe de rotation de la machine.
2. Posez le haut des bras sur le coussin et saisissez les poignées, paumes vers le haut.
3. Ramenez les poignées vers les épaules d’un mouvement fluide.
4. Revenez lentement jusqu’à ce que les bras soient presque tendus.

**FR, tips**
- Vérifiez d’abord la hauteur du siège : des coudes à hauteur de l’axe rendent le mouvement plus fluide.
- Ne laissez pas les plaques de la machine retomber brusquement entre les répétitions.

### Plate-Loaded Preacher Curl / Curl pupitre machine à disques
`plate-loaded-preacher-curl` · also works: forearms

**EN, steps**
1. Load the same plates on each side and adjust the seat to your height.
2. Sit down, place the backs of your upper arms on the pad and grip the handles.
3. Curl the handles up toward your shoulders.
4. Lower them slowly until your arms are almost straight.

**EN, tips**
- Start with light plates; it's easy to add more once the movement feels smooth.
- Keep your elbows on the pad and your back still for the whole set.

**FR, steps**
1. Chargez les mêmes disques de chaque côté et réglez le siège à votre taille.
2. Asseyez-vous, posez l’arrière des bras sur le coussin et saisissez les poignées.
3. Montez les poignées vers les épaules.
4. Redescendez lentement jusqu’à ce que les bras soient presque tendus.

**FR, tips**
- Commencez avec des disques légers ; il est facile d’en ajouter une fois le mouvement maîtrisé.
- Gardez les coudes sur le coussin et le dos immobile pendant toute la série.

### Machine Preacher Curl / Curl pupitre à la machine
`machine-preacher-curl` · also works: forearms

**EN, steps**
1. Choose the weight on the stack and adjust the seat so your armpits reach the top of the pad.
2. Rest the backs of your upper arms on the pad and grip the handles, palms up.
3. Curl the handles toward your shoulders.
4. Return slowly until your arms are almost straight.

**EN, tips**
- Move slowly in both directions; let your arms do the work, not momentum.
- Don't rise off the seat or lean back to finish a rep.

**FR, steps**
1. Choisissez la charge et réglez le siège pour que vos aisselles arrivent en haut du coussin.
2. Posez l’arrière des bras sur le coussin et saisissez les poignées, paumes vers le haut.
3. Ramenez les poignées vers les épaules.
4. Revenez lentement jusqu’à ce que les bras soient presque tendus.

**FR, tips**
- Bougez lentement dans les deux sens ; laissez travailler les bras, pas l’élan.
- Ne vous soulevez pas du siège et ne basculez pas en arrière pour finir une répétition.

### Machine Preacher Curl (Bar) / Curl pupitre à la machine (barre)
`machine-bar-preacher-curl` · also works: forearms

**EN, steps**
1. Choose the weight and adjust the seat so your upper arms lie flat on the pad.
2. Grip the bar with both hands about shoulder-width apart, palms up.
3. Curl the bar up toward your shoulders.
4. Lower it slowly until your arms are almost straight.

**EN, tips**
- Keep your wrists straight and in line with your forearms on the bar.
- Keep both elbows on the pad; don't let one arm do more of the work.

**FR, steps**
1. Choisissez la charge et réglez le siège pour que le haut des bras repose à plat sur le coussin.
2. Saisissez la barre à deux mains, écartées d’environ la largeur des épaules, paumes vers le haut.
3. Montez la barre vers les épaules.
4. Redescendez lentement jusqu’à ce que les bras soient presque tendus.

**FR, tips**
- Gardez les poignets droits, dans l’alignement des avant-bras sur la barre.
- Gardez les deux coudes sur le coussin ; ne laissez pas un bras travailler plus que l’autre.

## Triceps (49)

### Triceps Pushdown / Extension triceps à la poulie
`triceps-pushdown` · also works: none

**EN, steps**
1. Attach a bar or rope to the high pulley and grab it with both hands.
2. Stand tall, elbows tucked at your sides, forearms around chest height.
3. Push the handle down until your arms are straight.
4. Let it come back up slowly until your forearms are just above parallel to the floor.

**EN, tips**
- Keep your elbows still at your sides: only your forearms move.
- Do not lean over the bar to push with your body weight.
- Control the weight on the way up.

**FR, steps**
1. Fixez une barre ou une corde à la poulie haute et saisissez-la à deux mains.
2. Tenez-vous droit, coudes collés au corps, avant-bras à peu près à hauteur de poitrine.
3. Poussez la poignée vers le bas jusqu’à avoir les bras tendus.
4. Laissez-la remonter lentement jusqu’à ce que les avant-bras dépassent un peu l’horizontale.

**FR, tips**
- Gardez les coudes fixes le long du corps : seuls les avant-bras bougent.
- Ne vous penchez pas sur la barre pour pousser avec le poids du corps.
- Contrôlez la charge à la remontée.

### Bench Dip / Dips sur banc
`bench-dip` · also works: chest, shoulders

**EN, steps**
1. Sit on the edge of a bench or sturdy chair, hands next to your hips, fingers forward.
2. Slide your hips off the edge, legs bent and feet flat on the floor.
3. Bend your elbows to lower your hips until your upper arms are about parallel to the floor.
4. Push through your hands to straighten your arms.

**EN, tips**
- Make sure the bench or chair cannot slide or tip over.
- Keep your back close to the bench and your elbows pointing back.
- Do not go lower than feels comfortable for your shoulders.

**FR, steps**
1. Asseyez-vous au bord d’un banc ou d’une chaise stable, mains à côté des hanches, doigts vers l’avant.
2. Avancez les hanches hors du banc, jambes fléchies et pieds à plat au sol.
3. Pliez les coudes pour descendre les hanches jusqu’à ce que les bras soient à peu près parallèles au sol.
4. Poussez sur les mains pour tendre les bras.

**FR, tips**
- Vérifiez que le banc ou la chaise ne peut ni glisser ni basculer.
- Gardez le dos près du banc et les coudes orientés vers l’arrière.
- Ne descendez pas plus bas que ce qui reste confortable pour vos épaules.

### Band Pushdown / Extension triceps élastique
`band-pushdown` · also works: none

**EN, steps**
1. Anchor the band high, for example over a door, and hold one end in each hand.
2. Stand tall with your elbows tucked at your sides, forearms around chest height.
3. Push your hands down until your arms are straight.
4. Let your hands come back up slowly.

**EN, tips**
- Check that the band is securely anchored before you start.
- Keep your elbows still: only your forearms move.
- Step farther from the anchor to make it harder.

**FR, steps**
1. Accrochez l’élastique en hauteur, par exemple en haut d’une porte, et tenez une extrémité dans chaque main.
2. Tenez-vous droit, coudes collés au corps, avant-bras à peu près à hauteur de poitrine.
3. Poussez les mains vers le bas jusqu’à avoir les bras tendus.
4. Laissez les mains remonter lentement.

**FR, tips**
- Vérifiez que l’élastique est bien fixé avant de commencer.
- Gardez les coudes fixes : seuls les avant-bras bougent.
- Éloignez-vous du point d’ancrage pour augmenter la difficulté.

### Assisted Triceps Dip (Machine) / Dips triceps assistés à la machine
`assisted-triceps-dip` · also works: chest, shoulders

**EN, steps**
1. Pick the assist weight: more weight means more help.
2. Grab the handles and kneel on the pad with your arms straight.
3. Bend your elbows to lower your body until your upper arms are about parallel to the floor.
4. Push the handles down to straighten your arms and rise back up.

**EN, tips**
- Keep your body upright and your elbows pointing back to focus on the triceps.
- Lower the assist weight over time as you get stronger.
- Stop if you feel pain in the front of the shoulder.

**FR, steps**
1. Choisissez la charge d’assistance : plus elle est lourde, plus elle vous aide.
2. Saisissez les poignées et posez les genoux sur le coussin, bras tendus.
3. Pliez les coudes pour descendre jusqu’à ce que les bras soient à peu près parallèles au sol.
4. Poussez sur les poignées pour tendre les bras et remonter.

**FR, tips**
- Gardez le buste droit et les coudes vers l’arrière pour cibler les triceps.
- Diminuez l’assistance au fil du temps quand vous progressez.
- Arrêtez si vous sentez une douleur à l’avant de l’épaule.

### Close-Grip Bench Press / Développé couché prise serrée
`close-grip-bench-press` · also works: chest, shoulders

**EN, steps**
1. Lie on a flat bench with your eyes under the bar and feet flat on the floor.
2. Grab the bar with your hands about shoulder-width apart.
3. Lift the bar off the rack and lower it slowly to your lower chest, elbows close to your body.
4. Press the bar back up until your arms are straight.

**EN, tips**
- Do not put your hands too close together: shoulder-width is enough.
- Keep your elbows tucked instead of flaring them out.
- Use a spotter or safety bars when the weight gets heavy.

**FR, steps**
1. Allongez-vous sur un banc plat, les yeux sous la barre et les pieds à plat au sol.
2. Saisissez la barre avec les mains écartées à peu près de la largeur des épaules.
3. Sortez la barre du support et descendez-la lentement vers le bas de la poitrine, coudes près du corps.
4. Poussez la barre vers le haut jusqu’à avoir les bras tendus.

**FR, tips**
- Ne serrez pas trop les mains : la largeur des épaules suffit.
- Gardez les coudes près du corps au lieu de les écarter.
- Faites-vous assister ou utilisez des barres de sécurité quand la charge devient lourde.

### Incline Skull Crusher / Barre au front inclinée
`incline-skull-crusher` · also works: none

**EN, steps**
1. Set a bench to a low incline and sit back with a bar in your hands.
2. Hold the bar above your chest with your arms straight and hands shoulder-width apart.
3. Bend only your elbows to lower the bar slowly toward your forehead.
4. Straighten your arms to bring the bar back up.

**EN, tips**
- Keep your elbows pointing up and close together.
- A common mistake is moving the upper arms: only your forearms should move.
- Start light and lower the bar with control.

**FR, steps**
1. Réglez un banc en légère inclinaison et allongez-vous avec une barre en main.
2. Tenez la barre au-dessus de la poitrine, bras tendus, mains à la largeur des épaules.
3. Pliez uniquement les coudes pour descendre lentement la barre vers le front.
4. Tendez les bras pour remonter la barre.

**FR, tips**
- Gardez les coudes pointés vers le haut et rapprochés.
- Erreur fréquente : bouger les bras. Seuls les avant-bras doivent bouger.
- Commencez léger et descendez la barre avec contrôle.

### JM Press / JM press
`jm-press` · also works: chest, shoulders

**EN, steps**
1. Lie on a flat bench and hold the bar above your chest with a shoulder-width grip.
2. Bend your elbows and let them move slightly forward as you lower the bar toward your upper chest and chin.
3. Stop when the bar is a few centimetres above your chest.
4. Push the bar back up until your arms are straight.

**EN, tips**
- This is a mix of a close-grip press and a skull crusher: learn both first.
- Keep your elbows pointing toward your feet, not out to the sides.
- Use a light weight and a spotter while you learn it.

**FR, steps**
1. Allongez-vous sur un banc plat et tenez la barre au-dessus de la poitrine, mains à la largeur des épaules.
2. Pliez les coudes en les laissant avancer un peu pendant que la barre descend vers le haut de la poitrine et le menton.
3. Arrêtez quand la barre est à quelques centimètres de la poitrine.
4. Poussez la barre vers le haut jusqu’à avoir les bras tendus.

**FR, tips**
- C’est un mélange de développé prise serrée et de barre au front : apprenez d’abord les deux.
- Gardez les coudes orientés vers les pieds, pas sur les côtés.
- Utilisez une charge légère et faites-vous assister pendant l’apprentissage.

### Barbell Skull Crusher / Barre au front
`skull-crusher` · also works: none

**EN, steps**
1. Lie on a flat bench with a barbell held above your chest, arms straight.
2. Keep your hands about shoulder-width apart.
3. Bend only your elbows to lower the bar slowly toward your forehead.
4. Straighten your arms to push the bar back up.

**EN, tips**
- Keep your upper arms still and your elbows pointing up.
- Do not let your elbows flare out to the sides.
- Choose a weight you can lower slowly and with control.

**FR, steps**
1. Allongez-vous sur un banc plat, une barre tenue au-dessus de la poitrine, bras tendus.
2. Gardez les mains écartées à peu près de la largeur des épaules.
3. Pliez uniquement les coudes pour descendre lentement la barre vers le front.
4. Tendez les bras pour remonter la barre.

**FR, tips**
- Gardez les bras immobiles et les coudes pointés vers le haut.
- Ne laissez pas les coudes s’écarter sur les côtés.
- Choisissez une charge que vous pouvez descendre lentement et avec contrôle.

### Bench Dip (Legs Straight) / Dips sur banc (jambes tendues)
`bench-dip-straight-legs` · also works: chest, shoulders

**EN, steps**
1. Sit on the edge of a bench and place your hands next to your hips, fingers forward.
2. Slide your hips off the bench and stretch your legs out straight, heels on the floor.
3. Bend your elbows to lower your hips toward the floor.
4. Push through your hands to straighten your arms and come back up.

**EN, tips**
- Keep your back close to the bench.
- Lower only until your upper arms are about parallel to the floor.
- Bend your knees to make it easier, and stop if you feel pain in the shoulder.

**FR, steps**
1. Asseyez-vous au bord d’un banc et posez les mains à côté des hanches, doigts vers l’avant.
2. Avancez les hanches hors du banc et tendez les jambes, talons au sol.
3. Pliez les coudes pour descendre les hanches vers le sol.
4. Poussez sur les mains pour tendre les bras et remonter.

**FR, tips**
- Gardez le dos près du banc.
- Descendez seulement jusqu’à ce que les bras soient à peu près parallèles au sol.
- Pliez les genoux pour faciliter l’exercice, et arrêtez si vous sentez une douleur à l’épaule.

### Alternating Overhead Cable Extension / Extension triceps alternée à la poulie
`alternate-overhead-cable-extension` · also works: none

**EN, steps**
1. Attach a handle to the low pulley and stand with your back to the machine.
2. Hold the handle in one hand behind your head, elbow pointing up.
3. Straighten your arm to push the handle up above your head.
4. Lower it slowly behind your head, then switch arms.

**EN, tips**
- Keep your elbow close to your head the whole time.
- Brace your stomach so your lower back does not arch.
- Do the same number of reps with each arm.

**FR, steps**
1. Fixez une poignée à la poulie basse et placez-vous dos à la machine.
2. Tenez la poignée d’une main derrière la tête, coude pointé vers le haut.
3. Tendez le bras pour pousser la poignée au-dessus de la tête.
4. Redescendez-la lentement derrière la tête, puis changez de bras.

**FR, tips**
- Gardez le coude près de la tête pendant tout le mouvement.
- Contractez le ventre pour ne pas cambrer le bas du dos.
- Faites le même nombre de répétitions de chaque bras.

### Overhead Cable Extension / Extension triceps au-dessus de la tête à la poulie
`overhead-cable-extension` · also works: none

**EN, steps**
1. Attach a rope to the high pulley and grab it with both hands.
2. Turn your back to the machine, step forward and lean your body forward, hands behind your head.
3. Straighten your arms to push the rope forward and up.
4. Bend your elbows to let the rope come back slowly behind your head.

**EN, tips**
- Stand with one foot in front of the other for balance.
- Keep your elbows still and pointing forward: only your forearms move.
- Feel the stretch at the back of your arms before each rep.

**FR, steps**
1. Fixez une corde à la poulie haute et saisissez-la à deux mains.
2. Tournez le dos à la machine, avancez d’un pas et penchez le buste en avant, mains derrière la tête.
3. Tendez les bras pour pousser la corde vers l’avant et le haut.
4. Pliez les coudes pour laisser revenir lentement la corde derrière la tête.

**FR, tips**
- Placez un pied devant l’autre pour l’équilibre.
- Gardez les coudes fixes et orientés vers l’avant : seuls les avant-bras bougent.
- Sentez l’étirement à l’arrière des bras avant chaque répétition.

### Cable Triceps Kickback / Kickback triceps à la poulie
`cable-triceps-kickback` · also works: shoulders

**EN, steps**
1. Attach a handle to the low pulley and grab it with one hand.
2. Step back, bend forward from your hips and bring your elbow up next to your body.
3. Straighten your arm to push the handle back until your arm is straight.
4. Let your forearm come back down slowly, then switch arms.

**EN, tips**
- Keep your upper arm still and close to your body.
- Keep your back flat and your knees slightly bent.
- Do not swing the arm: use a lighter weight if you need to.

**FR, steps**
1. Fixez une poignée à la poulie basse et saisissez-la d’une main.
2. Reculez, penchez-vous en avant depuis les hanches et remontez le coude le long du corps.
3. Tendez le bras pour pousser la poignée vers l’arrière jusqu’à avoir le bras tendu.
4. Laissez l’avant-bras redescendre lentement, puis changez de bras.

**FR, tips**
- Gardez le bras immobile et près du corps.
- Gardez le dos plat et les genoux légèrement fléchis.
- Ne balancez pas le bras : prenez une charge plus légère si besoin.

### One-Arm Side Pushdown / Extension triceps unilatérale de côté
`single-arm-side-pushdown` · also works: none

**EN, steps**
1. Attach a handle to the high pulley and stand side-on to the machine.
2. Grab the handle with the arm farther from the machine, hand in front of your chest.
3. Keep your elbow near your side and push the handle down and slightly out until your arm is straight.
4. Let it come back up slowly across your chest, then switch sides.

**EN, tips**
- Put your free hand on your hip to stay steady.
- Keep your shoulders level: do not lean toward the machine.
- Move slowly so the cable does not pull your arm up.

**FR, steps**
1. Fixez une poignée à la poulie haute et placez-vous de profil par rapport à la machine.
2. Saisissez la poignée avec le bras le plus éloigné de la machine, main devant la poitrine.
3. Gardez le coude près du corps et poussez la poignée vers le bas et un peu vers l’extérieur jusqu’à avoir le bras tendu.
4. Laissez-la remonter lentement devant la poitrine, puis changez de côté.

**FR, tips**
- Posez la main libre sur la hanche pour rester stable.
- Gardez les épaules à niveau : ne vous penchez pas vers la machine.
- Bougez lentement pour que le câble ne tire pas le bras vers le haut.

### Single-Arm Pushdown / Extension triceps unilatérale à la poulie
`single-arm-pushdown` · also works: none

**EN, steps**
1. Attach a single handle to the high pulley and stand facing the machine.
2. Grab the handle with one hand, palm facing up, elbow tucked at your side.
3. Push the handle down until your arm is straight.
4. Let it come back up slowly to chest height, then switch arms.

**EN, tips**
- Keep your elbow pinned to your side: only your forearm moves.
- Use a lighter weight than for a two-hand pushdown.
- Do not lean over the handle to push with your body.

**FR, steps**
1. Fixez une poignée simple à la poulie haute et placez-vous face à la machine.
2. Saisissez la poignée d’une main, paume vers le haut, coude collé au corps.
3. Poussez la poignée vers le bas jusqu’à avoir le bras tendu.
4. Laissez-la remonter lentement à hauteur de poitrine, puis changez de bras.

**FR, tips**
- Gardez le coude collé au corps : seul l’avant-bras bouge.
- Prenez une charge plus légère que pour l’extension à deux mains.
- Ne vous penchez pas sur la poignée pour pousser avec le corps.

### Overhead Cable Extension (Bar) / Extension triceps poulie au-dessus de la tête (barre)
`bar-overhead-cable-extension` · also works: none

**EN, steps**
1. Attach a short bar to the low pulley and grab it with both hands, palms facing up.
2. Turn your back to the machine, step forward and bring the bar behind your head, elbows pointing up.
3. Straighten your arms to push the bar above your head.
4. Bend your elbows to lower the bar slowly behind your head.

**EN, tips**
- Keep your elbows close to your head instead of letting them open.
- Brace your stomach so your back does not arch.
- Stand with one foot in front for balance.

**FR, steps**
1. Fixez une barre courte à la poulie basse et saisissez-la à deux mains, paumes vers le haut.
2. Tournez le dos à la machine, avancez d’un pas et amenez la barre derrière la tête, coudes vers le haut.
3. Tendez les bras pour pousser la barre au-dessus de la tête.
4. Pliez les coudes pour redescendre lentement la barre derrière la tête.

**FR, tips**
- Gardez les coudes près de la tête au lieu de les laisser s’ouvrir.
- Contractez le ventre pour ne pas cambrer le dos.
- Placez un pied devant pour l’équilibre.

### Overhead Rope Extension (Low Pulley) / Extension triceps à la corde (poulie basse)
`rope-overhead-extension-low-pulley` · also works: none

**EN, steps**
1. Attach a rope to the low pulley and grab both ends.
2. Turn your back to the machine and bring the rope behind your head, elbows pointing up.
3. Straighten your arms to push the rope straight up above your head.
4. Bend your elbows to lower the rope slowly behind your head.

**EN, tips**
- Keep your upper arms still next to your head.
- Stand tall and keep your ribs down.
- Go slowly at the bottom where the stretch is strongest.

**FR, steps**
1. Fixez une corde à la poulie basse et saisissez les deux extrémités.
2. Tournez le dos à la machine et amenez la corde derrière la tête, coudes vers le haut.
3. Tendez les bras pour pousser la corde à la verticale au-dessus de la tête.
4. Pliez les coudes pour redescendre lentement la corde derrière la tête.

**FR, tips**
- Gardez les bras immobiles près de la tête.
- Tenez-vous droit et gardez les côtes basses.
- Allez lentement en bas, là où l’étirement est le plus fort.

### Rope Pushdown / Extension triceps à la corde
`rope-pushdown` · also works: none

**EN, steps**
1. Attach a rope to the high pulley and grab both ends, palms facing each other.
2. Stand tall with your elbows tucked at your sides.
3. Push the rope down and spread the ends apart at the bottom until your arms are straight.
4. Let the rope come back up slowly to chest height.

**EN, tips**
- Keep your elbows still at your sides.
- Do not lean forward to push with your body weight.
- Pause for a second with your arms straight.

**FR, steps**
1. Fixez une corde à la poulie haute et saisissez les deux extrémités, paumes face à face.
2. Tenez-vous droit, coudes collés au corps.
3. Poussez la corde vers le bas en écartant les extrémités en bas jusqu’à avoir les bras tendus.
4. Laissez la corde remonter lentement à hauteur de poitrine.

**FR, tips**
- Gardez les coudes fixes le long du corps.
- Ne vous penchez pas en avant pour pousser avec le poids du corps.
- Marquez une pause d’une seconde bras tendus.

### Cable Rear Drive / Rear drive à la poulie
`cable-rear-drive` · also works: shoulders

**EN, steps**
1. Set a handle on the pulley at about shoulder height and stand side-on to the machine.
2. Grab the handle with the arm farther from the machine, elbow bent and raised to shoulder height, hand near the opposite shoulder.
3. Keep your elbow at the same height and straighten your arm out to the side.
4. Bend your elbow to bring the handle back slowly across your chest, then switch sides.

**EN, tips**
- Your elbow stays in place: only your forearm moves.
- Start with a light weight to learn the path of the arm.
- Do not twist your upper body to help.

**FR, steps**
1. Fixez une poignée à la poulie à hauteur d’épaule environ et placez-vous de profil par rapport à la machine.
2. Saisissez la poignée avec le bras le plus éloigné de la machine, coude plié et levé à hauteur d’épaule, main près de l’épaule opposée.
3. Gardez le coude à la même hauteur et tendez le bras sur le côté.
4. Pliez le coude pour ramener lentement la poignée devant la poitrine, puis changez de côté.

**FR, tips**
- Le coude reste en place : seul l’avant-bras bouge.
- Commencez léger pour apprendre la trajectoire du bras.
- Ne tournez pas le buste pour vous aider.

### Reverse-Grip Pushdown / Extension triceps prise inversée
`reverse-grip-pushdown` · also works: forearms

**EN, steps**
1. Attach a straight bar to the high pulley and grab it with palms facing up, hands shoulder-width apart.
2. Stand tall with your elbows tucked at your sides.
3. Push the bar down until your arms are straight.
4. Let the bar come back up slowly to chest height.

**EN, tips**
- Use a lighter weight than a normal pushdown: this grip is harder.
- Keep your wrists straight, not bent back.
- Keep your elbows still at your sides.

**FR, steps**
1. Fixez une barre droite à la poulie haute et saisissez-la paumes vers le haut, mains à la largeur des épaules.
2. Tenez-vous droit, coudes collés au corps.
3. Poussez la barre vers le bas jusqu’à avoir les bras tendus.
4. Laissez la barre remonter lentement à hauteur de poitrine.

**FR, tips**
- Prenez une charge plus légère que pour l’extension classique : cette prise est plus difficile.
- Gardez les poignets droits, pas cassés vers l’arrière.
- Gardez les coudes fixes le long du corps.

### Rope Overhead Cable Extension / Extension triceps à la corde au-dessus de la tête
`rope-overhead-cable-extension` · also works: none

**EN, steps**
1. Set the pulley high, attach a rope and grab both ends.
2. Turn your back to the machine, take a big step forward and lean forward, rope behind your head.
3. Straighten your arms to push the rope forward until your arms are in line with your body.
4. Bend your elbows to bring the rope back slowly behind your head.

**EN, tips**
- Keep your elbows pointing forward and close together.
- Use a staggered stance so the cable does not pull you back.
- A common mistake is moving the shoulders: keep the upper arms still.

**FR, steps**
1. Placez la poulie en haut, fixez une corde et saisissez les deux extrémités.
2. Tournez le dos à la machine, faites un grand pas en avant et penchez-vous, corde derrière la tête.
3. Tendez les bras pour pousser la corde vers l’avant jusqu’à ce que les bras soient dans le prolongement du corps.
4. Pliez les coudes pour ramener lentement la corde derrière la tête.

**FR, tips**
- Gardez les coudes orientés vers l’avant et rapprochés.
- Placez un pied devant l’autre pour que le câble ne vous tire pas en arrière.
- Erreur fréquente : bouger les épaules. Gardez les bras immobiles.

### One-Arm Rope Pushdown / Extension triceps unilatérale à la corde
`single-arm-rope-pushdown` · also works: none

**EN, steps**
1. Attach a rope to the high pulley and grab one end with one hand.
2. Step back, lean forward a little and hold the machine with your free hand.
3. Keep your elbow at your side and push the rope down until your arm is straight.
4. Let it come back up slowly, then switch arms.

**EN, tips**
- Only your forearm moves: the elbow stays fixed.
- Keep your back straight while you lean.
- Use the same weight and reps for both arms.

**FR, steps**
1. Fixez une corde à la poulie haute et saisissez une extrémité d’une main.
2. Reculez, penchez-vous un peu en avant et tenez la machine avec la main libre.
3. Gardez le coude le long du corps et poussez la corde vers le bas jusqu’à avoir le bras tendu.
4. Laissez-la remonter lentement, puis changez de bras.

**FR, tips**
- Seul l’avant-bras bouge : le coude reste fixe.
- Gardez le dos droit en vous penchant.
- Utilisez la même charge et les mêmes répétitions pour les deux bras.

### Cross-Body Cable Extension / Extension triceps croisée à la poulie
`cross-body-cable-extension` · also works: none

**EN, steps**
1. Set both pulleys high with a handle on each, and stand in the middle.
2. Cross the cables: grab the left handle with your right hand and the right handle with your left hand.
3. With your elbows at your sides, push your hands down and out until your arms are straight.
4. Let your hands come back up slowly in front of your chest.

**EN, tips**
- Keep your elbows still at your sides.
- Stand in the middle so both cables pull the same way.
- Start light: holding two cables takes some practice.

**FR, steps**
1. Placez les deux poulies en haut avec une poignée sur chacune, et mettez-vous au milieu.
2. Croisez les câbles : saisissez la poignée gauche avec la main droite et la poignée droite avec la main gauche.
3. Coudes le long du corps, poussez les mains vers le bas et l’extérieur jusqu’à avoir les bras tendus.
4. Laissez les mains remonter lentement devant la poitrine.

**FR, tips**
- Gardez les coudes fixes le long du corps.
- Placez-vous au milieu pour que les deux câbles tirent pareil.
- Commencez léger : tenir deux câbles demande un peu de pratique.

### One-Arm Overhand Pushdown / Extension triceps unilatérale prise pronation
`single-arm-overhand-pushdown` · also works: none

**EN, steps**
1. Attach a single handle to the high pulley and stand facing the machine.
2. Grab the handle with one hand, palm facing down, elbow tucked at your side.
3. Push the handle down until your arm is straight.
4. Let it come back up slowly to chest height, then switch arms.

**EN, tips**
- Keep your wrist straight in line with your forearm.
- Your elbow stays at your side the whole time.
- Do not use your shoulder to pull the handle down.

**FR, steps**
1. Fixez une poignée simple à la poulie haute et placez-vous face à la machine.
2. Saisissez la poignée d’une main, paume vers le bas, coude collé au corps.
3. Poussez la poignée vers le bas jusqu’à avoir le bras tendu.
4. Laissez-la remonter lentement à hauteur de poitrine, puis changez de bras.

**FR, tips**
- Gardez le poignet droit dans l’axe de l’avant-bras.
- Le coude reste le long du corps pendant tout le mouvement.
- N’utilisez pas l’épaule pour tirer la poignée.

### One-Arm Cable Extension / Extension triceps unilatérale debout à la poulie
`single-arm-cable-extension` · also works: none

**EN, steps**
1. Attach a single handle to the high pulley and stand facing the machine.
2. Grab the handle with one hand, palm facing in, hand at chest height.
3. Keep your elbow at your side and push the handle down until your arm is straight.
4. Let it come back up slowly, then switch arms.

**EN, tips**
- Stand tall and keep your shoulders relaxed.
- Only your forearm moves: the elbow stays fixed.
- Do not let the weight pull your hand up fast.

**FR, steps**
1. Fixez une poignée simple à la poulie haute et placez-vous face à la machine.
2. Saisissez la poignée d’une main, paume vers l’intérieur, main à hauteur de poitrine.
3. Gardez le coude le long du corps et poussez la poignée vers le bas jusqu’à avoir le bras tendu.
4. Laissez-la remonter lentement, puis changez de bras.

**FR, tips**
- Tenez-vous droit et gardez les épaules détendues.
- Seul l’avant-bras bouge : le coude reste fixe.
- Ne laissez pas la charge remonter la main trop vite.

### Pushdown (EZ Bar) / Extension triceps à la poulie (barre EZ)
`ez-bar-pushdown` · also works: none

**EN, steps**
1. Attach an EZ bar to the high pulley and grab it on the angled parts, palms facing down.
2. Stand tall with your elbows tucked at your sides.
3. Push the bar down until your arms are straight.
4. Let the bar come back up slowly to chest height.

**EN, tips**
- The angled grip is often easier on the wrists than a straight bar.
- Keep your elbows still at your sides.
- Do not lean over the bar to push with your body weight.

**FR, steps**
1. Fixez une barre EZ à la poulie haute et saisissez-la sur les parties coudées, paumes vers le bas.
2. Tenez-vous droit, coudes collés au corps.
3. Poussez la barre vers le bas jusqu’à avoir les bras tendus.
4. Laissez la barre remonter lentement à hauteur de poitrine.

**FR, tips**
- La prise inclinée est souvent plus confortable pour les poignets qu’une barre droite.
- Gardez les coudes fixes le long du corps.
- Ne vous penchez pas sur la barre pour pousser avec le poids du corps.

### Pushdown (V-Bar) / Extension triceps à la poulie (poignée en V)
`v-bar-pushdown` · also works: none

**EN, steps**
1. Attach a V-bar to the high pulley and grab it with both hands.
2. Stand tall with your elbows tucked at your sides, hands at chest height.
3. Push the handle down until your arms are straight.
4. Let it come back up slowly to chest height.

**EN, tips**
- Keep your elbows still: only your forearms move.
- Squeeze the back of your arms at the bottom.
- Do not let your shoulders roll forward.

**FR, steps**
1. Fixez une poignée en V à la poulie haute et saisissez-la à deux mains.
2. Tenez-vous droit, coudes collés au corps, mains à hauteur de poitrine.
3. Poussez la poignée vers le bas jusqu’à avoir les bras tendus.
4. Laissez-la remonter lentement à hauteur de poitrine.

**FR, tips**
- Gardez les coudes fixes : seuls les avant-bras bougent.
- Contractez l’arrière des bras en bas du mouvement.
- Ne laissez pas les épaules s’enrouler vers l’avant.

### Close-Grip Push-up / Pompes mains serrées
`close-grip-push-up` · also works: chest, shoulders, abs

**EN, steps**
1. Start in a push-up position with your hands under your shoulders, a little narrower than usual.
2. Keep your body in a straight line from head to heels.
3. Bend your elbows close to your body to lower your chest toward the floor.
4. Push the floor away to straighten your arms.

**EN, tips**
- Keep your elbows brushing your sides, not pointing out.
- Do not let your hips sag.
- Put your knees on the floor to make it easier.

**FR, steps**
1. Mettez-vous en position de pompe, mains sous les épaules, un peu plus serrées que d’habitude.
2. Gardez le corps aligné de la tête aux talons.
3. Pliez les coudes près du corps pour descendre la poitrine vers le sol.
4. Poussez le sol pour tendre les bras.

**FR, tips**
- Gardez les coudes près des flancs, pas écartés.
- Ne laissez pas les hanches s’affaisser.
- Posez les genoux au sol pour faciliter l’exercice.

### Diamond Push-up / Pompes diamant
`diamond-push-up` · also works: chest, shoulders, abs

**EN, steps**
1. Start in a push-up position and put your hands together under your chest, thumbs and index fingers forming a diamond.
2. Keep your body in a straight line from head to heels.
3. Bend your elbows to lower your chest toward your hands.
4. Push back up until your arms are straight.

**EN, tips**
- This is harder than a close-grip push-up: start on your knees if needed.
- Keep your stomach tight so your hips stay level.
- Stop if you feel pain in your wrists or elbows.

**FR, steps**
1. Mettez-vous en position de pompe et rapprochez les mains sous la poitrine, pouces et index formant un losange.
2. Gardez le corps aligné de la tête aux talons.
3. Pliez les coudes pour descendre la poitrine vers les mains.
4. Poussez pour remonter jusqu’à avoir les bras tendus.

**FR, tips**
- C’est plus difficile que les pompes mains serrées : commencez sur les genoux si besoin.
- Gardez le ventre serré pour que les hanches restent alignées.
- Arrêtez si vous sentez une douleur aux poignets ou aux coudes.

### Chair Dip / Dips sur chaise
`chair-dip` · also works: chest, shoulders

**EN, steps**
1. Place a sturdy chair against a wall and sit on its edge, hands next to your hips.
2. Slide your hips forward off the seat, knees bent and feet flat on the floor.
3. Bend your elbows to lower your hips toward the floor.
4. Push through your hands to straighten your arms and come back up.

**EN, tips**
- Make sure the chair cannot slide or tip over.
- Keep your back close to the chair.
- Lower only as far as your shoulders feel comfortable.

**FR, steps**
1. Placez une chaise solide contre un mur et asseyez-vous au bord, mains à côté des hanches.
2. Avancez les hanches hors du siège, genoux pliés et pieds à plat au sol.
3. Pliez les coudes pour descendre les hanches vers le sol.
4. Poussez sur les mains pour tendre les bras et remonter.

**FR, tips**
- Vérifiez que la chaise ne peut ni glisser ni basculer.
- Gardez le dos près de la chaise.
- Descendez seulement tant que les épaules restent à l’aise.

### Dumbbell Close-Grip Press / Développé serré haltères
`dumbbell-close-grip-press` · also works: chest, shoulders

**EN, steps**
1. Lie on a flat bench with a dumbbell in each hand.
2. Hold the dumbbells above your chest, palms facing each other and dumbbells touching.
3. Lower them slowly to your chest, keeping your elbows close to your body.
4. Press them back up until your arms are straight.

**EN, tips**
- Keep the dumbbells pressed together during the whole set.
- Keep your feet flat on the floor and your back on the bench.
- Do not let your elbows flare out to the sides.

**FR, steps**
1. Allongez-vous sur un banc plat avec un haltère dans chaque main.
2. Tenez les haltères au-dessus de la poitrine, paumes face à face et haltères collés.
3. Descendez-les lentement vers la poitrine en gardant les coudes près du corps.
4. Poussez-les vers le haut jusqu’à avoir les bras tendus.

**FR, tips**
- Gardez les haltères collés pendant toute la série.
- Gardez les pieds à plat au sol et le dos sur le banc.
- Ne laissez pas les coudes s’écarter sur les côtés.

### Dumbbell Kickback / Kickback triceps haltère
`dumbbell-kickback` · also works: shoulders

**EN, steps**
1. Put one knee and one hand on a bench, with a dumbbell in the other hand.
2. Keep your back flat and bring your elbow up next to your body.
3. Straighten your arm to push the dumbbell back until your arm is straight.
4. Lower the dumbbell slowly, then switch sides.

**EN, tips**
- Keep your upper arm still and parallel to the floor.
- Do not swing the dumbbell: use a lighter weight instead.
- Squeeze the back of your arm for a second at the top.

**FR, steps**
1. Posez un genou et une main sur un banc, un haltère dans l’autre main.
2. Gardez le dos plat et remontez le coude le long du corps.
3. Tendez le bras pour pousser l’haltère vers l’arrière jusqu’à avoir le bras tendu.
4. Redescendez l’haltère lentement, puis changez de côté.

**FR, tips**
- Gardez le bras immobile et parallèle au sol.
- Ne balancez pas l’haltère : prenez plutôt une charge plus légère.
- Contractez l’arrière du bras une seconde en haut.

### Dumbbell Floor Skull Crusher / Extension triceps au sol haltères
`floor-skull-crusher` · also works: none

**EN, steps**
1. Lie on your back on the floor with your knees bent and a dumbbell in each hand.
2. Hold the dumbbells above your chest, arms straight, palms facing each other.
3. Bend only your elbows to lower the dumbbells next to your head.
4. Straighten your arms to lift them back up.

**EN, tips**
- Keep your elbows pointing up toward the ceiling.
- Lower the dumbbells slowly so they do not hit the floor.
- Keep your upper arms still: only your forearms move.

**FR, steps**
1. Allongez-vous sur le dos au sol, genoux pliés, un haltère dans chaque main.
2. Tenez les haltères au-dessus de la poitrine, bras tendus, paumes face à face.
3. Pliez uniquement les coudes pour descendre les haltères à côté de la tête.
4. Tendez les bras pour les remonter.

**FR, tips**
- Gardez les coudes pointés vers le plafond.
- Descendez les haltères lentement pour qu’ils ne tapent pas le sol.
- Gardez les bras immobiles : seuls les avant-bras bougent.

### One-Arm Lying Dumbbell Extension / Extension triceps couché unilatérale
`single-arm-lying-extension` · also works: none

**EN, steps**
1. Lie on a flat bench with a dumbbell in one hand.
2. Hold the dumbbell above your shoulder with your arm straight, and support that arm with your other hand.
3. Bend your elbow to lower the dumbbell slowly toward your head.
4. Straighten your arm to lift it back up, then switch arms.

**EN, tips**
- Keep your elbow pointing up and still.
- Go slowly near your head and use a light dumbbell.
- Do the same number of reps with each arm.

**FR, steps**
1. Allongez-vous sur un banc plat avec un haltère dans une main.
2. Tenez l’haltère au-dessus de l’épaule, bras tendu, et soutenez ce bras avec l’autre main.
3. Pliez le coude pour descendre lentement l’haltère vers la tête.
4. Tendez le bras pour le remonter, puis changez de bras.

**FR, tips**
- Gardez le coude pointé vers le haut et immobile.
- Allez lentement près de la tête et prenez un haltère léger.
- Faites le même nombre de répétitions de chaque bras.

### Dumbbell Skull Crusher / Extension triceps couché haltères
`dumbbell-skull-crusher` · also works: none

**EN, steps**
1. Lie on a flat bench with a dumbbell in each hand.
2. Hold the dumbbells above your chest, arms straight, palms facing each other.
3. Bend only your elbows to lower the dumbbells slowly next to your head.
4. Straighten your arms to lift them back up.

**EN, tips**
- Keep your upper arms still and your elbows pointing up.
- Do not let your elbows flare out.
- Choose a weight you can control near your head.

**FR, steps**
1. Allongez-vous sur un banc plat avec un haltère dans chaque main.
2. Tenez les haltères au-dessus de la poitrine, bras tendus, paumes face à face.
3. Pliez uniquement les coudes pour descendre lentement les haltères à côté de la tête.
4. Tendez les bras pour les remonter.

**FR, tips**
- Gardez les bras immobiles et les coudes pointés vers le haut.
- Ne laissez pas les coudes s’écarter.
- Choisissez une charge que vous contrôlez près de la tête.

### One-Arm Overhead Dumbbell Extension / Extension triceps unilatérale haltère
`single-arm-overhead-extension` · also works: none

**EN, steps**
1. Sit on a bench with a dumbbell in one hand.
2. Lift the dumbbell straight above your head, elbow next to your ear.
3. Bend your elbow to lower the dumbbell slowly behind your head.
4. Straighten your arm to lift it back up, then switch arms.

**EN, tips**
- Keep your elbow pointing up, not out to the side.
- Put your free hand on your waist to stay steady.
- Sit tall and do not arch your lower back.

**FR, steps**
1. Asseyez-vous sur un banc avec un haltère dans une main.
2. Levez l’haltère à la verticale au-dessus de la tête, coude près de l’oreille.
3. Pliez le coude pour descendre lentement l’haltère derrière la tête.
4. Tendez le bras pour le remonter, puis changez de bras.

**FR, tips**
- Gardez le coude pointé vers le haut, pas sur le côté.
- Posez la main libre sur la taille pour rester stable.
- Tenez-vous droit et ne cambrez pas le bas du dos.

### Seated Overhead Dumbbell Extension / Extension triceps haltère assis
`seated-overhead-dumbbell-extension` · also works: none

**EN, steps**
1. Sit on a bench and hold one dumbbell with both hands under the top plate.
2. Lift the dumbbell above your head with your arms straight.
3. Bend your elbows to lower the dumbbell slowly behind your head.
4. Straighten your arms to lift it back up.

**EN, tips**
- Keep your elbows close to your head and pointing up.
- Hold the dumbbell firmly with both hands.
- Brace your stomach so your back does not arch.

**FR, steps**
1. Asseyez-vous sur un banc et tenez un haltère à deux mains sous le disque du haut.
2. Levez l’haltère au-dessus de la tête, bras tendus.
3. Pliez les coudes pour descendre lentement l’haltère derrière la tête.
4. Tendez les bras pour le remonter.

**FR, tips**
- Gardez les coudes près de la tête et pointés vers le haut.
- Tenez fermement l’haltère à deux mains.
- Contractez le ventre pour ne pas cambrer le dos.

### Seated Overhead Extension (Back Support) / Extension triceps haltère assis (dossier)
`supported-overhead-dumbbell-extension` · also works: none

**EN, steps**
1. Set a bench upright and sit with your back against the pad.
2. Hold one dumbbell with both hands above your head, arms straight.
3. Bend your elbows to lower the dumbbell slowly behind your head.
4. Straighten your arms to lift it back up.

**EN, tips**
- Keep your back against the pad the whole time.
- Keep your elbows pointing up and close to your head.
- Lower the dumbbell slowly so it does not hit the bench.

**FR, steps**
1. Réglez le dossier d’un banc à la verticale et asseyez-vous, dos contre le dossier.
2. Tenez un haltère à deux mains au-dessus de la tête, bras tendus.
3. Pliez les coudes pour descendre lentement l’haltère derrière la tête.
4. Tendez les bras pour le remonter.

**FR, tips**
- Gardez le dos contre le dossier pendant tout le mouvement.
- Gardez les coudes pointés vers le haut et près de la tête.
- Descendez l’haltère lentement pour qu’il ne touche pas le banc.

### Standing Dumbbell Kickback / Kickback triceps haltères debout
`standing-dumbbell-kickback` · also works: shoulders

**EN, steps**
1. Stand with a dumbbell in each hand, knees slightly bent.
2. Bend forward from your hips with a flat back and bring your elbows up next to your body.
3. Straighten both arms to push the dumbbells back.
4. Lower the dumbbells slowly by bending your elbows.

**EN, tips**
- Keep your back flat and your head in line with your spine.
- Keep your upper arms still: only your forearms move.
- Use light dumbbells and avoid swinging.

**FR, steps**
1. Tenez-vous debout avec un haltère dans chaque main, genoux légèrement fléchis.
2. Penchez-vous en avant depuis les hanches, dos plat, et remontez les coudes le long du corps.
3. Tendez les deux bras pour pousser les haltères vers l’arrière.
4. Redescendez les haltères lentement en pliant les coudes.

**FR, tips**
- Gardez le dos plat et la tête dans l’alignement du dos.
- Gardez les bras immobiles : seuls les avant-bras bougent.
- Prenez des haltères légers et évitez de balancer.

### Standing One-Arm Overhead Extension / Extension triceps unilatérale debout
`standing-single-arm-overhead-extension` · also works: abs

**EN, steps**
1. Stand tall with your feet hip-width apart and a dumbbell in one hand.
2. Lift the dumbbell straight above your head, elbow next to your ear.
3. Bend your elbow to lower the dumbbell slowly behind your head.
4. Straighten your arm to lift it back up, then switch arms.

**EN, tips**
- Brace your stomach so you do not lean to the side.
- Keep your elbow pointing up the whole time.
- Start with a light dumbbell to find your balance.

**FR, steps**
1. Tenez-vous debout, pieds à la largeur des hanches, un haltère dans une main.
2. Levez l’haltère à la verticale au-dessus de la tête, coude près de l’oreille.
3. Pliez le coude pour descendre lentement l’haltère derrière la tête.
4. Tendez le bras pour le remonter, puis changez de bras.

**FR, tips**
- Contractez le ventre pour ne pas pencher sur le côté.
- Gardez le coude pointé vers le haut pendant tout le mouvement.
- Commencez avec un haltère léger pour trouver l’équilibre.

### Overhead Dumbbell Extension / Extension triceps haltère au-dessus de la tête
`overhead-dumbbell-extension` · also works: abs

**EN, steps**
1. Stand tall and hold one dumbbell with both hands under the top plate.
2. Lift the dumbbell above your head with your arms straight.
3. Bend your elbows to lower the dumbbell slowly behind your head.
4. Straighten your arms to lift it back up.

**EN, tips**
- Keep your elbows close to your head.
- Brace your stomach so your lower back does not arch.
- Sit on a bench instead if you lose balance.

**FR, steps**
1. Tenez-vous debout et tenez un haltère à deux mains sous le disque du haut.
2. Levez l’haltère au-dessus de la tête, bras tendus.
3. Pliez les coudes pour descendre lentement l’haltère derrière la tête.
4. Tendez les bras pour le remonter.

**FR, tips**
- Gardez les coudes près de la tête.
- Contractez le ventre pour ne pas cambrer le bas du dos.
- Asseyez-vous sur un banc si vous perdez l’équilibre.

### EZ-Bar Skull Crusher / Barre au front (EZ)
`ez-bar-skull-crusher` · also works: none

**EN, steps**
1. Lie on a flat bench and hold an EZ bar above your chest on the angled parts, arms straight.
2. Keep your feet flat on the floor.
3. Bend only your elbows to lower the bar slowly toward your forehead.
4. Straighten your arms to push the bar back up.

**EN, tips**
- The angled grip is often easier on the wrists than a straight bar.
- Keep your elbows pointing up and close together.
- Lower the bar slowly and keep full control near your head.

**FR, steps**
1. Allongez-vous sur un banc plat et tenez une barre EZ au-dessus de la poitrine sur les parties coudées, bras tendus.
2. Gardez les pieds à plat au sol.
3. Pliez uniquement les coudes pour descendre lentement la barre vers le front.
4. Tendez les bras pour remonter la barre.

**FR, tips**
- La prise inclinée est souvent plus confortable pour les poignets qu’une barre droite.
- Gardez les coudes pointés vers le haut et rapprochés.
- Descendez la barre lentement et gardez le contrôle près de la tête.

### Seated Dip Machine / Dips à la machine
`machine-dip` · also works: chest, shoulders

**EN, steps**
1. Adjust the seat so the handles are next to your sides, a little above your hips.
2. Sit with your back against the pad and grab the handles.
3. Push the handles down until your arms are straight.
4. Let them come back up slowly until your elbows are bent at about 90 degrees.

**EN, tips**
- Keep your elbows close to your body and pointing back.
- Keep your shoulders down, away from your ears.
- Do not let the weight stack slam between reps.

**FR, steps**
1. Réglez le siège pour que les poignées soient à côté du corps, un peu au-dessus des hanches.
2. Asseyez-vous dos contre le dossier et saisissez les poignées.
3. Poussez les poignées vers le bas jusqu’à avoir les bras tendus.
4. Laissez-les remonter lentement jusqu’à ce que les coudes soient pliés à environ 90 degrés.

**FR, tips**
- Gardez les coudes près du corps et orientés vers l’arrière.
- Gardez les épaules basses, loin des oreilles.
- Ne laissez pas les plaques de charge claquer entre les répétitions.

### Plate-Loaded Dip Machine / Dips machine à disques
`plate-loaded-dip` · also works: chest, shoulders

**EN, steps**
1. Load the same weight plates on both sides of the machine.
2. Sit on the seat with your back upright and grab the handles at your sides.
3. Push the handles down until your arms are straight.
4. Let them come back up slowly until your elbows are bent at about 90 degrees.

**EN, tips**
- Start with small plates to learn the movement.
- Keep your elbows pointing back, not out to the sides.
- Stop if you feel pain in the front of the shoulder.

**FR, steps**
1. Chargez les mêmes disques des deux côtés de la machine.
2. Asseyez-vous, buste droit, et saisissez les poignées à côté du corps.
3. Poussez les poignées vers le bas jusqu’à avoir les bras tendus.
4. Laissez-les remonter lentement jusqu’à ce que les coudes soient pliés à environ 90 degrés.

**FR, tips**
- Commencez avec de petits disques pour apprendre le mouvement.
- Gardez les coudes orientés vers l’arrière, pas sur les côtés.
- Arrêtez si vous sentez une douleur à l’avant de l’épaule.

### Machine Triceps Extension / Extension triceps à la machine
`machine-triceps-extension` · also works: none

**EN, steps**
1. Adjust the seat so your upper arms rest flat on the pad.
2. Place your elbows on the pad and grab the bar, palms facing down.
3. Straighten your arms to push the bar down and away.
4. Let it come back up slowly until your elbows are fully bent.

**EN, tips**
- Keep your elbows on the pad the whole time.
- Do not lift your hips or lean back to push.
- Move slowly in both directions.

**FR, steps**
1. Réglez le siège pour que les bras reposent à plat sur le coussin.
2. Posez les coudes sur le coussin et saisissez la barre, paumes vers le bas.
3. Tendez les bras pour pousser la barre vers le bas et l’avant.
4. Laissez-la remonter lentement jusqu’à ce que les coudes soient bien pliés.

**FR, tips**
- Gardez les coudes sur le coussin pendant tout le mouvement.
- Ne soulevez pas les hanches et ne vous penchez pas en arrière pour pousser.
- Bougez lentement dans les deux sens.

### Machine Triceps Extension (Handles) / Extension triceps à la machine (poignées)
`machine-triceps-extension-handles` · also works: none

**EN, steps**
1. Adjust the seat so your upper arms rest flat on the pad.
2. Place your elbows on the pad and grab one handle in each hand, palms facing in.
3. Straighten your arms to push the handles down and away.
4. Let them come back up slowly until your elbows are fully bent.

**EN, tips**
- Line up your elbows with the machine’s pivot point.
- Keep your elbows on the pad: only your forearms move.
- Do not let the weight drop back quickly.

**FR, steps**
1. Réglez le siège pour que les bras reposent à plat sur le coussin.
2. Posez les coudes sur le coussin et saisissez une poignée dans chaque main, paumes vers l’intérieur.
3. Tendez les bras pour pousser les poignées vers le bas et l’avant.
4. Laissez-les remonter lentement jusqu’à ce que les coudes soient bien pliés.

**FR, tips**
- Alignez les coudes avec l’axe de rotation de la machine.
- Gardez les coudes sur le coussin : seuls les avant-bras bougent.
- Ne laissez pas la charge revenir brusquement.

### Seated Triceps Extension Machine / Extension triceps assis à la machine
`seated-triceps-extension-machine` · also works: none

**EN, steps**
1. Adjust the seat so the handles are at about shoulder height.
2. Sit with your back against the pad, elbows bent at your sides, and grab the handles.
3. Push the handles down until your arms are straight.
4. Let them come back up slowly to shoulder height.

**EN, tips**
- Keep your back against the pad.
- Keep your elbows close to your body: only your forearms move.
- Squeeze the back of your arms when your arms are straight.

**FR, steps**
1. Réglez le siège pour que les poignées soient à peu près à hauteur d’épaule.
2. Asseyez-vous dos contre le dossier, coudes pliés le long du corps, et saisissez les poignées.
3. Poussez les poignées vers le bas jusqu’à avoir les bras tendus.
4. Laissez-les remonter lentement à hauteur d’épaule.

**FR, tips**
- Gardez le dos contre le dossier.
- Gardez les coudes près du corps : seuls les avant-bras bougent.
- Contractez l’arrière des bras quand ils sont tendus.

### Smith Machine Close-Grip Press / Développé prise serrée à la Smith
`smith-close-grip-press` · also works: chest, shoulders

**EN, steps**
1. Place a flat bench under the Smith machine bar so the bar is above your lower chest.
2. Lie down and grab the bar with your hands about shoulder-width apart.
3. Unlock the bar and lower it slowly to your lower chest, elbows close to your body.
4. Press the bar back up until your arms are straight, then lock it when you finish.

**EN, tips**
- Set the safety stops just below your chest.
- Keep your elbows tucked instead of flaring them out.
- Learn how to lock the bar before you start.

**FR, steps**
1. Placez un banc plat sous la barre de la Smith machine, la barre au-dessus du bas de la poitrine.
2. Allongez-vous et saisissez la barre avec les mains à peu près à la largeur des épaules.
3. Déverrouillez la barre et descendez-la lentement vers le bas de la poitrine, coudes près du corps.
4. Poussez la barre vers le haut jusqu’à avoir les bras tendus, puis verrouillez-la à la fin.

**FR, tips**
- Réglez les butées de sécurité juste sous la poitrine.
- Gardez les coudes près du corps au lieu de les écarter.
- Apprenez à verrouiller la barre avant de commencer.

### Parallel Bar Dip / Dips barres parallèles
`triceps-dip` · also works: chest, shoulders

**EN, steps**
1. Grab the parallel bars and lift yourself up with your arms straight.
2. Keep your body upright and cross your feet behind you.
3. Bend your elbows to lower your body until your upper arms are about parallel to the floor.
4. Push yourself back up until your arms are straight.

**EN, tips**
- Staying upright works the triceps more than leaning forward.
- Keep your shoulders down, away from your ears.
- Use the assisted dip machine first if you cannot do a full rep.

**FR, steps**
1. Saisissez les barres parallèles et soulevez-vous, bras tendus.
2. Gardez le buste droit et croisez les pieds derrière vous.
3. Pliez les coudes pour descendre jusqu’à ce que les bras soient à peu près parallèles au sol.
4. Poussez pour remonter jusqu’à avoir les bras tendus.

**FR, tips**
- Rester droit sollicite plus les triceps que se pencher en avant.
- Gardez les épaules basses, loin des oreilles.
- Utilisez d’abord la machine de dips assistés si vous n’arrivez pas à faire une répétition complète.

### Weighted Dip / Dips lestés
`weighted-dip` · also works: chest, shoulders

**EN, steps**
1. Attach a weight plate or dumbbell to a dip belt around your hips.
2. Grab the parallel bars and lift yourself up with your arms straight.
3. Bend your elbows to lower your body until your upper arms are about parallel to the floor.
4. Push yourself back up until your arms are straight.

**EN, tips**
- Add weight only once you can do 10 or more clean dips without it.
- Keep the weight from swinging by moving slowly.
- Stop if you feel pain in the front of the shoulder.

**FR, steps**
1. Accrochez un disque ou un haltère à une ceinture de lest autour des hanches.
2. Saisissez les barres parallèles et soulevez-vous, bras tendus.
3. Pliez les coudes pour descendre jusqu’à ce que les bras soient à peu près parallèles au sol.
4. Poussez pour remonter jusqu’à avoir les bras tendus.

**FR, tips**
- Ajoutez du poids seulement quand vous faites au moins 10 dips propres sans lest.
- Empêchez la charge de se balancer en bougeant lentement.
- Arrêtez si vous sentez une douleur à l’avant de l’épaule.

## Abs (68)

### Plank / Gainage
`plank` · also works: shoulders, glutes

**EN, steps**
1. Place your forearms on the floor, elbows under your shoulders.
2. Stretch your legs back and rest on your toes.
3. Lift your body so it forms a straight line from head to heels.
4. Hold the position while breathing normally.

**EN, tips**
- Do not let your hips sag or rise too high.
- Squeeze your stomach and glutes to stay straight.
- Rest on your knees if you cannot hold a straight line yet.

**FR, steps**
1. Placez les avant-bras au sol, coudes sous les épaules.
2. Tendez les jambes vers l’arrière et appuyez-vous sur la pointe des pieds.
3. Soulevez le corps pour former une ligne droite de la tête aux talons.
4. Tenez la position en respirant normalement.

**FR, tips**
- Ne laissez pas les hanches s’affaisser ni monter trop haut.
- Contractez le ventre et les fessiers pour rester aligné.
- Posez les genoux si vous ne tenez pas encore une ligne droite.

### Crunch / Crunch
`crunch` · also works: none

**EN, steps**
1. Lie on your back, knees bent and feet flat on the floor.
2. Place your hands lightly behind your head or crossed on your chest.
3. Curl your shoulders off the floor by tightening your stomach.
4. Lower back down slowly.

**EN, tips**
- Do not pull on your head or neck with your hands.
- Keep the movement small: your lower back stays on the floor.
- Move slowly instead of using momentum.

**FR, steps**
1. Allongez-vous sur le dos, genoux fléchis et pieds à plat au sol.
2. Placez les mains légèrement derrière la tête ou croisées sur la poitrine.
3. Décollez les épaules du sol en contractant le ventre.
4. Redescendez lentement.

**FR, tips**
- Ne tirez pas sur la tête ou la nuque avec les mains.
- Gardez un petit mouvement : le bas du dos reste au sol.
- Bougez lentement au lieu de prendre de l’élan.

### Side Plank / Planche latérale
`side-plank` · also works: shoulders, glutes

**EN, steps**
1. Lie on your side with your forearm on the floor, elbow under your shoulder.
2. Stack your feet or place one in front of the other.
3. Lift your hips so your body forms a straight line from head to feet.
4. Hold, then repeat on the other side.

**EN, tips**
- Do not let your hips drop toward the floor.
- Keep your head in line with your body.
- Bend your bottom knee and rest on it to make it easier.

**FR, steps**
1. Allongez-vous sur le côté, avant-bras au sol, coude sous l’épaule.
2. Superposez les pieds ou placez-en un devant l’autre.
3. Soulevez les hanches pour former une ligne droite de la tête aux pieds.
4. Tenez la position, puis changez de côté.

**FR, tips**
- Ne laissez pas les hanches descendre vers le sol.
- Gardez la tête dans l’alignement du corps.
- Fléchissez le genou du dessous et posez-le au sol pour faciliter.

### Hanging Knee Raise / Relevé de genoux suspendu
`hanging-knee-raise` · also works: forearms

**EN, steps**
1. Hang from a pull-up bar with straight arms, hands shoulder-width apart.
2. Keep your legs together and your body still.
3. Lift your knees toward your chest by tightening your stomach.
4. Lower your legs slowly without swinging.

**EN, tips**
- Avoid swinging: pause briefly at the bottom of each rep.
- Tilt your hips slightly up at the top instead of only lifting your knees.
- Keep your shoulders active, not relaxed up by your ears.

**FR, steps**
1. Suspendez-vous à une barre de traction, bras tendus, mains écartées à la largeur des épaules.
2. Gardez les jambes serrées et le corps immobile.
3. Montez les genoux vers la poitrine en contractant le ventre.
4. Redescendez les jambes lentement sans balancer.

**FR, tips**
- Évitez de balancer : marquez une courte pause en bas de chaque répétition.
- Enroulez légèrement le bassin en haut au lieu de seulement monter les genoux.
- Gardez les épaules actives, pas relâchées contre les oreilles.

### Standing Knee Raise (Arms Overhead) / Montée de genou debout (bras levés)
`standing-knee-raise` · also works: quadriceps, shoulders

**EN, steps**
1. Stand tall with your arms raised overhead.
2. Lift one knee up toward your chest.
3. Lower the foot back to the floor.
4. Repeat with the other knee, alternating each rep.

**EN, tips**
- Keep your back straight; do not lean back.
- Tighten your stomach as the knee comes up.
- Move at a steady pace.

**FR, steps**
1. Tenez-vous droit, bras levés au-dessus de la tête.
2. Montez un genou vers la poitrine.
3. Reposez le pied au sol.
4. Recommencez avec l’autre genou, en alternant à chaque répétition.

**FR, tips**
- Gardez le dos droit ; ne vous penchez pas en arrière.
- Serrez le ventre quand le genou monte.
- Gardez un rythme régulier.

### Flutter Kicks / Battements de jambes
`flutter-kicks` · also works: quadriceps

**EN, steps**
1. Lie on your back, legs straight, hands under your hips or by your sides.
2. Press your lower back into the floor and lift both feet a little off the floor.
3. Kick your legs up and down in small, quick moves, one after the other.
4. Keep going for your reps or time, then lower your legs.

**EN, tips**
- Keep your lower back on the floor the whole time.
- Lift your legs higher if your back starts to arch.
- Breathe normally: do not hold your breath.

**FR, steps**
1. Allongez-vous sur le dos, jambes tendues, mains sous les fesses ou le long du corps.
2. Plaquez le bas du dos au sol et décollez un peu les deux pieds du sol.
3. Faites de petits battements rapides de haut en bas, une jambe après l’autre.
4. Continuez pendant vos répétitions ou votre durée, puis reposez les jambes.

**FR, tips**
- Gardez le bas du dos au sol pendant tout l’exercice.
- Levez les jambes plus haut si le dos commence à se cambrer.
- Respirez normalement : ne bloquez pas votre respiration.

### Hanging Leg Raise / Relevé de jambes suspendu
`hanging-leg-raise` · also works: forearms

**EN, steps**
1. Hang from a pull-up bar with your arms straight and your legs together.
2. Tighten your stomach to stop your body from swinging.
3. Lift your legs in front of you until they are about level with your hips.
4. Lower your legs slowly back down.

**EN, tips**
- Bend your knees to make it easier when you start.
- Do not swing to lift your legs.
- Lower your legs slowly instead of letting them drop.

**FR, steps**
1. Suspendez-vous à une barre de traction, bras tendus, jambes serrées.
2. Contractez le ventre pour empêcher le corps de se balancer.
3. Levez les jambes devant vous jusqu’à ce qu’elles soient à peu près à hauteur des hanches.
4. Redescendez lentement les jambes.

**FR, tips**
- Pliez les genoux pour rendre l’exercice plus facile au début.
- Ne vous balancez pas pour lever les jambes.
- Redescendez lentement au lieu de laisser tomber les jambes.

### Scissor Kicks / Ciseaux
`scissor-kicks` · also works: quadriceps

**EN, steps**
1. Sit or lie on your back, leaning on your elbows or hands.
2. Lift both legs straight off the floor.
3. Cross one leg over the other, then switch, like scissors.
4. Keep crossing for your reps or time, then lower your legs.

**EN, tips**
- Keep your stomach tight and your lower back steady.
- Lift your legs higher to make it easier.
- Keep the moves small and controlled.

**FR, steps**
1. Asseyez-vous ou allongez-vous sur le dos, appuyé sur les coudes ou les mains.
2. Décollez les deux jambes tendues du sol.
3. Croisez une jambe au-dessus de l’autre, puis inversez, comme des ciseaux.
4. Continuez pendant vos répétitions ou votre durée, puis reposez les jambes.

**FR, tips**
- Gardez le ventre serré et le bas du dos stable.
- Levez les jambes plus haut pour rendre l’exercice plus facile.
- Gardez des mouvements courts et contrôlés.

### 3/4 Sit-Up / Sit-up 3/4
`three-quarter-sit-up` · also works: none

**EN, steps**
1. Lie on your back with your knees bent and your feet flat on the floor.
2. Place your fingertips lightly beside your head.
3. Curl your upper body up until it is about three quarters of the way to your knees.
4. Lower your back slowly to the floor.

**EN, tips**
- Stop before you sit fully upright so your abs keep working.
- Do not pull on your head with your hands.
- Breathe out as you come up.

**FR, steps**
1. Allongez-vous sur le dos, genoux pliés, pieds à plat au sol.
2. Placez le bout des doigts légèrement de chaque côté de la tête.
3. Enroulez le haut du corps jusqu’aux trois quarts du chemin vers les genoux.
4. Redescendez lentement le dos jusqu’au sol.

**FR, tips**
- Arrêtez-vous avant d’être complètement assis pour que les abdos restent actifs.
- Ne tirez pas sur la tête avec les mains.
- Soufflez en montant.

### Bicycle Crunch / Crunch vélo
`bicycle-crunch` · also works: none

**EN, steps**
1. Lie on your back with your hands lightly behind your head.
2. Lift your shoulders and your feet off the floor.
3. Bring one knee toward your chest and turn the opposite elbow toward it while you straighten the other leg.
4. Switch sides in a slow pedalling motion.

**EN, tips**
- Turn from your chest, not just your elbow.
- Go slowly: speed makes the move less effective.
- Keep your lower back pressed into the floor.

**FR, steps**
1. Allongez-vous sur le dos, mains légèrement derrière la tête.
2. Décollez les épaules et les pieds du sol.
3. Ramenez un genou vers la poitrine et tournez le coude opposé vers lui en tendant l’autre jambe.
4. Changez de côté dans un mouvement de pédalage lent.

**FR, tips**
- Tournez à partir de la poitrine, pas seulement avec le coude.
- Allez lentement : la vitesse rend le mouvement moins efficace.
- Gardez le bas du dos plaqué au sol.

### Legs-Up Twisting Crunch / Crunch en torsion jambes levées
`air-twisting-crunch` · also works: none

**EN, steps**
1. Lie on your back and lift your legs with your knees bent, feet off the floor.
2. Place your fingertips lightly beside your head.
3. Curl your shoulders up and turn your chest toward one knee.
4. Lower your shoulders slowly, then twist to the other side.

**EN, tips**
- Keep your legs still in the air while your upper body twists.
- Do not yank your neck with your hands.

**FR, steps**
1. Allongez-vous sur le dos et levez les jambes, genoux pliés, pieds décollés du sol.
2. Placez le bout des doigts légèrement de chaque côté de la tête.
3. Enroulez les épaules et tournez la poitrine vers un genou.
4. Redescendez lentement les épaules, puis tournez de l’autre côté.

**FR, tips**
- Gardez les jambes immobiles en l’air pendant que le haut du corps tourne.
- Ne tirez pas sur la nuque avec les mains.

### Heel Touches / Touchers de talons
`heel-touches` · also works: none

**EN, steps**
1. Lie on your back with your knees bent and your feet flat, a bit wider than your hips.
2. Lift your head and shoulders slightly off the floor, arms by your sides.
3. Bend sideways to touch your right heel with your right hand.
4. Come back to the middle, then touch your left heel with your left hand.

**EN, tips**
- Keep your shoulders off the floor for the whole set.
- Move by bending at the waist, not by reaching with your arm only.

**FR, steps**
1. Allongez-vous sur le dos, genoux pliés, pieds à plat un peu plus écartés que les hanches.
2. Décollez légèrement la tête et les épaules du sol, bras le long du corps.
3. Inclinez-vous sur le côté pour toucher le talon droit avec la main droite.
4. Revenez au centre, puis touchez le talon gauche avec la main gauche.

**FR, tips**
- Gardez les épaules décollées du sol pendant toute la série.
- Bougez en vous inclinant à la taille, pas seulement en tendant le bras.

### Bottoms-Up (Hip Raise) / Relevé de bassin jambes levées
`bottoms-up` · also works: none

**EN, steps**
1. Lie on your back with your legs straight and your arms by your sides.
2. Raise your legs until they point straight up.
3. Press your arms into the floor and lift your hips up, pushing your feet toward the ceiling.
4. Lower your hips slowly, then lower your legs back to the start.

**EN, tips**
- Lift with your abs, not by swinging your legs.
- Lower your hips with control instead of dropping them.
- Bend your knees a little if straight legs feel too hard.

**FR, steps**
1. Allongez-vous sur le dos, jambes tendues, bras le long du corps.
2. Levez les jambes jusqu’à ce qu’elles pointent vers le plafond.
3. Appuyez les bras au sol et décollez le bassin en poussant les pieds vers le plafond.
4. Redescendez lentement le bassin, puis les jambes jusqu’au départ.

**FR, tips**
- Montez avec les abdos, sans balancer les jambes.
- Redescendez le bassin en contrôlant au lieu de le laisser tomber.
- Pliez un peu les genoux si les jambes tendues sont trop difficiles.

### Cross-Body Mountain Climber / Mountain climber croisé
`cross-body-mountain-climber` · also works: shoulders, cardio

**EN, steps**
1. Start in a push-up position with your hands under your shoulders.
2. Bring your right knee across your body toward your left elbow.
3. Return the leg to the start.
4. Bring your left knee toward your right elbow, and keep alternating.

**EN, tips**
- Keep your hips low, in line with your shoulders.
- Start slowly and speed up only if your form stays clean.

**FR, steps**
1. Placez-vous en position de pompe, mains sous les épaules.
2. Ramenez le genou droit en travers du corps vers le coude gauche.
3. Ramenez la jambe au départ.
4. Ramenez le genou gauche vers le coude droit, et continuez en alternant.

**FR, tips**
- Gardez les hanches basses, alignées avec les épaules.
- Commencez lentement et n’accélérez que si la technique reste propre.

### Twisting Crunch (Legs Extended) / Crunch en torsion jambes tendues
`twisting-crunch-legs-raised` · also works: none

**EN, steps**
1. Lie on your back and raise your legs straight up at an angle, feet off the floor.
2. Place your fingertips lightly behind your head.
3. Curl your shoulders up and turn your chest toward one side.
4. Lower slowly, then twist to the other side.

**EN, tips**
- Keep your legs still and your lower back on the floor.
- Bend your knees slightly if your lower back lifts.
- Do not pull on your neck.

**FR, steps**
1. Allongez-vous sur le dos et levez les jambes tendues en biais, pieds décollés du sol.
2. Placez le bout des doigts légèrement derrière la tête.
3. Enroulez les épaules et tournez la poitrine vers un côté.
4. Redescendez lentement, puis tournez de l’autre côté.

**FR, tips**
- Gardez les jambes immobiles et le bas du dos au sol.
- Pliez légèrement les genoux si le bas du dos se décolle.
- Ne tirez pas sur la nuque.

### Cable Crunch / Crunch à la poulie
`cable-crunch` · also works: none

**EN, steps**
1. Attach a rope to the high pulley and kneel facing the machine.
2. Hold the rope beside your head.
3. Round your back and bring your elbows down toward your thighs.
4. Come back up slowly until your back is straight again.

**EN, tips**
- Keep your hips still: the bend comes from your abs.
- Do not pull with your arms, keep them fixed by your head.
- Start light and focus on curling your spine.

**FR, steps**
1. Fixez une corde à la poulie haute et mettez-vous à genoux face à la machine.
2. Tenez la corde de chaque côté de la tête.
3. Enroulez le dos et descendez les coudes vers les cuisses.
4. Remontez lentement jusqu’à avoir le dos droit.

**FR, tips**
- Gardez les hanches immobiles : la flexion vient des abdos.
- Ne tirez pas avec les bras, gardez-les fixes près de la tête.
- Commencez léger et concentrez-vous sur l’enroulement du dos.

### Seated Cable Crunch / Crunch assis à la poulie
`cable-seated-crunch` · also works: none

**EN, steps**
1. Attach a rope to the high pulley and sit on a bench with your back to the machine.
2. Hold the rope beside your head, feet flat on the floor.
3. Round your back to bring your chest toward your knees.
4. Sit back up slowly against the pull of the cable.

**EN, tips**
- Keep your hands fixed by your head the whole time.
- Curl your spine instead of leaning forward from your hips.

**FR, steps**
1. Fixez une corde à la poulie haute et asseyez-vous sur un banc, dos à la machine.
2. Tenez la corde de chaque côté de la tête, pieds à plat au sol.
3. Enroulez le dos pour amener la poitrine vers les genoux.
4. Redressez-vous lentement en retenant le câble.

**FR, tips**
- Gardez les mains fixes près de la tête tout le temps.
- Enroulez le dos au lieu de vous pencher depuis les hanches.

### Cable Side Bend / Flexion latérale à la poulie
`cable-side-bend` · also works: none

**EN, steps**
1. Stand sideways next to a low pulley and hold the handle in the near hand.
2. Stand tall with your feet hip-width apart, arm straight.
3. Bend sideways away from the machine.
4. Let the cable pull you slowly back past the middle, then repeat and switch sides.

**EN, tips**
- Bend only to the side, without leaning forward or back.
- Keep your hips still and move slowly.

**FR, steps**
1. Placez-vous de profil à côté d’une poulie basse et tenez la poignée avec la main la plus proche.
2. Tenez-vous droit, pieds écartés de la largeur des hanches, bras tendu.
3. Inclinez-vous sur le côté, à l’opposé de la machine.
4. Laissez le câble vous ramener lentement un peu au-delà du centre, puis recommencez et changez de côté.

**FR, tips**
- Inclinez-vous seulement sur le côté, sans pencher en avant ni en arrière.
- Gardez les hanches immobiles et bougez lentement.

### Standing Cable Crunch / Crunch debout à la poulie
`cable-standing-crunch` · also works: none

**EN, steps**
1. Attach a rope to the high pulley and stand with your back to the machine.
2. Hold the rope behind your head, knees slightly bent.
3. Round your back to bring your chest down toward your hips.
4. Stand back up slowly.

**EN, tips**
- Keep your hands fixed by your head and let your abs do the work.
- Do not bend from your hips like a bow: curl your spine.
- Use a light weight to learn the move.

**FR, steps**
1. Fixez une corde à la poulie haute et placez-vous dos à la machine.
2. Tenez la corde derrière la tête, genoux légèrement fléchis.
3. Enroulez le dos pour descendre la poitrine vers le bassin.
4. Redressez-vous lentement.

**FR, tips**
- Gardez les mains fixes près de la tête et laissez les abdos travailler.
- Ne vous penchez pas depuis les hanches comme pour saluer : enroulez le dos.
- Prenez une charge légère pour apprendre le mouvement.

### Cable Woodchopper / Bûcheron à la poulie
`cable-woodchopper` · also works: shoulders

**EN, steps**
1. Set a pulley high and stand sideways to the machine, feet wider than your hips.
2. Hold the handle with both hands above the shoulder nearest the machine.
3. Pull the handle down and across your body toward your opposite knee, turning your chest.
4. Return slowly to the start, then switch sides after your reps.

**EN, tips**
- Keep your arms almost straight: the turn comes from your trunk.
- Pivot your back foot so your knee does not twist.
- Move with control instead of swinging.

**FR, steps**
1. Réglez une poulie en position haute et placez-vous de profil, pieds plus écartés que les hanches.
2. Tenez la poignée à deux mains au-dessus de l’épaule la plus proche de la machine.
3. Tirez la poignée vers le bas en travers du corps jusqu’au genou opposé, en tournant la poitrine.
4. Revenez lentement au départ, puis changez de côté après vos répétitions.

**FR, tips**
- Gardez les bras presque tendus : la rotation vient du tronc.
- Pivotez le pied arrière pour ne pas tordre le genou.
- Bougez avec contrôle au lieu de balancer.

### Cable Standing Twist / Rotation du buste à la poulie
`cable-twist` · also works: shoulders

**EN, steps**
1. Set a pulley at chest height and stand sideways to the machine.
2. Hold the handle with both hands, arms straight in front of your chest.
3. Turn your upper body away from the machine.
4. Turn back slowly to the start, then switch sides after your reps.

**EN, tips**
- Keep your hips facing forward and your arms straight.
- Turn at a steady pace, without jerking the cable.

**FR, steps**
1. Réglez une poulie à hauteur de poitrine et placez-vous de profil à la machine.
2. Tenez la poignée à deux mains, bras tendus devant la poitrine.
3. Tournez le haut du corps à l’opposé de la machine.
4. Revenez lentement au départ, puis changez de côté après vos répétitions.

**FR, tips**
- Gardez les hanches face à l’avant et les bras tendus.
- Tournez à un rythme régulier, sans à-coups.

### Captain’s Chair Leg Raise / Relevé de jambes à la chaise romaine
`captains-chair-leg-raise` · also works: forearms

**EN, steps**
1. Stand on the captain’s chair with your back against the pad and your forearms on the arm rests.
2. Hold the handles and let your legs hang.
3. Raise your knees toward your chest.
4. Lower your legs slowly without swinging.

**EN, tips**
- Keep your back pressed against the pad.
- Tilt your hips up at the top to work your abs more.
- Swinging your legs is the most common mistake: slow down.

**FR, steps**
1. Montez sur la chaise romaine, dos contre le dossier, avant-bras sur les accoudoirs.
2. Tenez les poignées et laissez pendre les jambes.
3. Montez les genoux vers la poitrine.
4. Redescendez lentement les jambes sans balancer.

**FR, tips**
- Gardez le dos plaqué contre le dossier.
- Basculez le bassin vers le haut en fin de mouvement pour mieux travailler les abdos.
- Balancer les jambes est l’erreur la plus courante : ralentissez.

### Cat-Cow Stretch / Étirement chat-vache
`cat-cow-stretch` · also works: back

**EN, steps**
1. Get on your hands and knees, hands under your shoulders and knees under your hips.
2. Breathe in, let your belly drop and lift your chest and head (cow).
3. Breathe out, round your back toward the ceiling and tuck your chin (cat).
4. Move slowly between the two positions for about 30 to 60 seconds.

**EN, tips**
- Move with your breath, never in a hurry.
- Stay in a range that feels comfortable and stop if you feel pain.

**FR, steps**
1. Mettez-vous à quatre pattes, mains sous les épaules et genoux sous les hanches.
2. Inspirez, laissez descendre le ventre et levez la poitrine et la tête (vache).
3. Expirez, arrondissez le dos vers le plafond et rentrez le menton (chat).
4. Passez lentement d’une position à l’autre pendant 30 à 60 secondes environ.

**FR, tips**
- Bougez au rythme de la respiration, sans vous presser.
- Restez dans une amplitude confortable et arrêtez si vous avez mal.

### Cobra Stretch / Étirement du cobra
`cobra-stretch` · also works: back

**EN, steps**
1. Lie on your stomach with your hands flat under your shoulders.
2. Keep your legs and hips on the floor.
3. Press into your hands to lift your chest slowly.
4. Hold for 20 to 30 seconds, breathing calmly, then lower down.

**EN, tips**
- Keep your shoulders down, away from your ears.
- Lift only as high as feels comfortable; keep your elbows bent if needed.
- Stop if you feel pain in your lower back.

**FR, steps**
1. Allongez-vous sur le ventre, mains à plat sous les épaules.
2. Gardez les jambes et le bassin au sol.
3. Poussez sur les mains pour soulever lentement la poitrine.
4. Tenez 20 à 30 secondes en respirant calmement, puis redescendez.

**FR, tips**
- Gardez les épaules basses, loin des oreilles.
- Montez seulement jusqu’où c’est confortable ; gardez les coudes pliés si besoin.
- Arrêtez si vous avez mal au bas du dos.

### Crunch (Arms Straight) / Crunch bras tendus
`crunch-arms-straight` · also works: none

**EN, steps**
1. Lie on your back with your knees bent and your feet flat on the floor.
2. Stretch your arms straight up behind your head, in line with your body.
3. Curl your head and shoulders up, keeping your arms straight.
4. Lower back down slowly.

**EN, tips**
- Keep your arms beside your ears so they move with your upper body.
- Keep your lower back on the floor.
- Do not swing your arms to help you up.

**FR, steps**
1. Allongez-vous sur le dos, genoux pliés, pieds à plat au sol.
2. Tendez les bras derrière la tête, dans le prolongement du corps.
3. Enroulez la tête et les épaules vers le haut en gardant les bras tendus.
4. Redescendez lentement.

**FR, tips**
- Gardez les bras près des oreilles pour qu’ils suivent le haut du corps.
- Gardez le bas du dos au sol.
- Ne balancez pas les bras pour vous aider à monter.

### Bench Crunch (Feet Hooked) / Crunch sur banc (pieds calés)
`bench-crunch` · also works: none

**EN, steps**
1. Lie on your back on a bench and hook your feet under the pad at the end.
2. Place your fingertips lightly behind your head.
3. Curl your head and shoulders up toward your knees.
4. Lower back down slowly.

**EN, tips**
- Curl your spine rather than pulling with your feet.
- Do not pull on your neck with your hands.

**FR, steps**
1. Allongez-vous sur le dos sur un banc et calez les pieds sous le boudin au bout.
2. Placez le bout des doigts légèrement derrière la tête.
3. Enroulez la tête et les épaules vers les genoux.
4. Redescendez lentement.

**FR, tips**
- Enroulez le dos au lieu de tirer avec les pieds.
- Ne tirez pas sur la nuque avec les mains.

### Dead Bug / Dead bug
`dead-bug` · also works: none

**EN, steps**
1. Lie on your back with your arms pointing to the ceiling.
2. Lift your legs with your knees bent at 90 degrees.
3. Slowly lower one arm behind you and the opposite leg toward the floor.
4. Bring them back, then switch sides.

**EN, tips**
- Keep your lower back pressed into the floor the whole time.
- Move slowly and breathe out as you lower.
- Only go as low as you can without your back arching.

**FR, steps**
1. Allongez-vous sur le dos, bras tendus vers le plafond.
2. Levez les jambes, genoux pliés à 90 degrés.
3. Descendez lentement un bras derrière vous et la jambe opposée vers le sol.
4. Ramenez-les, puis changez de côté.

**FR, tips**
- Gardez le bas du dos plaqué au sol tout le temps.
- Bougez lentement et soufflez en descendant.
- Descendez seulement tant que le dos ne se creuse pas.

### Decline Crunch / Crunch décliné
`decline-crunch` · also works: none

**EN, steps**
1. Sit on a decline bench and hook your feet under the pads.
2. Lie back and place your fingertips lightly beside your head.
3. Curl your head and shoulders up toward your knees.
4. Lower back down slowly without lying fully flat.

**EN, tips**
- Choose a gentle slope at first; it gets harder as the bench gets steeper.
- Do not pull on your neck.

**FR, steps**
1. Asseyez-vous sur un banc décliné et calez les pieds sous les boudins.
2. Allongez-vous et placez le bout des doigts légèrement de chaque côté de la tête.
3. Enroulez la tête et les épaules vers les genoux.
4. Redescendez lentement sans vous allonger complètement.

**FR, tips**
- Choisissez d’abord une pente douce ; plus le banc est incliné, plus c’est difficile.
- Ne tirez pas sur la nuque.

### Dumbbell Russian Twist / Rotation russe haltère
`dumbbell-russian-twist` · also works: shoulders

**EN, steps**
1. Sit on the floor with your knees bent and hold one dumbbell with both hands at your chest.
2. Lean back a little, keeping your back straight.
3. Turn your upper body to bring the dumbbell beside one hip.
4. Turn to the other side and keep alternating.

**EN, tips**
- Turn your chest, not just your arms.
- Keep your feet on the floor until the move feels easy.
- Start with a light dumbbell.

**FR, steps**
1. Asseyez-vous au sol, genoux pliés, un haltère tenu à deux mains contre la poitrine.
2. Penchez-vous un peu en arrière, dos droit.
3. Tournez le haut du corps pour amener l’haltère à côté d’une hanche.
4. Tournez de l’autre côté et continuez en alternant.

**FR, tips**
- Tournez la poitrine, pas seulement les bras.
- Gardez les pieds au sol tant que le mouvement n’est pas facile.
- Commencez avec un haltère léger.

### Dumbbell Side Bend / Flexion latérale haltère
`dumbbell-side-bend` · also works: none

**EN, steps**
1. Stand tall with a dumbbell in one hand, arm straight by your side.
2. Place your other hand on your hip or behind your head.
3. Bend sideways toward the dumbbell.
4. Come back up past the middle using your side muscles, then switch sides after your reps.

**EN, tips**
- Hold only one dumbbell: one on each side cancels the work.
- Bend straight to the side, without leaning forward.

**FR, steps**
1. Tenez-vous droit, un haltère dans une main, bras tendu le long du corps.
2. Placez l’autre main sur la hanche ou derrière la tête.
3. Inclinez-vous sur le côté vers l’haltère.
4. Remontez un peu au-delà du centre avec les muscles du côté, puis changez de côté après vos répétitions.

**FR, tips**
- Tenez un seul haltère : un de chaque côté annule le travail.
- Inclinez-vous bien sur le côté, sans pencher en avant.

### Elbow-to-Knee Crunch / Crunch coude-genou
`elbow-to-knee-crunch` · also works: none

**EN, steps**
1. Lie on your back with your knees bent and cross your right ankle over your left knee.
2. Place your left hand lightly behind your head.
3. Curl up and bring your left elbow toward your right knee.
4. Lower slowly, then switch sides after your reps.

**EN, tips**
- Turn from your chest; the elbow does not need to touch the knee.
- Do not pull on your neck.

**FR, steps**
1. Allongez-vous sur le dos, genoux pliés, et croisez la cheville droite sur le genou gauche.
2. Placez la main gauche légèrement derrière la tête.
3. Enroulez-vous et amenez le coude gauche vers le genou droit.
4. Redescendez lentement, puis changez de côté après vos répétitions.

**FR, tips**
- Tournez à partir de la poitrine ; le coude n’a pas besoin de toucher le genou.
- Ne tirez pas sur la nuque.

### Plank Toe Tap / Gainage touche-pieds
`plank-toe-tap` · also works: shoulders

**EN, steps**
1. Start in a push-up position with your hands under your shoulders.
2. Lift your hips up into an upside-down V.
3. Reach one hand back to touch the opposite foot or shin.
4. Return to the plank, then repeat with the other hand.

**EN, tips**
- Move slowly and keep your supporting arm straight.
- Touch your shin or knee if you cannot reach your foot.
- Return to a straight plank between each tap.

**FR, steps**
1. Placez-vous en position de pompe, mains sous les épaules.
2. Montez les hanches pour former un V à l’envers.
3. Allez toucher le pied ou le tibia opposé avec une main.
4. Revenez en planche, puis recommencez avec l’autre main.

**FR, tips**
- Bougez lentement et gardez le bras d’appui tendu.
- Touchez le tibia ou le genou si vous n’atteignez pas le pied.
- Revenez en planche bien droite entre chaque touche.

### Hanging Leg and Hip Raise / Relevé de jambes et bassin suspendu
`hanging-leg-hip-raise` · also works: forearms

**EN, steps**
1. Hang from a pull-up bar with your hands shoulder-width apart.
2. Let your legs hang straight below you.
3. Raise your legs and tilt your hips up toward the bar.
4. Lower your legs slowly until you hang still again.

**EN, tips**
- Avoid swinging: pause for a second at the bottom.
- Bend your knees to make it easier while you learn.
- Curl your hips up, do not only lift your legs.

**FR, steps**
1. Suspendez-vous à une barre de traction, mains écartées de la largeur des épaules.
2. Laissez les jambes pendre droites sous vous.
3. Montez les jambes et basculez le bassin vers la barre.
4. Redescendez lentement les jambes jusqu’à être de nouveau immobile.

**FR, tips**
- Évitez de balancer : marquez une pause d’une seconde en bas.
- Pliez les genoux pour simplifier le temps d’apprendre.
- Enroulez le bassin vers le haut, ne vous contentez pas de lever les jambes.

### Hanging Oblique Knee Raise / Relevé de genoux oblique suspendu
`hanging-oblique-knee-raise` · also works: forearms

**EN, steps**
1. Hang from a pull-up bar with your hands shoulder-width apart.
2. Let your legs hang with your knees together.
3. Raise your knees up and toward one side.
4. Lower slowly, then raise them toward the other side.

**EN, tips**
- Turn your hips, not only your knees.
- Stop the swing at the bottom before the next rep.

**FR, steps**
1. Suspendez-vous à une barre de traction, mains écartées de la largeur des épaules.
2. Laissez pendre les jambes, genoux serrés.
3. Montez les genoux vers le haut et vers un côté.
4. Redescendez lentement, puis montez-les vers l’autre côté.

**FR, tips**
- Tournez le bassin, pas seulement les genoux.
- Stoppez le balancement en bas avant la répétition suivante.

### Hanging Straight-Leg Hip Raise / Relevé de jambes tendues et bassin suspendu
`hanging-straight-leg-hip-raise` · also works: forearms

**EN, steps**
1. Hang from a pull-up bar with your hands shoulder-width apart.
2. Keep your legs straight and together.
3. Raise your legs as high as you can, tilting your hips up.
4. Lower your legs slowly back down.

**EN, tips**
- This is a harder version: learn hanging knee raises first.
- Avoid swinging by moving slowly on the way down.

**FR, steps**
1. Suspendez-vous à une barre de traction, mains écartées de la largeur des épaules.
2. Gardez les jambes tendues et serrées.
3. Montez les jambes aussi haut que possible en basculant le bassin vers le haut.
4. Redescendez lentement les jambes.

**FR, tips**
- C’est une version plus difficile : apprenez d’abord les relevés de genoux suspendu.
- Évitez le balancement en descendant lentement.

### Toes to Bar / Pieds à la barre
`toes-to-bar` · also works: forearms, back

**EN, steps**
1. Hang from a pull-up bar with your hands shoulder-width apart.
2. Tighten your abs and keep your legs together.
3. Raise your legs until your toes touch the bar.
4. Lower your legs slowly back under the bar.

**EN, tips**
- This is an advanced move: build up with knee raises first.
- Press the bar down slightly with straight arms to help lift your legs.
- Control the way down to avoid swinging.

**FR, steps**
1. Suspendez-vous à une barre de traction, mains écartées de la largeur des épaules.
2. Contractez les abdos et gardez les jambes serrées.
3. Montez les jambes jusqu’à toucher la barre avec les pieds.
4. Redescendez lentement les jambes sous la barre.

**FR, tips**
- C’est un mouvement avancé : progressez d’abord avec les relevés de genoux.
- Appuyez légèrement sur la barre bras tendus pour aider les jambes à monter.
- Contrôlez la descente pour éviter de balancer.

### Hollow Hold / Hollow hold
`hollow-hold` · also works: none

**EN, steps**
1. Lie on your back with your arms stretched behind your head.
2. Press your lower back into the floor.
3. Lift your arms, shoulders and straight legs a little off the floor.
4. Hold for 20 to 30 seconds, breathing calmly, then lower down.

**EN, tips**
- Your lower back must stay on the floor; raise your legs higher if it lifts.
- Bend your knees or keep your arms by your sides to make it easier.

**FR, steps**
1. Allongez-vous sur le dos, bras tendus derrière la tête.
2. Plaquez le bas du dos au sol.
3. Décollez un peu du sol les bras, les épaules et les jambes tendues.
4. Tenez 20 à 30 secondes en respirant calmement, puis redescendez.

**FR, tips**
- Le bas du dos doit rester au sol ; montez les jambes plus haut s’il se décolle.
- Pliez les genoux ou gardez les bras le long du corps pour simplifier.

### Decline Bench Leg Raise / Relevé de jambes sur banc décliné
`decline-leg-raise` · also works: none

**EN, steps**
1. Lie on a decline bench with your head at the top end.
2. Hold the bench or the handles behind your head.
3. Raise your legs until they point to the ceiling.
4. Lower them slowly without touching the bench.

**EN, tips**
- Bend your knees a little to make it easier.
- Keep your lower back on the bench as you lower your legs.
- Do not let your legs drop quickly.

**FR, steps**
1. Allongez-vous sur un banc décliné, la tête en haut du banc.
2. Tenez le banc ou les poignées derrière la tête.
3. Montez les jambes jusqu’à ce qu’elles pointent vers le plafond.
4. Redescendez-les lentement sans toucher le banc.

**FR, tips**
- Pliez un peu les genoux pour simplifier.
- Gardez le bas du dos sur le banc pendant la descente des jambes.
- Ne laissez pas tomber les jambes rapidement.

### Decline Twisting Sit-Up / Sit-up en torsion sur banc décliné
`decline-twisting-sit-up` · also works: none

**EN, steps**
1. Sit on a decline bench and hook your feet under the pads.
2. Place your fingertips lightly beside your head.
3. Sit up and turn your chest toward one knee.
4. Lower back down slowly, then twist to the other side on the next rep.

**EN, tips**
- Turn with your chest, not just your elbow.
- Use a gentle slope until you can control the way down.

**FR, steps**
1. Asseyez-vous sur un banc décliné et calez les pieds sous les boudins.
2. Placez le bout des doigts légèrement de chaque côté de la tête.
3. Redressez-vous et tournez la poitrine vers un genou.
4. Redescendez lentement, puis tournez de l’autre côté à la répétition suivante.

**FR, tips**
- Tournez avec la poitrine, pas seulement avec le coude.
- Gardez une pente douce tant que vous ne contrôlez pas la descente.

### Kettlebell Russian Twist / Rotation russe kettlebell
`kettlebell-russian-twist` · also works: shoulders

**EN, steps**
1. Sit on the floor with your knees bent and hold a kettlebell by the horns at your chest.
2. Lean back a little, keeping your back straight.
3. Turn your upper body to bring the kettlebell beside one hip.
4. Turn to the other side and keep alternating.

**EN, tips**
- Turn your chest, not just your arms.
- Keep your feet on the floor until the move feels easy.
- Start with a light kettlebell.

**FR, steps**
1. Asseyez-vous au sol, genoux pliés, en tenant une kettlebell par la poignée contre la poitrine.
2. Penchez-vous un peu en arrière, dos droit.
3. Tournez le haut du corps pour amener la kettlebell à côté d’une hanche.
4. Tournez de l’autre côté et continuez en alternant.

**FR, tips**
- Tournez la poitrine, pas seulement les bras.
- Gardez les pieds au sol tant que le mouvement n’est pas facile.
- Commencez avec une kettlebell légère.

### L-Sit / L-sit
`l-sit` · also works: triceps, shoulders, quadriceps

**EN, steps**
1. Stand between parallel bars or dip handles and grip them firmly.
2. Straighten your arms to lift your body, shoulders pushed down.
3. Raise your straight legs in front of you until they are level with the floor.
4. Hold for 10 to 20 seconds, then lower your feet slowly.

**EN, tips**
- Start with your knees bent (tuck hold) if straight legs are too hard.
- Keep your shoulders away from your ears.
- Several short holds are better than one shaky one.

**FR, steps**
1. Placez-vous entre des barres parallèles et saisissez-les fermement.
2. Tendez les bras pour soulever le corps, épaules poussées vers le bas.
3. Montez les jambes tendues devant vous jusqu’à l’horizontale.
4. Tenez 10 à 20 secondes, puis redescendez lentement les pieds.

**FR, tips**
- Commencez genoux pliés si les jambes tendues sont trop difficiles.
- Gardez les épaules loin des oreilles.
- Plusieurs maintiens courts valent mieux qu’un seul tremblant.

### Landmine 180 / Landmine 180
`landmine-180` · also works: shoulders

**EN, steps**
1. Place one end of a barbell in a landmine holder or a corner and stand facing the other end.
2. Hold the end of the bar with both hands at chest height, arms nearly straight.
3. Turn your body to bring the bar down beside one hip.
4. Bring it back over the top and down to the other hip in an arc.

**EN, tips**
- Let your feet pivot so your knees follow the turn.
- Start with the empty bar.
- Move smoothly instead of swinging the bar.

**FR, steps**
1. Placez une extrémité de la barre dans un support landmine ou un coin, et faites face à l’autre extrémité.
2. Tenez le bout de la barre à deux mains à hauteur de poitrine, bras presque tendus.
3. Tournez le corps pour descendre la barre à côté d’une hanche.
4. Remontez-la par le haut et descendez-la vers l’autre hanche en arc de cercle.

**FR, tips**
- Laissez les pieds pivoter pour que les genoux suivent la rotation.
- Commencez avec la barre seule.
- Bougez de façon fluide au lieu de balancer la barre.

### Leg Raise with Hip Lift / Relevé de jambes avec levée du bassin
`leg-raise-hip-lift` · also works: none

**EN, steps**
1. Lie on your back with your arms by your sides.
2. Raise your straight legs until they point to the ceiling.
3. Lift your hips off the floor, pushing your feet straight up.
4. Lower your hips, then your legs, slowly back down.

**EN, tips**
- Lift your hips with your abs, not by kicking.
- Bend your knees slightly if your lower back arches when lowering.

**FR, steps**
1. Allongez-vous sur le dos, bras le long du corps.
2. Montez les jambes tendues jusqu’à ce qu’elles pointent vers le plafond.
3. Décollez le bassin du sol en poussant les pieds vers le haut.
4. Redescendez lentement le bassin, puis les jambes.

**FR, tips**
- Décollez le bassin avec les abdos, sans donner d’élan.
- Pliez légèrement les genoux si le bas du dos se creuse en descendant.

### Kneeling Twist Machine / Rotation du buste à genou à la machine
`machine-kneeling-twist` · also works: none

**EN, steps**
1. Kneel on the machine pad and hold the handles in front of your chest.
2. Set the pad so your hips face to one side.
3. Turn your upper body to the other side against the weight.
4. Return slowly, then set the other side after your reps.

**EN, tips**
- Keep your chest tall and your arms still.
- Start light: the twist should feel smooth, not forced.

**FR, steps**
1. Mettez-vous à genoux sur le support de la machine et tenez les poignées devant la poitrine.
2. Réglez le support pour que les hanches soient tournées vers un côté.
3. Tournez le haut du corps vers l’autre côté contre la charge.
4. Revenez lentement, puis réglez l’autre côté après vos répétitions.

**FR, tips**
- Gardez la poitrine haute et les bras immobiles.
- Commencez léger : la rotation doit rester fluide, pas forcée.

### Lying Crunch Machine / Crunch allongé à la machine
`machine-lying-crunch` · also works: none

**EN, steps**
1. Lie back on the machine with your knees bent over the leg pad.
2. Hold the handles beside your head.
3. Curl your shoulders up toward your knees.
4. Lower back down slowly.

**EN, tips**
- Curl with your abs instead of pulling with your arms.
- Start with a light weight.

**FR, steps**
1. Allongez-vous sur la machine, genoux pliés sur l’appui des jambes.
2. Tenez les poignées de chaque côté de la tête.
3. Enroulez les épaules vers les genoux.
4. Redescendez lentement.

**FR, tips**
- Enroulez-vous avec les abdos au lieu de tirer avec les bras.
- Commencez avec une charge légère.

### Machine Crunch (Chest Pad) / Crunch à la machine (appui poitrine)
`machine-crunch-chest-pad` · also works: none

**EN, steps**
1. Sit in the machine with your feet under the rollers and your chest against the pad.
2. Hold the handles.
3. Round your back to push the pad down toward your thighs.
4. Sit back up slowly.

**EN, tips**
- Curl your spine instead of leaning from your hips.
- Do not push with your arms.
- Breathe out as you crunch down.

**FR, steps**
1. Asseyez-vous dans la machine, pieds sous les boudins, poitrine contre le coussin.
2. Tenez les poignées.
3. Enroulez le dos pour pousser le coussin vers les cuisses.
4. Redressez-vous lentement.

**FR, tips**
- Enroulez le dos au lieu de vous pencher depuis les hanches.
- Ne poussez pas avec les bras.
- Soufflez en vous enroulant.

### Machine Crunch / Crunch à la machine
`machine-crunch` · also works: none

**EN, steps**
1. Sit in the machine and hook your feet under the rollers.
2. Hold the handles by your shoulders, elbows on the pads if there are some.
3. Round your back to bring your chest toward your knees.
4. Return slowly to the start.

**EN, tips**
- Let your abs do the work, not your arms.
- Choose a weight you can move slowly.

**FR, steps**
1. Asseyez-vous dans la machine et calez les pieds sous les boudins.
2. Tenez les poignées près des épaules, coudes sur les coussins s’il y en a.
3. Enroulez le dos pour amener la poitrine vers les genoux.
4. Revenez lentement au départ.

**FR, tips**
- Laissez travailler les abdos, pas les bras.
- Choisissez une charge que vous pouvez bouger lentement.

### Plate-Loaded Leg Raise Crunch / Crunch relevé de jambes machine à disques
`plate-loaded-crunch` · also works: none

**EN, steps**
1. Sit in the machine with your feet under the leg roller.
2. Hold the handles beside your head.
3. Round your back and lift your knees so your chest and legs come together.
4. Return slowly to the start.

**EN, tips**
- Start with a light plate.
- Move with your abs, not by pulling on the handles.

**FR, steps**
1. Asseyez-vous dans la machine, pieds sous le boudin des jambes.
2. Tenez les poignées de chaque côté de la tête.
3. Enroulez le dos et montez les genoux pour rapprocher la poitrine et les jambes.
4. Revenez lentement au départ.

**FR, tips**
- Commencez avec un disque léger.
- Bougez avec les abdos, sans tirer sur les poignées.

### Seated Twist Machine / Rotation du buste assis à la machine
`machine-seated-twist` · also works: none

**EN, steps**
1. Sit in the machine and put your chest against the pad or hold the handles.
2. Set the seat so you start turned to one side.
3. Turn your upper body to the other side against the weight.
4. Return slowly, then work the other side after your reps.

**EN, tips**
- Keep your hips still on the seat.
- Use a light weight and a range that feels comfortable.

**FR, steps**
1. Asseyez-vous dans la machine, poitrine contre le coussin ou mains sur les poignées.
2. Réglez le siège pour démarrer tourné vers un côté.
3. Tournez le haut du corps vers l’autre côté contre la charge.
4. Revenez lentement, puis travaillez l’autre côté après vos répétitions.

**FR, tips**
- Gardez les hanches immobiles sur le siège.
- Prenez une charge légère et une amplitude confortable.

### Total Ab Crunch Machine / Crunch complet à la machine
`machine-total-crunch` · also works: none

**EN, steps**
1. Sit in the machine with your feet under the leg roller.
2. Hold the handles above your shoulders.
3. Round your back and bring your knees up to crunch your body together.
4. Return slowly to the start.

**EN, tips**
- Breathe out as you crunch.
- Do not pull with your arms: keep them fixed.
- Start light to learn the move.

**FR, steps**
1. Asseyez-vous dans la machine, pieds sous le boudin des jambes.
2. Tenez les poignées au-dessus des épaules.
3. Enroulez le dos et montez les genoux pour replier le corps.
4. Revenez lentement au départ.

**FR, tips**
- Soufflez en vous enroulant.
- Ne tirez pas avec les bras : gardez-les fixes.
- Commencez léger pour apprendre le mouvement.

### Lying Leg Raise / Relevé de jambes allongé
`lying-leg-raise` · also works: none

**EN, steps**
1. Lie on your back with your legs straight and your hands under your hips or by your sides.
2. Press your lower back into the floor.
3. Raise your legs until they point to the ceiling.
4. Lower them slowly, stopping just above the floor.

**EN, tips**
- Bend your knees a little if your lower back arches.
- Lower your legs slowly instead of letting them drop.

**FR, steps**
1. Allongez-vous sur le dos, jambes tendues, mains sous les fesses ou le long du corps.
2. Plaquez le bas du dos au sol.
3. Montez les jambes jusqu’à ce qu’elles pointent vers le plafond.
4. Redescendez-les lentement en vous arrêtant juste au-dessus du sol.

**FR, tips**
- Pliez un peu les genoux si le bas du dos se creuse.
- Descendez les jambes lentement au lieu de les laisser tomber.

### Oblique Crunch / Crunch oblique
`oblique-crunch` · also works: none

**EN, steps**
1. Lie on your side with your knees bent and stacked.
2. Place your top hand lightly behind your head.
3. Lift your shoulders sideways toward your hip.
4. Lower slowly, then switch sides after your reps.

**EN, tips**
- The movement is small: focus on squeezing your side.
- Do not pull on your head with your hand.

**FR, steps**
1. Allongez-vous sur le côté, genoux pliés l’un sur l’autre.
2. Placez la main du dessus légèrement derrière la tête.
3. Soulevez les épaules sur le côté vers la hanche.
4. Redescendez lentement, puis changez de côté après vos répétitions.

**FR, tips**
- Le mouvement est petit : concentrez-vous sur la contraction du côté.
- Ne tirez pas sur la tête avec la main.

### Reverse Crunch / Crunch inversé
`reverse-crunch` · also works: none

**EN, steps**
1. Lie on your back with your arms by your sides.
2. Lift your legs with your knees bent at 90 degrees.
3. Roll your hips up off the floor, bringing your knees toward your chest.
4. Lower your hips slowly back down.

**EN, tips**
- Lift with your abs, not by swinging your legs.
- Keep your knee angle the same during the move.
- Lower slowly to keep tension.

**FR, steps**
1. Allongez-vous sur le dos, bras le long du corps.
2. Levez les jambes, genoux pliés à 90 degrés.
3. Enroulez le bassin pour le décoller du sol en amenant les genoux vers la poitrine.
4. Redescendez lentement le bassin.

**FR, tips**
- Montez avec les abdos, sans balancer les jambes.
- Gardez le même angle aux genoux pendant le mouvement.
- Redescendez lentement pour garder la tension.

### Medicine Ball Russian Twist / Rotation russe avec médecine-ball
`medicine-ball-russian-twist` · also works: shoulders

**EN, steps**
1. Sit on the floor with your knees bent and hold a medicine ball at your chest.
2. Lean back a little, keeping your back straight.
3. Turn your upper body to bring the ball beside one hip.
4. Turn to the other side and keep alternating.

**EN, tips**
- Turn your chest, not just your arms.
- Keep your feet on the floor until the move feels easy.
- Start with a light ball.

**FR, steps**
1. Asseyez-vous au sol, genoux pliés, un médecine-ball contre la poitrine.
2. Penchez-vous un peu en arrière, dos droit.
3. Tournez le haut du corps pour amener le ballon à côté d’une hanche.
4. Tournez de l’autre côté et continuez en alternant.

**FR, tips**
- Tournez la poitrine, pas seulement les bras.
- Gardez les pieds au sol tant que le mouvement n’est pas facile.
- Commencez avec un ballon léger.

### Russian Twist / Rotation russe
`russian-twist` · also works: none

**EN, steps**
1. Sit on the floor with your knees bent and your hands together at your chest.
2. Lean back a little, keeping your back straight.
3. Turn your upper body to bring your hands beside one hip.
4. Turn to the other side and keep alternating.

**EN, tips**
- Turn your chest, not just your arms.
- Lift your feet off the floor only once the move feels easy.
- Keep your back straight, not rounded.

**FR, steps**
1. Asseyez-vous au sol, genoux pliés, mains jointes devant la poitrine.
2. Penchez-vous un peu en arrière, dos droit.
3. Tournez le haut du corps pour amener les mains à côté d’une hanche.
4. Tournez de l’autre côté et continuez en alternant.

**FR, tips**
- Tournez la poitrine, pas seulement les bras.
- Ne décollez les pieds du sol qu’une fois le mouvement facile.
- Gardez le dos droit, pas arrondi.

### Seated Leg Raise (Bench) / Relevé de jambes assis (banc)
`seated-leg-raise` · also works: none

**EN, steps**
1. Sit on the edge of a bench or chair and hold the sides behind your hips.
2. Lean back a little and stretch your legs out in front of you.
3. Pull your knees in toward your chest.
4. Push your legs back out slowly without touching the floor.

**EN, tips**
- Make sure the bench or chair is stable.
- Move slowly and keep your back straight.

**FR, steps**
1. Asseyez-vous au bord d’un banc ou d’une chaise et tenez les côtés derrière les hanches.
2. Penchez-vous un peu en arrière et tendez les jambes devant vous.
3. Ramenez les genoux vers la poitrine.
4. Repoussez lentement les jambes sans toucher le sol.

**FR, tips**
- Vérifiez que le banc ou la chaise est stable.
- Bougez lentement et gardez le dos droit.

### Seated Side-to-Side Leg Raise / Relevé de jambes assis d’un côté à l’autre
`seated-side-to-side-leg-raise` · also works: quadriceps

**EN, steps**
1. Sit on the floor with a dumbbell standing next to your legs.
2. Lean back on your forearms or hands and lift your straight legs a little off the floor.
3. Lift your legs up and over the dumbbell to the other side.
4. Bring them back over to the start side and keep alternating.

**EN, tips**
- The dumbbell is only an obstacle to clear: do not touch it.
- Keep your legs together and move slowly.
- Bend your knees slightly if your lower back hurts, and stop if the pain continues.

**FR, steps**
1. Asseyez-vous au sol avec un haltère posé debout à côté des jambes.
2. Appuyez-vous en arrière sur les avant-bras ou les mains et décollez un peu les jambes tendues du sol.
3. Passez les jambes par-dessus l’haltère vers l’autre côté.
4. Ramenez-les par-dessus vers le côté de départ et continuez en alternant.

**FR, tips**
- L’haltère sert seulement d’obstacle à franchir : ne le touchez pas.
- Gardez les jambes serrées et bougez lentement.
- Pliez légèrement les genoux si le bas du dos tire, et arrêtez si la douleur persiste.

### Plank Shoulder Tap / Gainage touche-épaules
`plank-shoulder-tap` · also works: shoulders

**EN, steps**
1. Start in a push-up position with your hands under your shoulders and your feet a bit apart.
2. Lift one hand and tap the opposite shoulder.
3. Put the hand back down.
4. Tap with the other hand and keep alternating.

**EN, tips**
- Keep your hips still: do not rock from side to side.
- Spread your feet wider to make it easier.
- Keep your body in a straight line from head to heels.

**FR, steps**
1. Placez-vous en position de pompe, mains sous les épaules, pieds un peu écartés.
2. Levez une main et touchez l’épaule opposée.
3. Reposez la main au sol.
4. Touchez avec l’autre main et continuez en alternant.

**FR, tips**
- Gardez les hanches immobiles : ne vous balancez pas d’un côté à l’autre.
- Écartez davantage les pieds pour simplifier.
- Gardez le corps aligné de la tête aux talons.

### Tuck Crunch / Crunch genoux repliés
`tuck-crunch` · also works: none

**EN, steps**
1. Lie on your back and lift your legs with your knees bent at 90 degrees.
2. Cross your arms over your chest.
3. Curl your head and shoulders up toward your knees.
4. Lower slowly, keeping your legs in the air.

**EN, tips**
- Keep your legs still: only your upper body moves.
- Breathe out as you curl up.

**FR, steps**
1. Allongez-vous sur le dos et levez les jambes, genoux pliés à 90 degrés.
2. Croisez les bras sur la poitrine.
3. Enroulez la tête et les épaules vers les genoux.
4. Redescendez lentement en gardant les jambes en l’air.

**FR, tips**
- Gardez les jambes immobiles : seul le haut du corps bouge.
- Soufflez en vous enroulant.

### Twisting Crunch (Arms Straight) / Crunch en torsion bras tendus
`twisting-crunch-arms-straight` · also works: none

**EN, steps**
1. Lie on your back with your knees bent and your feet flat on the floor.
2. Hold your arms straight in front of you, hands together.
3. Curl up and reach both hands past one side of your knees.
4. Lower slowly, then reach to the other side.

**EN, tips**
- Turn from your chest, not just your arms.
- Keep your feet on the floor.
- Do not use momentum to swing up.

**FR, steps**
1. Allongez-vous sur le dos, genoux pliés, pieds à plat au sol.
2. Tendez les bras devant vous, mains jointes.
3. Enroulez-vous et tendez les deux mains d’un côté des genoux.
4. Redescendez lentement, puis allez de l’autre côté.

**FR, tips**
- Tournez à partir de la poitrine, pas seulement avec les bras.
- Gardez les pieds au sol.
- Ne prenez pas d’élan pour monter.

### V-Up / V-up
`v-up` · also works: quadriceps

**EN, steps**
1. Lie on your back with your arms stretched behind your head and your legs straight.
2. Lift your arms and legs at the same time.
3. Reach your hands toward your feet so your body forms a V.
4. Lower slowly back to the start.

**EN, tips**
- This is a harder move: bend your knees if you cannot keep your legs straight.
- Lower slowly instead of falling back.
- Keep your arms and legs moving together.

**FR, steps**
1. Allongez-vous sur le dos, bras tendus derrière la tête, jambes tendues.
2. Levez les bras et les jambes en même temps.
3. Tendez les mains vers les pieds pour que le corps forme un V.
4. Redescendez lentement au départ.

**FR, tips**
- C’est un mouvement difficile : pliez les genoux si vous ne pouvez pas garder les jambes tendues.
- Redescendez lentement au lieu de vous laisser tomber.
- Faites bouger bras et jambes ensemble.

### Parallel Bar Leg Raise / Relevé de jambes aux barres parallèles
`parallel-bar-leg-raise` · also works: triceps, shoulders

**EN, steps**
1. Grip parallel bars and straighten your arms to support your body.
2. Push your shoulders down and let your legs hang.
3. Raise your knees or straight legs in front of you.
4. Lower your legs slowly without swinging.

**EN, tips**
- Keep your shoulders away from your ears the whole time.
- Start with bent knees and straighten them as you get stronger.
- Pause at the bottom to stop the swing.

**FR, steps**
1. Saisissez des barres parallèles et tendez les bras pour soutenir le corps.
2. Abaissez les épaules et laissez pendre les jambes.
3. Montez les genoux ou les jambes tendues devant vous.
4. Redescendez lentement les jambes sans balancer.

**FR, tips**
- Gardez les épaules loin des oreilles tout le temps.
- Commencez genoux pliés et tendez-les quand vous devenez plus fort.
- Marquez une pause en bas pour stopper le balancement.

### Weighted Captain’s Chair Leg Raise / Relevé de jambes lesté à la chaise romaine
`weighted-captains-chair-leg-raise` · also works: forearms

**EN, steps**
1. Hold a dumbbell between your feet and step onto the captain’s chair.
2. Put your back against the pad and your forearms on the arm rests.
3. Raise your knees toward your chest.
4. Lower your legs slowly without swinging.

**EN, tips**
- Master the move without weight first.
- Use a light dumbbell and squeeze it firmly with your feet.
- Keep your back pressed against the pad.

**FR, steps**
1. Tenez un haltère entre les pieds et montez sur la chaise romaine.
2. Placez le dos contre le dossier et les avant-bras sur les accoudoirs.
3. Montez les genoux vers la poitrine.
4. Redescendez lentement les jambes sans balancer.

**FR, tips**
- Maîtrisez d’abord le mouvement sans charge.
- Prenez un haltère léger et serrez-le bien avec les pieds.
- Gardez le dos plaqué contre le dossier.

### Weighted Crunch / Crunch lesté
`weighted-crunch` · also works: none

**EN, steps**
1. Lie on your back with your knees bent and your feet flat on the floor.
2. Hold a dumbbell with both hands against your chest.
3. Curl your head and shoulders up.
4. Lower back down slowly.

**EN, tips**
- Start with a light dumbbell and hold it close to your body.
- Keep your lower back on the floor.

**FR, steps**
1. Allongez-vous sur le dos, genoux pliés, pieds à plat au sol.
2. Tenez un haltère à deux mains contre la poitrine.
3. Enroulez la tête et les épaules vers le haut.
4. Redescendez lentement.

**FR, tips**
- Commencez avec un haltère léger tenu près du corps.
- Gardez le bas du dos au sol.

### Weighted Decline Crunch / Crunch décliné lesté
`weighted-decline-crunch` · also works: none

**EN, steps**
1. Sit on a decline bench and hook your feet under the pads.
2. Hold a weight plate or dumbbell against your chest and lie back.
3. Curl your head and shoulders up toward your knees.
4. Lower back down slowly without lying fully flat.

**EN, tips**
- Master the move without weight first.
- Keep the weight close to your chest.
- Use a gentle slope at first.

**FR, steps**
1. Asseyez-vous sur un banc décliné et calez les pieds sous les boudins.
2. Tenez un disque ou un haltère contre la poitrine et allongez-vous.
3. Enroulez la tête et les épaules vers les genoux.
4. Redescendez lentement sans vous allonger complètement.

**FR, tips**
- Maîtrisez d’abord le mouvement sans charge.
- Gardez la charge près de la poitrine.
- Choisissez d’abord une pente douce.

### Weighted Decline Sit-Up / Sit-up décliné lesté
`weighted-decline-sit-up` · also works: none

**EN, steps**
1. Sit on a decline bench and hook your feet under the pads.
2. Hold a weight plate against your chest.
3. Lower your back slowly toward the bench.
4. Sit back up until your chest is close to your knees.

**EN, tips**
- Master decline sit-ups without weight first.
- Control the way down: do not drop onto the bench.
- Keep the plate close to your chest.

**FR, steps**
1. Asseyez-vous sur un banc décliné et calez les pieds sous les boudins.
2. Tenez un disque contre la poitrine.
3. Descendez lentement le dos vers le banc.
4. Remontez jusqu’à ce que la poitrine soit proche des genoux.

**FR, tips**
- Maîtrisez d’abord le sit-up décliné sans charge.
- Contrôlez la descente : ne vous laissez pas tomber sur le banc.
- Gardez le disque près de la poitrine.

### Weighted Russian Twist (Legs Up) / Rotation russe lestée (jambes levées)
`weighted-russian-twist` · also works: shoulders

**EN, steps**
1. Sit on the floor holding a weight plate at your chest.
2. Lean back a little and lift your feet off the floor, knees bent.
3. Turn your upper body to bring the plate beside one hip.
4. Turn to the other side and keep alternating.

**EN, tips**
- Learn the move with your feet on the floor first.
- Turn your chest, not just your arms.
- Keep your back straight, not rounded.

**FR, steps**
1. Asseyez-vous au sol en tenant un disque contre la poitrine.
2. Penchez-vous un peu en arrière et décollez les pieds du sol, genoux pliés.
3. Tournez le haut du corps pour amener le disque à côté d’une hanche.
4. Tournez de l’autre côté et continuez en alternant.

**FR, tips**
- Apprenez d’abord le mouvement pieds au sol.
- Tournez la poitrine, pas seulement les bras.
- Gardez le dos droit, pas arrondi.

### Ab Wheel Rollout / Roue abdominale
`ab-wheel-rollout` · also works: shoulders, back

**EN, steps**
1. Kneel on a mat and hold the ab wheel handles under your shoulders.
2. Tighten your abs and keep your back flat.
3. Roll the wheel forward slowly as far as you can control.
4. Pull the wheel back toward your knees using your abs.

**EN, tips**
- Start with short rollouts and go further over time.
- Do not let your lower back sag: stop before it does.
- Keep your arms straight.

**FR, steps**
1. Mettez-vous à genoux sur un tapis et tenez les poignées de la roue sous les épaules.
2. Contractez les abdos et gardez le dos plat.
3. Roulez lentement la roue vers l’avant aussi loin que vous contrôlez.
4. Ramenez la roue vers les genoux avec les abdos.

**FR, tips**
- Commencez par de petites distances et allez plus loin avec le temps.
- Ne laissez pas le bas du dos se creuser : arrêtez-vous avant.
- Gardez les bras tendus.

## Quadriceps (58)

### Goblet Squat / Squat gobelet
`goblet-squat` · also works: glutes, hamstrings, abs

**EN, steps**
1. Hold one dumbbell vertically against your chest with both hands.
2. Stand with your feet a bit wider than your hips, toes slightly out.
3. Bend your knees and push your hips back to sit down between your legs.
4. Go as low as you can with a straight back, then push through your feet to stand up.

**EN, tips**
- Keep your chest up and your heels on the floor.
- Let your knees follow the direction of your toes.
- Do not round your back at the bottom.

**FR, steps**
1. Tenez un haltère vertical contre la poitrine à deux mains.
2. Placez les pieds un peu plus écartés que les hanches, pointes légèrement vers l’extérieur.
3. Pliez les genoux et reculez les hanches pour vous asseoir entre vos jambes.
4. Descendez aussi bas que possible dos droit, puis poussez dans les pieds pour remonter.

**FR, tips**
- Gardez la poitrine haute et les talons au sol.
- Laissez les genoux suivre la direction des pointes de pied.
- N’arrondissez pas le dos en bas du mouvement.

### Leg Press / Presse à cuisses
`leg-press` · also works: glutes, hamstrings

**EN, steps**
1. Sit in the machine with your back and head against the pad.
2. Place your feet shoulder-width apart in the middle of the platform.
3. Release the safety handles and bend your knees to lower the platform slowly.
4. Push the platform back up without fully locking your knees.

**EN, tips**
- Keep your lower back pressed against the seat: stop before it lifts.
- Keep your knees in line with your toes.
- Put the safety handles back before getting out.

**FR, steps**
1. Installez-vous dans la machine, dos et tête contre le dossier.
2. Placez les pieds à la largeur des épaules au milieu de la plateforme.
3. Débloquez les sécurités et pliez les genoux pour descendre lentement la plateforme.
4. Poussez la plateforme vers le haut sans verrouiller complètement les genoux.

**FR, tips**
- Gardez le bas du dos collé au siège : arrêtez-vous avant qu’il se décolle.
- Gardez les genoux dans l’axe des pointes de pied.
- Remettez les sécurités avant de sortir de la machine.

### Leg Extension / Leg extension
`leg-extension` · also works: none

**EN, steps**
1. Sit in the machine with your back against the pad and knees at the edge of the seat.
2. Place the roller pad on the front of your ankles and hold the handles.
3. Straighten your legs to lift the pad.
4. Lower it back slowly.

**EN, tips**
- Adjust the seat so your knees line up with the machine’s pivot point.
- Do not kick the weight up: lift and lower with control.
- Keep your hips on the seat.

**FR, steps**
1. Asseyez-vous dans la machine, dos contre le dossier, genoux au bord du siège.
2. Placez le boudin sur le devant des chevilles et tenez les poignées.
3. Tendez les jambes pour soulever le boudin.
4. Redescendez-le lentement.

**FR, tips**
- Réglez le siège pour que vos genoux soient alignés avec l’axe de la machine.
- Ne donnez pas de coup de pied : montez et descendez en contrôlant.
- Gardez les hanches sur le siège.

### Bodyweight Squat / Squat au poids du corps
`bodyweight-squat` · also works: glutes, hamstrings

**EN, steps**
1. Stand with your feet about shoulder-width apart, toes slightly out.
2. Stretch your arms forward for balance.
3. Bend your knees and push your hips back as if sitting on a chair.
4. Go as low as you can with a straight back, then push through your feet to stand up.

**EN, tips**
- Keep your heels on the floor during the whole movement.
- Do not let your knees collapse inward.
- Keep your chest up and look straight ahead.

**FR, steps**
1. Tenez-vous debout, pieds à peu près à la largeur des épaules, pointes légèrement vers l’extérieur.
2. Tendez les bras devant vous pour l’équilibre.
3. Pliez les genoux et reculez les hanches comme pour vous asseoir sur une chaise.
4. Descendez aussi bas que possible dos droit, puis poussez dans les pieds pour remonter.

**FR, tips**
- Gardez les talons au sol pendant tout le mouvement.
- Ne laissez pas les genoux rentrer vers l’intérieur.
- Gardez la poitrine haute et le regard droit devant.

### Reverse Lunge / Fente arrière
`reverse-lunge` · also works: glutes, hamstrings

**EN, steps**
1. Stand tall with your feet hip-width apart.
2. Take a big step back with one foot.
3. Bend both knees until your back knee is close to the floor.
4. Push through your front foot to return to standing, then switch legs.

**EN, tips**
- Keep your front knee in line with your toes.
- Keep your upper body upright.
- Hold a wall or chair for balance if needed.

**FR, steps**
1. Tenez-vous droit, pieds écartés à la largeur des hanches.
2. Faites un grand pas en arrière avec une jambe.
3. Pliez les deux genoux jusqu’à ce que le genou arrière soit proche du sol.
4. Poussez sur le pied avant pour revenir debout, puis changez de jambe.

**FR, tips**
- Gardez le genou avant dans l’axe des pointes de pied.
- Gardez le buste droit.
- Tenez-vous à un mur ou une chaise pour l’équilibre si besoin.

### Wall Sit / Chaise contre le mur
`wall-sit` · also works: glutes

**EN, steps**
1. Stand with your back against a wall, feet about two steps forward.
2. Slide down the wall until your knees are bent at about a right angle.
3. Keep your back flat against the wall and feet flat on the floor.
4. Hold the position while breathing normally.

**EN, tips**
- Keep your knees above your ankles, not past your toes.
- Do not push on your thighs with your hands.
- Stay higher on the wall to make it easier.

**FR, steps**
1. Placez-vous dos au mur, pieds environ deux pas devant vous.
2. Glissez le long du mur jusqu’à avoir les genoux pliés à environ angle droit.
3. Gardez le dos à plat contre le mur et les pieds à plat au sol.
4. Tenez la position en respirant normalement.

**FR, tips**
- Gardez les genoux au-dessus des chevilles, pas au-delà des pointes de pied.
- Ne vous appuyez pas sur les cuisses avec les mains.
- Restez plus haut contre le mur pour faciliter.

### Step-Up / Montée sur banc
`step-up` · also works: glutes, hamstrings

**EN, steps**
1. Stand facing a sturdy bench or chair.
2. Place one whole foot on the bench.
3. Push through that foot to step up until your leg is straight.
4. Step back down slowly with the same leg, then switch sides.

**EN, tips**
- Make sure the bench or chair is stable and will not slide.
- Push with the top leg instead of jumping off the bottom one.
- Keep your knee in line with your toes.

**FR, steps**
1. Placez-vous face à un banc ou une chaise stable.
2. Posez un pied entier sur le banc.
3. Poussez sur ce pied pour monter jusqu’à avoir la jambe tendue.
4. Redescendez lentement avec la même jambe, puis changez de côté.

**FR, tips**
- Vérifiez que le banc ou la chaise est stable et ne glisse pas.
- Poussez avec la jambe du haut au lieu de sauter avec celle du bas.
- Gardez le genou dans l’axe des pointes de pied.

### Bulgarian Split Squat / Squat bulgare
`bulgarian-split-squat` · also works: glutes, hamstrings

**EN, steps**
1. Stand about two steps in front of a bench, facing away from it.
2. Place the top of your back foot on the bench.
3. Bend your front knee to lower your body until your back knee is close to the floor.
4. Push through your front foot to stand back up, then switch legs.

**EN, tips**
- Find a foot position where your front heel stays on the floor.
- Keep your front knee in line with your toes.
- Start with your body weight before adding dumbbells.

**FR, steps**
1. Placez-vous environ deux pas devant un banc, dos au banc.
2. Posez le dessus du pied arrière sur le banc.
3. Pliez le genou avant pour descendre jusqu’à ce que le genou arrière soit proche du sol.
4. Poussez sur le pied avant pour remonter, puis changez de jambe.

**FR, tips**
- Trouvez une position où le talon avant reste au sol.
- Gardez le genou avant dans l’axe des pointes de pied.
- Commencez au poids du corps avant d’ajouter des haltères.

### Barbell Back Squat (Rear View) / Squat barre (vue de dos)
`back-squat-rear-view` · also works: glutes, hamstrings, back

**EN, steps**
1. Set the bar in a rack at upper-chest height and step under it.
2. Rest the bar across your upper back and squeeze your shoulder blades together.
3. Lift the bar off, step back and place your feet shoulder-width apart, toes slightly out.
4. Sit down between your heels until your thighs are about parallel to the floor.
5. Stand back up by pushing the floor away, keeping the bar centred.

**EN, tips**
- Seen from behind, your knees should follow your toes and not cave inward.
- Keep the bar level: both hands at the same distance from the centre.
- Use the safety bars of the rack.

**FR, steps**
1. Placez la barre sur un rack à hauteur du haut de la poitrine et passez dessous.
2. Posez la barre en travers du haut du dos et serrez les omoplates.
3. Décrochez la barre, reculez et placez les pieds à largeur d’épaules, pointes légèrement ouvertes.
4. Descendez entre vos talons jusqu’à ce que les cuisses soient à peu près parallèles au sol.
5. Remontez en poussant le sol, en gardant la barre bien centrée.

**FR, tips**
- Vu de dos, les genoux suivent les pointes de pied et ne rentrent pas vers l’intérieur.
- Gardez la barre horizontale : les deux mains à la même distance du centre.
- Utilisez les barres de sécurité du rack.

### Barbell Back Squat / Squat barre
`back-squat` · also works: glutes, hamstrings, back

**EN, steps**
1. Set the bar in a rack at upper-chest height and step under it.
2. Rest the bar on your upper back, not on your neck, and grip it just outside your shoulders.
3. Lift the bar off the rack, take two steps back and set your feet shoulder-width apart.
4. Bend your knees and hips to sit down until your thighs are about parallel to the floor.
5. Push through your whole foot to stand back up.

**EN, tips**
- Set the safety bars just below your lowest point.
- Keep your chest up and your knees in line with your toes.
- Do not let your heels lift off the floor.

**FR, steps**
1. Placez la barre sur un rack à hauteur du haut de la poitrine et passez dessous.
2. Posez la barre sur le haut du dos, pas sur la nuque, et saisissez-la juste à l’extérieur des épaules.
3. Décrochez la barre, reculez de deux pas et placez les pieds à largeur d’épaules.
4. Pliez les genoux et les hanches pour descendre jusqu’à ce que les cuisses soient à peu près parallèles au sol.
5. Poussez sur tout le pied pour remonter.

**FR, tips**
- Réglez les barres de sécurité juste sous votre point le plus bas.
- Gardez la poitrine haute et les genoux dans l’axe des pointes de pied.
- Ne laissez pas les talons se décoller du sol.

### Low-Bar Barbell Squat / Squat barre basse
`low-bar-squat` · also works: glutes, hamstrings, back

**EN, steps**
1. Step under a racked bar and rest it a little lower on your back, just below the top of your shoulder blades.
2. Grip the bar wider than your shoulders and lift it off the rack.
3. Step back and set your feet shoulder-width apart.
4. Push your hips back and lean your chest slightly forward as you squat down.
5. Drive back up until you stand tall.

**EN, tips**
- Keep the bar over the middle of your feet the whole time.
- Your torso leans more than in a regular squat: keep your back flat, not rounded.
- Use the safety bars of the rack.

**FR, steps**
1. Passez sous la barre posée sur le rack et placez-la un peu plus bas sur le dos, juste sous le haut des omoplates.
2. Saisissez la barre plus large que les épaules et décrochez-la.
3. Reculez et placez les pieds à largeur d’épaules.
4. Poussez les hanches vers l’arrière et penchez un peu le buste en descendant.
5. Remontez jusqu’à être bien droit.

**FR, tips**
- Gardez la barre au-dessus du milieu des pieds pendant tout le mouvement.
- Le buste penche plus qu’au squat classique : gardez le dos plat, pas arrondi.
- Utilisez les barres de sécurité du rack.

### Barbell Lunge / Fentes barre
`barbell-lunge` · also works: glutes, hamstrings

**EN, steps**
1. Rest a racked bar on your upper back, lift it off and step back.
2. Stand tall with your feet hip-width apart.
3. Take a big step forward with one leg.
4. Bend both knees until your back knee is close to the floor.
5. Push through your front foot to step back, then switch legs.

**EN, tips**
- Keep your torso upright and your front knee above your foot.
- Learn the move with dumbbells or body weight first: balance is harder with a bar.
- Do not let your front knee cave inward.

**FR, steps**
1. Posez la barre du rack sur le haut du dos, décrochez-la et reculez.
2. Tenez-vous droit, pieds écartés à largeur de hanches.
3. Faites un grand pas en avant avec une jambe.
4. Pliez les deux genoux jusqu’à ce que le genou arrière soit proche du sol.
5. Poussez sur le pied avant pour revenir, puis changez de jambe.

**FR, tips**
- Gardez le buste droit et le genou avant au-dessus du pied.
- Apprenez d’abord le mouvement avec des haltères ou au poids du corps : l’équilibre est plus difficile avec une barre.
- Ne laissez pas le genou avant rentrer vers l’intérieur.

### Barbell Full Squat / Squat complet barre
`barbell-full-squat` · also works: glutes, hamstrings, back

**EN, steps**
1. Rest a racked bar on your upper back and lift it off the rack.
2. Step back and set your feet shoulder-width apart, toes slightly out.
3. Squat down as low as you can while keeping your back straight.
4. Push through your whole foot to stand back up.

**EN, tips**
- Only go as deep as you can without your lower back rounding.
- Keep your heels down and your knees following your toes.
- Start light to learn the full depth.

**FR, steps**
1. Posez la barre du rack sur le haut du dos et décrochez-la.
2. Reculez et placez les pieds à largeur d’épaules, pointes légèrement ouvertes.
3. Descendez aussi bas que possible en gardant le dos droit.
4. Poussez sur tout le pied pour remonter.

**FR, tips**
- Descendez seulement tant que le bas du dos ne s’arrondit pas.
- Gardez les talons au sol et les genoux dans l’axe des pieds.
- Commencez léger pour apprendre l’amplitude complète.

### Barbell Sumo Squat / Squat sumo barre
`barbell-sumo-squat` · also works: glutes, hamstrings

**EN, steps**
1. Rest a racked bar on your upper back and lift it off the rack.
2. Step back and place your feet wider than your shoulders, toes turned out.
3. Bend your knees and lower your hips straight down.
4. Push through your heels to stand back up.

**EN, tips**
- Push your knees out in the same direction as your toes.
- Keep your chest up and your back straight.
- Use the safety bars of the rack.

**FR, steps**
1. Posez la barre du rack sur le haut du dos et décrochez-la.
2. Reculez et placez les pieds plus écartés que les épaules, pointes vers l’extérieur.
3. Pliez les genoux et descendez les hanches à la verticale.
4. Poussez sur les talons pour remonter.

**FR, tips**
- Poussez les genoux vers l’extérieur, dans la direction des pointes de pied.
- Gardez la poitrine haute et le dos droit.
- Utilisez les barres de sécurité du rack.

### Dumbbell Sumo Squat (Handle Grip) / Squat sumo haltère (prise poignée)
`dumbbell-sumo-squat-handle` · also works: glutes, hamstrings

**EN, steps**
1. Stand with your feet wider than your shoulders, toes turned out.
2. Hold one dumbbell by its handle with both hands, arms straight, between your legs.
3. Bend your knees and lower your hips until your thighs are about parallel to the floor.
4. Push through your heels to stand back up.

**EN, tips**
- Let your arms hang: the legs do the work, not the arms.
- Push your knees out over your toes.
- Keep your chest up and do not round your back.

**FR, steps**
1. Placez les pieds plus écartés que les épaules, pointes vers l’extérieur.
2. Tenez un haltère par la poignée à deux mains, bras tendus, entre les jambes.
3. Pliez les genoux et descendez jusqu’à ce que les cuisses soient à peu près parallèles au sol.
4. Poussez sur les talons pour remonter.

**FR, tips**
- Laissez pendre les bras : ce sont les jambes qui travaillent, pas les bras.
- Poussez les genoux vers l’extérieur, au-dessus des pieds.
- Gardez la poitrine haute et ne courbez pas le dos.

### Dumbbell Bench Squat / Squat sur banc haltères
`dumbbell-bench-squat` · also works: glutes, hamstrings

**EN, steps**
1. Stand in front of a flat bench, facing away from it, feet shoulder-width apart.
2. Hold a dumbbell in each hand at your sides.
3. Sit back and down until you lightly touch the bench.
4. Push through your whole foot to stand back up.

**EN, tips**
- Touch the bench gently: do not drop and sit on it.
- The bench shows you how deep to go each rep.
- Keep your knees in line with your toes.

**FR, steps**
1. Placez-vous devant un banc plat, dos au banc, pieds à largeur d’épaules.
2. Tenez un haltère dans chaque main, le long du corps.
3. Descendez en arrière jusqu’à toucher légèrement le banc.
4. Poussez sur tout le pied pour remonter.

**FR, tips**
- Touchez le banc en douceur : ne vous laissez pas tomber dessus.
- Le banc vous indique la profondeur à chaque répétition.
- Gardez les genoux dans l’axe des pointes de pied.

### Dumbbell Bulgarian Split Squat / Squat bulgare haltères
`dumbbell-bulgarian-split-squat` · also works: glutes, hamstrings

**EN, steps**
1. Stand about two steps in front of a bench, facing away from it, a dumbbell in each hand.
2. Place the top of your back foot on the bench.
3. Bend your front knee to lower your body until your back knee is close to the floor.
4. Push through your front foot to stand back up, then switch legs.

**EN, tips**
- Find a foot position where your front heel stays on the floor.
- Keep your front knee in line with your toes.
- Start with light dumbbells: balance comes first.

**FR, steps**
1. Placez-vous environ deux pas devant un banc, dos au banc, un haltère dans chaque main.
2. Posez le dessus du pied arrière sur le banc.
3. Pliez le genou avant pour descendre jusqu’à ce que le genou arrière soit proche du sol.
4. Poussez sur le pied avant pour remonter, puis changez de jambe.

**FR, tips**
- Trouvez une position où le talon avant reste au sol.
- Gardez le genou avant dans l’axe des pointes de pied.
- Commencez avec des haltères légers : l’équilibre d’abord.

### Dumbbell Forward Lunge / Fentes avant haltères
`forward-lunge` · also works: glutes, hamstrings

**EN, steps**
1. Stand tall with a dumbbell in each hand at your sides.
2. Take a big step forward with one leg.
3. Bend both knees until your back knee is close to the floor.
4. Push through your front foot to step back to the start, then switch legs.

**EN, tips**
- Keep your front knee above your foot, not past it to the inside.
- Keep your chest up and your shoulders back.
- Take a step long enough that both knees bend to about a right angle.

**FR, steps**
1. Tenez-vous droit, un haltère dans chaque main le long du corps.
2. Faites un grand pas en avant avec une jambe.
3. Pliez les deux genoux jusqu’à ce que le genou arrière soit proche du sol.
4. Poussez sur le pied avant pour revenir au départ, puis changez de jambe.

**FR, tips**
- Gardez le genou avant au-dessus du pied, sans qu’il rentre vers l’intérieur.
- Gardez la poitrine haute et les épaules en arrière.
- Faites un pas assez long pour que les deux genoux plient à environ 90°.

### Dumbbell Plyo Squat / Squat sauté haltère
`dumbbell-plyo-squat` · also works: glutes, calves

**EN, steps**
1. Stand with your feet wider than your shoulders, holding one dumbbell upright between your legs.
2. Squat down until your thighs are about parallel to the floor.
3. Push hard through your feet and jump straight up.
4. Land softly with bent knees and go straight into the next squat.

**EN, tips**
- Use a light dumbbell: the jump matters more than the weight.
- Land quietly on the balls of your feet, then the heels.
- Hold the dumbbell close so it does not swing.

**FR, steps**
1. Placez les pieds plus écartés que les épaules, un haltère tenu à la verticale entre les jambes.
2. Descendez jusqu’à ce que les cuisses soient à peu près parallèles au sol.
3. Poussez fort sur les pieds et sautez vers le haut.
4. Réceptionnez-vous en douceur, genoux fléchis, et enchaînez le squat suivant.

**FR, tips**
- Prenez un haltère léger : le saut compte plus que la charge.
- Atterrissez sans bruit sur l’avant du pied, puis les talons.
- Gardez l’haltère près du corps pour qu’il ne balance pas.

### Dumbbell Reverse Lunge / Fentes arrière haltères
`dumbbell-reverse-lunge` · also works: glutes, hamstrings

**EN, steps**
1. Stand tall with a dumbbell in each hand at your sides.
2. Take a big step backward with one leg.
3. Bend both knees until your back knee is close to the floor.
4. Push through your front foot to bring your back leg forward again, then switch legs.

**EN, tips**
- Stepping back is easier to balance than stepping forward: a good first lunge.
- Keep your weight on the front heel.
- Do not let your back knee slam into the floor.

**FR, steps**
1. Tenez-vous droit, un haltère dans chaque main le long du corps.
2. Faites un grand pas en arrière avec une jambe.
3. Pliez les deux genoux jusqu’à ce que le genou arrière soit proche du sol.
4. Poussez sur le pied avant pour ramener la jambe arrière, puis changez de jambe.

**FR, tips**
- Reculer est plus facile pour l’équilibre qu’avancer : une bonne première fente.
- Gardez le poids sur le talon avant.
- Ne laissez pas le genou arrière taper le sol.

### Rear-Foot-Elevated Split Squat / Fente pied arrière surélevé
`rear-foot-elevated-split-squat` · also works: glutes, hamstrings

**EN, steps**
1. Hold a dumbbell in each hand and stand in front of a bench, facing away from it.
2. Reach one foot back and rest the top of it on the bench.
3. Lower your body straight down by bending your front knee.
4. Stop when your back knee is close to the floor.
5. Push through your front foot to rise, then switch legs.

**EN, tips**
- Keep most of your weight on the front leg: the back foot is only for balance.
- Keep your torso tall.
- If your front heel lifts, move your front foot further forward.

**FR, steps**
1. Tenez un haltère dans chaque main et placez-vous devant un banc, dos au banc.
2. Tendez un pied vers l’arrière et posez-en le dessus sur le banc.
3. Descendez à la verticale en pliant le genou avant.
4. Arrêtez-vous quand le genou arrière est proche du sol.
5. Poussez sur le pied avant pour remonter, puis changez de jambe.

**FR, tips**
- Gardez l’essentiel du poids sur la jambe avant : le pied arrière sert seulement à l’équilibre.
- Gardez le buste droit.
- Si le talon avant se soulève, avancez un peu le pied avant.

### Dumbbell Split Squat / Fente statique haltères
`split-squat` · also works: glutes, hamstrings

**EN, steps**
1. Hold a dumbbell in each hand and take a long step forward, back heel lifted.
2. Keep both feet in place for the whole set.
3. Bend both knees to lower your back knee toward the floor.
4. Push through your front foot to rise, then switch legs after the set.

**EN, tips**
- Move straight up and down, like an elevator.
- Keep your front knee in line with your toes.
- Keep your torso upright.

**FR, steps**
1. Tenez un haltère dans chaque main et faites un grand pas en avant, talon arrière levé.
2. Gardez les deux pieds en place pendant toute la série.
3. Pliez les deux genoux pour descendre le genou arrière vers le sol.
4. Poussez sur le pied avant pour remonter, puis changez de jambe après la série.

**FR, tips**
- Montez et descendez à la verticale, comme un ascenseur.
- Gardez le genou avant dans l’axe des pointes de pied.
- Gardez le buste droit.

### Dumbbell Squat / Squat haltères
`dumbbell-squat` · also works: glutes, hamstrings

**EN, steps**
1. Stand with your feet shoulder-width apart, a dumbbell in each hand at your sides.
2. Bend your knees and push your hips back to squat down.
3. Go down until your thighs are about parallel to the floor.
4. Push through your whole foot to stand back up.

**EN, tips**
- Keep your arms straight and relaxed: they only hold the weight.
- Keep your chest up and your heels on the floor.
- Do not let your knees cave inward.

**FR, steps**
1. Placez les pieds à largeur d’épaules, un haltère dans chaque main le long du corps.
2. Pliez les genoux et poussez les hanches en arrière pour descendre.
3. Descendez jusqu’à ce que les cuisses soient à peu près parallèles au sol.
4. Poussez sur tout le pied pour remonter.

**FR, tips**
- Gardez les bras tendus et relâchés : ils ne font que tenir la charge.
- Gardez la poitrine haute et les talons au sol.
- Ne laissez pas les genoux rentrer vers l’intérieur.

### Dumbbell Sumo Squat / Squat sumo haltère
`dumbbell-sumo-squat` · also works: glutes, hamstrings

**EN, steps**
1. Stand with your feet wider than your shoulders, toes turned out.
2. Hold one dumbbell upright by its top end with both hands, between your legs.
3. Bend your knees and lower your hips until your thighs are about parallel to the floor.
4. Push through your heels to stand back up.

**EN, tips**
- Keep the dumbbell close to your body and your arms relaxed.
- Push your knees out over your toes.
- Do not lean forward: keep your chest up.

**FR, steps**
1. Placez les pieds plus écartés que les épaules, pointes vers l’extérieur.
2. Tenez un haltère à la verticale par son extrémité haute, à deux mains, entre les jambes.
3. Pliez les genoux et descendez jusqu’à ce que les cuisses soient à peu près parallèles au sol.
4. Poussez sur les talons pour remonter.

**FR, tips**
- Gardez l’haltère près du corps et les bras relâchés.
- Poussez les genoux vers l’extérieur, au-dessus des pieds.
- Ne vous penchez pas en avant : gardez la poitrine haute.

### Dumbbell Walking Lunge / Fentes marchées haltères
`walking-lunge` · also works: glutes, hamstrings

**EN, steps**
1. Stand tall with a dumbbell in each hand at your sides.
2. Take a big step forward and bend both knees until your back knee is close to the floor.
3. Push through your front foot and bring your back foot forward into the next step.
4. Keep walking forward, switching legs at each step.

**EN, tips**
- Make sure you have a clear path in front of you.
- Keep your torso upright and your eyes forward.
- Do not take steps so short that your front knee goes far past your toes.

**FR, steps**
1. Tenez-vous droit, un haltère dans chaque main le long du corps.
2. Faites un grand pas en avant et pliez les deux genoux jusqu’à ce que le genou arrière soit proche du sol.
3. Poussez sur le pied avant et amenez le pied arrière vers l’avant pour le pas suivant.
4. Continuez à avancer en changeant de jambe à chaque pas.

**FR, tips**
- Assurez-vous d’avoir un passage libre devant vous.
- Gardez le buste droit et le regard devant.
- Ne faites pas des pas trop courts qui envoient le genou avant loin devant les orteils.

### Jump Squat / Squat sauté
`jump-squat` · also works: glutes, calves, cardio

**EN, steps**
1. Stand with your feet shoulder-width apart, arms at your sides.
2. Squat down until your thighs are about parallel to the floor.
3. Swing your arms and jump straight up as high as you can.
4. Land softly with bent knees and go straight into the next squat.

**EN, tips**
- Land quietly: noisy landings mean you are not absorbing the jump.
- Keep your knees in line with your toes when you land.
- Rest when your jumps get lower.

**FR, steps**
1. Placez les pieds à largeur d’épaules, bras le long du corps.
2. Descendez jusqu’à ce que les cuisses soient à peu près parallèles au sol.
3. Lancez les bras et sautez le plus haut possible.
4. Réceptionnez-vous en douceur, genoux fléchis, et enchaînez le squat suivant.

**FR, tips**
- Atterrissez sans bruit : un atterrissage bruyant veut dire que vous n’amortissez pas.
- Gardez les genoux dans l’axe des pieds à la réception.
- Reposez-vous quand vos sauts deviennent moins hauts.

### Kettlebell Goblet Squat / Squat gobelet kettlebell
`kettlebell-goblet-squat` · also works: glutes, abs

**EN, steps**
1. Hold a kettlebell by the sides of its handle, close to your chest.
2. Stand with your feet a little wider than your shoulders, toes slightly out.
3. Squat down between your knees, keeping your chest up.
4. Push through your whole foot to stand back up.

**EN, tips**
- Keep the kettlebell against your chest the whole time.
- Let your elbows go down between your knees at the bottom.
- A great first squat to learn good depth.

**FR, steps**
1. Tenez une kettlebell par les côtés de la poignée, près de la poitrine.
2. Placez les pieds un peu plus écartés que les épaules, pointes légèrement ouvertes.
3. Descendez entre vos genoux en gardant la poitrine haute.
4. Poussez sur tout le pied pour remonter.

**FR, tips**
- Gardez la kettlebell contre la poitrine pendant tout le mouvement.
- En bas, laissez les coudes descendre entre les genoux.
- Un très bon premier squat pour apprendre la bonne profondeur.

### Plate-Loaded Leg Extension / Leg extension machine à disques
`plate-loaded-leg-extension` · also works: none

**EN, steps**
1. Load plates on the machine’s weight horns.
2. Sit with your back against the pad and your knees at the edge of the seat.
3. Place the front of your lower legs under the roller pads.
4. Straighten your legs to lift the lever arm, then lower it slowly.

**EN, tips**
- Load the same weight on both sides.
- Do not let the plates crash down between reps.
- Keep your back against the pad.

**FR, steps**
1. Chargez les disques sur les supports de la machine.
2. Asseyez-vous, dos contre le dossier, genoux au bord du siège.
3. Placez le devant des tibias sous les boudins.
4. Tendez les jambes pour lever le bras de levier, puis redescendez lentement.

**FR, tips**
- Chargez le même poids des deux côtés.
- Ne laissez pas les disques retomber brutalement entre les répétitions.
- Gardez le dos contre le dossier.

### Single-Leg Press / Presse à cuisses unilatérale
`single-leg-press` · also works: glutes, hamstrings

**EN, steps**
1. Sit on the leg press with your back against the back rest.
2. Place one foot in the middle of the platform and rest the other on the floor or footrest.
3. Push the platform away with that leg until it is almost straight.
4. Bend your knee slowly to return, finish your reps, then switch legs.

**EN, tips**
- Use about half the weight you use with two legs, or less.
- Keep your hips still: do not twist to push.
- Do not lock your knee at the end.

**FR, steps**
1. Asseyez-vous sur la presse, le dos contre le dossier.
2. Posez un pied au milieu de la plateforme et l’autre au sol ou sur le repose-pied.
3. Poussez la plateforme avec cette jambe jusqu’à ce qu’elle soit presque tendue.
4. Pliez lentement le genou pour revenir, finissez vos répétitions, puis changez de jambe.

**FR, tips**
- Prenez environ la moitié de la charge à deux jambes, ou moins.
- Gardez les hanches immobiles : ne vous tordez pas pour pousser.
- Ne verrouillez pas le genou en fin de poussée.

### Leg Extension (Variation 2) / Leg extension (variante 2)
`leg-extension-2` · also works: none

**EN, steps**
1. Adjust the back rest so your knees line up with the machine’s pivot.
2. Sit with the pad resting on the front of your lower legs, just above your feet.
3. Hold the seat handles and straighten your legs to lift the pad.
4. Lower the pad slowly until your knees are bent again.

**EN, tips**
- Lift with your legs, not by swinging your body.
- Pause for a second at the top.
- Lower the weight slowly instead of letting it drop.

**FR, steps**
1. Réglez le dossier pour que les genoux soient alignés avec l’axe de la machine.
2. Asseyez-vous, le boudin posé sur le devant des tibias, juste au-dessus des pieds.
3. Tenez les poignées du siège et tendez les jambes pour lever le boudin.
4. Redescendez lentement jusqu’à ce que les genoux soient de nouveau pliés.

**FR, tips**
- Levez avec les jambes, sans balancer le corps.
- Marquez une pause d’une seconde en haut.
- Redescendez lentement au lieu de laisser tomber la charge.

### Single-Leg Extension / Leg extension unilatéral
`single-leg-extension` · also works: none

**EN, steps**
1. Sit on the leg extension machine with your knees in line with the pivot.
2. Place one foot under the roller and let the other leg rest.
3. Straighten the working leg to lift the roller.
4. Lower it slowly, finish your reps, then switch legs.

**EN, tips**
- Use a lighter weight than with two legs.
- Do the same number of reps on each leg.
- Hold the handles so your hips stay still.

**FR, steps**
1. Asseyez-vous sur la machine à leg extension, genoux alignés avec l’axe.
2. Placez un pied sous le boudin et laissez l’autre jambe au repos.
3. Tendez la jambe qui travaille pour lever le boudin.
4. Redescendez lentement, finissez vos répétitions, puis changez de jambe.

**FR, tips**
- Prenez une charge plus légère qu’à deux jambes.
- Faites le même nombre de répétitions de chaque côté.
- Tenez les poignées pour que les hanches restent immobiles.

### Leg Extension (Variation 3) / Leg extension (variante 3)
`leg-extension-3` · also works: none

**EN, steps**
1. Sit on the leg extension machine with your back against the pad.
2. Hook your feet under the roller, which sits just above your ankles.
3. Grip the side handles to keep your hips on the seat.
4. Straighten your knees to lift the roller until your legs are almost straight.
5. Lower it back down slowly.

**EN, tips**
- Keep your hips down on the seat during the lift.
- Use a weight you can lift without jerking.
- Control the way down: count two seconds.

**FR, steps**
1. Asseyez-vous sur la machine à leg extension, le dos contre le dossier.
2. Placez les pieds sous le boudin, juste au-dessus des chevilles.
3. Tenez les poignées latérales pour garder les hanches sur le siège.
4. Tendez les genoux pour lever le boudin jusqu’à avoir les jambes presque tendues.
5. Redescendez lentement.

**FR, tips**
- Gardez les hanches collées au siège pendant la montée.
- Prenez une charge que vous levez sans à-coups.
- Contrôlez la descente : comptez deux secondes.

### Seated Leg Press (Variation 2) / Presse assise (variante 2)
`seated-leg-press-2` · also works: glutes, hamstrings

**EN, steps**
1. Adjust the seat so your knees are well bent when your feet are on the platform.
2. Sit upright against the back rest and place your feet hip-width apart on the platform.
3. Hold the side handles and push the platform away until your legs are almost straight.
4. Bend your knees slowly to return.

**EN, tips**
- Do not lock your knees at the end.
- Keep your lower back against the back rest.
- Keep your knees in line with your feet.

**FR, steps**
1. Réglez le siège pour que les genoux soient bien pliés quand les pieds sont sur la plateforme.
2. Asseyez-vous droit contre le dossier et posez les pieds sur la plateforme, à largeur de hanches.
3. Tenez les poignées latérales et poussez la plateforme jusqu’à avoir les jambes presque tendues.
4. Pliez lentement les genoux pour revenir.

**FR, tips**
- Ne verrouillez pas les genoux en fin de poussée.
- Gardez le bas du dos contre le dossier.
- Gardez les genoux dans l’axe des pieds.

### Seated Leg Press / Presse assise
`seated-leg-press` · also works: glutes, hamstrings

**EN, steps**
1. Sit on the machine with your back flat against the back rest.
2. Place both feet on the platform, hip-width apart.
3. Hold the handles and push the platform away until your legs are almost straight.
4. Bend your knees slowly to let the platform come back toward you.

**EN, tips**
- Do not lock your knees at the end.
- Keep your lower back against the back rest.
- Keep your knees in line with your feet.

**FR, steps**
1. Asseyez-vous sur la machine, le dos bien à plat contre le dossier.
2. Posez les deux pieds sur la plateforme, écartés à largeur de hanches.
3. Tenez les poignées et poussez la plateforme jusqu’à avoir les jambes presque tendues.
4. Pliez lentement les genoux pour laisser revenir la plateforme vers vous.

**FR, tips**
- Ne verrouillez pas les genoux en fin de poussée.
- Gardez le bas du dos contre le dossier.
- Gardez les genoux dans l’axe des pieds.

### Plate-Loaded Single-Leg Extension / Leg extension unilatéral machine à disques
`plate-loaded-single-leg-extension` · also works: none

**EN, steps**
1. Load plates on the side you will use.
2. Sit with your back against the pad and place one lower leg under the roller.
3. Straighten that leg to lift the lever arm.
4. Lower it slowly, finish your reps, then switch legs.

**EN, tips**
- Start lighter than for a two-leg extension.
- Keep the resting leg relaxed.
- Do not swing your body to lift the weight.

**FR, steps**
1. Chargez les disques du côté que vous allez utiliser.
2. Asseyez-vous, dos contre le dossier, et placez un tibia sous le boudin.
3. Tendez cette jambe pour lever le bras de levier.
4. Redescendez lentement, finissez vos répétitions, puis changez de jambe.

**FR, tips**
- Commencez plus léger qu’en leg extension à deux jambes.
- Gardez la jambe au repos relâchée.
- Ne balancez pas le corps pour lever la charge.

### Pistol Squat / Pistol squat
`pistol-squat` · also works: glutes, hamstrings, abs

**EN, steps**
1. Stand on one leg and lift the other leg straight out in front of you.
2. Reach your arms forward for balance.
3. Bend your standing knee and sit down as low as you can control.
4. Push through your standing foot to rise, then switch legs.

**EN, tips**
- This is an advanced move: practise by sitting down to a bench or holding a post.
- Keep your standing heel on the floor.
- Do not drop into the bottom: lower yourself slowly.

**FR, steps**
1. Tenez-vous sur une jambe et tendez l’autre devant vous.
2. Tendez les bras devant vous pour l’équilibre.
3. Pliez le genou d’appui et descendez aussi bas que vous le contrôlez.
4. Poussez sur le pied d’appui pour remonter, puis changez de jambe.

**FR, tips**
- C’est un mouvement avancé : entraînez-vous en descendant sur un banc ou en tenant un poteau.
- Gardez le talon d’appui au sol.
- Ne vous laissez pas tomber en bas : descendez lentement.

### Sissy Squat / Sissy squat
`sissy-squat` · also works: abs

**EN, steps**
1. Stand next to a bench or a sturdy support and hold it with one hand.
2. Rise onto the balls of your feet.
3. Bend your knees forward and lean your body back in one straight line from knees to shoulders.
4. Lower as far as you can control, then push through your toes to come back up.

**EN, tips**
- Keep your hips straight: do not bend at the waist.
- Start with a small range and go deeper over time.
- Stop if you feel pain in your knees.

**FR, steps**
1. Placez-vous à côté d’un banc ou d’un support solide et tenez-le d’une main.
2. Montez sur l’avant des pieds.
3. Avancez les genoux et penchez le corps en arrière, en ligne droite des genoux aux épaules.
4. Descendez aussi bas que vous le contrôlez, puis poussez sur les orteils pour remonter.

**FR, tips**
- Gardez les hanches tendues : ne pliez pas à la taille.
- Commencez avec une petite amplitude et descendez plus bas avec le temps.
- Arrêtez si vous ressentez une douleur aux genoux.

### Leg Press (Variation 2) / Presse à cuisses (variante 2)
`leg-press-2` · also works: glutes, hamstrings

**EN, steps**
1. Sit in the 45° leg press with your back and hips against the pad.
2. Place your feet hip-width apart in the middle of the platform.
3. Push the platform up and release the safety handles.
4. Bend your knees to lower the platform toward your chest.
5. Push it back up until your legs are almost straight.

**EN, tips**
- Always use the safety locks of the sled.
- Do not lock your knees at the top.
- Stop the descent before your lower back lifts off the seat.

**FR, steps**
1. Installez-vous dans la presse à 45°, le dos et les hanches contre le dossier.
2. Posez les pieds à largeur de hanches au milieu de la plateforme.
3. Poussez la plateforme et débloquez les sécurités.
4. Pliez les genoux pour descendre la plateforme vers la poitrine.
5. Remontez-la jusqu’à avoir les jambes presque tendues.

**FR, tips**
- Utilisez toujours les sécurités du chariot.
- Ne verrouillez pas les genoux en haut.
- Arrêtez la descente avant que le bas du dos ne décolle du siège.

### Narrow-Stance Leg Press / Presse à cuisses pieds serrés
`narrow-stance-leg-press` · also works: glutes

**EN, steps**
1. Sit in the 45° leg press with your back against the pad.
2. Place your feet close together in the middle of the platform.
3. Push the platform up and release the safety handles.
4. Bend your knees to lower the platform slowly.
5. Push it back up until your legs are almost straight.

**EN, tips**
- Keep your heels flat on the platform.
- Feet close means less depth: stop before your hips roll up.
- Always use the safety locks of the sled.

**FR, steps**
1. Installez-vous dans la presse à 45°, le dos contre le dossier.
2. Posez les pieds rapprochés au milieu de la plateforme.
3. Poussez la plateforme et débloquez les sécurités.
4. Pliez les genoux pour descendre lentement la plateforme.
5. Remontez-la jusqu’à avoir les jambes presque tendues.

**FR, tips**
- Gardez les talons à plat sur la plateforme.
- Pieds serrés, l’amplitude est plus courte : arrêtez avant que le bassin ne s’enroule.
- Utilisez toujours les sécurités du chariot.

### Wide-Stance Leg Press / Presse à cuisses pieds écartés
`wide-stance-leg-press` · also works: glutes, hamstrings

**EN, steps**
1. Sit in the 45° leg press with your back against the pad.
2. Place your feet wider than your hips on the platform, toes slightly out.
3. Push the platform up and release the safety handles.
4. Bend your knees to lower the platform slowly.
5. Push it back up until your legs are almost straight.

**EN, tips**
- Push your knees out in the same direction as your toes.
- Always use the safety locks of the sled.
- Do not lock your knees at the top.

**FR, steps**
1. Installez-vous dans la presse à 45°, le dos contre le dossier.
2. Posez les pieds plus écartés que les hanches sur la plateforme, pointes légèrement ouvertes.
3. Poussez la plateforme et débloquez les sécurités.
4. Pliez les genoux pour descendre lentement la plateforme.
5. Remontez-la jusqu’à avoir les jambes presque tendues.

**FR, tips**
- Poussez les genoux vers l’extérieur, dans la direction des pointes de pied.
- Utilisez toujours les sécurités du chariot.
- Ne verrouillez pas les genoux en haut.

### Wide-Stance Leg Press (Variation 2) / Presse à cuisses pieds écartés (variante 2)
`wide-stance-leg-press-2` · also works: glutes, hamstrings

**EN, steps**
1. Sit in the 45° leg press, back and hips flat against the pad.
2. Place your feet wide on the platform, toes turned slightly out.
3. Push the platform up, release the safety handles and hold the side grips.
4. Lower the platform until your knees are well bent, without your hips lifting.
5. Push through your heels to straighten your legs, knees still soft.

**EN, tips**
- Push your knees out in the same direction as your toes.
- Always use the safety locks of the sled.
- Do not lock your knees at the top.

**FR, steps**
1. Installez-vous dans la presse à 45°, le dos et les hanches à plat contre le dossier.
2. Posez les pieds écartés sur la plateforme, pointes légèrement ouvertes.
3. Poussez la plateforme, débloquez les sécurités et tenez les poignées latérales.
4. Descendez la plateforme jusqu’à avoir les genoux bien pliés, sans que les hanches décollent.
5. Poussez sur les talons pour tendre les jambes, genoux légèrement fléchis.

**FR, tips**
- Poussez les genoux vers l’extérieur, dans la direction des pointes de pied.
- Utilisez toujours les sécurités du chariot.
- Ne verrouillez pas les genoux en haut.

### Hack Squat / Hack squat
`hack-squat` · also works: glutes, hamstrings

**EN, steps**
1. Step into the hack squat machine with your back against the pad and shoulders under the pads.
2. Place your feet shoulder-width apart in the middle of the platform.
3. Stand up to unlock the machine and release the safety handles.
4. Bend your knees to lower yourself until your thighs are about parallel to the platform.
5. Push through your whole foot to stand back up.

**EN, tips**
- Keep your back and hips against the pad the whole time.
- Lock the safety handles again before stepping out.
- Do not let your heels lift off the platform.

**FR, steps**
1. Placez-vous dans la machine à hack squat, dos contre le dossier, épaules sous les boudins.
2. Posez les pieds à largeur d’épaules au milieu de la plateforme.
3. Tendez les jambes pour débloquer la machine et retirez les sécurités.
4. Pliez les genoux pour descendre jusqu’à ce que les cuisses soient à peu près parallèles à la plateforme.
5. Poussez sur tout le pied pour remonter.

**FR, tips**
- Gardez le dos et les hanches contre le dossier pendant tout le mouvement.
- Remettez les sécurités avant de sortir de la machine.
- Ne laissez pas les talons se décoller de la plateforme.

### Wide-Stance Hack Squat / Hack squat pieds écartés
`wide-hack-squat` · also works: glutes, hamstrings

**EN, steps**
1. Step into the hack squat machine with your back against the pad and shoulders under the pads.
2. Place your feet wider than your shoulders, toes slightly out.
3. Stand up to unlock the machine and release the safety handles.
4. Bend your knees to lower yourself slowly.
5. Push through your heels to stand back up.

**EN, tips**
- Push your knees out over your toes.
- Keep your back flat against the pad.
- Lock the safety handles again before stepping out.

**FR, steps**
1. Placez-vous dans la machine à hack squat, dos contre le dossier, épaules sous les boudins.
2. Posez les pieds plus écartés que les épaules, pointes légèrement ouvertes.
3. Tendez les jambes pour débloquer la machine et retirez les sécurités.
4. Pliez les genoux pour descendre lentement.
5. Poussez sur les talons pour remonter.

**FR, tips**
- Poussez les genoux vers l’extérieur, au-dessus des pieds.
- Gardez le dos à plat contre le dossier.
- Remettez les sécurités avant de sortir de la machine.

### Smith Machine Chair Squat / Squat chaise à la Smith
`smith-chair-squat` · also works: glutes

**EN, steps**
1. Rest the Smith bar on your upper back and hold it just outside your shoulders.
2. Place your feet shoulder-width apart, slightly in front of the bar.
3. Turn the bar to unhook it.
4. Sit back as if onto a chair until your thighs are about parallel to the floor.
5. Push through your heels to stand back up.

**EN, tips**
- Keep your shins fairly upright, like sitting on a chair.
- Set the Smith machine safety stops just below your lowest point.
- Keep your back straight and your chest up.

**FR, steps**
1. Posez la barre de la Smith sur le haut du dos et tenez-la juste à l’extérieur des épaules.
2. Placez les pieds à largeur d’épaules, légèrement devant la barre.
3. Tournez la barre pour la décrocher.
4. Descendez en arrière comme pour vous asseoir sur une chaise, jusqu’à ce que les cuisses soient à peu près parallèles au sol.
5. Poussez sur les talons pour remonter.

**FR, tips**
- Gardez les tibias assez verticaux, comme pour vous asseoir sur une chaise.
- Réglez les butées de sécurité de la Smith juste sous votre point le plus bas.
- Gardez le dos droit et la poitrine haute.

### Smith Machine Squat / Squat à la Smith
`smith-squat` · also works: glutes, hamstrings

**EN, steps**
1. Set the bar at upper-chest height and step under it.
2. Rest the bar on your upper back and place your feet shoulder-width apart.
3. Turn the bar to unhook it.
4. Squat down until your thighs are about parallel to the floor.
5. Stand back up, then turn the bar to hook it when you finish.

**EN, tips**
- Set the Smith machine safety stops just below your lowest point.
- Keep your heels on the floor and your knees in line with your toes.
- Find a foot position that feels balanced before you start.

**FR, steps**
1. Réglez la barre à hauteur du haut de la poitrine et passez dessous.
2. Posez la barre sur le haut du dos et placez les pieds à largeur d’épaules.
3. Tournez la barre pour la décrocher.
4. Descendez jusqu’à ce que les cuisses soient à peu près parallèles au sol.
5. Remontez, puis tournez la barre pour la raccrocher à la fin.

**FR, tips**
- Réglez les butées de sécurité de la Smith juste sous votre point le plus bas.
- Gardez les talons au sol et les genoux dans l’axe des pieds.
- Trouvez une position de pieds équilibrée avant de commencer.

### Smith Machine Low-Bar Squat / Squat barre basse à la Smith
`smith-low-bar-squat` · also works: glutes, hamstrings, back

**EN, steps**
1. Step under the Smith bar and rest it a little lower on your back, below the top of your shoulder blades.
2. Grip the bar wider than your shoulders and set your feet shoulder-width apart.
3. Turn the bar to unhook it.
4. Push your hips back and lean slightly forward as you squat down.
5. Drive back up until you stand tall.

**EN, tips**
- Keep your back flat, not rounded.
- Hold the bar firmly so it does not slide down your back.
- Set the Smith machine safety stops just below your lowest point.

**FR, steps**
1. Passez sous la barre de la Smith et posez-la un peu plus bas sur le dos, sous le haut des omoplates.
2. Saisissez la barre plus large que les épaules et placez les pieds à largeur d’épaules.
3. Tournez la barre pour la décrocher.
4. Poussez les hanches en arrière et penchez un peu le buste en descendant.
5. Remontez jusqu’à être bien droit.

**FR, tips**
- Gardez le dos plat, pas arrondi.
- Tenez fermement la barre pour qu’elle ne glisse pas dans le dos.
- Réglez les butées de sécurité de la Smith juste sous votre point le plus bas.

### Smith Machine Bulgarian Split Squat / Squat bulgare à la Smith
`smith-bulgarian-split-squat` · also works: glutes, hamstrings

**EN, steps**
1. Place a bench behind the Smith machine and rest the bar on your upper back.
2. Put the top of your back foot on the bench and your front foot under the bar.
3. Turn the bar to unhook it.
4. Bend your front knee to lower until your back knee is close to the floor.
5. Push through your front foot to rise, then switch legs after the set.

**EN, tips**
- Set up your feet before unhooking the bar.
- Keep most of your weight on the front leg.
- Set the Smith machine safety stops just below your lowest point.

**FR, steps**
1. Placez un banc derrière la Smith et posez la barre sur le haut du dos.
2. Posez le dessus du pied arrière sur le banc et le pied avant sous la barre.
3. Tournez la barre pour la décrocher.
4. Pliez le genou avant pour descendre jusqu’à ce que le genou arrière soit proche du sol.
5. Poussez sur le pied avant pour remonter, puis changez de jambe après la série.

**FR, tips**
- Placez vos pieds avant de décrocher la barre.
- Gardez l’essentiel du poids sur la jambe avant.
- Réglez les butées de sécurité de la Smith juste sous votre point le plus bas.

### Smith Machine Split Squat / Fente à la Smith
`smith-split-squat` · also works: glutes, hamstrings

**EN, steps**
1. Rest the Smith bar on your upper back and unhook it.
2. Take a long step forward with one foot, back heel lifted.
3. Bend both knees to lower your back knee toward the floor.
4. Push through your front foot to rise, then switch legs after the set.

**EN, tips**
- Keep your feet in place: only your body moves up and down.
- Keep your front knee in line with your toes.
- Set the Smith machine safety stops just below your lowest point.

**FR, steps**
1. Posez la barre de la Smith sur le haut du dos et décrochez-la.
2. Faites un grand pas en avant avec un pied, talon arrière levé.
3. Pliez les deux genoux pour descendre le genou arrière vers le sol.
4. Poussez sur le pied avant pour remonter, puis changez de jambe après la série.

**FR, tips**
- Gardez les pieds en place : seul le corps monte et descend.
- Gardez le genou avant dans l’axe des pointes de pied.
- Réglez les butées de sécurité de la Smith juste sous votre point le plus bas.

### Standing Quad Stretch (Balance) / Étirement quadriceps debout (équilibre)
`standing-balance-quad-stretch` · also works: none

**EN, steps**
1. Stand tall on one leg, without support.
2. Bend the other knee and hold that foot behind you with the hand on the same side.
3. Gently pull your heel toward your buttock until you feel a stretch in the front of your thigh.
4. Hold for 20–30 seconds, then switch sides.

**EN, tips**
- Fix your eyes on a point in front of you to keep your balance.
- Keep your knees close together and your hips straight.
- If you wobble, hold a wall instead.

**FR, steps**
1. Tenez-vous droit sur une jambe, sans appui.
2. Pliez l’autre genou et tenez ce pied derrière vous avec la main du même côté.
3. Tirez doucement le talon vers la fesse jusqu’à sentir un étirement à l’avant de la cuisse.
4. Tenez 20 à 30 secondes, puis changez de côté.

**FR, tips**
- Fixez un point devant vous pour garder l’équilibre.
- Gardez les genoux proches et les hanches droites.
- Si vous vacillez, tenez-vous plutôt à un mur.

### Standing Quad Stretch (Wall) / Étirement quadriceps debout (au mur)
`standing-quad-stretch` · also works: none

**EN, steps**
1. Stand next to a wall and place one hand on it for balance.
2. Bend one knee and hold that foot behind you with your other hand.
3. Gently pull your heel toward your buttock until you feel a stretch in the front of your thigh.
4. Hold for 20–30 seconds, then switch sides.

**EN, tips**
- Keep your knees side by side.
- Stand tall: do not lean forward.
- Stretch gently, never to the point of pain.

**FR, steps**
1. Placez-vous à côté d’un mur et posez une main dessus pour l’équilibre.
2. Pliez un genou et tenez ce pied derrière vous avec l’autre main.
3. Tirez doucement le talon vers la fesse jusqu’à sentir un étirement à l’avant de la cuisse.
4. Tenez 20 à 30 secondes, puis changez de côté.

**FR, tips**
- Gardez les genoux côte à côte.
- Restez droit : ne vous penchez pas en avant.
- Étirez-vous en douceur, jamais jusqu’à la douleur.

### Bodyweight Sumo Squat / Squat sumo au poids du corps
`bodyweight-sumo-squat` · also works: glutes, hamstrings

**EN, steps**
1. Stand with your feet wider than your shoulders, toes turned out.
2. Clasp your hands in front of your chest.
3. Bend your knees and lower your hips until your thighs are about parallel to the floor.
4. Push through your heels to stand back up.

**EN, tips**
- Push your knees out over your toes.
- Keep your chest up and your back straight.
- Add a dumbbell once you can do 15 easy reps.

**FR, steps**
1. Placez les pieds plus écartés que les épaules, pointes vers l’extérieur.
2. Joignez les mains devant la poitrine.
3. Pliez les genoux et descendez jusqu’à ce que les cuisses soient à peu près parallèles au sol.
4. Poussez sur les talons pour remonter.

**FR, tips**
- Poussez les genoux vers l’extérieur, au-dessus des pieds.
- Gardez la poitrine haute et le dos droit.
- Ajoutez un haltère quand vous faites 15 répétitions facilement.

### Trap Bar Deadlift / Soulevé de terre trap bar
`trap-bar-deadlift` · also works: glutes, hamstrings, back

**EN, steps**
1. Stand in the middle of a loaded trap bar, feet hip-width apart.
2. Bend your knees and hips to grab the handles, arms straight.
3. Flatten your back and lift your chest.
4. Push the floor away to stand up tall with the bar.
5. Lower it back to the floor with the same movement in reverse.

**EN, tips**
- Keep your back flat, never rounded.
- Stand straight at the top: do not lean back.
- Start light to learn the movement.

**FR, steps**
1. Placez-vous au centre d’une trap bar chargée, pieds à largeur de hanches.
2. Pliez les genoux et les hanches pour saisir les poignées, bras tendus.
3. Mettez le dos à plat et levez la poitrine.
4. Poussez le sol pour vous redresser avec la barre.
5. Reposez-la au sol en faisant le même mouvement à l’envers.

**FR, tips**
- Gardez le dos plat, jamais arrondi.
- Tenez-vous droit en haut : ne basculez pas en arrière.
- Commencez léger pour apprendre le mouvement.

### Walking Lunge / Fentes marchées
`bodyweight-walking-lunge` · also works: glutes, hamstrings

**EN, steps**
1. Stand tall with your hands on your hips.
2. Take a big step forward and bend both knees until your back knee is close to the floor.
3. Push through your front foot and bring your back foot forward into the next step.
4. Keep walking forward, switching legs at each step.

**EN, tips**
- Make sure you have a clear path in front of you.
- Keep your torso upright and your front knee above your foot.
- Add dumbbells once the move feels easy.

**FR, steps**
1. Tenez-vous droit, les mains sur les hanches.
2. Faites un grand pas en avant et pliez les deux genoux jusqu’à ce que le genou arrière soit proche du sol.
3. Poussez sur le pied avant et amenez le pied arrière vers l’avant pour le pas suivant.
4. Continuez à avancer en changeant de jambe à chaque pas.

**FR, tips**
- Assurez-vous d’avoir un passage libre devant vous.
- Gardez le buste droit et le genou avant au-dessus du pied.
- Ajoutez des haltères quand le mouvement devient facile.

### Weighted Lunge Stretch / Étirement en fente lestée
`weighted-lunge-stretch` · also works: glutes

**EN, steps**
1. Kneel in a lunge with one foot forward and your back knee on the floor.
2. Hold a weight plate in front of your hips with both hands.
3. Shift your hips forward until you feel a stretch in the front of your back thigh.
4. Hold for 20–30 seconds, then switch sides.

**EN, tips**
- Use a light plate: it only adds a little weight to sink deeper.
- Put a mat or towel under your back knee.
- Keep your torso upright and stretch gently.

**FR, steps**
1. Mettez-vous en fente, un pied devant et le genou arrière posé au sol.
2. Tenez un disque devant les hanches à deux mains.
3. Avancez les hanches jusqu’à sentir un étirement à l’avant de la cuisse arrière.
4. Tenez 20 à 30 secondes, puis changez de côté.

**FR, tips**
- Prenez un disque léger : il sert seulement à descendre un peu plus.
- Placez un tapis ou une serviette sous le genou arrière.
- Gardez le buste droit et étirez-vous en douceur.

### Sled Push / Poussée de traîneau
`sled-push` · also works: glutes, calves, cardio

**EN, steps**
1. Hold the sled’s upright handles with your arms extended.
2. Lean forward so your body is at an angle.
3. Drive the sled forward with short, powerful steps.
4. Keep pushing for the set distance, then rest.

**EN, tips**
- Keep your back flat and your head in line with it.
- Push through the balls of your feet.
- Start with a light load.

**FR, steps**
1. Tenez les poignées verticales du traîneau, bras tendus.
2. Penchez-vous en avant pour que le corps soit incliné.
3. Poussez le traîneau avec des pas courts et puissants.
4. Continuez sur la distance prévue, puis récupérez.

**FR, tips**
- Gardez le dos plat et la tête dans son prolongement.
- Poussez sur l’avant des pieds.
- Commencez avec une charge légère.

### Barbell Front Squat / Squat avant barre
`front-squat` · also works: glutes, abs

**EN, steps**
1. Rest the bar on the front of your shoulders, close to your neck, elbows pointing forward.
2. Stand with your feet shoulder-width apart, toes slightly out.
3. Bend your knees and hips to sit down until your thighs are about parallel to the floor.
4. Push through your whole foot to stand back up.

**EN, tips**
- Keep your elbows high so the bar does not roll forward.
- Keep your chest up and your back straight.
- Start with an empty bar to learn the position.

**FR, steps**
1. Posez la barre sur l’avant des épaules, près du cou, coudes pointés vers l’avant.
2. Placez les pieds à largeur d’épaules, pointes légèrement ouvertes.
3. Pliez les genoux et les hanches pour descendre jusqu’à ce que les cuisses soient à peu près parallèles au sol.
4. Poussez sur tout le pied pour remonter.

**FR, tips**
- Gardez les coudes hauts pour que la barre ne roule pas vers l’avant.
- Gardez la poitrine haute et le dos droit.
- Commencez avec la barre à vide pour apprendre la position.

### Lunge / Fente
`lunge` · also works: glutes, hamstrings

**EN, steps**
1. Stand tall with your feet hip-width apart, hands on your hips.
2. Take a big step forward with one leg.
3. Bend both knees to lower your back knee toward the floor.
4. Push through your front foot to return to standing, then switch legs.

**EN, tips**
- Keep your front knee in line with your toes.
- Keep your upper body upright.
- Take a step long enough that your front heel stays down.

**FR, steps**
1. Tenez-vous droit, pieds à largeur de hanches, mains sur les hanches.
2. Faites un grand pas en avant avec une jambe.
3. Pliez les deux genoux pour descendre le genou arrière vers le sol.
4. Poussez sur le pied avant pour revenir debout, puis changez de jambe.

**FR, tips**
- Gardez le genou avant dans l’axe des pointes de pied.
- Gardez le buste droit.
- Faites un pas assez long pour que le talon avant reste au sol.

### Single-Leg 45° Leg Press / Presse à cuisses 45° unilatérale
`single-leg-45-leg-press` · also works: glutes, hamstrings

**EN, steps**
1. Sit in the 45° leg press with your back flat against the pad.
2. Place one foot in the middle of the platform and release the safety handles.
3. Bend your knee to lower the platform slowly toward you.
4. Push through your whole foot to press it back up, then switch legs.

**EN, tips**
- Use much less weight than with two legs.
- Do not lock your knee at the top.
- Keep your lower back on the pad: stop before it lifts.

**FR, steps**
1. Installez-vous dans la presse à 45°, dos bien à plat contre le dossier.
2. Posez un pied au milieu de la plateforme et débloquez les sécurités.
3. Pliez le genou pour faire descendre lentement la plateforme vers vous.
4. Poussez sur tout le pied pour la remonter, puis changez de jambe.

**FR, tips**
- Prenez beaucoup moins de charge qu’à deux jambes.
- Ne verrouillez pas le genou en haut.
- Gardez le bas du dos contre le dossier : arrêtez-vous avant qu’il se décolle.

## Hamstrings (43)

### Romanian Deadlift / Soulevé de terre roumain
`romanian-deadlift` · also works: glutes, back

**EN, steps**
1. Stand holding a barbell at hip height, hands just outside your thighs.
2. Keep your knees slightly bent and your back straight.
3. Push your hips back and slide the bar down along your legs until you feel a stretch behind your thighs.
4. Push your hips forward to stand back up.

**EN, tips**
- Keep the bar close to your legs the whole time.
- Do not round your back: stop going down when your back starts to round.
- This is a hip movement, not a squat: your knees barely bend.

**FR, steps**
1. Tenez-vous debout, barre à hauteur des hanches, mains juste à l’extérieur des cuisses.
2. Gardez les genoux légèrement fléchis et le dos droit.
3. Reculez les hanches et faites glisser la barre le long des jambes jusqu’à sentir un étirement derrière les cuisses.
4. Avancez les hanches pour revenir debout.

**FR, tips**
- Gardez la barre près des jambes pendant tout le mouvement.
- N’arrondissez pas le dos : arrêtez la descente dès qu’il commence à s’arrondir.
- C’est un mouvement de hanches, pas un squat : les genoux plient à peine.

### Lying Leg Curl / Leg curl allongé
`lying-leg-curl` · also works: calves

**EN, steps**
1. Lie face down on the machine with your knees just past the edge of the bench.
2. Place the roller pad just above your heels and hold the handles.
3. Bend your knees to bring the pad toward your glutes.
4. Lower it back slowly.

**EN, tips**
- Keep your hips pressed against the bench.
- Do not swing the weight up: control both directions.
- Adjust the machine so your knees line up with its pivot point.

**FR, steps**
1. Allongez-vous sur le ventre sur la machine, genoux juste au-delà du bord du banc.
2. Placez le boudin juste au-dessus des talons et tenez les poignées.
3. Pliez les genoux pour amener le boudin vers les fessiers.
4. Redescendez-le lentement.

**FR, tips**
- Gardez les hanches plaquées contre le banc.
- Ne lancez pas la charge : contrôlez la montée et la descente.
- Réglez la machine pour que vos genoux soient alignés avec son axe.

### Dumbbell Romanian Deadlift / Soulevé de terre roumain haltères
`dumbbell-romanian-deadlift` · also works: glutes, back

**EN, steps**
1. Stand holding a dumbbell in each hand in front of your thighs.
2. Keep your knees slightly bent and your back straight.
3. Push your hips back and lower the dumbbells along your legs until you feel a stretch behind your thighs.
4. Push your hips forward to stand back up.

**EN, tips**
- Keep the dumbbells close to your legs.
- Do not round your back: stop going down when your back starts to round.
- Your knees barely bend: the movement comes from your hips.

**FR, steps**
1. Tenez-vous debout, un haltère dans chaque main devant les cuisses.
2. Gardez les genoux légèrement fléchis et le dos droit.
3. Reculez les hanches et descendez les haltères le long des jambes jusqu’à sentir un étirement derrière les cuisses.
4. Avancez les hanches pour revenir debout.

**FR, tips**
- Gardez les haltères près des jambes.
- N’arrondissez pas le dos : arrêtez la descente dès qu’il commence à s’arrondir.
- Les genoux plient à peine : le mouvement vient des hanches.

### Kettlebell Deadlift / Soulevé de terre kettlebell
`kettlebell-deadlift` · also works: glutes, quadriceps, back

**EN, steps**
1. Stand with your feet hip-width apart, kettlebell on the floor between your feet.
2. Push your hips back and bend your knees to grab the handle with both hands.
3. Straighten your back and tighten your stomach.
4. Stand up by pushing through your feet, then lower the kettlebell the same way.

**EN, tips**
- Keep your back straight from start to finish.
- Keep the kettlebell close to your body.
- Stand tall at the top without leaning back.

**FR, steps**
1. Placez les pieds à la largeur des hanches, kettlebell au sol entre les pieds.
2. Reculez les hanches et pliez les genoux pour saisir la poignée à deux mains.
3. Redressez le dos et contractez le ventre.
4. Relevez-vous en poussant dans les pieds, puis redescendez la kettlebell de la même façon.

**FR, tips**
- Gardez le dos droit du début à la fin.
- Gardez la kettlebell près du corps.
- Grandissez-vous en haut sans vous pencher en arrière.

### Partner-Assisted Nordic Curl / Nordic curl avec partenaire
`partner-nordic-curl` · also works: glutes, calves

**EN, steps**
1. Kneel on a padded surface with your body upright.
2. Ask a partner to hold your ankles firmly against the floor.
3. Lower your upper body forward slowly, keeping a straight line from knees to head.
4. When you can no longer control it, catch yourself with your hands.
5. Push lightly off the floor and pull with your hamstrings to come back up.

**EN, tips**
- Lower as slowly as you can: the slow descent is the main work.
- Keep your hips straight; do not bend at the waist.
- Use a pad under your knees.

**FR, steps**
1. Mettez-vous à genoux sur un support rembourré, le buste droit.
2. Demandez à un partenaire de bien maintenir vos chevilles au sol.
3. Descendez lentement le buste vers l’avant, en gardant une ligne droite des genoux à la tête.
4. Quand vous ne contrôlez plus la descente, rattrapez-vous avec les mains.
5. Poussez légèrement sur le sol et tirez avec les ischio-jambiers pour remonter.

**FR, tips**
- Descendez le plus lentement possible : la descente lente est le cœur de l’exercice.
- Gardez les hanches tendues ; ne vous pliez pas à la taille.
- Placez un coussin sous vos genoux.

### Partner Hamstring Stretch / Étirement ischio-jambiers avec partenaire
`partner-hamstring-stretch` · also works: calves

**EN, steps**
1. Lie on your back with both legs straight.
2. Raise one straight leg and let your partner hold it at the heel.
3. Your partner gently pushes the leg toward you until you feel a stretch at the back of the thigh.
4. Hold for 20–30 seconds, then switch legs.

**EN, tips**
- Tell your partner to stop as soon as the stretch feels strong.
- Keep the other leg flat on the floor.
- Breathe slowly and relax into the stretch.

**FR, steps**
1. Allongez-vous sur le dos, les deux jambes tendues.
2. Levez une jambe tendue et laissez votre partenaire la tenir au talon.
3. Votre partenaire pousse doucement la jambe vers vous jusqu’à sentir un étirement à l’arrière de la cuisse.
4. Tenez 20 à 30 secondes, puis changez de jambe.

**FR, tips**
- Dites à votre partenaire d’arrêter dès que l’étirement devient fort.
- Gardez l’autre jambe à plat au sol.
- Respirez lentement et relâchez-vous dans l’étirement.

### Band Lying Leg Curl / Leg curl allongé avec élastique
`band-lying-leg-curl` · also works: calves

**EN, steps**
1. Attach a band to a low anchor and loop it around your ankles.
2. Lie face down with your legs straight and the anchor behind your feet.
3. Bend your knees to pull your heels toward your glutes.
4. Slowly straighten your legs back to the start.

**EN, tips**
- Keep your hips pressed into the floor.
- Move slowly on the way back so the band does not snap your legs down.
- Move farther from the anchor for more tension.

**FR, steps**
1. Fixez un élastique à un point bas et passez-le autour de vos chevilles.
2. Allongez-vous sur le ventre, jambes tendues, le point d’ancrage derrière vos pieds.
3. Pliez les genoux pour amener les talons vers les fessiers.
4. Tendez lentement les jambes pour revenir au départ.

**FR, tips**
- Gardez les hanches plaquées au sol.
- Revenez lentement pour que l’élastique ne ramène pas vos jambes d’un coup.
- Éloignez-vous du point d’ancrage pour plus de tension.

### Band Standing Leg Curl / Leg curl debout avec élastique
`band-standing-leg-curl` · also works: calves

**EN, steps**
1. Attach a band to a low anchor and loop it around one ankle.
2. Face the anchor and hold a support with both hands.
3. Bend the knee to pull your heel up toward your glute.
4. Slowly lower the foot back down, then switch legs.

**EN, tips**
- Keep your working knee pointing down, next to the other knee.
- Do not swing your hips forward to help.
- Stand tall the whole time.

**FR, steps**
1. Fixez un élastique à un point bas et passez-le autour d’une cheville.
2. Placez-vous face au point d’ancrage et tenez un support à deux mains.
3. Pliez le genou pour monter le talon vers le fessier.
4. Redescendez lentement le pied, puis changez de jambe.

**FR, tips**
- Gardez le genou qui travaille orienté vers le bas, à côté de l’autre genou.
- N’avancez pas les hanches pour vous aider.
- Restez bien droit pendant tout le mouvement.

### Good Morning / Good morning
`good-morning` · also works: glutes, back

**EN, steps**
1. Place a barbell on your upper back, as for a squat, feet hip-width apart.
2. Bend your knees slightly and keep them there.
3. Push your hips back and lean your chest forward until your back is close to parallel to the floor.
4. Squeeze your glutes to stand back up.

**EN, tips**
- Keep your back flat; stop lowering when it starts to round.
- Start with an empty bar or a broomstick.
- Think “hips back”, not “chest down”.

**FR, steps**
1. Placez une barre sur le haut du dos, comme pour un squat, pieds écartés à largeur de hanches.
2. Fléchissez légèrement les genoux et gardez cette position.
3. Reculez les hanches et penchez le buste vers l’avant jusqu’à ce que le dos soit presque parallèle au sol.
4. Contractez les fessiers pour vous redresser.

**FR, tips**
- Gardez le dos plat ; arrêtez la descente dès qu’il commence à s’arrondir.
- Commencez avec une barre à vide ou un manche à balai.
- Pensez « hanches en arrière », pas « poitrine vers le bas ».

### Stiff-Leg Deadlift / Soulevé de terre jambes tendues
`stiff-leg-deadlift` · also works: glutes, back

**EN, steps**
1. Stand with feet hip-width apart, holding a barbell in front of your thighs.
2. Keep your knees almost straight, with only a slight bend.
3. Bend forward at the hips and lower the bar toward your shins.
4. Stop when you feel a strong stretch at the back of your thighs.
5. Push your hips forward to stand back up.

**EN, tips**
- Keep your back flat and your shoulders back.
- Do not round your back to reach lower.
- Use a light weight until the movement feels natural.

**FR, steps**
1. Tenez-vous pieds écartés à largeur de hanches, une barre devant les cuisses.
2. Gardez les genoux presque tendus, juste légèrement fléchis.
3. Penchez-vous en avant à partir des hanches et descendez la barre vers les tibias.
4. Arrêtez-vous quand vous sentez un fort étirement à l’arrière des cuisses.
5. Avancez les hanches pour vous redresser.

**FR, tips**
- Gardez le dos plat et les épaules en arrière.
- N’arrondissez pas le dos pour descendre plus bas.
- Utilisez une charge légère jusqu’à ce que le mouvement soit naturel.

### Straight-Leg Deadlift (Bar Close to Legs) / Soulevé de terre jambes droites (barre près des jambes)
`straight-leg-deadlift` · also works: glutes, back

**EN, steps**
1. Stand with feet hip-width apart, holding a barbell against your thighs.
2. Keep your knees nearly straight.
3. Push your hips back and slide the bar down your legs, keeping it in contact or very close.
4. Lower until you feel a stretch at the back of your thighs.
5. Drive your hips forward to stand up, the bar still close to your legs.

**EN, tips**
- A bar close to your legs keeps the effort off your lower back.
- Keep your back flat and your neck in line with it.
- Do not let the bar drift forward.

**FR, steps**
1. Tenez-vous pieds écartés à largeur de hanches, la barre contre les cuisses.
2. Gardez les genoux presque tendus.
3. Reculez les hanches et faites glisser la barre le long des jambes, en contact ou très près.
4. Descendez jusqu’à sentir un étirement à l’arrière des cuisses.
5. Avancez les hanches pour remonter, la barre toujours près des jambes.

**FR, tips**
- Une barre près des jambes épargne le bas du dos.
- Gardez le dos plat et la nuque dans son prolongement.
- Ne laissez pas la barre partir vers l’avant.

### Cable-Assisted Nordic Curl / Nordic curl assisté à la poulie
`cable-assisted-nordic-curl` · also works: glutes, back

**EN, steps**
1. Kneel on the bench of a cable machine with your heels hooked under the foot pads.
2. Hold the bar of the high pulley behind your neck; the cable helps hold you up.
3. Lower your upper body forward slowly, keeping a straight line from knees to head.
4. Go as low as you can control.
5. Pull with your hamstrings to come back up to kneeling.

**EN, tips**
- More weight on the stack means more help, so start heavy.
- Keep your hips straight; do not bend at the waist.
- Lower slowly.

**FR, steps**
1. Mettez-vous à genoux sur le banc d’une machine à poulie, talons bloqués sous les boudins.
2. Tenez la barre de la poulie haute derrière la nuque ; le câble vous aide à vous retenir.
3. Descendez lentement le buste vers l’avant, en gardant une ligne droite des genoux à la tête.
4. Descendez aussi bas que vous pouvez contrôler.
5. Tirez avec les ischio-jambiers pour revenir à genoux.

**FR, tips**
- Plus de charge sur la machine signifie plus d’aide : commencez lourd.
- Gardez les hanches tendues ; ne vous pliez pas à la taille.
- Descendez lentement.

### Lying Dumbbell Leg Curl (Bench) / Leg curl allongé haltère (sur banc)
`dumbbell-leg-curl` · also works: calves

**EN, steps**
1. Lie face down on a flat bench with your knees just past the end.
2. Have someone place a dumbbell between your feet, or set it there carefully.
3. Squeeze the dumbbell with your feet and bend your knees to lift it toward your glutes.
4. Lower it slowly until your legs are almost straight.

**EN, tips**
- Use a light dumbbell: it must stay locked between your feet.
- Keep your hips on the bench.
- Stop before the dumbbell passes over your knees.

**FR, steps**
1. Allongez-vous sur le ventre sur un banc plat, les genoux juste après le bout du banc.
2. Faites placer un haltère entre vos pieds, ou placez-le vous-même avec précaution.
3. Serrez l’haltère entre vos pieds et pliez les genoux pour le monter vers les fessiers.
4. Redescendez-le lentement jusqu’à avoir les jambes presque tendues.

**FR, tips**
- Prenez un haltère léger : il doit rester bien bloqué entre vos pieds.
- Gardez les hanches sur le banc.
- Arrêtez-vous avant que l’haltère passe au-dessus des genoux.

### Lying Dumbbell Leg Curl (Floor) / Leg curl allongé haltère (au sol)
`floor-dumbbell-leg-curl` · also works: calves

**EN, steps**
1. Lie face down on the floor or a mat, legs straight.
2. Hold a light dumbbell between your feet.
3. Bend your knees to lift the dumbbell toward your glutes.
4. Lower it slowly back toward the floor.

**EN, tips**
- Keep your hips pressed into the floor.
- Stop before the dumbbell comes over your knees.
- Squeeze your feet together the whole time.

**FR, steps**
1. Allongez-vous sur le ventre au sol ou sur un tapis, jambes tendues.
2. Tenez un haltère léger entre vos pieds.
3. Pliez les genoux pour monter l’haltère vers les fessiers.
4. Redescendez-le lentement vers le sol.

**FR, tips**
- Gardez les hanches plaquées au sol.
- Arrêtez-vous avant que l’haltère arrive au-dessus des genoux.
- Serrez les pieds l’un contre l’autre pendant tout le mouvement.

### Dumbbell Swing / Swing haltère
`dumbbell-swing` · also works: glutes, back, shoulders

**EN, steps**
1. Stand with feet wider than your hips, holding one dumbbell by one end with both hands.
2. Push your hips back and let the dumbbell swing between your legs.
3. Drive your hips forward hard to swing the dumbbell up to chest height.
4. Let it fall back between your legs and go straight into the next swing.

**EN, tips**
- The power comes from your hips, not your arms.
- Keep your back flat at the bottom.
- Do not squat down: it is a hip hinge.

**FR, steps**
1. Tenez-vous pieds plus larges que les hanches, un haltère tenu par une extrémité à deux mains.
2. Reculez les hanches et laissez l’haltère passer entre vos jambes.
3. Avancez fortement les hanches pour faire monter l’haltère à hauteur de poitrine.
4. Laissez-le redescendre entre vos jambes et enchaînez le swing suivant.

**FR, tips**
- La force vient des hanches, pas des bras.
- Gardez le dos plat en bas du mouvement.
- Ne faites pas un squat : c’est une flexion de hanches.

### Glute-Ham Raise / Glute-ham raise
`glute-ham-raise` · also works: glutes, calves

**EN, steps**
1. Set up on a glute-ham bench with your feet locked against the plate and your knees on the pad.
2. Start with your body upright, in a straight line from knees to head.
3. Lower your body forward slowly until it is parallel to the floor.
4. Pull with your hamstrings to bring your body back up.

**EN, tips**
- Keep your hips straight; do not bend at the waist.
- Adjust the pad so your knees sit just behind it.
- Push lightly with your hands at first if needed.

**FR, steps**
1. Installez-vous sur un banc glute-ham, pieds bloqués contre le plateau et genoux sur le coussin.
2. Commencez le corps droit, en ligne des genoux à la tête.
3. Descendez lentement le corps vers l’avant jusqu’à l’horizontale.
4. Tirez avec les ischio-jambiers pour remonter.

**FR, tips**
- Gardez les hanches tendues ; ne vous pliez pas à la taille.
- Réglez le coussin pour que vos genoux soient juste derrière.
- Aidez-vous un peu des mains au début si besoin.

### Lying Hamstring Stretch (Hands) / Étirement ischio-jambiers allongé (mains)
`lying-hamstring-stretch` · also works: glutes

**EN, steps**
1. Lie on your back with both legs straight.
2. Bend one knee and hold it with both hands.
3. Gently pull the knee toward your chest.
4. Hold for 20–30 seconds, then switch legs.

**EN, tips**
- Keep your head and lower back on the floor.
- Pull gently; stop if you feel pain.
- Breathe slowly during the hold.

**FR, steps**
1. Allongez-vous sur le dos, les deux jambes tendues.
2. Pliez un genou et tenez-le à deux mains.
3. Tirez doucement le genou vers la poitrine.
4. Tenez 20 à 30 secondes, puis changez de jambe.

**FR, tips**
- Gardez la tête et le bas du dos au sol.
- Tirez doucement ; arrêtez si vous ressentez une douleur.
- Respirez lentement pendant le maintien.

### Lying Hamstring Stretch (Leg Straight) / Étirement ischio-jambiers allongé (jambe tendue)
`lying-hamstring-stretch-straight` · also works: calves

**EN, steps**
1. Lie on your back with both legs straight.
2. Raise one leg, keeping it straight, until you feel a stretch at the back of the thigh.
3. Hold the leg behind the thigh with your hands if you can.
4. Hold for 20–30 seconds, then switch legs.

**EN, tips**
- Keep the other leg flat on the floor.
- Do not lock the knee hard; a tiny bend is fine.
- Pull your toes toward you for a stronger stretch.

**FR, steps**
1. Allongez-vous sur le dos, les deux jambes tendues.
2. Levez une jambe en la gardant tendue jusqu’à sentir un étirement à l’arrière de la cuisse.
3. Tenez la jambe derrière la cuisse avec les mains si vous le pouvez.
4. Tenez 20 à 30 secondes, puis changez de jambe.

**FR, tips**
- Gardez l’autre jambe à plat au sol.
- Ne verrouillez pas le genou ; une légère flexion suffit.
- Tirez les orteils vers vous pour un étirement plus fort.

### Nordic Curl (Cable Station) / Nordic curl (station à poulie)
`machine-nordic-curl` · also works: glutes, back

**EN, steps**
1. Kneel on the seat of a cable station facing away from the machine, heels hooked under the thigh pads.
2. Cross your arms on your chest and keep your body upright.
3. Lower your upper body forward slowly, keeping a straight line from knees to head.
4. When you can no longer control it, catch yourself with your hands on a step in front of you.
5. Pull with your hamstrings to come back up.

**EN, tips**
- Lower as slowly as you can.
- Keep your hips straight; do not bend at the waist.
- Place a step or box in front of you to catch yourself.

**FR, steps**
1. Mettez-vous à genoux sur le siège d’une station à poulie, dos à la machine, talons bloqués sous les boudins.
2. Croisez les bras sur la poitrine et gardez le corps droit.
3. Descendez lentement le buste vers l’avant, en gardant une ligne droite des genoux à la tête.
4. Quand vous ne contrôlez plus la descente, rattrapez-vous avec les mains sur une marche devant vous.
5. Tirez avec les ischio-jambiers pour remonter.

**FR, tips**
- Descendez le plus lentement possible.
- Gardez les hanches tendues ; ne vous pliez pas à la taille.
- Placez une marche ou une box devant vous pour vous rattraper.

### Kneeling Single-Leg Curl / Leg curl unilatéral à genoux
`kneeling-single-leg-curl` · also works: glutes

**EN, steps**
1. Start on all fours, hands under your shoulders and knees under your hips.
2. Stretch one leg straight back.
3. Bend that knee to bring your heel toward your glute.
4. Straighten the leg back out, then switch legs after your reps.

**EN, tips**
- Keep your back flat and your hips level.
- Move slowly and squeeze at the top.
- Add an ankle weight later for more challenge.

**FR, steps**
1. Placez-vous à quatre pattes, mains sous les épaules et genoux sous les hanches.
2. Tendez une jambe vers l’arrière.
3. Pliez ce genou pour amener le talon vers le fessier.
4. Tendez de nouveau la jambe, puis changez de côté après vos répétitions.

**FR, tips**
- Gardez le dos plat et le bassin à l’horizontale.
- Bougez lentement et contractez en haut du mouvement.
- Ajoutez plus tard un lest de cheville pour plus de difficulté.

### Kneeling Hamstring Stretch (Toe Up) / Étirement ischio-jambiers à genou (pointe levée)
`kneeling-hamstring-stretch` · also works: calves

**EN, steps**
1. Kneel on one knee and stretch the other leg straight in front of you, heel on the floor and toes up.
2. Keep your back long and hinge forward at the hips.
3. Reach for your front foot with both hands.
4. Hold for 20–30 seconds, then switch legs.

**EN, tips**
- Put a cushion under your back knee.
- Reach only as far as is comfortable.
- Lead with your chest, not your head.

**FR, steps**
1. Mettez un genou au sol et tendez l’autre jambe devant vous, talon au sol et pointe levée.
2. Gardez le dos long et penchez-vous en avant à partir des hanches.
3. Allez chercher le pied avant avec les deux mains.
4. Tenez 20 à 30 secondes, puis changez de jambe.

**FR, tips**
- Placez un coussin sous le genou arrière.
- Allez seulement aussi loin que c’est confortable.
- Avancez la poitrine, pas la tête.

### Stability Ball Leg Curl / Leg curl sur ballon
`stability-ball-leg-curl` · also works: glutes, abs, calves

**EN, steps**
1. Lie on your back with your heels on a stability ball and your arms on the floor.
2. Lift your hips so your body forms a straight line.
3. Bend your knees to roll the ball toward your glutes.
4. Straighten your legs slowly to roll it back out, keeping your hips up.

**EN, tips**
- Press your arms into the floor for balance.
- Do not let your hips drop between reps.
- Start with a few slow reps.

**FR, steps**
1. Allongez-vous sur le dos, talons sur un ballon de gym, bras au sol.
2. Levez le bassin pour que le corps forme une ligne droite.
3. Pliez les genoux pour rouler le ballon vers les fessiers.
4. Tendez lentement les jambes pour le ramener, en gardant le bassin levé.

**FR, tips**
- Appuyez les bras au sol pour l’équilibre.
- Ne laissez pas le bassin redescendre entre les répétitions.
- Commencez par quelques répétitions lentes.

### Kneeling Leg Curl Machine / Leg curl à genou à la machine
`kneeling-leg-curl-machine` · also works: calves

**EN, steps**
1. Place one knee on the knee pad and your forearms on the arm pads.
2. Hook the back of your working ankle under the roller pad.
3. Curl your heel up toward your glute.
4. Lower slowly until the leg is almost straight, then switch legs.

**EN, tips**
- Keep your hips still; only the lower leg moves.
- Control the weight on the way down.
- Start light to learn the setup.

**FR, steps**
1. Posez un genou sur le coussin et les avant-bras sur les appuis.
2. Placez l’arrière de la cheville qui travaille sous le boudin.
3. Montez le talon vers le fessier.
4. Redescendez lentement jusqu’à avoir la jambe presque tendue, puis changez de jambe.

**FR, tips**
- Gardez les hanches fixes ; seule la jambe bouge.
- Contrôlez la charge à la descente.
- Commencez léger pour apprendre le réglage.

### Single-Leg Lying Leg Curl / Leg curl allongé unilatéral
`single-leg-lying-leg-curl` · also works: calves

**EN, steps**
1. Lie face down on the leg curl machine, knees just past the edge of the pad.
2. Hook one ankle under the roller pad and hold the handles.
3. Curl that heel up toward your glute.
4. Lower slowly until the leg is almost straight, then switch legs.

**EN, tips**
- Keep your hips pressed into the pad.
- Use a lighter weight than with both legs.
- Do not jerk the weight up.

**FR, steps**
1. Allongez-vous sur le ventre sur la machine à leg curl, genoux juste après le bord du coussin.
2. Placez une cheville sous le boudin et tenez les poignées.
3. Montez ce talon vers le fessier.
4. Redescendez lentement jusqu’à avoir la jambe presque tendue, puis changez de jambe.

**FR, tips**
- Gardez les hanches plaquées sur le coussin.
- Prenez une charge plus légère qu’à deux jambes.
- Ne donnez pas d’à-coups pour monter la charge.

### Seated Leg Curl / Leg curl assis
`seated-leg-curl` · also works: calves

**EN, steps**
1. Sit on the machine with the lower pad behind your ankles.
2. Lower the thigh pad so it holds your legs just above the knees.
3. Bend your knees to push the pad down and back under the seat.
4. Let your legs come back up slowly until they are almost straight.

**EN, tips**
- Line up your knees with the machine’s pivot.
- Keep your back against the seat.
- Control the return; do not let the weight pull your legs up.

**FR, steps**
1. Asseyez-vous sur la machine, le boudin du bas derrière les chevilles.
2. Abaissez le coussin de cuisse pour qu’il tienne vos jambes juste au-dessus des genoux.
3. Pliez les genoux pour pousser le boudin vers le bas et sous le siège.
4. Laissez remonter lentement les jambes jusqu’à ce qu’elles soient presque tendues.

**FR, tips**
- Alignez vos genoux avec l’axe de la machine.
- Gardez le dos contre le dossier.
- Contrôlez le retour ; ne laissez pas la charge remonter vos jambes.

### Single-Leg Seated Leg Curl / Leg curl assis unilatéral
`single-leg-seated-leg-curl` · also works: calves

**EN, steps**
1. Sit on the seated leg curl machine with one ankle on the lower pad.
2. Lower the thigh pad onto your legs, just above the knees.
3. Bend the working knee to push the pad down and back.
4. Let it come back up slowly, then switch legs.

**EN, tips**
- Use a lighter weight than with both legs.
- Keep your back against the seat.
- Do the same number of reps on each leg.

**FR, steps**
1. Asseyez-vous sur la machine à leg curl assis, une cheville sur le boudin du bas.
2. Abaissez le coussin de cuisse sur vos jambes, juste au-dessus des genoux.
3. Pliez le genou qui travaille pour pousser le boudin vers le bas et l’arrière.
4. Laissez-le remonter lentement, puis changez de jambe.

**FR, tips**
- Prenez une charge plus légère qu’à deux jambes.
- Gardez le dos contre le dossier.
- Faites le même nombre de répétitions de chaque côté.

### Nordic Curl / Nordic curl
`nordic-curl` · also works: glutes, calves

**EN, steps**
1. Kneel on a mat with your heels hooked under a sturdy support.
2. Keep your body upright, in a straight line from knees to head.
3. Lower your upper body forward as slowly as you can.
4. Catch yourself with your hands when you can no longer control it.
5. Push lightly off the floor and pull with your hamstrings to come back up.

**EN, tips**
- This is a hard exercise: a short, slow descent is a good start.
- Keep your hips straight; do not bend at the waist.
- Make sure the support under your heels cannot move.

**FR, steps**
1. Mettez-vous à genoux sur un tapis, talons bloqués sous un support solide.
2. Gardez le corps droit, en ligne des genoux à la tête.
3. Descendez le buste vers l’avant le plus lentement possible.
4. Rattrapez-vous avec les mains quand vous ne contrôlez plus la descente.
5. Poussez légèrement sur le sol et tirez avec les ischio-jambiers pour remonter.

**FR, tips**
- C’est un exercice difficile : une descente courte et lente est un bon début.
- Gardez les hanches tendues ; ne vous pliez pas à la taille.
- Vérifiez que le support sous vos talons ne peut pas bouger.

### Band-Assisted Nordic Curl / Nordic curl assisté avec élastique
`band-assisted-nordic-curl` · also works: glutes, back

**EN, steps**
1. Attach a band high behind you, such as on wall bars, and hold it behind your head or across your chest.
2. Kneel facing away from the anchor with your heels held down.
3. Lower your upper body forward slowly; the band helps hold you up.
4. Go as low as you can control.
5. Pull with your hamstrings to come back up.

**EN, tips**
- A thicker band gives more help.
- Keep your hips straight; do not bend at the waist.
- Check that the band is well attached before you start.

**FR, steps**
1. Fixez un élastique en hauteur derrière vous, par exemple à un espalier, et tenez-le derrière la tête ou sur la poitrine.
2. Mettez-vous à genoux dos au point d’ancrage, talons maintenus au sol.
3. Descendez lentement le buste vers l’avant ; l’élastique vous aide à vous retenir.
4. Descendez aussi bas que vous pouvez contrôler.
5. Tirez avec les ischio-jambiers pour remonter.

**FR, tips**
- Un élastique plus épais vous aide davantage.
- Gardez les hanches tendues ; ne vous pliez pas à la taille.
- Vérifiez que l’élastique est bien fixé avant de commencer.

### Mini-Band Standing Leg Curl / Leg curl debout avec mini-bande
`mini-band-leg-curl` · also works: glutes

**EN, steps**
1. Place a mini band around both ankles.
2. Stand tall, holding a wall or chair for balance if needed.
3. Bend one knee to bring your heel toward your glute.
4. Lower the foot slowly, then switch legs after your reps.

**EN, tips**
- Keep both knees side by side.
- Do not lean forward to lift higher.
- Move slowly to feel the band’s tension.

**FR, steps**
1. Placez une mini-bande autour des deux chevilles.
2. Tenez-vous droit, en vous tenant à un mur ou une chaise si besoin.
3. Pliez un genou pour amener le talon vers le fessier.
4. Redescendez lentement le pied, puis changez de jambe après vos répétitions.

**FR, tips**
- Gardez les deux genoux côte à côte.
- Ne vous penchez pas en avant pour monter plus haut.
- Bougez lentement pour sentir la tension de la bande.

### Hamstring Foam Roll / Rouleau de massage ischio-jambiers
`hamstring-foam-roll` · also works: none

**EN, steps**
1. Sit on the floor with a foam roller under the back of your thighs.
2. Place your hands on the floor behind you and lift your hips.
3. Roll slowly from just above the knees to just below the glutes.
4. Keep rolling for 30–60 seconds, pausing on tight spots.

**EN, tips**
- Cross one leg over the other to roll one side with more pressure.
- Do not roll on the back of the knee.
- Move slowly and keep breathing.

**FR, steps**
1. Asseyez-vous au sol avec un rouleau de massage sous l’arrière des cuisses.
2. Posez les mains au sol derrière vous et soulevez le bassin.
3. Roulez lentement de juste au-dessus des genoux jusqu’à juste sous les fessiers.
4. Continuez 30 à 60 secondes en marquant une pause sur les zones tendues.

**FR, tips**
- Croisez une jambe sur l’autre pour masser un côté avec plus de pression.
- Ne roulez pas sur l’arrière du genou.
- Bougez lentement et continuez à respirer.

### Seated Single-Leg Hamstring Stretch / Étirement ischio-jambiers assis unilatéral
`seated-hamstring-stretch` · also works: back, calves

**EN, steps**
1. Sit on the floor with one leg straight in front of you.
2. Bend the other leg and place its foot against the inside of the straight thigh.
3. Lean forward from the hips and reach for the foot of the straight leg.
4. Hold for 20–30 seconds, then switch legs.

**EN, tips**
- Hold your shin or ankle if you cannot reach your foot.
- Keep your back long rather than rounding it.
- Do not bounce.

**FR, steps**
1. Asseyez-vous au sol, une jambe tendue devant vous.
2. Pliez l’autre jambe et placez son pied contre l’intérieur de la cuisse tendue.
3. Penchez-vous en avant à partir des hanches et allez chercher le pied de la jambe tendue.
4. Tenez 20 à 30 secondes, puis changez de jambe.

**FR, tips**
- Tenez le tibia ou la cheville si vous n’atteignez pas le pied.
- Gardez le dos long plutôt que de l’arrondir.
- Ne faites pas de rebonds.

### Self-Assisted Nordic Curl / Nordic curl auto-assisté
`self-assisted-nordic-curl` · also works: glutes, calves

**EN, steps**
1. Kneel on a mat with your heels hooked under a sturdy support and a step in front of you.
2. Keep your body upright and your hands ready in front of your chest.
3. Lower your upper body forward slowly, keeping a straight line from knees to head.
4. Catch yourself with your hands on the step.
5. Push off the step with your hands as much as needed to come back up.

**EN, tips**
- Use your hands only as much as you need.
- Keep your hips straight; do not bend at the waist.
- A higher step makes it easier.

**FR, steps**
1. Mettez-vous à genoux sur un tapis, talons bloqués sous un support solide, une marche devant vous.
2. Gardez le corps droit et les mains prêtes devant la poitrine.
3. Descendez lentement le buste vers l’avant, en gardant une ligne droite des genoux à la tête.
4. Rattrapez-vous avec les mains sur la marche.
5. Poussez sur la marche avec les mains autant que nécessaire pour remonter.

**FR, tips**
- N’utilisez les mains que si nécessaire.
- Gardez les hanches tendues ; ne vous pliez pas à la taille.
- Une marche plus haute rend l’exercice plus facile.

### Single-Leg Stability Ball Bridge / Pont unilatéral sur ballon
`stability-ball-single-leg-bridge` · also works: glutes, abs

**EN, steps**
1. Lie on your back with one foot on a stability ball, knee bent, arms on the floor.
2. Raise the other leg straight up toward the ceiling.
3. Push through the foot on the ball to lift your hips.
4. Lower your hips slowly, then switch legs after your reps.

**EN, tips**
- Press your arms into the floor to keep the ball steady.
- Keep your hips level as they rise.
- Try the two-leg version first.

**FR, steps**
1. Allongez-vous sur le dos, un pied sur un ballon de gym, genou plié, bras au sol.
2. Levez l’autre jambe tendue vers le plafond.
3. Poussez sur le pied posé sur le ballon pour lever le bassin.
4. Redescendez lentement le bassin, puis changez de jambe après vos répétitions.

**FR, tips**
- Appuyez les bras au sol pour garder le ballon stable.
- Gardez le bassin à l’horizontale en montant.
- Essayez d’abord la version à deux jambes.

### Single-Leg Slider Leg Curl / Leg curl unilatéral glissé (serviette)
`single-leg-slider-curl` · also works: glutes, abs

**EN, steps**
1. Lie on your back with one heel on a towel or slider on a smooth floor, knee bent.
2. Lift the other foot off the floor.
3. Raise your hips so your body forms a straight line from shoulders to knee.
4. Slide the heel away until the leg is almost straight, keeping your hips up.
5. Pull the heel back toward you, then switch legs after your reps.

**EN, tips**
- Slide out slowly: that is the hardest part.
- Keep your hips level.
- Try the two-leg version first.

**FR, steps**
1. Allongez-vous sur le dos, un talon sur une serviette ou un disque glissant sur un sol lisse, genou plié.
2. Décollez l’autre pied du sol.
3. Levez le bassin pour que le corps forme une ligne droite des épaules au genou.
4. Faites glisser le talon jusqu’à avoir la jambe presque tendue, en gardant le bassin levé.
5. Ramenez le talon vers vous, puis changez de jambe après vos répétitions.

**FR, tips**
- Faites glisser lentement vers l’avant : c’est la partie la plus difficile.
- Gardez le bassin à l’horizontale.
- Essayez d’abord la version à deux jambes.

### Slider Leg Curl / Leg curl glissé (serviette)
`slider-leg-curl` · also works: glutes, abs

**EN, steps**
1. Lie on your back with both heels on towels or sliders on a smooth floor, knees bent.
2. Raise your hips so your body forms a straight line from shoulders to knees.
3. Slide your heels away until your legs are almost straight, keeping your hips up.
4. Pull your heels back toward your glutes.

**EN, tips**
- Do not let your hips drop as your legs straighten.
- Move slowly in both directions.
- Press your arms into the floor for balance.

**FR, steps**
1. Allongez-vous sur le dos, talons sur des serviettes ou des disques glissants sur un sol lisse, genoux pliés.
2. Levez le bassin pour que le corps forme une ligne droite des épaules aux genoux.
3. Faites glisser les talons jusqu’à avoir les jambes presque tendues, en gardant le bassin levé.
4. Ramenez les talons vers les fessiers.

**FR, tips**
- Ne laissez pas le bassin descendre quand les jambes se tendent.
- Bougez lentement dans les deux sens.
- Appuyez les bras au sol pour l’équilibre.

### Standing Hamstring and Calf Stretch (Strap) / Étirement ischio-jambiers et mollets debout (sangle)
`strap-hamstring-calf-stretch` · also works: calves, back

**EN, steps**
1. Stand on the middle of a band or strap and hold one end in each hand.
2. Keep your legs straight with a slight bend in the knees.
3. Hinge forward at the hips and let the strap pull you gently down.
4. Hold for 20–30 seconds, then stand up slowly.

**EN, tips**
- Shorten the strap for a stronger stretch.
- Keep your back long.
- Stop if you feel pain.

**FR, steps**
1. Placez-vous debout sur le milieu d’un élastique ou d’une sangle et tenez une extrémité dans chaque main.
2. Gardez les jambes tendues avec une légère flexion des genoux.
3. Penchez-vous en avant à partir des hanches et laissez la sangle vous tirer doucement vers le bas.
4. Tenez 20 à 30 secondes, puis redressez-vous lentement.

**FR, tips**
- Raccourcissez la sangle pour un étirement plus fort.
- Gardez le dos long.
- Arrêtez si vous ressentez une douleur.

### Standing Hamstring Stretch / Étirement ischio-jambiers debout
`standing-hamstring-stretch` · also works: calves, back

**EN, steps**
1. Stand tall with your feet hip-width apart.
2. Keep your knees straight or slightly bent.
3. Bend forward from the hips and reach your hands toward your toes.
4. Hold for 20–30 seconds, then roll up slowly.

**EN, tips**
- Go only as far as is comfortable.
- Let your head and arms hang relaxed.
- Do not bounce.

**FR, steps**
1. Tenez-vous droit, pieds écartés à largeur de hanches.
2. Gardez les genoux tendus ou légèrement fléchis.
3. Penchez-vous en avant à partir des hanches et tendez les mains vers vos orteils.
4. Tenez 20 à 30 secondes, puis redressez-vous lentement.

**FR, tips**
- Allez seulement aussi loin que c’est confortable.
- Laissez la tête et les bras pendre, relâchés.
- Ne faites pas de rebonds.

### Crossed-Leg Forward Fold / Flexion avant jambes croisées
`crossed-leg-forward-fold` · also works: calves, glutes, back

**EN, steps**
1. Stand tall and cross one leg in front of the other, feet close together.
2. Bend forward from the hips.
3. Hold your ankles or reach toward the floor.
4. Hold for 20–30 seconds, then roll up and cross the other leg in front.

**EN, tips**
- The stretch is strongest in the back leg.
- Bend your knees a little if your hands do not reach.
- Roll up slowly to avoid feeling dizzy.

**FR, steps**
1. Tenez-vous droit et croisez une jambe devant l’autre, pieds proches.
2. Penchez-vous en avant à partir des hanches.
3. Tenez vos chevilles ou allez vers le sol.
4. Tenez 20 à 30 secondes, puis redressez-vous et croisez l’autre jambe devant.

**FR, tips**
- L’étirement est plus fort dans la jambe arrière.
- Fléchissez un peu les genoux si vos mains n’atteignent pas.
- Redressez-vous lentement pour éviter les vertiges.

### Standing Single-Leg Curl (Wall) / Leg curl debout unilatéral (au mur)
`standing-bodyweight-leg-curl` · also works: glutes

**EN, steps**
1. Stand facing a wall with your hands on it for balance.
2. Shift your weight onto one leg.
3. Bend the other knee to bring your heel toward your glute.
4. Lower the foot slowly, then switch legs after your reps.

**EN, tips**
- Keep both knees side by side.
- Squeeze at the top for a second.
- Add an ankle weight later for more challenge.

**FR, steps**
1. Tenez-vous face à un mur, les mains posées dessus pour l’équilibre.
2. Transférez votre poids sur une jambe.
3. Pliez l’autre genou pour amener le talon vers le fessier.
4. Redescendez lentement le pied, puis changez de jambe après vos répétitions.

**FR, tips**
- Gardez les deux genoux côte à côte.
- Contractez une seconde en haut du mouvement.
- Ajoutez plus tard un lest de cheville pour plus de difficulté.

### Standing Hamstring Stretch (Heel Forward) / Étirement ischio-jambiers debout (talon devant)
`standing-toe-down-hamstring-stretch` · also works: calves, glutes

**EN, steps**
1. Stand and place one heel a small step in front of you, leg straight.
2. Bend your back knee slightly and put your hands on your hips.
3. Hinge forward from the hips, keeping your back flat.
4. Hold for 20–30 seconds, then switch legs.

**EN, tips**
- Push your hips back as you lean.
- Keep the front knee straight but not locked.
- Stop if you feel pain.

**FR, steps**
1. Tenez-vous debout et posez un talon un petit pas devant vous, jambe tendue.
2. Fléchissez légèrement le genou arrière et posez les mains sur les hanches.
3. Penchez-vous en avant à partir des hanches, dos plat.
4. Tenez 20 à 30 secondes, puis changez de jambe.

**FR, tips**
- Reculez les hanches en vous penchant.
- Gardez le genou avant tendu mais pas verrouillé.
- Arrêtez si vous ressentez une douleur.

### Suspension Hamstring Runner / Course ischio-jambiers en suspension
`suspension-hamstring-runner` · also works: glutes, abs

**EN, steps**
1. Lie on your back with both heels in the foot cradles of a suspension trainer, under the anchor.
2. Lift your hips so your body forms a straight line.
3. Pull one heel toward your glute while the other leg stays straight.
4. Switch legs in a steady running rhythm, keeping your hips up.

**EN, tips**
- Press your arms into the floor for balance.
- Do not let your hips drop.
- Start slowly, then speed up.

**FR, steps**
1. Allongez-vous sur le dos, les deux talons dans les sangles d’une sangle de suspension, sous le point d’ancrage.
2. Levez le bassin pour que le corps forme une ligne droite.
3. Ramenez un talon vers le fessier pendant que l’autre jambe reste tendue.
4. Alternez les jambes à un rythme régulier, comme en courant, en gardant le bassin levé.

**FR, tips**
- Appuyez les bras au sol pour l’équilibre.
- Ne laissez pas le bassin descendre.
- Commencez lentement, puis accélérez.

### Suspension Leg Curl / Leg curl en suspension
`suspension-leg-curl` · also works: glutes, abs

**EN, steps**
1. Lie on your back with both heels in the foot cradles of a suspension trainer, under the anchor.
2. Lift your hips off the floor.
3. Pull both heels toward your glutes, keeping your hips up.
4. Straighten your legs slowly back to the start.

**EN, tips**
- Keep your hips up the whole time.
- Press your arms into the floor for balance.
- Move slowly on the way back.

**FR, steps**
1. Allongez-vous sur le dos, les deux talons dans les sangles d’une sangle de suspension, sous le point d’ancrage.
2. Décollez le bassin du sol.
3. Ramenez les deux talons vers les fessiers, en gardant le bassin levé.
4. Tendez lentement les jambes pour revenir au départ.

**FR, tips**
- Gardez le bassin levé pendant tout le mouvement.
- Appuyez les bras au sol pour l’équilibre.
- Revenez lentement.

### Suspension Leg Curl (Hips Up) / Leg curl en suspension (bassin levé)
`suspension-straight-hip-leg-curl` · also works: glutes, abs

**EN, steps**
1. Lie on your back with both heels in the foot cradles of a suspension trainer, under the anchor.
2. Lift your hips so your body forms a straight line from shoulders to heels.
3. Bend your knees to pull your heels in while pushing your hips higher.
4. Straighten your legs slowly, keeping your hips up.

**EN, tips**
- Squeeze your glutes to keep your hips high.
- Do not let your hips sag between reps.
- Press your arms into the floor for balance.

**FR, steps**
1. Allongez-vous sur le dos, les deux talons dans les sangles d’une sangle de suspension, sous le point d’ancrage.
2. Levez le bassin pour que le corps forme une ligne droite des épaules aux talons.
3. Pliez les genoux pour ramener les talons tout en poussant le bassin plus haut.
4. Tendez lentement les jambes, en gardant le bassin levé.

**FR, tips**
- Contractez les fessiers pour garder le bassin haut.
- Ne laissez pas le bassin s’affaisser entre les répétitions.
- Appuyez les bras au sol pour l’équilibre.

## Glutes (27)

### Hip Thrust / Hip thrust
`hip-thrust` · also works: hamstrings, quadriceps

**EN, steps**
1. Sit on the floor with your upper back against a bench and a padded barbell over your hips.
2. Bend your knees and place your feet flat, hip-width apart.
3. Push through your heels to lift your hips until your body is straight from shoulders to knees.
4. Squeeze your glutes at the top, then lower your hips slowly.

**EN, tips**
- Do not arch your lower back at the top: stop when your hips are in line.
- Keep your chin slightly tucked and look forward.
- At the top, your shins should be roughly vertical: move your feet if not.

**FR, steps**
1. Asseyez-vous au sol, haut du dos contre un banc, barre protégée posée sur les hanches.
2. Pliez les genoux et posez les pieds à plat, écartés à la largeur des hanches.
3. Poussez dans les talons pour monter les hanches jusqu’à aligner épaules et genoux.
4. Serrez les fessiers en haut, puis redescendez lentement les hanches.

**FR, tips**
- Ne cambrez pas le bas du dos en haut : arrêtez-vous quand les hanches sont alignées.
- Gardez le menton légèrement rentré et le regard vers l’avant.
- En haut, les tibias doivent être à peu près verticaux : déplacez les pieds sinon.

### Glute Bridge / Pont fessier
`glute-bridge` · also works: hamstrings

**EN, steps**
1. Lie on your back, knees bent and feet flat on the floor, hip-width apart.
2. Place your arms by your sides.
3. Push through your heels to lift your hips until your body is straight from shoulders to knees.
4. Squeeze your glutes at the top, then lower slowly.

**EN, tips**
- Do not arch your lower back to lift higher.
- Keep your knees pointing forward, not falling in or out.
- Pause for a second at the top of each rep.

**FR, steps**
1. Allongez-vous sur le dos, genoux fléchis, pieds à plat au sol à la largeur des hanches.
2. Placez les bras le long du corps.
3. Poussez dans les talons pour monter les hanches jusqu’à aligner épaules et genoux.
4. Serrez les fessiers en haut, puis redescendez lentement.

**FR, tips**
- Ne cambrez pas le bas du dos pour monter plus haut.
- Gardez les genoux orientés vers l’avant, sans qu’ils rentrent ou s’ouvrent.
- Marquez une pause d’une seconde en haut de chaque répétition.

### Kettlebell Swing / Swing kettlebell
`kettlebell-swing` · also works: hamstrings, back, abs

**EN, steps**
1. Stand with feet a bit wider than your hips, holding the kettlebell with both hands.
2. Push your hips back and swing the kettlebell between your legs, back straight.
3. Drive your hips forward to swing the kettlebell up to about chest height.
4. Let it swing back down between your legs and repeat in a steady rhythm.

**EN, tips**
- The power comes from your hips, not from lifting with your arms.
- It is a hip hinge, not a squat: your knees bend only a little.
- Keep your back straight and clear space around you.

**FR, steps**
1. Placez les pieds un peu plus écartés que les hanches, kettlebell tenue à deux mains.
2. Reculez les hanches et faites passer la kettlebell entre les jambes, dos droit.
3. Projetez les hanches vers l’avant pour monter la kettlebell à hauteur de poitrine environ.
4. Laissez-la redescendre entre les jambes et enchaînez à un rythme régulier.

**FR, tips**
- La force vient des hanches, pas des bras qui soulèvent.
- C’est une bascule des hanches, pas un squat : les genoux plient peu.
- Gardez le dos droit et dégagez l’espace autour de vous.

### 45° Hyperextension (Arms Crossed) / Hyperextension à 45° (bras croisés)
`glute-hyperextension` · also works: hamstrings, back

**EN, steps**
1. Set the pad so it sits just below your hips, then hook your heels under the foot rollers.
2. Cross your arms over your chest.
3. Bend at the hips to lower your upper body toward the floor.
4. Squeeze your glutes to lift your body until it forms a straight line with your legs.

**EN, tips**
- Stop at a straight line: do not arch your lower back at the top.
- Move slowly, without swinging.
- Hold a weight plate on your chest only once the move feels easy.

**FR, steps**
1. Réglez le coussin juste sous les hanches, puis calez les talons sous les rouleaux.
2. Croisez les bras sur la poitrine.
3. Pliez les hanches pour descendre le buste vers le sol.
4. Serrez les fessiers pour remonter jusqu’à ce que le corps soit aligné avec les jambes.

**FR, tips**
- Arrêtez-vous corps aligné : ne cambrez pas le bas du dos en haut.
- Bougez lentement, sans élan.
- Tenez un disque contre la poitrine seulement quand le mouvement devient facile.

### Rack Pull / Rack pull
`rack-pull` · also works: back, hamstrings, forearms

**EN, steps**
1. Set the bar on the rack safety pins, at about knee height.
2. Stand close to the bar, feet hip-width apart, and grip it just outside your legs.
3. Keep your back flat and push your hips forward to stand up tall with the bar.
4. Lower the bar back to the pins with control.

**EN, tips**
- Keep the bar close to your legs the whole time.
- Do not lean back at the top: just stand tall.
- Do not round your back to reach the bar.

**FR, steps**
1. Placez la barre sur les sécurités du rack, à peu près à hauteur des genoux.
2. Placez-vous près de la barre, pieds à largeur de hanches, et saisissez-la juste à l’extérieur des jambes.
3. Gardez le dos plat et poussez les hanches vers l’avant pour vous redresser avec la barre.
4. Redescendez la barre sur les sécurités en contrôlant.

**FR, tips**
- Gardez la barre près des jambes pendant tout le mouvement.
- Ne vous penchez pas en arrière en haut : tenez-vous simplement droit.
- N’arrondissez pas le dos pour attraper la barre.

### Sumo Deadlift / Soulevé de terre sumo
`sumo-deadlift` · also works: quadriceps, hamstrings, back

**EN, steps**
1. Stand with your feet wide, toes turned out, the bar over the middle of your feet.
2. Bend your knees and hips and grip the bar with your hands inside your knees.
3. Flatten your back, then push the floor away to stand up with the bar.
4. Lower the bar to the floor by bending your hips and knees.

**EN, tips**
- Push your knees out in line with your toes.
- Keep the bar close to your body.
- Do not let your hips rise before the bar leaves the floor.

**FR, steps**
1. Placez les pieds écartés, pointes ouvertes, la barre au-dessus du milieu des pieds.
2. Pliez les genoux et les hanches et saisissez la barre, mains à l’intérieur des genoux.
3. Mettez le dos à plat, puis poussez dans le sol pour vous relever avec la barre.
4. Redescendez la barre au sol en pliant les hanches et les genoux.

**FR, tips**
- Poussez les genoux vers l’extérieur, dans l’axe des pointes de pied.
- Gardez la barre près du corps.
- Ne laissez pas les hanches monter avant que la barre quitte le sol.

### Cable Glute Kickback / Kickback fessier à la poulie
`cable-glute-kickback` · also works: hamstrings

**EN, steps**
1. Attach an ankle strap to the low pulley and put it on one ankle.
2. Face the machine, hold the frame and lean forward slightly.
3. Push your strapped leg straight back by squeezing your glute.
4. Bring the leg back slowly, then switch sides after your reps.

**EN, tips**
- Keep your back still: only the leg moves.
- Do not swing the leg up with momentum.
- Use a light weight and feel your glute work.

**FR, steps**
1. Fixez une sangle de cheville à la poulie basse et attachez-la à une cheville.
2. Placez-vous face à la machine, tenez le cadre et penchez-vous un peu en avant.
3. Poussez la jambe attachée vers l’arrière en serrant le fessier.
4. Ramenez la jambe lentement, puis changez de côté après vos répétitions.

**FR, tips**
- Gardez le dos immobile : seule la jambe bouge.
- Ne lancez pas la jambe avec de l’élan.
- Prenez une charge légère et sentez le fessier travailler.

### Cable Hip Abduction / Abduction à la poulie
`cable-hip-abduction` · also works: none

**EN, steps**
1. Attach an ankle strap to the low pulley and put it on the ankle farther from the machine.
2. Stand side-on to the machine and hold the frame for balance.
3. Lift your strapped leg out to the side, away from the machine.
4. Lower it slowly back, then switch sides after your reps.

**EN, tips**
- Keep your body upright: do not lean to lift higher.
- Keep your toes pointing forward.
- A small, controlled move is enough.

**FR, steps**
1. Fixez une sangle de cheville à la poulie basse et attachez-la à la cheville la plus éloignée de la machine.
2. Placez-vous de profil par rapport à la machine et tenez le cadre pour l’équilibre.
3. Levez la jambe attachée sur le côté, loin de la machine.
4. Redescendez-la lentement, puis changez de côté après vos répétitions.

**FR, tips**
- Gardez le buste droit : ne vous penchez pas pour monter plus haut.
- Gardez les pointes de pied vers l’avant.
- Un petit mouvement contrôlé suffit.

### Dumbbell Deadlift / Soulevé de terre haltères
`dumbbell-deadlift` · also works: hamstrings, quadriceps, back

**EN, steps**
1. Stand with your feet hip-width apart, a dumbbell on each side of your feet.
2. Bend your hips and knees and grab the dumbbells with a flat back.
3. Push through your feet to stand up tall.
4. Lower the dumbbells back to the floor by bending your hips and knees.

**EN, tips**
- Keep your chest up and your back flat.
- Keep the dumbbells close to your legs.
- Do not round your back to reach the floor.

**FR, steps**
1. Placez les pieds à largeur de hanches, un haltère de chaque côté des pieds.
2. Pliez les hanches et les genoux et saisissez les haltères, le dos plat.
3. Poussez sur les pieds pour vous redresser.
4. Reposez les haltères au sol en pliant les hanches et les genoux.

**FR, tips**
- Gardez la poitrine haute et le dos plat.
- Gardez les haltères près des jambes.
- N’arrondissez pas le dos pour atteindre le sol.

### Dumbbell Glute Bridge / Pont fessier haltère
`dumbbell-glute-bridge` · also works: hamstrings

**EN, steps**
1. Lie on your back, knees bent, feet flat on the floor.
2. Rest a dumbbell on your hips and hold it with both hands.
3. Push through your heels to lift your hips until your body forms a line from knees to shoulders.
4. Lower your hips slowly back to the floor.

**EN, tips**
- Squeeze your glutes for a second at the top.
- Do not arch your lower back to go higher.
- Start without weight to learn the move.

**FR, steps**
1. Allongez-vous sur le dos, genoux pliés, pieds à plat au sol.
2. Posez un haltère sur les hanches et tenez-le à deux mains.
3. Poussez sur les talons pour lever les hanches jusqu’à ce que le corps soit aligné des genoux aux épaules.
4. Redescendez lentement les hanches au sol.

**FR, tips**
- Serrez les fessiers une seconde en haut.
- Ne cambrez pas le bas du dos pour monter plus haut.
- Commencez sans charge pour apprendre le mouvement.

### Single-Leg Romanian Deadlift / Soulevé de terre roumain unilatéral
`single-leg-rdl` · also works: hamstrings, back

**EN, steps**
1. Stand on one leg with a dumbbell in the opposite hand, knee slightly bent.
2. Hinge at the hips and lean forward while your free leg goes straight back.
3. Lower the dumbbell until you feel a stretch at the back of your thigh.
4. Squeeze your glute to stand back up, then switch sides after your reps.

**EN, tips**
- Keep your back flat and your hips level.
- Hold a wall or a bench with your free hand if you lose balance.
- Go only as low as you can with a flat back.

**FR, steps**
1. Tenez-vous sur une jambe, un haltère dans la main opposée, genou légèrement plié.
2. Pliez les hanches et penchez-vous en avant pendant que la jambe libre part tout droit en arrière.
3. Descendez l’haltère jusqu’à sentir un étirement à l’arrière de la cuisse.
4. Serrez le fessier pour vous redresser, puis changez de côté après vos répétitions.

**FR, tips**
- Gardez le dos plat et les hanches à la même hauteur.
- Tenez un mur ou un banc avec la main libre si vous perdez l’équilibre.
- Descendez seulement aussi bas que possible avec le dos plat.

### Dumbbell Step-Up / Montée sur banc haltères
`dumbbell-step-up` · also works: quadriceps, hamstrings

**EN, steps**
1. Stand in front of a bench or sturdy chair with a dumbbell in each hand.
2. Place one whole foot on the bench.
3. Push through that foot to step up until you stand on the bench.
4. Step back down with control, then switch legs.

**EN, tips**
- Push with the top leg, not by jumping off the bottom one.
- Keep your front knee in line with your toes.
- Start with a low step and no weight.

**FR, steps**
1. Placez-vous devant un banc ou une chaise solide, un haltère dans chaque main.
2. Posez un pied entier sur le banc.
3. Poussez sur ce pied pour monter jusqu’à être debout sur le banc.
4. Redescendez en contrôlant, puis changez de jambe.

**FR, tips**
- Poussez avec la jambe du haut, sans sauter avec celle du bas.
- Gardez le genou avant dans l’axe des pointes de pied.
- Commencez avec une marche basse et sans charge.

### Dumbbell Stiff-Leg Deadlift / Soulevé de terre jambes tendues haltères
`dumbbell-stiff-leg-deadlift` · also works: hamstrings, back

**EN, steps**
1. Stand with your feet hip-width apart, a dumbbell in each hand in front of your thighs.
2. Keep your legs almost straight, with only a small bend in the knees.
3. Push your hips back and lower the dumbbells along your legs.
4. Stop when you feel a stretch at the back of your thighs, then stand back up.

**EN, tips**
- Keep your back flat the whole time.
- Keep the dumbbells close to your legs.
- Do not round your back to go lower.

**FR, steps**
1. Placez les pieds à largeur de hanches, un haltère dans chaque main devant les cuisses.
2. Gardez les jambes presque tendues, avec une légère flexion des genoux.
3. Poussez les hanches vers l’arrière et descendez les haltères le long des jambes.
4. Arrêtez-vous quand vous sentez un étirement à l’arrière des cuisses, puis remontez.

**FR, tips**
- Gardez le dos plat pendant tout le mouvement.
- Gardez les haltères près des jambes.
- N’arrondissez pas le dos pour descendre plus bas.

### Glute-Focused Bulgarian Split Squat / Squat bulgare orienté fessiers
`glute-bulgarian-split-squat` · also works: quadriceps, hamstrings

**EN, steps**
1. Stand about two big steps in front of a bench, facing away, a dumbbell in each hand.
2. Place the top of your back foot on the bench.
3. Lean your upper body slightly forward and bend your front knee to lower yourself.
4. Push through your front heel to stand back up, then switch legs.

**EN, tips**
- A longer step and a slight forward lean put more work on the glutes.
- Keep your front heel on the floor.
- Start with your body weight before adding dumbbells.

**FR, steps**
1. Placez-vous environ deux grands pas devant un banc, dos au banc, un haltère dans chaque main.
2. Posez le dessus du pied arrière sur le banc.
3. Penchez légèrement le buste en avant et pliez le genou avant pour descendre.
4. Poussez sur le talon avant pour remonter, puis changez de jambe.

**FR, tips**
- Un pas plus long et un buste un peu penché font davantage travailler les fessiers.
- Gardez le talon avant au sol.
- Commencez au poids du corps avant d’ajouter des haltères.

### 90/90 Hip Switch / Rotation de hanches 90/90
`hip-90-90-switch` · also works: abs

**EN, steps**
1. Sit on the floor with your knees bent and your feet wider than your hips, hands behind you.
2. Let both knees fall to one side, so each leg makes a right angle.
3. Lift both knees and rotate them slowly to the other side.
4. Keep switching from side to side at a slow pace.

**EN, tips**
- Sit tall and keep your chest up.
- Move slowly and only as far as feels comfortable.
- Lean on your hands if your hips feel tight.

**FR, steps**
1. Asseyez-vous au sol, genoux pliés, pieds plus écartés que les hanches, mains derrière vous.
2. Laissez tomber les deux genoux d’un côté, chaque jambe formant un angle droit.
3. Levez les deux genoux et faites-les pivoter lentement de l’autre côté.
4. Continuez à alterner d’un côté à l’autre, lentement.

**FR, tips**
- Asseyez-vous bien droit, poitrine haute.
- Bougez lentement et seulement jusqu’où c’est confortable.
- Appuyez-vous sur les mains si les hanches sont raides.

### Bodyweight Hip Thrust / Hip thrust au poids du corps
`bodyweight-hip-thrust` · also works: hamstrings, quadriceps

**EN, steps**
1. Sit on the floor with your upper back against the edge of a bench, knees bent, feet flat.
2. Rest your arms on the bench.
3. Push through your heels to lift your hips until your body is flat from knees to shoulders.
4. Lower your hips slowly toward the floor.

**EN, tips**
- Squeeze your glutes at the top for a second.
- Keep your chin tucked and look forward, not at the ceiling.
- Do not arch your lower back at the top.

**FR, steps**
1. Asseyez-vous au sol, le haut du dos contre le bord d’un banc, genoux pliés, pieds à plat.
2. Posez les bras sur le banc.
3. Poussez sur les talons pour lever les hanches jusqu’à ce que le corps soit aligné des genoux aux épaules.
4. Redescendez lentement les hanches vers le sol.

**FR, tips**
- Serrez les fessiers une seconde en haut.
- Gardez le menton rentré et regardez devant vous, pas le plafond.
- Ne cambrez pas le bas du dos en haut.

### Kneeling Hip Flexor Stretch / Étirement des fléchisseurs de hanche à genou
`kneeling-hip-flexor-stretch` · also works: quadriceps

**EN, steps**
1. Kneel on one knee, the other foot flat on the floor in front of you.
2. Put your hands on your front knee and stand tall.
3. Squeeze the glute of your back leg and shift your hips gently forward.
4. Hold for 20–30 seconds when you feel a stretch at the front of the back hip, then switch sides.

**EN, tips**
- Keep your upper body upright: do not lean forward.
- Put a towel under your back knee if the floor is hard.
- Breathe slowly and do not bounce.

**FR, steps**
1. Mettez-vous sur un genou, l’autre pied à plat au sol devant vous.
2. Posez les mains sur le genou avant et redressez le buste.
3. Serrez le fessier de la jambe arrière et avancez doucement les hanches.
4. Tenez 20 à 30 secondes quand vous sentez un étirement à l’avant de la hanche arrière, puis changez de côté.

**FR, tips**
- Gardez le buste droit : ne vous penchez pas en avant.
- Placez une serviette sous le genou arrière si le sol est dur.
- Respirez lentement et ne faites pas de rebonds.

### Reverse Hack Squat / Hack squat inversé
`reverse-hack-squat` · also works: quadriceps, hamstrings

**EN, steps**
1. Stand on the platform facing the machine, with your chest against the pad and the shoulder pads on top of your shoulders.
2. Place your feet shoulder-width apart and release the safety handles.
3. Bend your knees and push your hips back to lower yourself.
4. Push through your heels to stand back up.

**EN, tips**
- Keep your chest against the pad the whole time.
- Go only as low as you can without your back rounding.
- Lock the safety handles before stepping off.

**FR, steps**
1. Placez-vous sur la plateforme face à la machine, poitrine contre le coussin, épaules sous les appuis.
2. Placez les pieds à largeur d’épaules et débloquez les sécurités.
3. Pliez les genoux et poussez les hanches vers l’arrière pour descendre.
4. Poussez sur les talons pour remonter.

**FR, tips**
- Gardez la poitrine contre le coussin pendant tout le mouvement.
- Descendez seulement tant que le dos ne s’arrondit pas.
- Remettez les sécurités avant de descendre de la machine.

### Machine Hip Thrust / Hip thrust à la machine
`machine-hip-thrust` · also works: hamstrings

**EN, steps**
1. Sit on the machine with your upper back against the back pad and the hip pad across your hips.
2. Place your feet flat on the platform, knees bent.
3. Push through your heels to lift your hips until your body is flat from knees to shoulders.
4. Lower your hips slowly back down.

**EN, tips**
- Squeeze your glutes at the top for a second.
- Keep your chin tucked.
- Do not arch your lower back to push higher.

**FR, steps**
1. Installez-vous sur la machine, le haut du dos contre le dossier et le coussin en travers des hanches.
2. Posez les pieds à plat sur la plateforme, genoux pliés.
3. Poussez sur les talons pour lever les hanches jusqu’à ce que le corps soit aligné des genoux aux épaules.
4. Redescendez lentement les hanches.

**FR, tips**
- Serrez les fessiers une seconde en haut.
- Gardez le menton rentré.
- Ne cambrez pas le bas du dos pour monter plus haut.

### Hip Abduction Machine / Abduction à la machine
`hip-abduction-machine` · also works: none

**EN, steps**
1. Sit on the machine with your back against the pad and the pads on the outside of your knees.
2. Hold the handles at your sides.
3. Push your knees out to the sides as far as is comfortable.
4. Let your knees come back together slowly.

**EN, tips**
- Control the return: do not let the weights slam.
- Keep your back against the pad.
- Start with a light weight.

**FR, steps**
1. Asseyez-vous sur la machine, dos contre le dossier, coussins contre l’extérieur des genoux.
2. Tenez les poignées sur les côtés.
3. Écartez les genoux aussi loin que c’est confortable.
4. Laissez les genoux revenir lentement l’un vers l’autre.

**FR, tips**
- Contrôlez le retour : ne laissez pas les charges claquer.
- Gardez le dos contre le dossier.
- Commencez avec une charge légère.

### Hip Adduction Machine (Inner Thigh) / Adduction à la machine (intérieur des cuisses)
`hip-adduction-machine` · also works: none

**EN, steps**
1. Sit on the machine with your back against the pad and the pads on the inside of your knees.
2. Set the starting width so your legs are open but comfortable.
3. Squeeze your knees together.
4. Let your legs open again slowly.

**EN, tips**
- Do not set the starting width too wide.
- Move slowly in both directions.
- Keep your back against the pad.

**FR, steps**
1. Asseyez-vous sur la machine, dos contre le dossier, coussins contre l’intérieur des genoux.
2. Réglez l’écart de départ pour avoir les jambes ouvertes mais à l’aise.
3. Serrez les genoux l’un vers l’autre.
4. Laissez les jambes s’ouvrir à nouveau lentement.

**FR, tips**
- Ne réglez pas un écart de départ trop grand.
- Bougez lentement dans les deux sens.
- Gardez le dos contre le dossier.

### Standing Glute Kickback Machine / Kickback fessier debout à la machine
`machine-glute-kickback` · also works: hamstrings

**EN, steps**
1. Stand on the platform, hold the handles and rest your chest or forearms on the pad.
2. Place the foot of your working leg against the foot pad behind you.
3. Push the pad back and up by squeezing your glute.
4. Let it return slowly, then switch legs after your reps.

**EN, tips**
- Keep your back still: only your leg moves.
- Do not arch your lower back at the end of the move.
- Use a light weight and a controlled pace.

**FR, steps**
1. Montez sur la plateforme, tenez les poignées et appuyez la poitrine ou les avant-bras sur le coussin.
2. Placez le pied de la jambe qui travaille contre l’appui derrière vous.
3. Poussez l’appui vers l’arrière et vers le haut en serrant le fessier.
4. Laissez-le revenir lentement, puis changez de jambe après vos répétitions.

**FR, tips**
- Gardez le dos immobile : seule la jambe bouge.
- Ne cambrez pas le bas du dos en fin de mouvement.
- Prenez une charge légère et un rythme contrôlé.

### Rounded-Back Extension / Extension dos rond
`rounded-back-extension` · also works: hamstrings, back

**EN, steps**
1. Set the pad just below your hips on the 45° bench and hook your heels under the rollers.
2. Cross your arms over your chest and let your upper back round slightly.
3. Bend at the hips to lower your upper body, keeping that gentle rounding.
4. Squeeze your glutes to lift back up until your hips are straight.

**EN, tips**
- Think of pushing your hips into the pad, not lifting with your lower back.
- Keep the move slow and controlled.
- Do not arch your lower back at the top.

**FR, steps**
1. Réglez le coussin juste sous les hanches sur le banc à 45° et calez les talons sous les rouleaux.
2. Croisez les bras sur la poitrine et laissez le haut du dos s’arrondir légèrement.
3. Pliez les hanches pour descendre le buste en gardant ce léger arrondi.
4. Serrez les fessiers pour remonter jusqu’à ce que les hanches soient tendues.

**FR, tips**
- Pensez à pousser les hanches contre le coussin, pas à remonter avec le bas du dos.
- Gardez un mouvement lent et contrôlé.
- Ne cambrez pas le bas du dos en haut.

### Bodyweight Single-Leg Deadlift / Soulevé de terre unilatéral au poids du corps
`bodyweight-single-leg-deadlift` · also works: hamstrings, back

**EN, steps**
1. Stand on one leg with the knee slightly bent, arms by your sides.
2. Hinge at the hips and lean forward while your free leg goes straight back.
3. Reach your hands toward the floor until you feel a stretch at the back of your thigh.
4. Squeeze your glute to stand back up, then switch sides after your reps.

**EN, tips**
- Keep your hips level, without opening to the side.
- Hold a wall with one hand if you lose balance.
- Move slowly: balance matters more than depth.

**FR, steps**
1. Tenez-vous sur une jambe, genou légèrement plié, bras le long du corps.
2. Pliez les hanches et penchez-vous en avant pendant que la jambe libre part tout droit en arrière.
3. Tendez les mains vers le sol jusqu’à sentir un étirement à l’arrière de la cuisse.
4. Serrez le fessier pour vous redresser, puis changez de côté après vos répétitions.

**FR, tips**
- Gardez les hanches à la même hauteur, sans les ouvrir sur le côté.
- Tenez un mur d’une main si vous perdez l’équilibre.
- Bougez lentement : l’équilibre compte plus que l’amplitude.

### Smith Machine Deadlift / Soulevé de terre à la Smith
`smith-deadlift` · also works: hamstrings, back, quadriceps

**EN, steps**
1. Set the Smith bar low, then stand with your feet hip-width apart and the bar over the middle of your feet.
2. Bend your hips and knees and grip the bar just outside your legs.
3. Flatten your back and push through your feet to stand up tall.
4. Lower the bar by pushing your hips back and bending your knees.

**EN, tips**
- Keep your back flat the whole time.
- Rotate the bar to lock it on the hooks when you finish.
- Do not lean back at the top.

**FR, steps**
1. Réglez la barre de la Smith en bas, puis placez les pieds à largeur de hanches, la barre au-dessus du milieu des pieds.
2. Pliez les hanches et les genoux et saisissez la barre juste à l’extérieur des jambes.
3. Mettez le dos à plat et poussez sur les pieds pour vous redresser.
4. Redescendez la barre en reculant les hanches et en pliant les genoux.

**FR, tips**
- Gardez le dos plat pendant tout le mouvement.
- Tournez la barre pour l’accrocher aux crochets à la fin.
- Ne vous penchez pas en arrière en haut.

### Smith Machine Hip Thrust / Hip thrust à la Smith
`smith-hip-thrust` · also works: hamstrings

**EN, steps**
1. Sit on the floor with your upper back against a bench and the Smith bar over your hips, with a pad on it.
2. Bend your knees and place your feet flat on the floor.
3. Unhook the bar and push through your heels to lift your hips until your body is flat from knees to shoulders.
4. Lower your hips slowly, then hook the bar again when you finish.

**EN, tips**
- Use a bar pad so the bar does not press into your hips.
- Squeeze your glutes at the top for a second.
- Do not arch your lower back to go higher.

**FR, steps**
1. Asseyez-vous au sol, le haut du dos contre un banc, la barre de la Smith au-dessus des hanches, avec un coussin.
2. Pliez les genoux et posez les pieds à plat au sol.
3. Décrochez la barre et poussez sur les talons pour lever les hanches jusqu’à ce que le corps soit aligné des genoux aux épaules.
4. Redescendez lentement les hanches, puis raccrochez la barre à la fin.

**FR, tips**
- Utilisez un coussin de barre pour qu’elle n’appuie pas sur les hanches.
- Serrez les fessiers une seconde en haut.
- Ne cambrez pas le bas du dos pour monter plus haut.

### Smith Machine Stiff-Leg Deadlift / Soulevé de terre jambes tendues à la Smith
`smith-stiff-leg-deadlift` · also works: hamstrings, back

**EN, steps**
1. Stand tall holding the Smith bar in front of your thighs, feet hip-width apart.
2. Keep your legs almost straight, with only a small bend in the knees.
3. Push your hips back and lower the bar along your legs.
4. Stop when you feel a stretch at the back of your thighs, then stand back up.

**EN, tips**
- Keep your back flat the whole time.
- Go only as low as your back stays flat.
- Hook the bar back on when you finish.

**FR, steps**
1. Tenez-vous droit en tenant la barre de la Smith devant les cuisses, pieds à largeur de hanches.
2. Gardez les jambes presque tendues, avec une légère flexion des genoux.
3. Poussez les hanches vers l’arrière et descendez la barre le long des jambes.
4. Arrêtez-vous quand vous sentez un étirement à l’arrière des cuisses, puis remontez.

**FR, tips**
- Gardez le dos plat pendant tout le mouvement.
- Descendez seulement tant que le dos reste plat.
- Raccrochez la barre à la fin.

## Calves (3)

### Standing Calf Raise / Mollets debout
`standing-calf-raise` · also works: none

**EN, steps**
1. Stand in the machine with the pads on your shoulders and the balls of your feet on the step.
2. Let your heels drop slowly below the step.
3. Push up onto your toes as high as you can.
4. Pause briefly at the top, then lower slowly.

**EN, tips**
- Use the full range: low stretch at the bottom, high at the top.
- Keep your knees straight but not locked.
- Do not bounce at the bottom.

**FR, steps**
1. Placez-vous dans la machine, épaules sous les appuis, avant des pieds sur la marche.
2. Laissez descendre lentement les talons sous la marche.
3. Montez sur la pointe des pieds le plus haut possible.
4. Marquez une courte pause en haut, puis redescendez lentement.

**FR, tips**
- Utilisez toute l’amplitude : bien bas en bas, bien haut en haut.
- Gardez les genoux tendus sans les verrouiller.
- Ne rebondissez pas en bas du mouvement.

### Seated Calf Raise / Mollets assis
`seated-calf-raise` · also works: none

**EN, steps**
1. Sit in the machine with the pad on your lower thighs and the balls of your feet on the step.
2. Release the safety lever and let your heels drop slowly.
3. Push up onto your toes as high as you can.
4. Pause briefly at the top, then lower slowly.

**EN, tips**
- Move slowly through the full range instead of bouncing.
- Keep your feet pointing straight ahead.
- Put the safety lever back before getting out.

**FR, steps**
1. Asseyez-vous dans la machine, appui sur le bas des cuisses, avant des pieds sur la marche.
2. Débloquez la sécurité et laissez descendre lentement les talons.
3. Montez sur la pointe des pieds le plus haut possible.
4. Marquez une courte pause en haut, puis redescendez lentement.

**FR, tips**
- Bougez lentement sur toute l’amplitude au lieu de rebondir.
- Gardez les pieds orientés droit devant.
- Remettez la sécurité avant de sortir de la machine.

### Bodyweight Calf Raise / Mollets debout au poids du corps
`bodyweight-calf-raise` · also works: none

**EN, steps**
1. Stand tall with your feet hip-width apart, holding a wall or chair for balance.
2. Push up onto your toes as high as you can.
3. Pause briefly at the top.
4. Lower your heels slowly back to the floor.

**EN, tips**
- Do not bounce: control every rep.
- Keep your weight on the balls of your feet, not the outer edges.
- Stand on a step and let your heels drop below it to make it harder.

**FR, steps**
1. Tenez-vous droit, pieds à la largeur des hanches, en vous tenant à un mur ou une chaise.
2. Montez sur la pointe des pieds le plus haut possible.
3. Marquez une courte pause en haut.
4. Redescendez lentement les talons au sol.

**FR, tips**
- Ne rebondissez pas : contrôlez chaque répétition.
- Gardez le poids sur l’avant du pied, pas sur les bords extérieurs.
- Placez-vous sur une marche et laissez descendre les talons pour augmenter la difficulté.

## Forearms (23)

### Wrist Curl / Curl poignets
`wrist-curl` · also works: none

**EN, steps**
1. Sit with your forearms resting on your thighs, a light dumbbell in each hand, palms up.
2. Let your wrists hang just past your knees.
3. Lower the dumbbells slowly by bending your wrists down.
4. Curl your wrists up as high as you can, then repeat.

**EN, tips**
- Only your wrists move: keep your forearms on your thighs.
- Use a light weight and move slowly.
- Do not let the dumbbell roll out of your fingers.

**FR, steps**
1. Asseyez-vous, avant-bras posés sur les cuisses, un haltère léger dans chaque main, paumes vers le haut.
2. Laissez les poignets dépasser juste au-delà des genoux.
3. Descendez lentement les haltères en fléchissant les poignets vers le bas.
4. Enroulez les poignets vers le haut le plus possible, puis recommencez.

**FR, tips**
- Seuls les poignets bougent : gardez les avant-bras sur les cuisses.
- Prenez une charge légère et bougez lentement.
- Ne laissez pas l’haltère rouler hors de vos doigts.

### Farmer's Walk / Marche du fermier
`farmers-walk` · also works: shoulders, abs, back

**EN, steps**
1. Stand between two dumbbells, bend your knees and pick them up with a straight back.
2. Stand tall, arms by your sides, shoulders back.
3. Walk forward with short, steady steps.
4. Stop, then put the dumbbells down by bending your knees.

**EN, tips**
- Grip the handles firmly and keep your wrists straight.
- Do not lean to one side: stay upright.
- Clear the path before you start walking.

**FR, steps**
1. Placez-vous entre deux haltères, pliez les genoux et saisissez-les dos droit.
2. Tenez-vous droit, bras le long du corps, épaules en arrière.
3. Marchez vers l’avant à petits pas réguliers.
4. Arrêtez-vous, puis reposez les haltères en pliant les genoux.

**FR, tips**
- Serrez fermement les poignées et gardez les poignets droits.
- Ne penchez pas d’un côté : restez bien droit.
- Dégagez le passage avant de commencer à marcher.

### Behind-the-Back Barbell Finger Curl / Curl des doigts barre derrière le dos
`behind-back-finger-curl` · also works: none

**EN, steps**
1. Stand tall with a barbell behind your back, palms facing back, arms straight.
2. Let the bar roll down from your palms to your fingertips.
3. Curl your fingers to roll the bar back into your palms.
4. Squeeze your grip at the top, then repeat.

**EN, tips**
- Keep your arms still: only your fingers move.
- Start light so the bar does not slip out of your fingers.
- Move slowly in both directions.

**FR, steps**
1. Tenez-vous droit avec une barre derrière le dos, paumes vers l’arrière, bras tendus.
2. Laissez la barre rouler de vos paumes jusqu’au bout des doigts.
3. Fermez les doigts pour ramener la barre dans les paumes.
4. Serrez fort en haut, puis recommencez.

**FR, tips**
- Gardez les bras immobiles : seuls les doigts bougent.
- Commencez léger pour que la barre ne glisse pas des doigts.
- Bougez lentement dans les deux sens.

### Barbell Reverse Wrist Curl (Over Bench) / Curl poignets inversé barre (sur banc)
`over-bench-barbell-reverse-wrist-curl` · also works: none

**EN, steps**
1. Kneel beside a flat bench and rest your forearms on it, hands past the edge.
2. Hold a barbell with an overhand grip, palms facing down.
3. Let your hands drop slowly toward the floor.
4. Lift the back of your hands up as high as you can, then lower slowly.

**EN, tips**
- Keep your forearms flat on the bench the whole time.
- Use a light weight: this move is much harder than a normal wrist curl.
- Do not swing the bar up.

**FR, steps**
1. Agenouillez-vous à côté d’un banc plat et posez les avant-bras dessus, mains dans le vide.
2. Tenez une barre en pronation, paumes vers le bas.
3. Laissez descendre les mains lentement vers le sol.
4. Levez le dos des mains le plus haut possible, puis redescendez lentement.

**FR, tips**
- Gardez les avant-bras à plat sur le banc tout le long.
- Prenez une charge légère : ce mouvement est bien plus difficile que le curl poignets classique.
- Ne lancez pas la barre vers le haut.

### Barbell Wrist Curl (Over Bench) / Curl poignets barre (sur banc)
`over-bench-barbell-wrist-curl` · also works: none

**EN, steps**
1. Kneel beside a flat bench and rest your forearms on it, hands past the edge.
2. Hold a barbell with an underhand grip, palms facing up.
3. Let your hands bend down slowly toward the floor.
4. Curl your wrists up as high as you can, then lower slowly.

**EN, tips**
- Keep your forearms on the bench: only your wrists move.
- Use the full range, down and up.
- Do not lift your elbows to help the bar up.

**FR, steps**
1. Agenouillez-vous à côté d’un banc plat et posez les avant-bras dessus, mains dans le vide.
2. Tenez une barre en supination, paumes vers le haut.
3. Laissez les mains descendre lentement vers le sol.
4. Enroulez les poignets le plus haut possible, puis redescendez lentement.

**FR, tips**
- Gardez les avant-bras sur le banc : seuls les poignets bougent.
- Utilisez toute l’amplitude, en bas comme en haut.
- Ne soulevez pas les coudes pour aider la barre à monter.

### Seated Barbell Reverse Wrist Curl / Curl poignets inversé barre assis
`barbell-reverse-wrist-curl` · also works: none

**EN, steps**
1. Sit on a bench and hold a barbell with an overhand grip, palms facing down.
2. Rest your forearms on your thighs, wrists just past your knees.
3. Let your hands drop slowly toward the floor.
4. Lift the back of your hands up as high as you can, then lower slowly.

**EN, tips**
- Keep your forearms pressed on your thighs.
- Start with an empty or light bar.
- Do not rush the lowering part.

**FR, steps**
1. Asseyez-vous sur un banc et tenez une barre en pronation, paumes vers le bas.
2. Posez les avant-bras sur les cuisses, poignets juste au-delà des genoux.
3. Laissez descendre les mains lentement vers le sol.
4. Levez le dos des mains le plus haut possible, puis redescendez lentement.

**FR, tips**
- Gardez les avant-bras collés aux cuisses.
- Commencez avec une barre vide ou légère.
- Ne bâclez pas la descente.

### Reverse Barbell Curl / Curl inversé barre
`reverse-curl` · also works: biceps

**EN, steps**
1. Stand tall and hold a barbell with an overhand grip, palms facing down, hands shoulder-width apart.
2. Let the bar hang at your thighs with your arms straight.
3. Bend your elbows to lift the bar up to your chest.
4. Lower it slowly until your arms are straight again.

**EN, tips**
- Keep your elbows close to your sides.
- Keep your wrists straight, in line with your forearms.
- Do not swing your back to lift the bar.

**FR, steps**
1. Tenez-vous droit et saisissez une barre en pronation, paumes vers le bas, mains à largeur d’épaules.
2. Laissez la barre contre les cuisses, bras tendus.
3. Pliez les coudes pour monter la barre jusqu’à la poitrine.
4. Redescendez lentement jusqu’à avoir les bras tendus.

**FR, tips**
- Gardez les coudes près du corps.
- Gardez les poignets droits, dans l’axe des avant-bras.
- Ne balancez pas le dos pour monter la barre.

### Behind-the-Back Barbell Wrist Curl / Curl poignets barre derrière le dos
`behind-back-wrist-curl` · also works: none

**EN, steps**
1. Stand tall with a barbell behind your back, palms facing back, arms straight.
2. Let your hands relax so the bar hangs in your fingers and palms.
3. Curl your wrists up and back to lift the bar.
4. Lower it slowly, then repeat.

**EN, tips**
- Keep your arms straight: only your wrists move.
- The movement is small, so focus on the squeeze at the top.
- Do not shrug your shoulders to lift the bar.

**FR, steps**
1. Tenez-vous droit avec une barre derrière le dos, paumes vers l’arrière, bras tendus.
2. Relâchez les mains pour que la barre pende dans vos doigts et vos paumes.
3. Enroulez les poignets vers le haut et l’arrière pour monter la barre.
4. Redescendez lentement, puis recommencez.

**FR, tips**
- Gardez les bras tendus : seuls les poignets bougent.
- Le mouvement est court, concentrez-vous sur la contraction en haut.
- Ne haussez pas les épaules pour monter la barre.

### Seated Barbell Wrist Curl / Curl poignets barre assis
`barbell-wrist-curl` · also works: none

**EN, steps**
1. Sit on a bench and hold a barbell with an underhand grip, palms facing up.
2. Rest your forearms on your thighs, wrists just past your knees.
3. Let your hands bend down slowly toward the floor.
4. Curl your wrists up as high as you can, then lower slowly.

**EN, tips**
- Keep your forearms pressed on your thighs.
- You can let the bar roll to your fingers at the bottom for a longer movement.
- Do not bounce the bar at the bottom.

**FR, steps**
1. Asseyez-vous sur un banc et tenez une barre en supination, paumes vers le haut.
2. Posez les avant-bras sur les cuisses, poignets juste au-delà des genoux.
3. Laissez les mains descendre lentement vers le sol.
4. Enroulez les poignets le plus haut possible, puis redescendez lentement.

**FR, tips**
- Gardez les avant-bras collés aux cuisses.
- Vous pouvez laisser la barre rouler jusqu’aux doigts en bas pour plus d’amplitude.
- Ne faites pas rebondir la barre en bas.

### Rope Hammer Curl / Curl marteau à la corde
`rope-hammer-curl` · also works: biceps

**EN, steps**
1. Attach a rope to the low pulley and hold one end in each hand, palms facing each other.
2. Stand tall facing the machine, arms straight, elbows at your sides.
3. Bend your elbows to pull the rope up toward your shoulders.
4. Lower it slowly until your arms are straight.

**EN, tips**
- Keep your elbows fixed at your sides.
- Keep your palms facing each other the whole time.
- Do not lean back to pull the weight up.

**FR, steps**
1. Fixez une corde à la poulie basse et tenez un bout dans chaque main, paumes face à face.
2. Tenez-vous droit face à la machine, bras tendus, coudes le long du corps.
3. Pliez les coudes pour monter la corde vers les épaules.
4. Redescendez lentement jusqu’à avoir les bras tendus.

**FR, tips**
- Gardez les coudes fixes le long du corps.
- Gardez les paumes face à face tout le long.
- Ne vous penchez pas en arrière pour monter la charge.

### Cable Reverse Wrist Curl / Curl poignets inversé à la poulie
`cable-reverse-wrist-curl` · also works: none

**EN, steps**
1. Attach a short bar to the low pulley and hold it with palms facing down.
2. Bend your elbows so your forearms are level with the floor, elbows at your sides.
3. Let your hands drop slowly.
4. Lift the back of your hands up as high as you can, then lower slowly.

**EN, tips**
- Keep your forearms still: only your wrists move.
- Use a light weight and a slow pace.
- Do not move your elbows to help.

**FR, steps**
1. Fixez une barre courte à la poulie basse et tenez-la paumes vers le bas.
2. Pliez les coudes pour avoir les avant-bras à l’horizontale, coudes le long du corps.
3. Laissez descendre les mains lentement.
4. Levez le dos des mains le plus haut possible, puis redescendez lentement.

**FR, tips**
- Gardez les avant-bras immobiles : seuls les poignets bougent.
- Prenez une charge légère et un rythme lent.
- Ne bougez pas les coudes pour aider.

### Standing Rope Pulldown / Tirage à la corde debout
`standing-rope-pulldown` · also works: triceps, back

**EN, steps**
1. Attach a rope to the high pulley and hold one end in each hand.
2. Stand facing the machine with your elbows bent and your hands near your face.
3. Pull the rope down by bending your wrists and squeezing the rope hard.
4. Let the rope go back up slowly, keeping a firm grip.

**EN, tips**
- Squeeze the rope as hard as you can on every rep.
- Keep your elbows mostly still.
- Do not use your body weight to pull the rope down.

**FR, steps**
1. Fixez une corde à la poulie haute et tenez un bout dans chaque main.
2. Placez-vous face à la machine, coudes pliés, mains près du visage.
3. Tirez la corde vers le bas en pliant les poignets et en serrant fort la corde.
4. Laissez remonter la corde lentement en gardant une prise ferme.

**FR, tips**
- Serrez la corde le plus fort possible à chaque répétition.
- Gardez les coudes presque immobiles.
- N’utilisez pas le poids du corps pour tirer la corde.

### Cable Wrist Curl / Curl poignets à la poulie
`cable-wrist-curl` · also works: none

**EN, steps**
1. Attach a short bar to the low pulley and hold it with palms facing up.
2. Bend your elbows so your forearms are level with the floor, elbows at your sides.
3. Let your hands bend down slowly.
4. Curl your wrists up as high as you can, then lower slowly.

**EN, tips**
- Keep your forearms still: only your wrists move.
- Pause briefly at the top.
- Do not bend your elbows: this is not a biceps curl.

**FR, steps**
1. Fixez une barre courte à la poulie basse et tenez-la paumes vers le haut.
2. Pliez les coudes pour avoir les avant-bras à l’horizontale, coudes le long du corps.
3. Laissez les mains descendre lentement.
4. Enroulez les poignets le plus haut possible, puis redescendez lentement.

**FR, tips**
- Gardez les avant-bras immobiles : seuls les poignets bougent.
- Marquez une courte pause en haut.
- Ne pliez pas les coudes : ce n’est pas un curl biceps.

### Behind-the-Back Dumbbell Finger Curl / Curl des doigts haltères derrière le dos
`dumbbell-behind-back-finger-curl` · also works: none

**EN, steps**
1. Stand tall with a dumbbell in each hand behind your back, palms facing back.
2. Let the dumbbells roll down from your palms to your fingertips.
3. Curl your fingers to roll them back into your palms.
4. Squeeze your grip at the top, then repeat.

**EN, tips**
- Keep your arms still: only your fingers move.
- Start light so the dumbbells do not slip.
- Move slowly in both directions.

**FR, steps**
1. Tenez-vous droit avec un haltère dans chaque main derrière le dos, paumes vers l’arrière.
2. Laissez les haltères rouler de vos paumes jusqu’au bout des doigts.
3. Fermez les doigts pour les ramener dans les paumes.
4. Serrez fort en haut, puis recommencez.

**FR, tips**
- Gardez les bras immobiles : seuls les doigts bougent.
- Commencez léger pour que les haltères ne glissent pas.
- Bougez lentement dans les deux sens.

### Seated Dumbbell Finger Curl / Curl des doigts haltères assis
`dumbbell-finger-curl` · also works: none

**EN, steps**
1. Sit on a bench with a dumbbell in each hand, palms facing up.
2. Rest your forearms on your thighs, wrists just past your knees.
3. Open your fingers slowly to let the dumbbells roll to your fingertips.
4. Close your fingers to roll them back into your palms, then repeat.

**EN, tips**
- Keep your forearms on your thighs.
- Use a light weight so you keep control.
- Do not let the dumbbells drop off your fingers.

**FR, steps**
1. Asseyez-vous sur un banc avec un haltère dans chaque main, paumes vers le haut.
2. Posez les avant-bras sur les cuisses, poignets juste au-delà des genoux.
3. Ouvrez lentement les doigts pour laisser les haltères rouler jusqu’au bout des doigts.
4. Refermez les doigts pour les ramener dans les paumes, puis recommencez.

**FR, tips**
- Gardez les avant-bras sur les cuisses.
- Prenez une charge légère pour garder le contrôle.
- Ne laissez pas les haltères tomber des doigts.

### One-Arm Reverse Wrist Curl / Curl poignet inversé unilatéral
`single-arm-reverse-wrist-curl` · also works: none

**EN, steps**
1. Sit on a bench with a dumbbell in one hand, palm facing down.
2. Rest that forearm on your thigh, wrist just past your knee.
3. Let your hand drop slowly toward the floor.
4. Lift the back of your hand up as high as you can, lower slowly, then switch hands.

**EN, tips**
- You can hold your forearm down with your free hand.
- Use a light dumbbell.
- Do not lift your forearm off your thigh.

**FR, steps**
1. Asseyez-vous sur un banc avec un haltère dans une main, paume vers le bas.
2. Posez cet avant-bras sur la cuisse, poignet juste au-delà du genou.
3. Laissez descendre la main lentement vers le sol.
4. Levez le dos de la main le plus haut possible, redescendez lentement, puis changez de main.

**FR, tips**
- Vous pouvez maintenir l’avant-bras avec la main libre.
- Prenez un haltère léger.
- Ne décollez pas l’avant-bras de la cuisse.

### Dumbbell Reverse Wrist Curl (Over Bench) / Curl poignets inversé haltères (sur banc)
`over-bench-reverse-wrist-curl` · also works: none

**EN, steps**
1. Kneel beside a flat bench and rest your forearms on it, hands past the edge.
2. Hold a dumbbell in each hand, palms facing down.
3. Let your hands drop slowly toward the floor.
4. Lift the back of your hands up as high as you can, then lower slowly.

**EN, tips**
- Keep your forearms flat on the bench.
- Use light dumbbells and a slow pace.
- Do not swing the dumbbells up.

**FR, steps**
1. Agenouillez-vous à côté d’un banc plat et posez les avant-bras dessus, mains dans le vide.
2. Tenez un haltère dans chaque main, paumes vers le bas.
3. Laissez descendre les mains lentement vers le sol.
4. Levez le dos des mains le plus haut possible, puis redescendez lentement.

**FR, tips**
- Gardez les avant-bras à plat sur le banc.
- Prenez des haltères légers et un rythme lent.
- Ne lancez pas les haltères vers le haut.

### Dumbbell Wrist Curl (Over Bench) / Curl poignets haltères (sur banc)
`over-bench-wrist-curl` · also works: none

**EN, steps**
1. Kneel beside a flat bench and rest your forearms on it, hands past the edge.
2. Hold a dumbbell in each hand, palms facing up.
3. Let your hands bend down slowly toward the floor.
4. Curl your wrists up as high as you can, then lower slowly.

**EN, tips**
- Keep your forearms on the bench: only your wrists move.
- Use the full range, down and up.
- Do not lift your elbows to help.

**FR, steps**
1. Agenouillez-vous à côté d’un banc plat et posez les avant-bras dessus, mains dans le vide.
2. Tenez un haltère dans chaque main, paumes vers le haut.
3. Laissez les mains descendre lentement vers le sol.
4. Enroulez les poignets le plus haut possible, puis redescendez lentement.

**FR, tips**
- Gardez les avant-bras sur le banc : seuls les poignets bougent.
- Utilisez toute l’amplitude, en bas comme en haut.
- Ne soulevez pas les coudes pour aider.

### Seated Dumbbell Reverse Wrist Curl / Curl poignets inversé haltères assis
`reverse-wrist-curl` · also works: none

**EN, steps**
1. Sit on a bench with a dumbbell in each hand, palms facing down.
2. Rest your forearms on your thighs, wrists just past your knees.
3. Let your hands drop slowly toward the floor.
4. Lift the back of your hands up as high as you can, then lower slowly.

**EN, tips**
- Keep your forearms pressed on your thighs.
- Start with light dumbbells.
- Do not rush the lowering part.

**FR, steps**
1. Asseyez-vous sur un banc avec un haltère dans chaque main, paumes vers le bas.
2. Posez les avant-bras sur les cuisses, poignets juste au-delà des genoux.
3. Laissez descendre les mains lentement vers le sol.
4. Levez le dos des mains le plus haut possible, puis redescendez lentement.

**FR, tips**
- Gardez les avant-bras collés aux cuisses.
- Commencez avec des haltères légers.
- Ne bâclez pas la descente.

### Forearm Pronation / Pronation de l’avant-bras
`forearm-pronation` · also works: none

**EN, steps**
1. Stand tall and bend one elbow to 90 degrees, elbow at your side.
2. Start with your palm facing up.
3. Turn your forearm so your palm faces down.
4. Turn it back slowly so your palm faces up, then switch arms.

**EN, tips**
- Keep your elbow still at your side: only your forearm turns.
- Move slowly and in control.
- Once it feels easy, hold a light dumbbell by one end.

**FR, steps**
1. Tenez-vous droit et pliez un coude à 90 degrés, coude le long du corps.
2. Commencez paume vers le haut.
3. Tournez l’avant-bras pour amener la paume vers le bas.
4. Revenez lentement paume vers le haut, puis changez de bras.

**FR, tips**
- Gardez le coude fixe le long du corps : seul l’avant-bras tourne.
- Bougez lentement et avec contrôle.
- Quand cela devient facile, tenez un haltère léger par une extrémité.

### Hand Gripper / Pince de préhension
`hand-gripper` · also works: none

**EN, steps**
1. Hold the hand gripper in one hand, handles across your palm and fingers.
2. Let your arm relax at your side or in front of you.
3. Squeeze the handles together as far as you can.
4. Open your hand slowly, then switch hands after your set.

**EN, tips**
- Pause for a second with the handles closed.
- Choose a gripper you can fully close.
- Do not let the handles snap open.

**FR, steps**
1. Tenez la pince dans une main, poignées dans la paume et les doigts.
2. Laissez le bras détendu le long du corps ou devant vous.
3. Serrez les poignées l’une contre l’autre le plus possible.
4. Rouvrez la main lentement, puis changez de main après votre série.

**FR, tips**
- Marquez une pause d’une seconde poignées fermées.
- Choisissez une pince que vous pouvez fermer complètement.
- Ne laissez pas les poignées se rouvrir d’un coup.

### Wrist Circles / Cercles de poignets
`wrist-circles` · also works: none

**EN, steps**
1. Stand tall and bend your elbows so your forearms point forward.
2. Relax your hands.
3. Turn your wrists in slow, wide circles.
4. Do about 10 circles one way, then 10 the other way.

**EN, tips**
- Keep your forearms still: only your hands move.
- Good as a warm-up before wrist or pressing work.
- Stop if you feel pain.

**FR, steps**
1. Tenez-vous droit et pliez les coudes pour que les avant-bras pointent vers l’avant.
2. Relâchez les mains.
3. Faites tourner les poignets en cercles lents et larges.
4. Faites environ 10 cercles dans un sens, puis 10 dans l’autre.

**FR, tips**
- Gardez les avant-bras immobiles : seules les mains bougent.
- Idéal en échauffement avant les poignets ou les développés.
- Arrêtez si vous ressentez une douleur.

### Wrist Roller / Rouleau de poignet
`wrist-roller` · also works: shoulders

**EN, steps**
1. Hold the wrist roller with both hands, palms facing down, arms straight in front of you.
2. Let the weight hang at the end of the rope near the floor.
3. Turn the handle with one wrist after the other to roll the rope up.
4. Once the weight reaches the handle, unroll it slowly the same way.

**EN, tips**
- Keep your arms straight and at shoulder height.
- Lower the weight slowly: do not let it drop.
- Start light: your shoulders tire quickly too.

**FR, steps**
1. Tenez le rouleau à deux mains, paumes vers le bas, bras tendus devant vous.
2. Laissez la charge pendre au bout de la corde près du sol.
3. Tournez la poignée en alternant les poignets pour enrouler la corde.
4. Quand la charge arrive à la poignée, déroulez lentement de la même façon.

**FR, tips**
- Gardez les bras tendus à hauteur d’épaules.
- Redescendez la charge lentement : ne la laissez pas tomber.
- Commencez léger : les épaules fatiguent vite aussi.

## Neck (37)

### Neck Flexion / Flexion de la nuque
`neck-flexion` · also works: none

**EN, steps**
1. Sit or stand tall with your shoulders relaxed.
2. Slowly lower your chin toward your chest.
3. Pause briefly without forcing the stretch.
4. Slowly bring your head back to a neutral position.

**EN, tips**
- Move very slowly and keep the range small and comfortable.
- Do not add weight or pull on your head with your hands.
- Stop if you feel pain or discomfort.

**FR, steps**
1. Asseyez-vous ou tenez-vous droit, épaules relâchées.
2. Descendez lentement le menton vers la poitrine.
3. Marquez une courte pause sans forcer.
4. Ramenez lentement la tête en position neutre.

**FR, tips**
- Bougez très lentement, sur une petite amplitude confortable.
- N’ajoutez pas de charge et ne tirez pas sur la tête avec les mains.
- Arrêtez-vous en cas de douleur ou de gêne.

### Neck Extension / Extension de la nuque
`neck-extension` · also works: none

**EN, steps**
1. Sit or stand tall with your shoulders relaxed and your chin level.
2. Slowly tilt your head back a little, looking slightly upward.
3. Pause briefly without forcing.
4. Slowly bring your head back to a neutral position.

**EN, tips**
- Keep the movement small: do not drop your head all the way back.
- Move very slowly, with no weight and no jerking.
- Stop if you feel pain, dizziness or discomfort.

**FR, steps**
1. Asseyez-vous ou tenez-vous droit, épaules relâchées, menton à l’horizontale.
2. Inclinez lentement la tête un peu vers l’arrière en regardant légèrement vers le haut.
3. Marquez une courte pause sans forcer.
4. Ramenez lentement la tête en position neutre.

**FR, tips**
- Gardez un petit mouvement : ne basculez pas la tête complètement en arrière.
- Bougez très lentement, sans charge et sans à-coups.
- Arrêtez-vous en cas de douleur, de vertige ou de gêne.

### Hand-Assisted Chin Tuck (Wall) / Rentrée du menton assistée (au mur)
`assisted-chin-tuck` · also works: none

**EN, steps**
1. Stand with your back and the back of your head against a wall.
2. Place one or two fingers on your chin.
3. Gently push your chin straight back, as if making a double chin, keeping your eyes level.
4. Hold for 3–5 seconds, then relax. Repeat for your reps.

**EN, tips**
- Do not tip your head up or down: it slides straight back.
- Move slowly and gently, and stop if you feel pain.

**FR, steps**
1. Tenez-vous dos au mur, l’arrière de la tête contre le mur.
2. Posez un ou deux doigts sur le menton.
3. Poussez doucement le menton vers l’arrière, comme pour faire un double menton, regard à l’horizontale.
4. Tenez 3 à 5 secondes, puis relâchez. Répétez pour vos répétitions.

**FR, tips**
- N’inclinez pas la tête vers le haut ou le bas : elle recule tout droit.
- Bougez lentement et doucement, et arrêtez-vous en cas de douleur.

### Neck Turn Stretch (Up and Down) / Étirement de la nuque en rotation (haut et bas)
`neck-turn-stretch` · also works: none

**EN, steps**
1. Stand tall with your arms relaxed by your sides.
2. Turn your head slowly to look over one shoulder.
3. From there, tip your chin gently down, hold a few seconds, then gently up and hold.
4. Come back to the centre and repeat on the other side.

**EN, tips**
- Keep your shoulders down and still.
- Move slowly and gently, and stop if you feel pain.

**FR, steps**
1. Tenez-vous droit, bras détendus le long du corps.
2. Tournez lentement la tête pour regarder par-dessus une épaule.
3. De là, baissez doucement le menton, tenez quelques secondes, puis levez-le doucement et tenez.
4. Revenez au centre et recommencez de l’autre côté.

**FR, tips**
- Gardez les épaules basses et immobiles.
- Bougez lentement et doucement, et arrêtez-vous en cas de douleur.

### Backward Neck Stretch / Étirement de la nuque vers l’arrière
`backward-neck-stretch` · also works: none

**EN, steps**
1. Stand tall with your arms relaxed by your sides.
2. Slowly tip your head back to look up at the ceiling.
3. Hold for 20–30 seconds when you feel a gentle stretch at the front of your neck.
4. Bring your head slowly back to the centre.

**EN, tips**
- Keep your mouth closed and your shoulders relaxed.
- Go only as far as feels comfortable.
- Move slowly and gently, and stop if you feel pain.

**FR, steps**
1. Tenez-vous droit, bras détendus le long du corps.
2. Basculez lentement la tête en arrière pour regarder le plafond.
3. Tenez 20 à 30 secondes quand vous sentez un léger étirement à l’avant du cou.
4. Ramenez lentement la tête au centre.

**FR, tips**
- Gardez la bouche fermée et les épaules détendues.
- Allez seulement jusqu’où c’est confortable.
- Bougez lentement et doucement, et arrêtez-vous en cas de douleur.

### Cable Neck Extension (Head Harness) / Extension de la nuque à la poulie (harnais)
`cable-neck-extension` · also works: shoulders

**EN, steps**
1. Put on a head harness and clip it to a cable set at head height.
2. Sit on a seat facing the pulley, feet flat and back straight.
3. Let the cable pull your head slightly forward, chin toward your chest.
4. Move your head slowly back until it is in line with your body, then return.

**EN, tips**
- Keep your upper body still: only your head moves.
- Start very light: the neck needs only a small load.
- Move slowly and gently, and stop if you feel pain.

**FR, steps**
1. Mettez un harnais de tête et accrochez-le à une poulie réglée à hauteur de tête.
2. Asseyez-vous face à la poulie, pieds à plat, dos droit.
3. Laissez le câble tirer légèrement la tête vers l’avant, menton vers la poitrine.
4. Ramenez lentement la tête en arrière jusqu’à l’alignement avec le corps, puis revenez.

**FR, tips**
- Gardez le buste immobile : seule la tête bouge.
- Commencez très léger : la nuque n’a besoin que d’une petite charge.
- Bougez lentement et doucement, et arrêtez-vous en cas de douleur.

### Cable Neck Flexion (Head Harness) / Flexion de la nuque à la poulie (harnais)
`cable-neck-flexion` · also works: shoulders

**EN, steps**
1. Put on a head harness and clip it to a cable set at head height.
2. Sit with your back to the pulley, feet flat and back straight.
3. Let the cable pull your head slightly back.
4. Bring your chin slowly toward your chest, then return with control.

**EN, tips**
- Keep your upper body still: only your head moves.
- Start very light: the neck needs only a small load.
- Move slowly and gently, and stop if you feel pain.

**FR, steps**
1. Mettez un harnais de tête et accrochez-le à une poulie réglée à hauteur de tête.
2. Asseyez-vous dos à la poulie, pieds à plat, dos droit.
3. Laissez le câble tirer légèrement la tête vers l’arrière.
4. Amenez lentement le menton vers la poitrine, puis revenez en contrôlant.

**FR, tips**
- Gardez le buste immobile : seule la tête bouge.
- Commencez très léger : la nuque n’a besoin que d’une petite charge.
- Bougez lentement et doucement, et arrêtez-vous en cas de douleur.

### Chin Tuck / Rentrée du menton
`chin-tuck` · also works: none

**EN, steps**
1. Stand tall with your arms relaxed and your eyes looking straight ahead.
2. Slide your chin straight back, as if making a double chin.
3. Hold for 3–5 seconds.
4. Relax and let your head come forward again. Repeat for your reps.

**EN, tips**
- Keep your eyes level: do not nod down.
- Move slowly and gently, and stop if you feel pain.

**FR, steps**
1. Tenez-vous droit, bras détendus, regard droit devant.
2. Reculez le menton tout droit, comme pour faire un double menton.
3. Tenez 3 à 5 secondes.
4. Relâchez et laissez la tête revenir. Répétez pour vos répétitions.

**FR, tips**
- Gardez le regard à l’horizontale : ne hochez pas la tête.
- Bougez lentement et doucement, et arrêtez-vous en cas de douleur.

### Wall Chin Tuck / Rentrée du menton au mur
`wall-chin-tuck` · also works: none

**EN, steps**
1. Stand with your heels a little away from a wall and your back against it.
2. Slide your chin straight back so the back of your head presses lightly into the wall.
3. Hold for 3–5 seconds.
4. Relax, then repeat for your reps.

**EN, tips**
- Keep your eyes level and your chin down slightly.
- Press gently, not hard.
- Move slowly and gently, and stop if you feel pain.

**FR, steps**
1. Tenez-vous dos au mur, talons légèrement décollés du mur.
2. Reculez le menton tout droit pour que l’arrière de la tête appuie légèrement contre le mur.
3. Tenez 3 à 5 secondes.
4. Relâchez, puis répétez pour vos répétitions.

**FR, tips**
- Gardez le regard à l’horizontale et le menton légèrement baissé.
- Appuyez doucement, pas fort.
- Bougez lentement et doucement, et arrêtez-vous en cas de douleur.

### Neck Extension and Tilt Stretch / Étirement de la nuque en extension et inclinaison
`neck-extension-tilt-stretch` · also works: none

**EN, steps**
1. Stand tall with your hands joined behind your back.
2. Tip your head slowly back.
3. Tilt it gently toward one shoulder, looking up and to the side.
4. Hold for 20–30 seconds, come back to the centre, then switch sides.

**EN, tips**
- Keep your shoulders down and relaxed.
- Go only as far as feels comfortable.
- Move slowly and gently, and stop if you feel pain.

**FR, steps**
1. Tenez-vous droit, mains jointes derrière le dos.
2. Basculez lentement la tête en arrière.
3. Inclinez-la doucement vers une épaule, en regardant en haut et sur le côté.
4. Tenez 20 à 30 secondes, revenez au centre, puis changez de côté.

**FR, tips**
- Gardez les épaules basses et détendues.
- Allez seulement jusqu’où c’est confortable.
- Bougez lentement et doucement, et arrêtez-vous en cas de douleur.

### Forward Neck Stretch / Étirement de la nuque vers l’avant
`forward-neck-stretch` · also works: none

**EN, steps**
1. Stand tall with your arms relaxed by your sides.
2. Slowly lower your chin toward your chest.
3. Hold for 20–30 seconds when you feel a gentle stretch at the back of your neck.
4. Lift your head slowly back to the centre.

**EN, tips**
- Let your head hang: do not push it down.
- Keep your shoulders relaxed.
- Move slowly and gently, and stop if you feel pain.

**FR, steps**
1. Tenez-vous droit, bras détendus le long du corps.
2. Baissez lentement le menton vers la poitrine.
3. Tenez 20 à 30 secondes quand vous sentez un léger étirement à l’arrière du cou.
4. Relevez lentement la tête au centre.

**FR, tips**
- Laissez pendre la tête : ne la poussez pas vers le bas.
- Gardez les épaules détendues.
- Bougez lentement et doucement, et arrêtez-vous en cas de douleur.

### Front and Back Neck Stretch / Étirement de la nuque avant-arrière
`front-back-neck-stretch` · also works: none

**EN, steps**
1. Stand tall and rest your hands lightly on your head.
2. Let your hands gently guide your chin toward your chest and hold for 20–30 seconds.
3. Lift your head slowly back to the centre.
4. Tip your head gently back to look up and hold for 20–30 seconds, then come back.

**EN, tips**
- Never pull hard on your head: a light touch is enough.
- Move slowly and gently, and stop if you feel pain.

**FR, steps**
1. Tenez-vous droit et posez légèrement les mains sur la tête.
2. Laissez les mains guider doucement le menton vers la poitrine et tenez 20 à 30 secondes.
3. Relevez lentement la tête au centre.
4. Basculez doucement la tête en arrière pour regarder en haut et tenez 20 à 30 secondes, puis revenez.

**FR, tips**
- Ne tirez jamais fort sur la tête : un léger appui suffit.
- Bougez lentement et doucement, et arrêtez-vous en cas de douleur.

### Lying Chin Tuck / Rentrée du menton allongé
`lying-chin-tuck` · also works: none

**EN, steps**
1. Lie on your back, knees bent, feet flat, arms by your sides.
2. Gently nod your chin in so the back of your head slides along the floor.
3. Hold for 3–5 seconds.
4. Relax, then repeat for your reps.

**EN, tips**
- Keep the back of your head on the floor: do not lift it.
- Move slowly and gently, and stop if you feel pain.

**FR, steps**
1. Allongez-vous sur le dos, genoux pliés, pieds à plat, bras le long du corps.
2. Rentrez doucement le menton pour que l’arrière de la tête glisse au sol.
3. Tenez 3 à 5 secondes.
4. Relâchez, puis répétez pour vos répétitions.

**FR, tips**
- Gardez l’arrière de la tête au sol : ne la soulevez pas.
- Bougez lentement et doucement, et arrêtez-vous en cas de douleur.

### Neck Circles / Cercles de la nuque
`neck-circles` · also works: none

**EN, steps**
1. Stand tall with your hands joined behind your back.
2. Lower your chin toward your chest.
3. Roll your head slowly toward one shoulder, then back through the centre to the other shoulder.
4. Make several slow half circles, then change direction.

**EN, tips**
- Stay in front: do not roll your head far back.
- Keep your shoulders still.
- Move slowly and gently, and stop if you feel pain.

**FR, steps**
1. Tenez-vous droit, mains jointes derrière le dos.
2. Baissez le menton vers la poitrine.
3. Roulez lentement la tête vers une épaule, puis repassez par le centre vers l’autre épaule.
4. Faites plusieurs demi-cercles lents, puis changez de sens.

**FR, tips**
- Restez vers l’avant : ne roulez pas la tête loin en arrière.
- Gardez les épaules immobiles.
- Bougez lentement et doucement, et arrêtez-vous en cas de douleur.

### Neck Extensor and Rotation Stretch / Étirement des extenseurs de la nuque en rotation
`neck-extensor-rotation-stretch` · also works: none

**EN, steps**
1. Stand tall and turn your head slightly toward one armpit.
2. Lower your chin as if looking at that armpit.
3. Place the hand of that side on the back of your head and let its weight add a light stretch.
4. Hold for 20–30 seconds, then switch sides.

**EN, tips**
- Never pull hard on your head: a light touch is enough.
- Keep the opposite shoulder down.
- Move slowly and gently, and stop if you feel pain.

**FR, steps**
1. Tenez-vous droit et tournez légèrement la tête vers une aisselle.
2. Baissez le menton comme pour regarder cette aisselle.
3. Posez la main de ce côté sur l’arrière de la tête et laissez son poids ajouter un léger étirement.
4. Tenez 20 à 30 secondes, puis changez de côté.

**FR, tips**
- Ne tirez jamais fort sur la tête : un léger appui suffit.
- Gardez l’épaule opposée basse.
- Bougez lentement et doucement, et arrêtez-vous en cas de douleur.

### Neck Flexor and Rotation Stretch / Étirement des fléchisseurs de la nuque en rotation
`neck-flexor-rotation-stretch` · also works: none

**EN, steps**
1. Stand tall and place one hand on top of your head.
2. Tip your head back slightly.
3. Turn your face up and away, toward the ceiling on the side of that hand.
4. Hold for 20–30 seconds when you feel a stretch at the front of your neck, then switch sides.

**EN, tips**
- Never pull hard on your head: a light touch is enough.
- Keep your shoulders down and relaxed.
- Move slowly and gently, and stop if you feel pain.

**FR, steps**
1. Tenez-vous droit et posez une main sur le haut de la tête.
2. Basculez légèrement la tête en arrière.
3. Tournez le visage vers le haut et sur le côté de cette main.
4. Tenez 20 à 30 secondes quand vous sentez un étirement à l’avant du cou, puis changez de côté.

**FR, tips**
- Ne tirez jamais fort sur la tête : un léger appui suffit.
- Gardez les épaules basses et détendues.
- Bougez lentement et doucement, et arrêtez-vous en cas de douleur.

### Neck Side Stretch (Hand Behind Back) / Étirement latéral de la nuque (main dans le dos)
`neck-side-stretch` · also works: none

**EN, steps**
1. Stand tall and place one hand behind your back.
2. Tilt your head slowly toward the other shoulder.
3. Hold for 20–30 seconds when you feel a stretch on the side of your neck.
4. Bring your head back to the centre and switch sides.

**EN, tips**
- The hand behind your back keeps that shoulder low: do not lift it.
- Keep looking straight ahead.
- Move slowly and gently, and stop if you feel pain.

**FR, steps**
1. Tenez-vous droit et placez une main dans le dos.
2. Inclinez lentement la tête vers l’autre épaule.
3. Tenez 20 à 30 secondes quand vous sentez un étirement sur le côté du cou.
4. Ramenez la tête au centre et changez de côté.

**FR, tips**
- La main dans le dos garde cette épaule basse : ne la remontez pas.
- Gardez le regard droit devant.
- Bougez lentement et doucement, et arrêtez-vous en cas de douleur.

### Hand-Assisted Neck Stretch / Étirement de la nuque assisté par la main
`hand-assisted-neck-stretch` · also works: none

**EN, steps**
1. Stand tall with one hand on your hip.
2. Place the fingers of your other hand on your chin.
3. Use your fingers to gently guide your chin straight back.
4. Hold for 20–30 seconds, then relax and repeat.

**EN, tips**
- Keep your eyes level and your shoulders relaxed.
- Never pull hard on your head: a light touch is enough.
- Move slowly and gently, and stop if you feel pain.

**FR, steps**
1. Tenez-vous droit, une main sur la hanche.
2. Posez les doigts de l’autre main sur le menton.
3. Guidez doucement le menton vers l’arrière avec les doigts.
4. Tenez 20 à 30 secondes, puis relâchez et recommencez.

**FR, tips**
- Gardez le regard à l’horizontale et les épaules détendues.
- Ne tirez jamais fort sur la tête : un léger appui suffit.
- Bougez lentement et doucement, et arrêtez-vous en cas de douleur.

### Neck Isometric Hold (Hands) / Isométrie de la nuque (mains)
`neck-isometric-hold` · also works: none

**EN, steps**
1. Stand tall and clasp your hands behind your head.
2. Gently press your head back into your hands.
3. Push back with your hands just enough that your head does not move.
4. Hold for 5–10 seconds, then relax. Repeat for your reps.

**EN, tips**
- Start with a light push and keep breathing.
- Move slowly and gently, and stop if you feel pain.

**FR, steps**
1. Tenez-vous droit et croisez les mains derrière la tête.
2. Appuyez doucement la tête vers l’arrière contre les mains.
3. Résistez avec les mains juste assez pour que la tête ne bouge pas.
4. Tenez 5 à 10 secondes, puis relâchez. Répétez pour vos répétitions.

**FR, tips**
- Commencez par une poussée légère et continuez de respirer.
- Bougez lentement et doucement, et arrêtez-vous en cas de douleur.

### Prone Neck Extension Hold / Maintien de la nuque en extension allongé sur le ventre
`prone-neck-extension-hold` · also works: back

**EN, steps**
1. Lie face down with your arms by your sides and your forehead near the floor.
2. Tuck your chin slightly.
3. Lift your head a little off the floor, keeping your eyes on the floor.
4. Hold for 5–10 seconds, then lower your head slowly. Repeat for your reps.

**EN, tips**
- Do not tip your head back to look forward.
- A small lift is enough.
- Move slowly and gently, and stop if you feel pain.

**FR, steps**
1. Allongez-vous sur le ventre, bras le long du corps, front près du sol.
2. Rentrez légèrement le menton.
3. Décollez un peu la tête du sol, regard vers le sol.
4. Tenez 5 à 10 secondes, puis reposez lentement la tête. Répétez pour vos répétitions.

**FR, tips**
- Ne basculez pas la tête en arrière pour regarder devant.
- Un petit décollement suffit.
- Bougez lentement et doucement, et arrêtez-vous en cas de douleur.

### Neck Decompression (Foam Roller) / Décompression de la nuque (rouleau)
`neck-foam-roll-decompression` · also works: none

**EN, steps**
1. Lie on your back with your knees bent and your feet flat.
2. Place a foam roller under your neck, just below the base of your skull.
3. Let your head rest on the roller and relax your shoulders.
4. Breathe slowly and stay there for 30–60 seconds.

**EN, tips**
- Use a soft roller and keep the position comfortable.
- Move slowly and gently, and stop if you feel pain.

**FR, steps**
1. Allongez-vous sur le dos, genoux pliés, pieds à plat.
2. Placez un rouleau sous la nuque, juste sous la base du crâne.
3. Laissez la tête reposer sur le rouleau et relâchez les épaules.
4. Respirez lentement et restez ainsi 30 à 60 secondes.

**FR, tips**
- Utilisez un rouleau souple et gardez une position confortable.
- Bougez lentement et doucement, et arrêtez-vous en cas de douleur.

### Neck Rotation (Foam Roller) / Rotation de la nuque (rouleau)
`neck-foam-roll-rotation` · also works: none

**EN, steps**
1. Lie on your back with your knees bent and a foam roller under your neck.
2. Let your head rest on the roller.
3. Turn your head slowly to one side, as if saying no.
4. Turn slowly to the other side and keep going for 30–60 seconds.

**EN, tips**
- Keep the turns small and smooth.
- Move slowly and gently, and stop if you feel pain.

**FR, steps**
1. Allongez-vous sur le dos, genoux pliés, un rouleau sous la nuque.
2. Laissez la tête reposer sur le rouleau.
3. Tournez lentement la tête d’un côté, comme pour dire non.
4. Tournez lentement de l’autre côté et continuez 30 à 60 secondes.

**FR, tips**
- Gardez des rotations petites et fluides.
- Bougez lentement et doucement, et arrêtez-vous en cas de douleur.

### Neck Rotation Stretch / Étirement de la nuque en rotation
`neck-rotation-stretch` · also works: none

**EN, steps**
1. Stand tall with your hands joined behind your back.
2. Turn your head slowly to look over one shoulder.
3. Hold for 20–30 seconds when you feel a gentle stretch.
4. Turn slowly back to the centre, then to the other side.

**EN, tips**
- Keep your chin level: do not tip it up or down.
- Keep your shoulders facing forward.
- Move slowly and gently, and stop if you feel pain.

**FR, steps**
1. Tenez-vous droit, mains jointes derrière le dos.
2. Tournez lentement la tête pour regarder par-dessus une épaule.
3. Tenez 20 à 30 secondes quand vous sentez un léger étirement.
4. Revenez lentement au centre, puis tournez de l’autre côté.

**FR, tips**
- Gardez le menton à l’horizontale : ne le levez pas et ne le baissez pas.
- Gardez les épaules face à l’avant.
- Bougez lentement et doucement, et arrêtez-vous en cas de douleur.

### Seated Chin Tuck / Rentrée du menton assis
`seated-chin-tuck` · also works: none

**EN, steps**
1. Kneel and sit back on your heels, or sit on a chair, with your back straight.
2. Rest your hands on your thighs and look straight ahead.
3. Slide your chin straight back, as if making a double chin, and hold for 3–5 seconds.
4. Relax, then repeat for your reps.

**EN, tips**
- Keep your eyes level: do not nod down.
- Move slowly and gently, and stop if you feel pain.

**FR, steps**
1. Mettez-vous à genoux assis sur les talons, ou sur une chaise, le dos droit.
2. Posez les mains sur les cuisses et regardez droit devant.
3. Reculez le menton tout droit, comme pour faire un double menton, et tenez 3 à 5 secondes.
4. Relâchez, puis répétez pour vos répétitions.

**FR, tips**
- Gardez le regard à l’horizontale : ne hochez pas la tête.
- Bougez lentement et doucement, et arrêtez-vous en cas de douleur.

### Seated Neck Flexion and Extension / Flexion et extension de la nuque assis
`seated-neck-flexion-extension` · also works: none

**EN, steps**
1. Sit on a bench with your back straight and your hands lightly behind your head.
2. Lower your chin slowly toward your chest.
3. Lift your head slowly and look up a little.
4. Keep moving down and up slowly for your reps.

**EN, tips**
- Your hands only follow: do not pull on your head.
- Move slowly and gently, and stop if you feel pain.

**FR, steps**
1. Asseyez-vous sur un banc, dos droit, mains posées légèrement derrière la tête.
2. Baissez lentement le menton vers la poitrine.
3. Relevez lentement la tête et regardez un peu vers le haut.
4. Continuez à descendre et remonter lentement pour vos répétitions.

**FR, tips**
- Les mains suivent seulement : ne tirez pas sur la tête.
- Bougez lentement et doucement, et arrêtez-vous en cas de douleur.

### Seated Neck Stretch / Étirement de la nuque assis
`seated-neck-stretch` · also works: none

**EN, steps**
1. Kneel and sit back on your heels with your back straight.
2. Clasp your hands behind your head.
3. Let the weight of your arms gently bring your chin toward your chest.
4. Hold for 20–30 seconds, then lift your head slowly.

**EN, tips**
- Never pull hard on your head: a light touch is enough.
- Keep your back straight: only your head bends.
- Move slowly and gently, and stop if you feel pain.

**FR, steps**
1. Mettez-vous à genoux, assis sur les talons, le dos droit.
2. Croisez les mains derrière la tête.
3. Laissez le poids des bras amener doucement le menton vers la poitrine.
4. Tenez 20 à 30 secondes, puis relevez lentement la tête.

**FR, tips**
- Ne tirez jamais fort sur la tête : un léger appui suffit.
- Gardez le dos droit : seule la tête s’incline.
- Bougez lentement et doucement, et arrêtez-vous en cas de douleur.

### Side Neck Tilt (Hands on Hips) / Inclinaison latérale de la nuque (mains sur les hanches)
`side-neck-tilt` · also works: none

**EN, steps**
1. Stand tall with your hands on your hips.
2. Tilt your head slowly so your ear moves toward one shoulder.
3. Hold for a few seconds, then come back to the centre.
4. Tilt to the other side and keep alternating for your reps.

**EN, tips**
- Do not lift your shoulder to meet your ear.
- Keep looking straight ahead.
- Move slowly and gently, and stop if you feel pain.

**FR, steps**
1. Tenez-vous droit, mains sur les hanches.
2. Inclinez lentement la tête pour approcher l’oreille d’une épaule.
3. Tenez quelques secondes, puis revenez au centre.
4. Inclinez de l’autre côté et continuez d’alterner pour vos répétitions.

**FR, tips**
- Ne montez pas l’épaule vers l’oreille.
- Gardez le regard droit devant.
- Bougez lentement et doucement, et arrêtez-vous en cas de douleur.

### Side Neck Stretch (Hand Pull) / Étirement latéral de la nuque (main sur la tête)
`hand-side-neck-stretch` · also works: none

**EN, steps**
1. Stand tall with one hand on your hip.
2. Reach your other arm over your head and rest the hand on the opposite side of your head.
3. Let the hand gently tilt your ear toward your shoulder.
4. Hold for 20–30 seconds, then switch sides.

**EN, tips**
- Never pull hard on your head: a light touch is enough.
- Keep the opposite shoulder down.
- Move slowly and gently, and stop if you feel pain.

**FR, steps**
1. Tenez-vous droit, une main sur la hanche.
2. Passez l’autre bras au-dessus de la tête et posez la main sur le côté opposé de la tête.
3. Laissez la main incliner doucement l’oreille vers l’épaule.
4. Tenez 20 à 30 secondes, puis changez de côté.

**FR, tips**
- Ne tirez jamais fort sur la tête : un léger appui suffit.
- Gardez l’épaule opposée basse.
- Bougez lentement et doucement, et arrêtez-vous en cas de douleur.

### Standing Side Neck Stretch / Étirement latéral de la nuque debout
`standing-side-neck-stretch` · also works: none

**EN, steps**
1. Stand tall with your arms relaxed by your sides.
2. Tilt your head slowly so your ear moves toward one shoulder.
3. Hold for 20–30 seconds when you feel a stretch on the other side of your neck.
4. Come back to the centre and switch sides.

**EN, tips**
- Let both shoulders hang low.
- Move slowly and gently, and stop if you feel pain.

**FR, steps**
1. Tenez-vous droit, bras détendus le long du corps.
2. Inclinez lentement la tête pour approcher l’oreille d’une épaule.
3. Tenez 20 à 30 secondes quand vous sentez un étirement de l’autre côté du cou.
4. Revenez au centre et changez de côté.

**FR, tips**
- Laissez les deux épaules basses.
- Bougez lentement et doucement, et arrêtez-vous en cas de douleur.

### Prone Neck Lift (Superman) / Relevé de la tête allongé sur le ventre (superman)
`superman-floor-touch` · also works: back

**EN, steps**
1. Lie face down with your arms stretched out in front of you on the floor.
2. Tuck your chin slightly and keep your eyes on the floor.
3. Lift your head and upper chest a little off the floor.
4. Hold for 2–3 seconds, then lower slowly. Repeat for your reps.

**EN, tips**
- Do not tip your head back to look forward.
- A small lift is enough.
- Move slowly and gently, and stop if you feel pain.

**FR, steps**
1. Allongez-vous sur le ventre, bras tendus devant vous au sol.
2. Rentrez légèrement le menton et gardez le regard vers le sol.
3. Décollez un peu la tête et le haut de la poitrine du sol.
4. Tenez 2 à 3 secondes, puis redescendez lentement. Répétez pour vos répétitions.

**FR, tips**
- Ne basculez pas la tête en arrière pour regarder devant.
- Un petit décollement suffit.
- Bougez lentement et doucement, et arrêtez-vous en cas de douleur.

### Lying Neck Extension (Head Harness) / Extension de la nuque allongé (harnais)
`harness-lying-neck-extension` · also works: shoulders

**EN, steps**
1. Put on a head harness with a light plate hanging from its chain.
2. Lie face down on an incline bench with your head past the top edge.
3. Let your head lower slowly toward the floor.
4. Lift your head until it is in line with your body, then lower it again.

**EN, tips**
- Stop at a straight line: do not throw your head back.
- Start very light: the neck needs only a small load.
- Move slowly and gently, and stop if you feel pain.

**FR, steps**
1. Mettez un harnais de tête avec un disque léger suspendu à la chaîne.
2. Allongez-vous sur le ventre sur un banc incliné, la tête dépassant du haut du banc.
3. Laissez la tête descendre lentement vers le sol.
4. Relevez la tête jusqu’à l’alignement avec le corps, puis redescendez-la.

**FR, tips**
- Arrêtez-vous à l’alignement : ne rejetez pas la tête en arrière.
- Commencez très léger : la nuque n’a besoin que d’une petite charge.
- Bougez lentement et doucement, et arrêtez-vous en cas de douleur.

### Plate Neck Extension / Extension de la nuque avec disque
`plate-neck-extension` · also works: shoulders

**EN, steps**
1. Lie face down on a flat bench with your head and neck past the end.
2. Place a towel on the back of your head and hold a light plate on it with both hands.
3. Let your head lower slowly toward the floor.
4. Lift your head until it is in line with your body, then lower it again.

**EN, tips**
- Hold the plate firmly so it does not slide.
- Start very light: the neck needs only a small load.
- Move slowly and gently, and stop if you feel pain.

**FR, steps**
1. Allongez-vous sur le ventre sur un banc plat, la tête et le cou dépassant du bout.
2. Posez une serviette à l’arrière de la tête et tenez un disque léger dessus à deux mains.
3. Laissez la tête descendre lentement vers le sol.
4. Relevez la tête jusqu’à l’alignement avec le corps, puis redescendez-la.

**FR, tips**
- Tenez bien le disque pour qu’il ne glisse pas.
- Commencez très léger : la nuque n’a besoin que d’une petite charge.
- Bougez lentement et doucement, et arrêtez-vous en cas de douleur.

### Lying Neck Flexion (Head Harness) / Flexion de la nuque allongé (harnais)
`harness-lying-neck-flexion` · also works: shoulders

**EN, steps**
1. Put on a head harness with a light plate hanging from its chain.
2. Lie on your back on an incline bench with your head past the top edge.
3. Let your head lower slowly back.
4. Bring your chin up toward your chest, then lower your head again.

**EN, tips**
- Keep your upper body still: only your head moves.
- Start very light: the neck needs only a small load.
- Move slowly and gently, and stop if you feel pain.

**FR, steps**
1. Mettez un harnais de tête avec un disque léger suspendu à la chaîne.
2. Allongez-vous sur le dos sur un banc incliné, la tête dépassant du haut du banc.
3. Laissez la tête descendre lentement vers l’arrière.
4. Amenez le menton vers la poitrine, puis redescendez la tête.

**FR, tips**
- Gardez le buste immobile : seule la tête bouge.
- Commencez très léger : la nuque n’a besoin que d’une petite charge.
- Bougez lentement et doucement, et arrêtez-vous en cas de douleur.

### Plate Neck Flexion / Flexion de la nuque avec disque
`plate-neck-flexion` · also works: shoulders

**EN, steps**
1. Lie on your back on a flat bench with your head and neck past the end.
2. Place a towel on your forehead and hold a light plate on it with both hands.
3. Let your head lower slowly back.
4. Bring your chin up toward your chest, then lower your head again.

**EN, tips**
- Hold the plate firmly so it does not slide.
- Start very light: the neck needs only a small load.
- Move slowly and gently, and stop if you feel pain.

**FR, steps**
1. Allongez-vous sur le dos sur un banc plat, la tête et le cou dépassant du bout.
2. Posez une serviette sur le front et tenez un disque léger dessus à deux mains.
3. Laissez la tête descendre lentement vers l’arrière.
4. Amenez le menton vers la poitrine, puis redescendez la tête.

**FR, tips**
- Tenez bien le disque pour qu’il ne glisse pas.
- Commencez très léger : la nuque n’a besoin que d’une petite charge.
- Bougez lentement et doucement, et arrêtez-vous en cas de douleur.

### Lateral Neck Raise (Head Harness) / Relevé latéral de la tête (harnais)
`harness-lateral-neck-raise` · also works: shoulders

**EN, steps**
1. Put on a head harness with a light plate hanging from its chain.
2. Lie on your side on an incline bench with your head past the top edge.
3. Let your head lower slowly toward the floor.
4. Lift your head sideways toward your upper shoulder, then lower it. Switch sides after your reps.

**EN, tips**
- Keep your body still: only your head moves.
- Start very light: the neck needs only a small load.
- Move slowly and gently, and stop if you feel pain.

**FR, steps**
1. Mettez un harnais de tête avec un disque léger suspendu à la chaîne.
2. Allongez-vous sur le côté sur un banc incliné, la tête dépassant du haut du banc.
3. Laissez la tête descendre lentement vers le sol.
4. Relevez la tête sur le côté vers l’épaule du dessus, puis redescendez-la. Changez de côté après vos répétitions.

**FR, tips**
- Gardez le corps immobile : seule la tête bouge.
- Commencez très léger : la nuque n’a besoin que d’une petite charge.
- Bougez lentement et doucement, et arrêtez-vous en cas de douleur.

### Seated Neck Extension (Head Harness) / Extension de la nuque assis (harnais)
`neck-harness-extension` · also works: shoulders

**EN, steps**
1. Put on a head harness with a light plate hanging from its chain.
2. Sit on the end of a bench, lean forward and rest your hands on your knees.
3. Let your head lower slowly, chin toward your chest.
4. Lift your head until it is in line with your back, then lower it again.

**EN, tips**
- Keep your back flat and still.
- Start very light: the neck needs only a small load.
- Move slowly and gently, and stop if you feel pain.

**FR, steps**
1. Mettez un harnais de tête avec un disque léger suspendu à la chaîne.
2. Asseyez-vous au bout d’un banc, penchez-vous en avant et posez les mains sur les genoux.
3. Laissez la tête descendre lentement, menton vers la poitrine.
4. Relevez la tête jusqu’à l’alignement avec le dos, puis redescendez-la.

**FR, tips**
- Gardez le dos plat et immobile.
- Commencez très léger : la nuque n’a besoin que d’une petite charge.
- Bougez lentement et doucement, et arrêtez-vous en cas de douleur.

### Standing Neck Extension (Head Harness) / Extension de la nuque debout (harnais)
`standing-neck-harness-extension` · also works: shoulders

**EN, steps**
1. Put on a head harness with a light plate hanging from its chain.
2. Stand with your knees slightly bent, lean forward and rest your hands on your thighs.
3. Let your head lower slowly, chin toward your chest.
4. Lift your head until it is in line with your back, then lower it again.

**EN, tips**
- Keep your back flat and still.
- Start very light: the neck needs only a small load.
- Move slowly and gently, and stop if you feel pain.

**FR, steps**
1. Mettez un harnais de tête avec un disque léger suspendu à la chaîne.
2. Tenez-vous debout, genoux légèrement pliés, penchez-vous en avant et posez les mains sur les cuisses.
3. Laissez la tête descendre lentement, menton vers la poitrine.
4. Relevez la tête jusqu’à l’alignement avec le dos, puis redescendez-la.

**FR, tips**
- Gardez le dos plat et immobile.
- Commencez très léger : la nuque n’a besoin que d’une petite charge.
- Bougez lentement et doucement, et arrêtez-vous en cas de douleur.

## Cardio (6)

### Treadmill Walk / Marche sur tapis
`treadmill-walk` · also works: quadriceps, calves, glutes

**EN, steps**
1. Stand on the side rails, clip on the safety key if there is one, and start the belt at a slow speed.
2. Step onto the belt and start walking.
3. Raise the speed little by little to a brisk pace you can keep while talking.
4. Slow down gradually before stopping the belt.

**EN, tips**
- Walk upright and avoid holding the handrails the whole time.
- Stay near the middle of the belt.
- Add a slight incline to make it harder instead of running.

**FR, steps**
1. Placez-vous sur les bords, attachez la clé de sécurité s’il y en a une et démarrez le tapis lentement.
2. Montez sur le tapis et commencez à marcher.
3. Augmentez la vitesse peu à peu jusqu’à un pas soutenu qui vous permet encore de parler.
4. Ralentissez progressivement avant d’arrêter le tapis.

**FR, tips**
- Marchez droit et évitez de tenir les poignées en permanence.
- Restez vers le milieu du tapis.
- Ajoutez une légère inclinaison pour augmenter la difficulté sans courir.

### Stationary Bike / Vélo d'appartement
`stationary-bike` · also works: quadriceps, hamstrings, calves

**EN, steps**
1. Adjust the seat so your leg is almost straight when the pedal is at the bottom.
2. Sit with your back straight and hold the handlebars lightly.
3. Start pedaling at an easy pace to warm up.
4. Raise the resistance or speed to a pace you can keep, then slow down at the end.

**EN, tips**
- A seat that is too low or too high makes pedaling uncomfortable.
- Keep your knees pointing forward.
- Do not lean heavily on the handlebars.

**FR, steps**
1. Réglez la selle pour avoir la jambe presque tendue quand la pédale est en bas.
2. Asseyez-vous dos droit et tenez le guidon sans serrer.
3. Commencez à pédaler tranquillement pour vous échauffer.
4. Augmentez la résistance ou la cadence jusqu’à un rythme tenable, puis ralentissez à la fin.

**FR, tips**
- Une selle trop basse ou trop haute rend le pédalage inconfortable.
- Gardez les genoux orientés vers l’avant.
- Ne vous appuyez pas lourdement sur le guidon.

### Rowing Machine / Rameur
`rowing-machine` · also works: back, quadriceps, biceps

**EN, steps**
1. Sit on the seat, strap your feet in and hold the handle with straight arms.
2. Push with your legs first, then lean back slightly.
3. Finish by pulling the handle to your lower ribs.
4. Return in reverse order: arms, then body, then bend your knees, and keep a steady rhythm.

**EN, tips**
- Most of the push comes from your legs, not your arms.
- Keep your back straight: do not hunch forward.
- Start at a moderate pace you can keep.

**FR, steps**
1. Asseyez-vous, attachez les pieds et tenez la poignée bras tendus.
2. Poussez d’abord avec les jambes, puis inclinez légèrement le buste en arrière.
3. Terminez en tirant la poignée vers le bas des côtes.
4. Revenez dans l’ordre inverse : bras, buste, puis genoux, en gardant un rythme régulier.

**FR, tips**
- L’essentiel de la poussée vient des jambes, pas des bras.
- Gardez le dos droit : ne vous voûtez pas vers l’avant.
- Commencez à un rythme modéré que vous pouvez tenir.

### Mountain Climber / Mountain climber
`mountain-climber` · also works: abs, shoulders, quadriceps

**EN, steps**
1. Start in a high plank: hands under your shoulders, body straight.
2. Bring one knee toward your chest.
3. Switch legs, bringing the other knee in as the first foot goes back.
4. Keep alternating at a steady pace you can control.

**EN, tips**
- Keep your hips low, in line with your shoulders.
- Keep your hands firmly under your shoulders.
- Go slower if your form starts to break down.

**FR, steps**
1. Partez en planche bras tendus : mains sous les épaules, corps aligné.
2. Ramenez un genou vers la poitrine.
3. Changez de jambe en ramenant l’autre genou pendant que le premier pied repart en arrière.
4. Continuez à alterner à un rythme régulier et contrôlé.

**FR, tips**
- Gardez les hanches basses, alignées avec les épaules.
- Gardez les mains bien placées sous les épaules.
- Ralentissez si votre posture commence à se dégrader.

### Burpee / Burpee
`burpee` · also works: quadriceps, chest, shoulders

**EN, steps**
1. Stand with your feet shoulder-width apart.
2. Squat down and place your hands on the floor.
3. Jump or step your feet back into a plank.
4. Bring your feet back toward your hands, then stand up and jump lightly.

**EN, tips**
- Step back and forward instead of jumping to make it easier.
- Keep your body straight in the plank, hips not sagging.
- Land softly with your knees slightly bent.

**FR, steps**
1. Tenez-vous debout, pieds à la largeur des épaules.
2. Accroupissez-vous et posez les mains au sol.
3. Sautez ou reculez les pieds pour vous placer en planche.
4. Ramenez les pieds vers les mains, puis relevez-vous et faites un petit saut.

**FR, tips**
- Reculez et avancez les pieds au lieu de sauter pour faciliter.
- Gardez le corps aligné en planche, sans laisser tomber les hanches.
- Réceptionnez-vous en douceur, genoux légèrement fléchis.

### Jumping Jacks / Jumping jacks
`jumping-jacks` · also works: calves, shoulders, quadriceps

**EN, steps**
1. Stand tall with your feet together and arms by your sides.
2. Jump your feet apart while raising your arms above your head.
3. Jump back to the start position.
4. Repeat at a steady rhythm.

**EN, tips**
- Land softly on the balls of your feet.
- Step out one foot at a time instead of jumping to make it easier.
- Keep your knees slightly bent when you land.

**FR, steps**
1. Tenez-vous droit, pieds joints, bras le long du corps.
2. Sautez en écartant les pieds tout en levant les bras au-dessus de la tête.
3. Revenez en sautant à la position de départ.
4. Enchaînez à un rythme régulier.

**FR, tips**
- Réceptionnez-vous en douceur sur l’avant des pieds.
- Écartez un pied après l’autre au lieu de sauter pour faciliter.
- Gardez les genoux légèrement fléchis à la réception.
