# Setup Guide for COwork Sintra Website

## Prerequisites

Before running this project, you need to install Node.js on your system.

### Installing Node.js

#### Option 1: Download from Official Website
1. Go to https://nodejs.org/
2. Download the LTS version (recommended)
3. Run the installer and follow the setup wizard
4. Restart your terminal/command prompt

#### Option 2: Using Chocolatey (if installed)
```bash
choco install nodejs
```

#### Option 3: Using winget (Windows Package Manager)
```bash
winget install OpenJS.NodeJS
```

### Verify Installation
After installation, verify Node.js is installed:
```bash
node --version
npm --version
```

## Project Setup

Once Node.js is installed, follow these steps:

1. **Install Dependencies**
   ```bash
   npm install
   ```

2. **Set up Environment Variables**
   ```bash
   # Copy the example environment file
   copy env.example .env.local
   ```
   
   Edit `.env.local` and add your email configuration:
   ```env
   SMTP_HOST=smtp.gmail.com
   SMTP_PORT=587
   SMTP_USER=your-email@gmail.com
   SMTP_PASS=your-app-password
   CONTACT_EMAIL=hello@coworksintra.pt
   ```

3. **Run Development Server**
   ```bash
   npm run dev
   ```

4. **Open in Browser**
   Navigate to http://localhost:3000

## Email Configuration

For the contact form to work, you need to configure email settings:

### Gmail Setup
1. Enable 2-factor authentication on your Gmail account
2. Generate an App Password:
   - Go to Google Account settings
   - Security → 2-Step Verification → App passwords
   - Generate a new app password for "Mail"
3. Use the generated password in your `.env.local` file

### Alternative Email Services
You can use other email services like:
- SendGrid
- Mailgun
- AWS SES
- Outlook/Hotmail

Update the SMTP settings in `.env.local` accordingly.

## Deployment

### Deploy to Vercel (Recommended)

1. **Push to GitHub**
   ```bash
   git init
   git add .
   git commit -m "Initial commit"
   git remote add origin <your-github-repo-url>
   git push -u origin main
   ```

2. **Deploy to Vercel**
   - Go to https://vercel.com
   - Sign up/Login with GitHub
   - Import your repository
   - Add environment variables in Vercel dashboard
   - Deploy!

### Environment Variables in Vercel
Add these environment variables in your Vercel project settings:
- `SMTP_HOST`
- `SMTP_PORT`
- `SMTP_USER`
- `SMTP_PASS`
- `CONTACT_EMAIL`

## Troubleshooting

### Common Issues

1. **"node is not recognized"**
   - Node.js is not installed or not in PATH
   - Restart your terminal after installation

2. **"npm is not recognized"**
   - npm comes with Node.js
   - Reinstall Node.js if npm is missing

3. **Email not sending**
   - Check your SMTP credentials
   - Verify 2FA is enabled for Gmail
   - Check firewall/antivirus settings

4. **Build errors**
   - Clear node_modules and reinstall:
     ```bash
     rm -rf node_modules package-lock.json
     npm install
     ```

## Support

If you encounter any issues:
1. Check the troubleshooting section above
2. Review the README.md file
3. Check the console for error messages
4. Ensure all environment variables are set correctly






