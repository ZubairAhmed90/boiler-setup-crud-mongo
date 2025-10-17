# MERN CRUD Boilerplate

A complete, production-ready boilerplate for building full-stack web applications with MongoDB, Express.js, React, and Node.js.

## Quick Start

1. **Clone and install dependencies:**
   ```bash
   git clone <repository-url>
   cd mern-crud-boilerplate
   npm run install-all
   ```

2. **Set up environment variables:**
   ```bash
   # Copy example files
   cp server/env.example server/.env
   cp client/env.example client/.env
   
   # Edit the .env files with your configuration
   ```

3. **Start MongoDB** (local installation or MongoDB Atlas)

4. **Run the application:**
   ```bash
   npm run dev
   ```

5. **Access the application:**
   - Frontend: http://localhost:5173
   - Backend API: http://localhost:5000

## Environment Variables

### Server (.env)
```env
MONGO_URI=mongodb://localhost:27017/mern-crud-boilerplate
JWT_SECRET=your-super-secret-jwt-key-change-this-in-production
PORT=5000
NODE_ENV=development
CLIENT_URL=http://localhost:5173
```

### Client (.env)
```env
VITE_API_URL=http://localhost:5000/api
```

## Features

- ✅ JWT Authentication with bcrypt
- ✅ Complete CRUD operations
- ✅ Responsive UI with TailwindCSS
- ✅ Modern React with Vite
- ✅ Express.js backend with MongoDB
- ✅ Protected routes and middleware
- ✅ Form validation and error handling
- ✅ Smooth animations with Framer Motion

## Project Structure

```
├── server/          # Backend (Express.js + MongoDB)
├── client/          # Frontend (React + Vite)
├── package.json     # Root package configuration
└── README.md        # This file
```

## Available Scripts

- `npm run dev` - Start both frontend and backend in development mode
- `npm run server` - Start only the backend server
- `npm run client` - Start only the frontend client
- `npm run build` - Build the frontend for production
- `npm run install-all` - Install dependencies for all packages

## Documentation

For detailed documentation, see [README.md](./README.md)

## License

MIT License
