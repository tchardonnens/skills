---
name: cozy-storybook-style
description: Write image or video generation prompts, or art direction, in a cozy ink-and-watercolor storybook style (thick brush-pen outlines, watercolor washes on grainy paper, golden-hour light with glowing orange shadow edges, simple dot-eyed characters). Use when the user asks for the cozy storybook style, a cozy watercolor illustration, or a yuru-kawaii / iyashikei slice-of-life scene.
---

# Cozy storybook style

Simple, mascot-like characters in a detailed, painterly, nostalgic world.

## What defines the look

- **Linework:** thick, uneven black outlines with dry-brush texture and small gaps, like a brush pen. Heavy on characters and foreground props, thinner in the background.
- **Color:** soft watercolor washes with visible paper grain. Honey, cream, ochre and wood brown dominate, with a few small accents (red, blue, leaf green, flowers).
- **Light:** low golden-hour sun and dappled shadows. The signature is a glowing orange rim where light meets shadow, like pigment pooling at the edge of a wash. Some objects have a thin white halo, like a paper cutout.
- **Characters:** rounded bodies, dot eyes, tiny expressions, almost no shading. Keep them nearly flat so they stand out from the busy scene.
- **Mood:** quiet slice of life: food, kitchens, small shops, gardens, morning light. Yuru-kawaii (ゆるかわ), iyashikei ("healing").

## Prompt template

Replace the bracketed parts and keep the rest:

```text
[CHARACTER] [ACTION] in [SETTING], with [2-4 PROPS]. Cozy storybook illustration, hand-drawn with thick uneven black brush-pen outlines and dry-brush texture, soft watercolor washes on grainy paper, warm palette of honey, cream, ochre and wood brown with small [ACCENT COLORS] accents, low golden-hour sunlight, dappled shadows with glowing orange edges, detailed nostalgic background, simple rounded characters with dot eyes and minimal shading, quiet slice-of-life mood, Japanese iyashikei feel, [ASPECT RATIO, default vertical 9:16]
```

If the tool takes a negative prompt: `photorealistic, 3D render, glossy, neon colors, thin uniform vector lines, heavy character shading, text, watermark`.

For video, add one small action and gentle ambient motion (steam, curtains, leaves), with a slow or locked camera.

## Rules

- Use the user's own character or design an original one. Do not recreate the reference account's mascot: a white blob dog with black ears and a red nose.
- Across a series, repeat the same character description word for word and change only the action, setting and props.
- One character action per image. Put the detail in the setting.
- Avoid readable signs and labels; generators garble them. Add text afterwards.
- If an image tool is available and the user wants an image, generate it and check it against the list above. Otherwise return the finished prompt.
