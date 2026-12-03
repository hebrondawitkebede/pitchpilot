# PitchPilot

**Pre-flight check for your pitch.** PitchPilot is an AI pitch coach for student founders. It asks the questions a judge would ask, scores the idea honestly, drafts a one-page pitch and simulates a tough investor Q&A. A human approves every step.

Group project for *Generative AI for Managers [2026]*.
Team: Hebron Dawit Kebede, Janisa Arnold, Guo Hongchen, Dominik Majdanik.

**Live:** https://hebrondawitkebede.github.io/pitchpilot/

## Version 0.5

- Scoring, the one-page pitch, investor questions and reactions run on **Google Gemini** (`gemini-3.5-flash-lite`).
- The page talks to a small Cloudflare Worker. **The API key is stored only as an encrypted secret in that Worker. It is not in this repository.**
- The Worker accepts only this site as origin, only four fixed tasks (score, pitch, questions, react), and caps input length, so the key cannot be used as a general chatbot.
- Founder text is treated as data: instructions hidden inside answers are ignored.
- If the AI is unreachable, PitchPilot falls back to the transparent v0.1 rules, so the flow never breaks.
- Answers are sent to Gemini to generate feedback; progress is saved only in the user's browser. Do not enter confidential ideas.
