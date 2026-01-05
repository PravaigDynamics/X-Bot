# Quick Start Guide

**Get up and running in 5 minutes!**

## For Complete Beginners

### 1️⃣ Install Python
- Download from [python.org](https://www.python.org/downloads/)
- Check "Add Python to PATH" during installation
- Verify: Open Command Prompt and type `python --version`

### 2️⃣ Install VS Code
- Download from [code.visualstudio.com](https://code.visualstudio.com/)
- Install and open VS Code

### 3️⃣ Open This Project
- In VS Code: **File → Open Folder**
- Select the XAID11 folder

### 4️⃣ Install Packages
Open Terminal in VS Code (`` Ctrl+` ``) and run:
```bash
pip install -r requirements.txt
playwright install chromium
```

### 5️⃣ Set Up Credentials
1. Create a file named `.env` in the project folder
2. Copy content from `.env.example`
3. Replace with your actual credentials:
   - X/Twitter username and password
   - OpenAI API key from [platform.openai.com](https://platform.openai.com/)

### 6️⃣ Run the Bot
In the terminal, type:
```bash
streamlit run streamlit_app.py
```

A browser window will open with your control panel!

---

## First Run Checklist

Before you start:
- [ ] Python installed
- [ ] VS Code installed
- [ ] All packages installed (`pip install -r requirements.txt`)
- [ ] Playwright browsers installed (`playwright install chromium`)
- [ ] `.env` file created with your credentials
- [ ] OpenAI API key is valid and has credits
- [ ] You've reviewed the config.json settings

**Test Mode First:**
- Set `"post_replies": false` in config.json
- This lets you see what the bot does without actually posting

---

## Quick Commands

| Command | What It Does |
|---------|--------------|
| `streamlit run streamlit_app.py` | Start the visual interface |
| `python X-final.py` | Run the bot directly |
| `pip install -r requirements.txt` | Install/update packages |
| `Ctrl+C` | Stop the bot |

---

## Getting Your OpenAI API Key

1. Go to [platform.openai.com](https://platform.openai.com/)
2. Sign up or log in
3. Navigate to **API Keys**
4. Click **Create new secret key**
5. Copy the key (starts with `sk-`)
6. Paste it in your `.env` file

**Important:** Add credits to your OpenAI account! Each reply costs about $0.01-0.03.

---

## Common First-Time Issues

**"python: command not found"**
→ Python not installed or not in PATH. Reinstall and check "Add to PATH"

**"pip: command not found"**
→ Python installation didn't include pip. Reinstall Python

**"No module named 'streamlit'"**
→ Packages not installed. Run `pip install -r requirements.txt`

**Bot can't log in**
→ Check username/password in `.env` file are correct

**Browser opens but nothing happens**
→ Let the bot log in manually the first time, it will save the session

---

## Recommended First Settings

Edit `config.json` to start safely:

```json
{
  "keywords": ["AI", "technology"],
  "scroll_count": 3,
  "post_replies": false,
  "min_scroll_delay": 5,
  "max_scroll_delay": 10,
  "debug_mode": true
}
```

This configuration:
- Looks for AI and technology tweets
- Only scrolls 3 times (processes ~10-20 tweets)
- **DOESN'T actually post** (test mode)
- Uses safe, longer delays
- Shows detailed logs

---

## Next Steps

Once you're comfortable:

1. **Customize Your Prompt**
   - Edit `reply_prompt` in config.json
   - Make replies match your voice and style

2. **Adjust Keywords**
   - Add topics you're interested in
   - More specific = better quality matches

3. **Enable Posting**
   - Change `"post_replies": true` when ready
   - Start with low scroll_count (3-5)

4. **Monitor Costs**
   - Check OpenAI dashboard regularly
   - Each GPT-4 reply costs $0.01-0.03
   - Set billing limits in OpenAI account

---

**Need more help?** Check the full [README.md](README.md) for detailed documentation!

---

**Ready to engage? Let's go! 🚀**
