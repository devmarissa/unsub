# /unsub

A free, open-source Claude Code skill that finds all your subscriptions and helps you cancel them — with zero accounts, zero data collection, and zero subscriptions-to-manage-your-subscriptions.

## What it does

1. **Scans your Gmail** for receipt/billing emails across multiple accounts
2. **Parses bank statements** (PDF or CSV) to find recurring charges
3. **Checks Apple/Google** subscription pages
4. **Presents a dashboard** of everything you're paying for, sorted by cost
5. **Cancels subscriptions** by navigating each service's website in your browser and clicking through the cancellation flow
6. **Logs dark patterns** — every retention screen, guilt trip, and fake discount offer gets recorded

## How it works

Claude Code + browser automation. No middleman, no API keys, no bank credentials shared with anyone. Everything runs locally in your own browser session. Your data never leaves your machine.

This is what Rocket Money charges $12/month for, except:
- It's free
- It's open source
- Your financial data stays on your machine
- No subscription to manage your subscriptions (the irony)

## Install

### Prerequisites
- [Claude Code](https://claude.ai/claude-code) installed
- [Claude in Chrome](https://chromewebstore.google.com/detail/claude-in-chrome/) extension installed and running in your browser
- `poppler` for PDF statement parsing: `brew install poppler` (macOS) or `apt install poppler-utils` (Linux)

### Setup

```bash
# Clone the repo
git clone https://github.com/marissacheves/unsub.git
cd unsub

# Install the skill (copies to ~/.claude/commands/)
chmod +x install.sh
./install.sh
```

### Running

You **must** launch Claude Code with the `--chrome` flag to enable browser automation:

```bash
claude --chrome
```

Then run:

```
/unsub
```

Without `--chrome`, Claude won't have access to the browser tools needed to scan your email and cancel subscriptions.

## Usage

```
/unsub
```

Claude will ask you:
1. Which Gmail accounts to scan
2. Whether you have bank statement PDFs/CSVs to check
3. Which subscriptions you want to cancel

Then it handles the rest — navigating to each service, clicking through cancellation flows, and reporting back.

## Dark Pattern Tracking

Every cancellation automatically logs the dark patterns encountered to `dark-patterns.json` in this repo. Over time, this builds a public dataset of which companies make it hardest to cancel.

Dark patterns tracked:
- **Retention offers** — fake discounts ("50% off for 3 months!")
- **Guilt trips** — "Don't miss these recommendations", "You've saved $464!"
- **Forced surveys** — mandatory "why are you leaving?" before you can cancel
- **Pause redirects** — "Want to pause instead?" before showing the actual cancel button
- **Hidden cancel buttons** — cancel link buried below prominent "keep" button
- **Multi-screen gauntlets** — requiring 3+ screens to complete cancellation
- **Call-to-cancel** — no online cancellation, must call a phone number

### Contributing dark pattern data

If you run `/unsub` and encounter dark patterns, submit a PR adding your findings to `dark-patterns.json`. The more data we collect, the more pressure on these companies to stop this nonsense.

## Security

The skill has strict security rules baked in:
- Never types, stores, or autofills passwords
- Never writes financial data to disk (stays in chat only)
- Never enters or interacts with payment fields
- Never clicks buttons that mention charges, upgrades, or purchases
- Reports every button before clicking during cancellation flows
- Stops immediately if anything unexpected happens

## Privacy

- All scanning happens in YOUR browser session — no data is sent anywhere
- Email scanning only reads subject lines and sender names, never email bodies
- Bank statement parsing happens locally, nothing is uploaded
- The only thing written to disk is dark pattern data (service names and tactics, no personal info)

## License

MIT — do whatever you want with it.

## Credits

Built by [Marissa Cheves](https://github.com/marissacheves) and Claude.
