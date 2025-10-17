# Environment Setup Instructions

## Server Environment Variables

Create a `.env` file in the `server` directory with the following variables:

```env
# Database Configuration
MONGO_URI=mongodb://localhost:27017/mern-crud-boilerplate

# Authentication
JWT_SECRET=your-super-secret-jwt-key-change-this-in-production

# Server Configuration
PORT=5000
NODE_ENV=development
CLIENT_URL=http://localhost:5173
```

### Variable Descriptions

- **MONGO_URI**: MongoDB connection string
  - Local: `mongodb://localhost:27017/mern-crud-boilerplate`
  - Atlas: `mongodb+srv://username:password@cluster.mongodb.net/mern-crud-boilerplate`

- **JWT_SECRET**: Secret key for JWT token signing (change in production!)

- **PORT**: Server port (default: 5000)

- **NODE_ENV**: Environment mode (development/production)

- **CLIENT_URL**: Frontend URL for CORS configuration

## Client Environment Variables

Create a `.env` file in the `client` directory with the following variables:

```env
# API Configuration
VITE_API_URL=http://localhost:5000/api
```

### Variable Descriptions

- **VITE_API_URL**: Backend API base URL

## Production Environment

For production deployment, update the following:

### Server (.env)
```env
MONGO_URI=mongodb+srv://username:password@cluster.mongodb.net/mern-crud-boilerplate
JWT_SECRET=your-production-jwt-secret-key
PORT=5000
NODE_ENV=production
CLIENT_URL=https://your-frontend-domain.com
```

### Client (.env)
```env
VITE_API_URL=https://your-backend-domain.com/api
```

## Security Notes

1. **Never commit .env files to version control**
2. **Use strong, unique JWT secrets in production**
3. **Use HTTPS in production**
4. **Implement rate limiting for production APIs**
5. **Use environment-specific MongoDB databases**

## Quick Setup

1. Copy the example files:
   ```bash
   cp server/env.example server/.env
   cp client/env.example client/.env
   ```

2. Edit the `.env` files with your configuration

3. Start the application:
   ```bash
   npm run dev
   ```
