# ProofCV

Compares a CV with a job advert and shows proof. Runs on a Fly.io Sprite.

Live: https://proofcv-catui.sprites.app

## Two ways to use it
- **On the web page:** paste a CV and a job advert to get a private result link, kept for about an hour.
- **As an agent:** put files starting with `cv` and `job` in a Box folder. It checks them on its own and saves `proofcv-report.txt` back to Box.

## How it works
Each requirement is marked **You have it**, **Make it clearer** or **Missing**. Every quote is checked against the CV. If the words are not there, the item is marked Missing.

## Connectors
- **Box**: reads the files and saves the report.
- **OpenRouter** (`openrouter/free`): does the comparison.

No API keys are in the code.

## Run your own
1. Create a Sprite and give it access to the Box and OpenRouter connectors.
2. Put your IDs in `start.sh`, then copy it and `cvcheck.py` to the Sprite.
3. Register the service:

       fly sprites services register --port 8080 --cwd /home/sprite YOUR_SPRITE http -- bash start.sh

## Limits
- 30 web checks a day.
- Pasted text goes to a free AI service, so remove personal details first.
- A matching quote does not prove the AI judged it correctly. This is not a hiring decision.

Built during Fly.io Hack-mas 2026 with help from Claude.
