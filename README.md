# X Automation Bot

> **Intelligent Twitter/X Bot that automatically finds relevant tweets and replies with AI-generated responses**

## What Does This Tool Do?

This automation tool helps you engage with relevant conversations on X (formerly Twitter) automatically. Here's what it does:

1. **Searches for Keywords** - Finds tweets containing specific keywords you choose (e.g., "AI", "defence manufacturing")
2. **Filters Quality Content** - Only replies to verified accounts to ensure quality engagement
3. **Generates Smart Replies** - Uses OpenAI GPT-4 to create thoughtful, contextual responses
4. **Posts Automatically** - Submits replies that match the tone and context of the original tweet
5. **Tracks Progress** - Shows you statistics on tweets processed and replies sent

**Perfect for:** Content creators, thought leaders, businesses, and professionals who want to maintain active engagement on X without spending hours manually replying.

---

## Prerequisites (What You Need)

Before starting, make sure you have:

- **A Computer** running Windows, Mac, or Linux
- **Internet Connection** for downloading tools and running the bot
- **X (Twitter) Account** that you want to use for automation
- **OpenAI API Key** (you'll get this from OpenAI's website)
- **Basic Computer Skills** (ability to install software and follow instructions)

---

## Step-by-Step Installation Guide

### Step 1: Install Python

Python is the programming language this tool is written in.

1. Go to [python.org/downloads](https://www.python.org/downloads/)
2. Download **Python 3.10 or newer**
3. **IMPORTANT:** During installation, check the box that says **"Add Python to PATH"**
4. Complete the installation

**To verify Python is installed:**
- Open Command Prompt (Windows) or Terminal (Mac/Linux)
- Type: `python --version`
- You should see something like `Python 3.10.x`

### Step 2: Install VS Code (Recommended)

VS Code is a code editor that makes it easy to work with this project.

1. Go to [code.visualstudio.com](https://code.visualstudio.com/)
2. Download and install VS Code for your operating system
3. Open VS Code after installation

### Step 3: Download This Project

1. Download this project as a ZIP file or clone it using Git
2. Extract the ZIP file to a folder on your computer (e.g., `C:\Users\YourName\XAID11`)
3. **Open VS Code**
4. Click **File → Open Folder**
5. Select the folder where you extracted the project

### Step 4: Install Required Packages

The project needs several Python packages to work. Installing them is easy:

1. In VS Code, open a new terminal:
   - Click **Terminal → New Terminal** (or press `` Ctrl+` ``)

2. You should see a terminal window at the bottom of VS Code

3. Type the following command and press Enter:
   ```bash
   pip install -r requirements.txt
   ```

4. Wait for all packages to install (this might take 2-5 minutes)

5. After installation completes, install Playwright browsers:
   ```bash
   playwright install chromium
   ```

### Step 5: Get Your OpenAI API Key

1. Go to [platform.openai.com](https://platform.openai.com/)
2. Sign up or log in
3. Go to **API Keys** section
4. Click **"Create new secret key"**
5. **Copy the key** (it looks like: `sk-...`) - you'll need this in the next step
6. **IMPORTANT:** Save this key somewhere safe - you won't be able to see it again!

### Step 6: Set Up Your Credentials

You need to create a file that stores your sensitive information (passwords, API keys).

1. In VS Code, create a new file in the project folder:
   - Right-click in the file explorer on the left
   - Select **New File**
   - Name it `.env` (yes, with a dot at the start!)

2. Copy and paste this template into the `.env` file:
   ```
   X_USERNAME=your_twitter_username
   X_PASSWORD=your_twitter_password
   OPENAI_API_KEY=sk-your-openai-api-key-here
   ```

3. Replace the values with your actual credentials:
   - `X_USERNAME` - Your X/Twitter username (without @)
   - `X_PASSWORD` - Your X/Twitter password
   - `OPENAI_API_KEY` - The key you got from OpenAI

4. **Save the file** (Ctrl+S or Cmd+S)

**Example:**
```
X_USERNAME=john_doe
X_PASSWORD=MySecurePassword123
OPENAI_API_KEY=sk-proj-abc123xyz789...
```

**Security Note:** The `.env` file is already listed in `.gitignore`, so it won't be uploaded to GitHub if you share your code.

---

## How to Use the Bot

### Using the Visual Interface (Recommended for Beginners)

1. **Open Terminal in VS Code** (Terminal → New Terminal)

2. **Start the interface** by typing:
   ```bash
   streamlit run streamlit_app.py
   ```

3. **A web browser will open** automatically showing the control panel

4. **Configure Your Bot:**
   - **Keywords:** Enter words/phrases you want to search for (one per line)
   - **Scroll Count:** How many times to scroll through tweets (more = more tweets)
   - **AI Prompt:** Customize how the bot should reply
   - **Timing Settings:** Adjust delays to make the bot more human-like

5. **Click "Start Automation"** to begin

6. **Monitor Progress:**
   - See real-time statistics
   - Track tweets processed and replies sent
   - View runtime

7. **To Stop:** Click the "Stop" button or close the terminal

### Using the Command Line (Advanced)

If you prefer to run the bot directly:

1. Open Terminal in VS Code
2. Type:
   ```bash
   python X-final.py
   ```
3. The bot will start running based on your `config.json` settings
4. Press `Ctrl+C` to stop

---

## Configuration Guide

### config.json File

This file controls how the bot behaves. Here's what each setting means:

```json
{
  "keywords": ["AI", "India"],              // Words to search for
  "scroll_count": 10,                       // How many scrolls through timeline
  "post_replies": true,                     // true = actually post, false = test mode
  "min_scroll_delay": 3,                    // Minimum seconds between scrolls
  "max_scroll_delay": 8,                    // Maximum seconds between scrolls
  "min_action_delay": 0.5,                  // Minimum seconds between actions
  "max_action_delay": 2.5,                  // Maximum seconds between actions
  "debug_mode": true,                       // Show detailed logs
  "max_reply_attempts": 15,                 // How many times to retry posting
  "reply_prompt": "Your AI instruction..."  // How the AI should reply
}
```

**Editing the Configuration:**

1. Open `config.json` in VS Code
2. Modify values (keep the format the same!)
3. Save the file
4. Restart the bot for changes to take effect

**Tips:**
- **Start with `post_replies: false`** to test without actually posting
- **Use longer delays** to avoid rate limiting
- **Customize the prompt** to match your voice and style

---

## Understanding the Files

| File | Purpose |
|------|---------|
| `X-final.py` | Main automation script that does the actual work |
| `streamlit_app.py` | Visual interface for controlling the bot |
| `config.json` | Configuration settings |
| `.env` | Your private credentials (never share this!) |
| `requirements.txt` | List of Python packages needed |
| `automation_stats.json` | Statistics from your automation runs |

---

## Troubleshooting

### "Command not found: python"
- **Solution:** Make sure Python is installed and added to PATH (see Step 1)
- Try using `python3` instead of `python`

### "pip: command not found"
- **Solution:** Make sure Python is properly installed with pip included

### "Module not found" errors
- **Solution:** Run `pip install -r requirements.txt` again

### Bot can't log in to X
- **Check:** Your username and password in `.env` are correct
- **Check:** Your X account doesn't have 2FA enabled (two-factor authentication can cause issues)
- **Solution:** Log in manually when the browser opens

### Replies aren't posting
- **Check:** `post_replies` is set to `true` in `config.json`
- **Check:** The bot found verified accounts (it only replies to verified users)
- **Check:** Your OpenAI API key is valid and has credits

### "Rate limit exceeded" from OpenAI
- **Solution:** You've used up your OpenAI API credits. Add more credits to your account

### Browser closes immediately
- **Check:** Your credentials in `.env` are correct
- **Check:** Look for error messages in the terminal

---

## Best Practices & Safety

### ⚠️ Important Warnings

1. **Respect X's Terms of Service**
   - Use reasonable delays between actions
   - Don't spam or mass-follow
   - This tool is for legitimate engagement only

2. **Start Slow**
   - Begin with `scroll_count: 5` or less
   - Use longer delays initially
   - Monitor your account for any warnings from X

3. **Test Mode First**
   - Set `post_replies: false` initially
   - Verify the bot is finding the right tweets
   - Check the generated replies make sense

4. **API Costs**
   - Each reply costs money (OpenAI API usage)
   - Monitor your OpenAI dashboard for costs
   - Set up billing limits in your OpenAI account

5. **Never Share Your `.env` File**
   - Contains your passwords and API keys
   - Anyone with this can access your accounts
   - Don't commit it to GitHub or share it

### Recommended Settings for Beginners

```json
{
  "keywords": ["your", "topics"],
  "scroll_count": 5,
  "post_replies": false,
  "min_scroll_delay": 5,
  "max_scroll_delay": 10,
  "min_action_delay": 1,
  "max_action_delay": 3,
  "debug_mode": true,
  "max_reply_attempts": 3
}
```

---

## Features

- ✅ **Persistent Login Session** - Stays logged in between runs
- ✅ **Human-like Behavior** - Random delays and typing patterns
- ✅ **Smart Reply Generation** - Context-aware responses using GPT-4
- ✅ **Verified Accounts Only** - Ensures quality engagement
- ✅ **Visual Dashboard** - Real-time monitoring and control
- ✅ **Flexible Configuration** - Customize everything to your needs
- ✅ **Safety Features** - Prevents replying to own tweets
- ✅ **Debug Mode** - Screenshots and detailed logs for troubleshooting

---

## FAQ

**Q: Will this get my account banned?**
A: If used responsibly with reasonable delays and genuine engagement, the risk is low. However, any automation carries some risk. Start conservatively.

**Q: How much does it cost to run?**
A: The main cost is OpenAI API usage (about $0.01-0.03 per reply with GPT-4). Everything else is free.

**Q: Can I run this 24/7?**
A: Technically yes, but not recommended. Running for a few hours a day is safer and more sustainable.

**Q: Does it work with X Premium/Blue?**
A: Yes, it works with any X account type.

**Q: Can I customize the AI replies?**
A: Yes! Edit the `reply_prompt` in `config.json` to change how the AI responds.

**Q: Will people know it's a bot?**
A: The replies are designed to sound natural and human. However, if you post too frequently, people might notice patterns.

---

## Support & Contributing

### Getting Help

If you encounter issues:
1. Check the **Troubleshooting** section above
2. Look for error messages in the terminal
3. Enable `debug_mode: true` for detailed logs
4. Check the `screenshots` folder for visual debugging

### Reporting Issues

Found a bug? Please provide:
- Error messages from terminal
- Your configuration (without passwords!)
- Steps to reproduce the issue

---

## License & Disclaimer

This tool is provided as-is for educational and legitimate engagement purposes only.

**⚠️ Disclaimer:**
- Use this tool responsibly and ethically
- Respect X's Terms of Service and API limits
- The authors are not responsible for misuse or account restrictions
- Always review generated replies before they're posted in production
- Automation should enhance, not replace, genuine human engagement

---

## Credits

**Built with:**
- Python 3.10+
- Playwright (browser automation)
- OpenAI GPT-4 (AI reply generation)
- Streamlit (web interface)

---

**Made with ❤️ for productive engagement on X**

*Last Updated: December 2025*
