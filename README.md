# Honeygain CI

This repository manages CI configuration for Honeygain auto-claim workflows.

## Related Repositories

- `honeygain-auto` - GitHub Actions workflow for daily Lucky Pot claims
- `HoneygainBot/` - Python Selenium-based bot as an alternative

## CI Workflow

The workflow runs `ghcr.io/xterna/honeygain-pot` Docker container to automatically claim Honeygain Lucky Pot rewards.

### Required Secrets

- `HONEYGAIN_EMAIL` - Your Honeygain account email
- `HONEYGAIN_PASSWORD` - Your Honeygain account password

### Running Locally

#### Option 1: Docker (Recommended for CI)

```bash
docker run --rm \
  -e EMAIL="your-email@example.com" \
  -e PASSWORD="your-password" \
  ghcr.io/xterna/honeygain-pot
```

#### Option 2: Python Selenium Bot (Alternative - no AVX required)

```bash
cd /home/boy/HoneygainBot
pip install -r requirements.txt
# Create secrets.py with your credentials:
# email = "your-email@example.com"
# password = "your-password"
python HoneygainBot.py
```

### Note

The Docker container requires AVX support in the CPU. If you see "Illegal instruction" error, 
your CPU doesn't support the required instructions or you're running in an environment 
without AVX availability (use the Python Selenium bot as an alternative).

**⚠️ Note for Python Selenium Bot:** The XPath selectors in the bot may need to be updated 
to match Honeygain's current website structure. Check `/tmp/*.png` debug screenshots if 
login fails and update the selectors in `HoneygainBot.py` accordingly.

### Setup

1. Copy `.env.example` to `.env` and fill in your Honeygain credentials
2. For local Docker runs, pass credentials via `-e EMAIL=... -e PASSWORD=...`
3. For GitHub Actions, add `HONEYGAIN_EMAIL` and `HONEYGAIN_PASSWORD` as repository secrets

### Quick Start

```bash
# Run the CI (will auto-detect Docker or Python bot)
./run_ci.sh

# Or run manually with Docker
docker run --rm \
  -e EMAIL="your-email@example.com" \
  -e PASSWORD="your-password" \
  ghcr.io/xterna/honeygain-pot
```

### Workflow Files

- `.github/workflows/lucky-pot.yml` - Runs every 8 hours (recommended)
- `.github/workflows/lucky-pot-daily.yml` - Runs once daily
