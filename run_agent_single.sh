#!/usr/bin/env sh
set -eu

PY=python3
ENTRY=agent.py

# Common defaults
# choices=["gpt-41", "claude", "gpt-5", "gpt-4o", "gpt-o4mini", "Gemini"]
API="gpt-41"
FOLDER_PREFIX="TEST-single"
ICONFINDER_API_KEY="YOUR_API_KEY"

# Hyperparameters
MAX_CODE_TOKEN_LENGTH=10000
MAX_FIX_BUG_TRIES=10
MAX_REGENERATE_TRIES=10
MAX_FEEDBACK_GEN_CODE_TRIES=3
MAX_MLLM_FIX_BUGS_TRIES=3
FEEDBACK_ROUNDS=2

# TODO: knowledge point here
KNOWLEDGE_POINT="Linear transformations and matrices"

exec "$PY" "$ENTRY" \
  --API "$API" \
  --folder_prefix "$FOLDER_PREFIX" \
  --iconfinder_api_key "$ICONFINDER_API_KEY" \
  --use_feedback \
  --use_assets \
  --max_code_token_length "$MAX_CODE_TOKEN_LENGTH" \
  --max_fix_bug_tries "$MAX_FIX_BUG_TRIES" \
  --max_regenerate_tries "$MAX_REGENERATE_TRIES" \
  --max_feedback_gen_code_tries "$MAX_FEEDBACK_GEN_CODE_TRIES" \
  --max_mllm_fix_bugs_tries "$MAX_MLLM_FIX_BUGS_TRIES" \
  --feedback_rounds "$FEEDBACK_ROUNDS" \
  --parallel \
  --knowledge_point "$KNOWLEDGE_POINT" \
  "$@"
