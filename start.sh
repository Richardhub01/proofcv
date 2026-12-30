# Fill in your own values from your Sprites connectors and Box folder.
export BOX_URL="http://sprite.internal/v1/gateway/box/YOUR_BOX_CONNECTION_ID/2.0"
export LLM_URL="http://sprite.internal/v1/gateway/openrouter/YOUR_OPENROUTER_CONNECTION_ID/v1/chat/completions"
export BOX_FOLDER_ID="YOUR_BOX_FOLDER_ID"
export MODEL="openrouter/free"
pip install -q pypdf
python3 -u cvcheck.py
