# PR and Natural Writing Skills

<p align="center">
  <img src=".github/kapak.gif" alt="The same LinkedIn post before and after: the news moves to the first line" width="100%">
</p>

<p align="center"><b>Two Claude Code skills for Turkish text: put the news first, keep the writer&#39;s own voice.</b></p>

<p align="center">
  <a href="LICENSE"><img src="https://img.shields.io/badge/license-PolyForm%20Noncommercial-0b2545" alt="license: PolyForm Noncommercial"></a>
  <a href="#what-is-inside"><img src="https://img.shields.io/badge/Claude%20Code-2%20skills-D97757" alt="Claude Code: 2 skills"></a>
  <a href="README.tr.md"><img src="https://img.shields.io/badge/language-Turkish-0b2545" alt="language: Turkish"></a>
</p>

<p align="center">
  <a href="#install">Install</a> · <a href="#what-is-inside">What is inside</a> · <a href="ornek/linkedin-msgsu-fanzin/">Before and after</a> · <a href="README.tr.md">Türkçe</a>
</p>

I was shortening a LinkedIn post of mine and it began to read like a robot, with the actual news buried in the third paragraph. These skills came out of fixing that post. All four versions are in [ornek/](ornek/linkedin-msgsu-fanzin/) (in Turkish), with people's names replaced by placeholders.

| Version | What changed |
|---|---|
| 1. My draft | Complete, but the news sits in paragraph three |
| 2. Only shortened | Shorter, and robotic |
| 3. With `dogal-yazim` | My voice is back and the list became a story |
| 4. With `pr-yazim` | The news is in the first line |

## Install

```powershell
git clone --recurse-submodules https://github.com/FlyerFukas/pr-and-natural-writing-skills.git
cd pr-and-natural-writing-skills
powershell -ExecutionPolicy Bypass -File kur.ps1
```

The script copies the folders into `%USERPROFILE%\.claude\skills\` and overwrites files of skills with the same name. On Mac or Linux, copy them into `~/.claude/skills/` by hand.

## What is inside

- [`pr-yazim`](pr-yazim/SKILL.md) picks the newsworthy fact and moves it to the top. It has templates for LinkedIn posts, press releases and short notices.
- [`dogal-yazim`](dogal-yazim/SKILL.md) (natural writing) first studies your sentence length and word choice, then edits to match.
- [`yz-iz-denetimi`](https://github.com/FlyerFukas/ai-writing-check) measures signs of AI writing in the result. Submodule.
- [`commerce-digital-skills`](https://github.com/FlyerFukas/commerce-digital-skills) covers persuasion psychology and its ethical limits. Submodule.

The skill files are written in Turkish. Sources are listed in the `KAYNAKLAR.txt` next to each skill.

## Licence

Free for personal use, research and education under [PolyForm Noncommercial 1.0.0](LICENSE). Company or agency use needs a licence, see [COMMERCIAL.md](COMMERCIAL.md).
