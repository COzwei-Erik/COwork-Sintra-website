# Running COwork Sintra with Docker (No Node.js Required)

This guide shows you how to run the COwork Sintra website using Docker, without needing to install Node.js on your system.

## Prerequisites

- Docker Desktop installed on your system
- Git (to clone the repository)

## Quick Start

1. **Clone the repository** (if you haven't already):
   ```bash
   git clone <your-repository-url>
   cd cowork-sintra
   ```

2. **Set up environment variables**:
   ```bash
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

3. **Build and run with Docker Compose**:
   ```bash
   docker-compose up --build
   ```

4. **Access the website**:
   Open your browser and go to `http://localhost:3000`

## Alternative: Using Docker directly

If you prefer not to use Docker Compose:

1. **Build the Docker image**:
   ```bash
   docker build -t cowork-sintra .
   ```

2. **Run the container**:
   ```bash
   docker run -p 3000:3000 --env-file .env.local cowork-sintra
   ```

## Stopping the Application

- **With Docker Compose**: Press `Ctrl+C` in the terminal, or run `docker-compose down`
- **With Docker directly**: Press `Ctrl+C` in the terminal, or run `docker stop <container-id>`

## Development Mode

For development with hot reloading:

1. **Build the development image**:
   ```bash
   docker build -t cowork-sintra-dev --target development .
   ```

2. **Run in development mode**:
   ```bash
   docker run -p 3000:3000 -v $(pwd):/app --env-file .env.local cowork-sintra-dev
   ```

## Troubleshooting

### Port already in use
If port 3000 is already in use, change the port in `docker-compose.yml`:
```yaml
ports:
  - "3001:3000"  # Use port 3001 instead
```

### Environment variables not working
Make sure your `.env.local` file exists and contains the correct values.

### Build errors
If you encounter build errors, try:
```bash
docker system prune -a
docker-compose up --build
```

## Advantages of Using Docker

- ✅ No need to install Node.js locally
- ✅ Consistent environment across different machines
- ✅ Easy to share and deploy
- ✅ Isolated from your system
- ✅ Works on Windows, Mac, and Linux

## Next Steps

Once the application is running, you can:
1. Customize the content in the component files
2. Add your own images to the `public/` directory
3. Deploy to Vercel or other platforms
4. Set up your email configuration for the contact form






