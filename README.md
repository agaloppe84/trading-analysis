# Trading Analysis

Local personal market analysis and paper trading dashboard.

## Environment

Always load the project environment before running app commands. The script is
safe to source from Bash or Zsh and keeps all generated paths inside:

`/Users/work/Trading/trading-analysis`

### Zsh

```zsh
cd /Users/work/Trading/trading-analysis
source scripts/env.sh
```

### Bash

```bash
cd /Users/work/Trading/trading-analysis
source scripts/env.sh
```

## Install Local Dependencies

These commands require network access and install only inside the project.

```bash
source scripts/env.sh
npm --prefix apps/web install
services/api/.venv/bin/python -m pip install -r services/api/requirements.txt
```

## Run The Mock Dashboard

Terminal 1, API:

```bash
source scripts/env.sh
services/api/.venv/bin/python -m uvicorn app.main:app --app-dir services/api --reload --host 127.0.0.1 --port 8000
```

Terminal 2, web:

```bash
source scripts/env.sh
npm --prefix apps/web run dev -- --host 127.0.0.1 --port 5173
```

Open `http://127.0.0.1:5173`.

The MVP is read-only by default:

```text
BROKER_MODE=paper
EXECUTION_MODE=readonly
ALLOW_LIVE_ORDERS=false
```
