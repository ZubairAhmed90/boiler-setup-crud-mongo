# Deployment Guide

This guide covers deploying the MERN CRUD Boilerplate to production using:
- **Frontend**: Vercel
- **Backend**: Railway
- **Database**: MongoDB Atlas

## Prerequisites

1. **MongoDB Atlas Account** - [Sign up here](https://www.mongodb.com/atlas)
2. **Vercel Account** - [Sign up here](https://vercel.com)
3. **Railway Account** - [Sign up here](https://railway.app)
4. **GitHub Repository** - Push your code to GitHub

## Step 1: Database Setup (MongoDB Atlas)

1. **Create a new cluster** in MongoDB Atlas
2. **Create a database user** with read/write permissions
3. **Whitelist IP addresses** (use 0.0.0.0/0 for Railway)
4. **Get connection string** - copy the MongoDB URI

## Step 2: Backend Deployment (Railway)

### Option A: Deploy via Railway Dashboard

1. **Connect GitHub** to Railway
2. **Create new project** from GitHub repository
3. **Select the server folder** as root directory
4. **Set environment variables**:
   ```env
   MONGO_URI=mongodb+srv://username:password@cluster.mongodb.net/mern-crud-boilerplate
   JWT_SECRET=your-super-secret-jwt-key-for-production
   PORT=5000
   NODE_ENV=production
   CLIENT_URL=https://your-vercel-app.vercel.app
   ```
5. **Deploy** - Railway will automatically build and deploy

### Option B: Deploy via Railway CLI

1. **Install Railway CLI**:
   ```bash
   npm install -g @railway/cli
   ```

2. **Login to Railway**:
   ```bash
   railway login
   ```

3. **Initialize project**:
   ```bash
   cd server
   railway init
   ```

4. **Set environment variables**:
   ```bash
   railway variables set MONGO_URI="mongodb+srv://username:password@cluster.mongodb.net/mern-crud-boilerplate"
   railway variables set JWT_SECRET="your-super-secret-jwt-key-for-production"
   railway variables set NODE_ENV="production"
   railway variables set CLIENT_URL="https://your-vercel-app.vercel.app"
   ```

5. **Deploy**:
   ```bash
   railway up
   ```

6. **Get deployment URL**:
   ```bash
   railway domain
   ```

## Step 3: Frontend Deployment (Vercel)

### Option A: Deploy via Vercel Dashboard

1. **Connect GitHub** to Vercel
2. **Import project** from GitHub repository
3. **Configure build settings**:
   - **Framework Preset**: Vite
   - **Root Directory**: `client`
   - **Build Command**: `npm run build`
   - **Output Directory**: `dist`
4. **Set environment variables**:
   ```env
   VITE_API_URL=https://your-railway-app.railway.app/api
   ```
5. **Deploy** - Vercel will automatically build and deploy

### Option B: Deploy via Vercel CLI

1. **Install Vercel CLI**:
   ```bash
   npm install -g vercel
   ```

2. **Login to Vercel**:
   ```bash
   vercel login
   ```

3. **Deploy from client directory**:
   ```bash
   cd client
   vercel --prod
   ```

4. **Set environment variables**:
   ```bash
   vercel env add VITE_API_URL
   # Enter: https://your-railway-app.railway.app/api
   ```

## Step 4: Update Environment Variables

### Backend (Railway)
After frontend deployment, update the backend environment variable:
```env
CLIENT_URL=https://your-vercel-app.vercel.app
```

### Frontend (Vercel)
After backend deployment, update the frontend environment variable:
```env
VITE_API_URL=https://your-railway-app.railway.app/api
```

## Step 5: Test Deployment

1. **Test backend health**: `https://your-railway-app.railway.app/api/health`
2. **Test frontend**: `https://your-vercel-app.vercel.app`
3. **Test authentication**: Register and login
4. **Test CRUD operations**: Create, read, update, delete items

## Environment Variables Reference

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

## Deployment Scripts

Add these scripts to your `package.json`:

```json
{
  "scripts": {
    "deploy:vercel": "cd client && vercel --prod",
    "deploy:railway": "railway up",
    "deploy:all": "npm run deploy:railway && npm run deploy:vercel"
  }
}
```

## Troubleshooting

### Common Issues

1. **CORS Errors**:
   - Ensure `CLIENT_URL` in backend matches your Vercel domain
   - Check CORS configuration in server.js

2. **Database Connection**:
   - Verify MongoDB Atlas connection string
   - Check IP whitelist in MongoDB Atlas

3. **Build Failures**:
   - Check Node.js version compatibility
   - Verify all dependencies are installed

4. **Environment Variables**:
   - Ensure all required variables are set
   - Check variable names match exactly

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

## Security Considerations

1. **Use strong JWT secrets** in production
2. **Enable HTTPS** (automatic with Vercel/Railway)
3. **Set up proper CORS** configuration
4. **Use environment-specific databases**
5. **Implement rate limiting** for production APIs

## Monitoring

- **Railway**: Monitor backend performance and logs
- **Vercel**: Monitor frontend performance and analytics
- **MongoDB Atlas**: Monitor database performance

## Cost Optimization

- **Railway**: Free tier available with usage limits
- **Vercel**: Free tier for personal projects
- **MongoDB Atlas**: Free tier with 512MB storage

---

**Your MERN CRUD Boilerplate is now live! 🚀**
