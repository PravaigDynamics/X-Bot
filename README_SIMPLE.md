# X (Twitter) Auto-Reply Bot

Hey there! 👋

So you want to automate replies on X (Twitter)? I built this tool to help me stay engaged on Twitter without spending hours glued to my screen. It searches for tweets about topics I care about and replies automatically using AI.

**What does this bot do?**
- Searches Twitter for specific keywords you choose
- Finds tweets from verified accounts
- Uses ChatGPT (OpenAI) to write smart, contextual replies
- Posts them automatically (or just shows you what it would post if you're testing)

Think of it like having an assistant that monitors Twitter for you and engages in conversations on your behalf.

---

## ⚠️ Real Talk - Read This First

**This is automation.** Twitter doesn't officially love bots, so:
- Start slow. Don't go crazy with hundreds of replies.
- Use it responsibly. The replies should add value, not spam.
- Test first before going live.
- Monitor your account. If Twitter gives you any warnings, stop immediately.

**It costs money.** Well, sort of:
- The bot itself is free (my gift to you!)
- But OpenAI charges for each AI-generated reply (~$0.01-0.03 per reply)
- So if you send 100 replies, expect $1-3 in OpenAI costs
- Set spending limits in your OpenAI account to avoid surprises

I'm not responsible if your account gets flagged or banned. Use common sense.

---

## 🎯 What You Need

Before we start, make sure you have:

1. **A Windows computer** (this guide is for Windows)
2. **A Twitter/X account** you want to automate
3. **An OpenAI account with API access** ([sign up here](https://platform.openai.com/))
   - You'll need to add a payment method
   - Get your API key ready
4. **About 10 minutes** for initial setup

Don't worry if you've never coded before. I'll walk you through everything.

---

## 🚀 Getting Started (First Time Setup)

### Step 1: Install Python

Python is the programming language this bot runs on. Don't panic - you just need to install it once.

1. Go to [python.org/downloads](https://www.python.org/downloads/)
2. Download Python (get version 3.10 or newer)
3. **IMPORTANT:** When installing, check the box that says **"Add Python to PATH"**
   - This is the most common mistake people make
   - Without this, nothing will work
4. Click through the rest of the installation

**Test it worked:**
- Open Command Prompt (search for "cmd" in Windows)
- Type: `python --version`
- You should see something like "Python 3.10.x"
- If you get an error, you forgot to check "Add to PATH" - reinstall Python

### Step 2: Download This Project

1. Download this entire folder to your computer
2. Put it somewhere you can find it (like `D:\XAID11` or `C:\TwitterBot`)
3. Remember where you put it!

### Step 3: Get Your OpenAI API Key

1. Go to [platform.openai.com](https://platform.openai.com/)
2. Sign up or log in
3. Click on your profile → "API keys"
4. Click "Create new secret key"
5. **Copy it immediately** - you can't see it again!
6. Save it in a text file temporarily

It looks like: `sk-proj-abc123xyz...`

**Add billing:**
- Go to Settings → Billing
- Add a payment method
- Set a spending limit (I recommend $10 to start)

### Step 4: Run the Setup Script

This is the easiest part. I created a script that does everything for you.

1. Go to the folder where you put this project
2. **Double-click `start_bot.bat`**
3. A black window (command prompt) will open

**What happens next:**
- It checks if Python is installed ✓
- It installs all the required software packages (takes 2-5 minutes)
- It downloads a browser for automation
- It opens a file called `.env` for you to add your passwords

### Step 5: Add Your Credentials

When the `.env` file opens in Notepad, you'll see this:

```
X_USERNAME=your_twitter_username_here
X_PASSWORD=your_twitter_password_here
OPENAI_API_KEY=sk-your-openai-api-key-here
```

**Replace with your actual info:**
```
X_USERNAME=tech_amyra
X_PASSWORD=YourTwitterPassword123
OPENAI_API_KEY=sk-proj-abc123xyz...
```

- **X_USERNAME**: Your Twitter handle (without the @)
- **X_PASSWORD**: Your Twitter password
- **OPENAI_API_KEY**: The key you copied earlier

**Save the file** (Ctrl+S) and close Notepad.

Press any key in the command window to continue.

### Step 6: It's Running!

Your web browser will open automatically with a control panel at:
**http://localhost:8501**

🎉 **You're done with setup!**

---

## 🎮 How to Use It

Once the web interface opens, you'll see a dashboard. Here's what everything means:

### Control Panel (Left Side)

**Status:**
- Green = Running
- Red = Stopped

**Start Automation Button:**
- Click this to start the bot
- It will open a browser, log into Twitter, and start working

### Configuration Section

**Keywords:**
- What topics to search for
- One per line
- Example: "AI", "startups", "technology"

**Scroll Count:**
- How many times to scroll through tweets
- Higher = more tweets to reply to
- Start with 3-5 for testing

**Post Replies Toggle:**
- OFF (false) = Test mode - shows what it WOULD post but doesn't actually post
- ON (true) = Production - actually posts replies
- **Always test with this OFF first!**

**Debug Mode:**
- ON = Shows detailed logs and saves screenshots
- Helpful for troubleshooting

**AI Response Template:**
- This tells ChatGPT how to reply
- Customize this to match your voice
- Current default: Professional, concise, adds value

### Statistics Panel (Right Side)

Shows you:
- How long it's been running
- How many tweets it processed
- How many replies it sent

---

## 🎬 First Test Run

Let's do a safe test run:

1. **In the Configuration section:**
   - Set Keywords to something relevant (like "AI" or your interests)
   - Set Scroll Count to **3**
   - Make sure "Post Replies" is **OFF** (false)
   - Turn Debug Mode **ON**

2. **Save Configuration** (click the save button)

3. **Click "Start Automation"**

4. **Watch what happens:**
   - A browser window opens
   - It logs into your Twitter
   - It searches for your keywords
   - It shows you what replies it WOULD send (but doesn't actually post)

5. **Check the logs** to see what replies it generated

6. **If you're happy with the results**, turn "Post Replies" ON and run it again

---

## ⚙️ Customizing Your Bot

### Change What Topics It Searches For

Edit the **Keywords** in the web interface:
```
AI
machine learning
startups
your niche here
```

### Change How It Replies

Edit the **AI Response Template**. This is the instruction given to ChatGPT.

**Current default:**
```
Speak like an independent defence technology builder who watches India's progress
closely and respects serious work. Practical solutions and real examples.
Crisp and direct. One to two lines maximum.
```

**Change it to match YOUR voice:**
```
Reply as a helpful entrepreneur. Be friendly, encouraging, and share practical
advice. Keep it under 2 sentences. Add value to the conversation.
```

### Adjust Speed and Frequency

In the **Timing** tab:
- **Scroll Delays**: How long to wait between scrolling (3-8 seconds is safe)
- **Action Delays**: How long to wait between actions (0.5-2.5 seconds)

**Longer delays = more human-like = safer**

### Control How Many Tweets to Process

**Scroll Count** determines this:
- 3 scrolls = ~10-20 tweets
- 5 scrolls = ~20-30 tweets
- 10 scrolls = ~40-60 tweets

Start small!

---

## 🔄 Daily Usage

After your first setup, using the bot is super simple:

### Option 1: Quick Start (Fastest)
1. Double-click **`quick_start.bat`**
2. Browser opens automatically
3. Click "Start Automation"

### Option 2: Full Start (If you updated something)
1. Double-click **`start_bot.bat`**
2. Waits a bit longer (checks for updates)
3. Browser opens automatically

### To Stop the Bot
- Press **Ctrl+C** in the command window, OR
- Just close the command window

---

## 🐛 Troubleshooting

### "Python: command not found"

You didn't check "Add Python to PATH" during installation.
- Uninstall Python
- Reinstall and CHECK THAT BOX
- Restart your computer

### "Can't log into Twitter"

- Make sure your username/password in `.env` are correct
- If you have 2-factor authentication, you might need to disable it temporarily
- The browser will open - you can log in manually if needed

### "No replies are posting"

Check these:
- Is "Post Replies" turned ON in settings?
- Did it find verified accounts? (It only replies to verified users)
- Check your OpenAI account - do you have credits?

### "Rate limit exceeded" from OpenAI

You ran out of OpenAI credits.
- Add more money to your OpenAI account
- Check your spending limits

### Browser opens and closes immediately

- Check the logs in the command window for errors
- Your credentials might be wrong in `.env`
- Try running `start_bot.bat` again

### Application won't start

1. Open Command Prompt
2. Navigate to your project folder: `cd D:\XAID11`
3. Run: `pip install -r requirements.txt`
4. Try again

---

## 💡 Pro Tips

1. **Start in test mode** - Always run with "Post Replies" OFF first
2. **Use specific keywords** - "AI startups in healthcare" is better than just "AI"
3. **Customize the AI prompt** - Make it sound like YOU, not a robot
4. **Monitor costs** - Check your OpenAI dashboard regularly
5. **Be genuine** - The goal is real engagement, not spam
6. **Don't overdo it** - 10-20 replies per day is plenty
7. **Read before posting** - Check the screenshots folder to see what it posted

---

## 📁 Important Files

| File | What It Does |
|------|-------------|
| `start_bot.bat` | Main startup script (use this first time) |
| `quick_start.bat` | Fast startup (daily use) |
| `.env` | Your passwords and API keys (NEVER SHARE THIS) |
| `config.json` | Bot settings (keywords, timing, etc.) |
| `X-final.py` | The actual bot code |
| `streamlit_app.py` | Web interface code |
| `screenshots/` | Debug screenshots (if debug mode is on) |

---

## 🔒 Security & Privacy

**Your `.env` file contains sensitive info:**
- Twitter password
- OpenAI API key

**Never:**
- Share this file with anyone
- Post it online
- Commit it to GitHub
- Email it to anyone

**It's already protected:**
- Listed in `.gitignore` (won't be uploaded to GitHub)
- Only stored on your computer

**Monitor your accounts:**
- Check OpenAI usage weekly
- Watch your Twitter account for warnings
- Set spending limits in OpenAI

---

## ❓ FAQ

**Q: Will this get my Twitter account banned?**
A: Maybe, if you abuse it. Start slow, be genuine, don't spam. I use it responsibly and haven't had issues, but I can't guarantee anything.

**Q: How much does it cost?**
A: Just the OpenAI API costs (~$0.01-0.03 per reply). Everything else is free.

**Q: Can I run this 24/7?**
A: Technically yes, but I don't recommend it. A few hours a day is safer.

**Q: Does it work on Mac/Linux?**
A: The code works, but these batch files are Windows-only. Mac/Linux users need to run commands manually.

**Q: Can I customize the replies?**
A: Absolutely! Edit the "AI Response Template" in the web interface.

**Q: Will people know it's a bot?**
A: The AI makes it sound pretty natural. But if you reply too much, people might notice patterns.

**Q: What if I don't have a credit card for OpenAI?**
A: Unfortunately, you need one. OpenAI requires payment info for API access.

---

## 🙏 Final Notes

I built this for myself and I'm sharing it with you. Use it wisely:

- ✅ Engage genuinely with your community
- ✅ Add value to conversations
- ✅ Start slow and test thoroughly
- ✅ Monitor your accounts and costs
- ❌ Don't spam
- ❌ Don't use it for harassment
- ❌ Don't violate Twitter's terms

**This is a tool.** Like any tool, it can be used well or poorly. Be one of the good ones.

If this helps you, pay it forward - help someone else learn something new.

---

## 🆘 Need Help?

1. Check the [Troubleshooting](#-troubleshooting) section above
2. Look in the command window for error messages
3. Turn on Debug Mode to see detailed logs
4. Check the `screenshots` folder to see what the bot is seeing

---

**Happy automating! 🚀**

*Remember: With great automation comes great responsibility. Use it well.*

---

*Last updated: January 2026*
*Created by: You (with help from AI)*
