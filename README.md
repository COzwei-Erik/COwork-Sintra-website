# COwork Sintra - Coworking Space Website

A modern, responsive website for COwork Sintra, a coworking space in Sintra, Portugal. Built with Next.js 14, TypeScript, and Tailwind CSS.

## Features

- 🎨 Modern, responsive design
- 📱 Mobile-first approach
- ⚡ Fast performance with Next.js 14
- 📧 Working contact form with email functionality
- 🎯 SEO optimized
- 🔧 TypeScript for type safety
- 🎨 Tailwind CSS for styling

## Tech Stack

- **Framework**: Next.js 14 (App Router)
- **Language**: TypeScript
- **Styling**: Tailwind CSS
- **Email**: Nodemailer
- **Deployment**: Vercel (recommended)

## Getting Started

### Prerequisites

- Node.js 18+ 
- npm or yarn

### Installation

1. Clone the repository:
```bash
git clone <repository-url>
cd cowork-sintra
```

2. Install dependencies:
```bash
npm install
# or
yarn install
```

3. Set up environment variables:
```bash
cp env.example .env.local
```

Edit `.env.local` and add your email configuration:
```env
SMTP_HOST=smtp.gmail.com
SMTP_PORT=587
SMTP_USER=your-email@gmail.com
SMTP_PASS=your-app-password
CONTACT_EMAIL=hello@coworksintra.pt
```

### Email Configuration

For Gmail, you'll need to:
1. Enable 2-factor authentication
2. Generate an App Password
3. Use the App Password in `SMTP_PASS`

### Development

Run the development server:
```bash
npm run dev
# or
yarn dev
```

Open [http://localhost:3000](http://localhost:3000) to view the website.

### Building for Production

```bash
npm run build
# or
yarn build
```

## Project Structure

```
src/
├── app/
│   ├── api/
│   │   └── contact/
│   │       └── route.ts          # Contact form API endpoint
│   ├── globals.css               # Global styles
│   ├── layout.tsx                # Root layout
│   └── page.tsx                  # Home page
├── components/
│   ├── ContactForm.tsx           # Contact form component
│   ├── Features.tsx              # Features section
│   ├── Footer.tsx                # Footer component
│   ├── Header.tsx                # Header with navigation
│   ├── Hero.tsx                  # Hero section
│   └── Pricing.tsx               # Pricing section
```

## Deployment

### Vercel (Recommended)

1. Push your code to GitHub
2. Connect your repository to Vercel
3. Add environment variables in Vercel dashboard
4. Deploy!

### Other Platforms

The app can be deployed to any platform that supports Next.js:
- Netlify
- Railway
- DigitalOcean App Platform
- AWS Amplify

## Customization

### Colors
Edit `tailwind.config.js` to customize the color scheme:
```javascript
theme: {
  extend: {
    colors: {
      primary: '#1f2937',
      secondary: '#6b7280',
      accent: '#3b82f6',
    },
  },
}
```

### Content
Update the content in the component files:
- `src/components/Hero.tsx` - Main headline and description
- `src/components/Features.tsx` - Features and amenities
- `src/components/Pricing.tsx` - Pricing plans
- `src/components/ContactForm.tsx` - Contact information

### Images
Replace placeholder content with actual images:
- Add images to `public/` directory
- Update image paths in components

## Contributing

1. Fork the repository
2. Create a feature branch
3. Make your changes
4. Test thoroughly
5. Submit a pull request

## License

This project is licensed under the MIT License.

## Support

For support, email hello@coworksintra.pt or create an issue in the repository.






