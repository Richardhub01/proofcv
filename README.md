# ProofCV

A personal agent on a Fly.io Sprite that checks a CV against a job advert, with proof.

Live demo (made-up test data): https://proofcv-catui.sprites.app

## What it does
1. Watches a Box folder for a file starting with `cv` and one starting with `job` (text or PDF).
2. Asks an AI model to compare them.
3. Sorts each requirement into **You have it**, **Make it clearer** or **Missing**.
4. Checks every quote: if the words are not really in the CV, the item is marked Missing.
5. Saves `proofcv-report.txt` to the Box folder and shows the results on a web page.

## Connectors
- **Box**: reads the two files and saves the report.
- **OpenRouter** (`openrouter/free`): does the comparison.

No API keys are stored in the code or on the Sprite; the Sprites gateway adds them.

## Run it
1. Create a Sprite and give it access to the Box and OpenRouter connectors.
2. Put your IDs in `start.sh`, then copy it and `cvcheck.py` to the Sprite.
3. Register the service:

       fly sprites services register --port 8080 --cwd /home/sprite YOUR_SPRITE http -- bash start.sh

If the Sprite URL is public, anyone can see the results, so use test data.

## Limits
- One CV and one job advert at a time.
- The quote check proves the words are in the CV, not that the AI judged them correctly.
