# MERN CRUD Boilerplate - Development Guide

## Prerequisites

- Node.js (v16 or higher)
- MongoDB (local installation or MongoDB Atlas)
- Git

## Installation

1. **Clone the repository:**
   ```bash
   git clone <repository-url>
   cd mern-crud-boilerplate
   ```

2. **Install all dependencies:**
   ```bash
   npm run install-all
   ```

3. **Set up environment variables:**
   ```bash
   # Copy example environment files
   cp server/env.example server/.env
   cp client/env.example client/.env
   
   # Edit the .env files with your configuration
   ```

## Environment Configuration

### Server Environment (server/.env)
```env
# Database
MONGO_URI=mongodb://localhost:27017/mern-crud-boilerplate

# Authentication
JWT_SECRET=your-super-secret-jwt-key-change-this-in-production

# Server Configuration
PORT=5000
NODE_ENV=development
CLIENT_URL=http://localhost:5173
```

### Client Environment (client/.env)
```env
# API Configuration
VITE_API_URL=http://localhost:5000/api
```

## Development Workflow

### Starting the Application

1. **Start MongoDB:**
   ```bash
   # Local MongoDB
   mongod
   
   # Or use MongoDB Atlas connection string
   ```

2. **Run both frontend and backend:**
   ```bash
   npm run dev
   ```

3. **Or run separately:**
   ```bash
   # Terminal 1 - Backend
   npm run server
   
   # Terminal 2 - Frontend
   npm run client
   ```

### Available Scripts

- `npm run dev` - Start both frontend and backend
- `npm run server` - Start only backend server
- `npm run client` - Start only frontend client
- `npm run build` - Build frontend for production
- `npm run install-all` - Install all dependencies

## Project Structure

```
mern-crud-boilerplate/
├── server/                 # Backend
│   ├── config/            # Database configuration
│   ├── controllers/       # Route controllers
│   ├── middleware/        # Custom middleware
│   ├── models/           # Database models
│   ├── routes/           # API routes
│   ├── utils/            # Utility functions
│   ├── server.js         # Main server file
│   ├── package.json      # Server dependencies
│   └── env.example       # Environment variables example
├── client/                # Frontend
│   ├── src/
│   │   ├── components/   # Reusable components
│   │   ├── pages/        # Page components
│   │   ├── context/      # React context
│   │   ├── utils/        # Utility functions
│   │   └── App.jsx       # Main app component
│   ├── package.json      # Client dependencies
│   └── env.example       # Environment variables example
├── package.json           # Root package configuration
├── .gitignore            # Git ignore rules
└── README.md             # Project documentation
```

## API Endpoints

### Authentication
- `POST /api/auth/register` - Register new user
- `POST /api/auth/login` - Login user
- `POST /api/auth/logout` - Logout user
- `GET /api/auth/profile` - Get user profile (protected)

### Items CRUD
- `GET /api/items` - Get all items
- `GET /api/items/:id` - Get single item
- `POST /api/items` - Create new item (protected)
- `PUT /api/items/:id` - Update item (protected)
- `DELETE /api/items/:id` - Delete item (protected)

## Frontend Components

### Pages
- **Home** - Landing page with features
- **Login** - User authentication
- **Register** - User registration
- **Dashboard** - User dashboard
- **CRUDPage** - Items management

### Reusable Components
- **Button** - Customizable button component
- **InputField** - Form input with validation
- **Modal** - Responsive modal component
- **Navbar** - Navigation component
- **Hero** - Landing page hero section

## Styling

- **TailwindCSS** for utility-first styling
- **Framer Motion** for animations
- **Responsive design** for all screen sizes
- **Custom CSS classes** for common patterns

## Authentication Flow

1. User registers/logs in
2. JWT token stored in HTTP-only cookie
3. Protected routes check authentication
4. API requests include token automatically
5. Logout clears token and redirects

## Database Models

### User Model
```javascript
{
  name: String,
  email: String (unique),
  password: String (hashed),
  role: String (enum: ['user', 'admin'])
}
```

### Item Model
```javascript
{
  title: String,
  description: String,
  createdBy: ObjectId (ref: 'User')
}
```

## Deployment

### Backend
1. Set up production MongoDB
2. Update environment variables
3. Deploy to Heroku, Railway, or DigitalOcean

### Frontend
1. Build: `npm run build`
2. Deploy to Vercel, Netlify, or AWS S3

## Troubleshooting

### Common Issues

1. **MongoDB Connection Error:**
   - Check MongoDB is running
   - Verify MONGO_URI in .env file

2. **Port Already in Use:**
   - Change PORT in server/.env
   - Kill existing processes on port 5000

3. **CORS Errors:**
   - Check CLIENT_URL in server/.env
   - Ensure frontend URL matches

4. **Build Errors:**
   - Clear node_modules and reinstall
   - Check Node.js version compatibility

## Contributing

1. Fork the repository
2. Create feature branch
3. Make changes
4. Test thoroughly
5. Submit pull request

## Support

- Check existing issues
- Create new issue with details
- Contact maintainers

---

**Happy Coding! 🚀**
