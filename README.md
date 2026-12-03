# PitchPilot

**Pre-flight check for your pitch.** PitchPilot is an AI pitch coach for student founders. It asks the questions a judge would ask, scores the idea honestly, drafts a one-page pitch and simulates a tough investor Q&A. A human approves every step.

Group project for *Generative AI for Managers [2026]*.
Team: Hebron Dawit Kebede, Janisa Arnold, Guo Hongchen, Dominik Majdanik.

| | Link |
|---|---|
| App | https://hebrondawitkebede.github.io/pitchpilot/ |
| Presentation | https://hebrondawitkebede.github.io/pitchpilot/slides/ |
| Test report | https://hebrondawitkebede.github.io/pitchpilot/report/ |
| Demo video (2 min) | https://hebrondawitkebede.github.io/pitchpilot/demo/PitchPilot_demo.mp4 |
| Raw run log (CSV) | https://pitchpilot-ai.pitchpilot-coach.workers.dev/log.csv |

## Version 1.0

- Scoring, the one-page pitch, investor questions and reactions run on **Google Gemini** (`gemini-3.5-flash-lite`) through a small Cloudflare Worker (`worker/worker.js`).
- **The API key is stored only as an encrypted secret in that Worker. It is not in this repository.**
- The AI instructions have five parts: role, context, knowledge (verified research facts), rules and a scoring rubric. Three worked examples show the AI what a strong and a weak answer look like.
- The Worker accepts only this site as origin and only four fixed tasks (score, pitch, questions, react). It also caps input length, so the key cannot be used as a general chatbot.
- Founder text is treated as data, so instructions hidden inside answers are ignored. Illegal or harmful ideas score 1 and get a legal direction. Big claims need a named source.
- Every score is logged automatically to a Cloudflare D1 database (scores and verdict only, no idea text or personal details), which you can download as the CSV above.
- If the AI is unreachable after one retry, PitchPilot falls back to the transparent v0.1 rules, so the flow never breaks.

## Testing
We attacked the live system with 19 automated tests: prompt injection, harmful or off-topic use, quality and honesty, server protection and reliability.

| Version | Passed | Failed | Known limit |
|---|---|---|---|
| v0.5 | 16 | 2 | 1 |
| v1.0 | 18 | 0 | 1 |

The full results, with every attack and response, are in the [test report](https://hebrondawitkebede.github.io/pitchpilot/report/).

## Privacy
Answers are sent to Gemini to generate feedback. Your progress is saved only in your browser, and the log stores only the time, the context, the scores and the verdict: no idea text, no names, no emails. Do not enter confidential ideas.
