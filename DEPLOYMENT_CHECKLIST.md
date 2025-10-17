# Deployment Checklist

Use this checklist to ensure smooth deployment of your MERN CRUD Boilerplate.

## Pre-Deployment Checklist

### ✅ Code Preparation
- [ ] All code is committed to Git
- [ ] Code is pushed to GitHub repository
- [ ] All tests pass (if any)
- [ ] Environment variables are documented
- [ ] No sensitive data in code (passwords, API keys)

### ✅ Database Setup
- [ ] MongoDB Atlas account created
- [ ] Database cluster created
- [ ] Database user created with read/write permissions
- [ ] IP whitelist configured (0.0.0.0/0 for Railway)
- [ ] Connection string obtained
- [ ] Database tested with sample data

### ✅ Environment Variables
- [ ] Server environment variables documented
- [ ] Client environment variables documented
- [ ] Production secrets generated (JWT_SECRET)
- [ ] Environment files created (.env.example)

## Backend Deployment (Railway)

### ✅ Railway Setup
- [ ] Railway account created
- [ ] GitHub connected to Railway
- [ ] New project created from repository
- [ ] Server folder selected as root directory

### ✅ Environment Variables Set
- [ ] `MONGO_URI` - MongoDB Atlas connection string
- [ ] `JWT_SECRET` - Strong secret key for JWT
- [ ] `PORT` - Server port (5000)
- [ ] `NODE_ENV` - Set to "production"
- [ ] `CLIENT_URL` - Will be set after frontend deployment

### ✅ Deployment
- [ ] Backend deployed successfully
- [ ] Health check endpoint working: `/api/health`
- [ ] API endpoints responding correctly
- [ ] Database connection established
- [ ] Railway URL obtained

## Frontend Deployment (Vercel)

### ✅ Vercel Setup
- [ ] Vercel account created
- [ ] GitHub connected to Vercel
- [ ] Project imported from repository
- [ ] Build settings configured:
  - [ ] Framework: Vite
  - [ ] Root Directory: `client`
  - [ ] Build Command: `npm run build`
  - [ ] Output Directory: `dist`

### ✅ Environment Variables Set
- [ ] `VITE_API_URL` - Backend API URL from Railway

### ✅ Deployment
- [ ] Frontend deployed successfully
- [ ] Application accessible via Vercel URL
- [ ] API calls working correctly
- [ ] Authentication flow working
- [ ] CRUD operations functional

## Post-Deployment Configuration

### ✅ Cross-Platform Configuration
- [ ] Update `CLIENT_URL` in Railway with Vercel URL
- [ ] Update `VITE_API_URL` in Vercel with Railway URL
- [ ] Redeploy both platforms if needed

### ✅ Testing
- [ ] Backend health check: `https://your-railway-app.railway.app/api/health`
- [ ] Frontend accessible: `https://your-vercel-app.vercel.app`
- [ ] User registration working
- [ ] User login working
- [ ] CRUD operations working
- [ ] Protected routes working
- [ ] Error handling working

### ✅ Security
- [ ] HTTPS enabled (automatic with Vercel/Railway)
- [ ] CORS properly configured
- [ ] JWT secrets are strong and unique
- [ ] No sensitive data exposed
- [ ] Database access restricted

## Monitoring & Maintenance

### ✅ Monitoring Setup
- [ ] Railway monitoring enabled
- [ ] Vercel analytics enabled
- [ ] MongoDB Atlas monitoring enabled
- [ ] Error tracking configured (optional)

### ✅ Documentation
- [ ] Deployment URLs documented
- [ ] Environment variables documented
- [ ] API endpoints documented
- [ ] Troubleshooting guide created

## Troubleshooting Checklist

### ✅ Common Issues
- [ ] CORS errors resolved
- [ ] Database connection issues resolved
- [ ] Environment variable issues resolved
- [ ] Build failures resolved
- [ ] Authentication issues resolved

### ✅ Useful Commands
- [ ] `railway logs` - Check backend logs
- [ ] `vercel logs` - Check frontend logs
- [ ] `railway up` - Redeploy backend
- [ ] `vercel --prod` - Redeploy frontend

## Performance Optimization

### ✅ Backend Optimization
- [ ] Database indexes created
- [ ] API response times optimized
- [ ] Error handling improved
- [ ] Logging configured

### ✅ Frontend Optimization
- [ ] Build size optimized
- [ ] Images optimized
- [ ] Code splitting implemented
- [ ] Caching configured

## Security Hardening

### ✅ Security Measures
- [ ] Strong passwords for all accounts
- [ ] Two-factor authentication enabled
- [ ] Regular security updates
- [ ] Database backups configured
- [ ] Rate limiting implemented (optional)

## Backup & Recovery

### ✅ Backup Strategy
- [ ] Database backup strategy defined
- [ ] Code backup (Git repository)
- [ ] Environment variables backed up
- [ ] Recovery procedures documented

---

## Quick Commands Reference

```bash
# Install CLI tools
npm install -g @railway/cli vercel

# Deploy backend
cd server && railway up

# Deploy frontend
cd client && vercel --prod

# Check logs
railway logs
vercel logs

# Redeploy
railway up
vercel --prod
```

---

**🎉 Your MERN CRUD Boilerplate is now live and ready for production!**
