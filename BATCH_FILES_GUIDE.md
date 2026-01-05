# Batch Files Guide

## Quick Reference

| File | Purpose | When to Use |
|------|---------|-------------|
| **start_bot.bat** | Full setup + start | First time, or after updates |
| **quick_start.bat** | Quick start | Daily use (skips installation) |

---

## 📋 start_bot.bat (Recommended for First Time)

**What it does:**
1. ✅ Checks Python installation
2. ✅ Installs/updates all required packages
3. ✅ Installs Playwright browsers
4. ✅ Creates .env file if missing
5. ✅ Creates config.json if missing
6. ✅ Starts the Streamlit web interface

**How to use:**
1. Double-click `start_bot.bat`
2. Wait for installation to complete
3. If prompted, configure your `.env` file with credentials
4. Browser opens automatically at http://localhost:8501

**First time setup:**
- The script will open `.env` file in Notepad if it doesn't exist
- Add your X username, password, and OpenAI API key
- Save and close Notepad
- Press any key to continue

---

## ⚡ quick_start.bat (Fast Start)

**What it does:**
- Skips installation checks
- Immediately starts the application
- Much faster startup time

**How to use:**
1. Double-click `quick_start.bat`
2. Browser opens automatically

**When to use:**
- After initial setup is complete
- For daily/regular use
- When you know everything is already installed

---

## 🛑 How to Stop the Application

**Option 1:** Close the command window
**Option 2:** Press `Ctrl+C` in the command window
**Option 3:** Use the Streamlit interface (if it has a stop button)

---

## 🔧 Troubleshooting

### "Python is not installed or not in PATH"
**Solution:** Install Python from https://www.python.org/downloads/
- Make sure to check "Add Python to PATH" during installation
- Restart your computer after installation

### "pip: command not found"
**Solution:** Reinstall Python with pip included (it's usually included by default)

### "Some packages failed to install"
**Solution:**
1. Open Command Prompt as Administrator
2. Navigate to project folder: `cd d:\XAID11`
3. Run: `pip install -r requirements.txt`

### Browser doesn't open automatically
**Solution:** Manually open: http://localhost:8501

### ".env file not configured"
**Solution:**
1. Open `.env` file in Notepad
2. Replace placeholder values with your actual credentials:
   ```
   X_USERNAME=your_twitter_username
   X_PASSWORD=your_twitter_password
   OPENAI_API_KEY=sk-your-api-key-here
   ```
3. Save and restart the application

---

## 📝 What You Need Before Running

- ✅ Windows PC
- ✅ Python 3.10 or newer installed
- ✅ Internet connection
- ✅ X (Twitter) account credentials
- ✅ OpenAI API key with credits

---

## 🔒 Security Notes

- Never share your `.env` file
- Never commit `.env` to GitHub
- Keep your OpenAI API key private
- Monitor your API usage to avoid unexpected costs

---

## 💡 Tips

1. **First time?** Use `start_bot.bat` - it sets up everything
2. **Daily use?** Use `quick_start.bat` - it's faster
3. **Updated code?** Run `start_bot.bat` to reinstall packages
4. **Testing mode?** Set `"post_replies": false` in config.json

---

## 📊 Next Steps After Starting

Once the Streamlit interface opens:

1. **Check Environment Status** - Verify credentials are loaded ✅
2. **Review Configuration** - Adjust keywords, scroll count, delays
3. **Test Mode First** - Set `post_replies: false` to test without posting
4. **Monitor Stats** - Watch tweets processed and replies sent
5. **Start Automation** - Click the "Start Automation" button

---

**Need help?** Check the main [README.md](README.md) for detailed documentation.
