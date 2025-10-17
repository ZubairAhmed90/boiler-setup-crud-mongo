# Deployment Configuration Files

This directory contains deployment configuration files for various platforms.

## Files Overview

### Vercel (Frontend)
- `vercel.json` - Root Vercel configuration
- `client/vercel.json` - Client-specific Vercel configuration

### Railway (Backend)
- `railway.toml` - Root Railway configuration
- `server/railway.toml` - Server-specific Railway configuration
- `nixpacks.toml` - Nixpacks build configuration

### Scripts
- `deploy.sh` - Automated deployment script
- `setup.sh` - Initial setup script

## Quick Deployment

### Prerequisites
1. Install Railway CLI: `npm install -g @railway/cli`
2. Install Vercel CLI: `npm install -g vercel`
3. Set up MongoDB Atlas database
4. Push code to GitHub

### Automated Deployment
```bash
# Make script executable
chmod +x deploy.sh

# Run deployment script
./deploy.sh
```

### Manual Deployment

#### Backend (Railway)
```bash
# Login to Railway
railway login

# Deploy from server directory
cd server
railway up
```

#### Frontend (Vercel)
```bash
# Login to Vercel
vercel login

# Deploy from client directory
cd client
vercel --prod
```

## Environment Variables

### Backend (Railway)
```env
MONGO_URI=mongodb+srv://username:password@cluster.mongodb.net/mern-crud-boilerplate
JWT_SECRET=your-super-secret-jwt-key-for-production
PORT=5000
NODE_ENV=production
CLIENT_URL=https://your-vercel-app.vercel.app
```

### Frontend (Vercel)
```env
VITE_API_URL=https://your-railway-app.railway.app/api
```

## Configuration Details

### Vercel Configuration
- **Build Command**: `cd client && npm run build`
- **Output Directory**: `client/dist`
- **Framework**: Vite
- **Rewrites**: SPA routing support

### Railway Configuration
- **Builder**: Nixpacks
- **Start Command**: `cd server && npm start`
- **Health Check**: `/api/health`
- **Restart Policy**: On failure with max retries

## Troubleshooting

### Common Issues
1. **Build Failures**: Check Node.js version compatibility
2. **Environment Variables**: Ensure all required variables are set
3. **CORS Errors**: Verify CLIENT_URL matches your Vercel domain
4. **Database Connection**: Check MongoDB Atlas connection string

### Useful Commands
```bash
# Check Railway logs
railway logs

# Check Vercel logs
vercel logs

# Redeploy Railway
railway up

# Redeploy Vercel
vercel --prod
```

## Security Notes

1. **Never commit .env files** to version control
2. **Use strong JWT secrets** in production
3. **Enable HTTPS** (automatic with Vercel/Railway)
4. **Set up proper CORS** configuration
5. **Use environment-specific databases**

## Support

For detailed deployment instructions, see:
- [DEPLOYMENT.md](../DEPLOYMENT.md)
- [ENVIRONMENT.md](../ENVIRONMENT.md)
- [DEVELOPMENT.md](../DEVELOPMENT.md)
