# MERN Stack CRUD Boilerplate

A complete, production-ready boilerplate for building full-stack web applications with MongoDB, Express.js, React, and Node.js. This project includes authentication, CRUD operations, and a modern UI built with TailwindCSS.

## 🚀 Features

### Backend Features
- **Express.js** server with middleware setup
- **MongoDB** integration with Mongoose ODM
- **JWT Authentication** with bcrypt password hashing
- **RESTful API** endpoints for CRUD operations
- **Error handling** and validation middleware
- **Security** with Helmet and CORS
- **Cookie-based** JWT storage for enhanced security

### Frontend Features
- **React** with Vite for fast development
- **TailwindCSS** for modern styling
- **Context API** for state management
- **React Router** for navigation
- **Framer Motion** for smooth animations
- **Responsive design** with mobile-first approach
- **Protected routes** and authentication flow

## 📁 Project Structure

```
mern-crud-boilerplate/
├── server/                 # Backend
│   ├── config/
│   │   └── db.js          # Database connection
│   ├── controllers/
│   │   ├── authController.js
│   │   └── itemController.js
│   ├── middleware/
│   │   ├── authMiddleware.js
│   │   └── errorMiddleware.js
│   ├── models/
│   │   ├── userModel.js
│   │   └── itemModel.js
│   ├── routes/
│   │   ├── authRoutes.js
│   │   └── itemRoutes.js
│   ├── utils/
│   │   └── generateToken.js
│   └── server.js
├── client/                 # Frontend
│   ├── src/
│   │   ├── components/
│   │   │   ├── Button.jsx
│   │   │   ├── InputField.jsx
│   │   │   ├── Modal.jsx
│   │   │   ├── Navbar.jsx
│   │   │   └── Hero.jsx
│   │   ├── pages/
│   │   │   ├── Home.jsx
│   │   │   ├── Login.jsx
│   │   │   ├── Register.jsx
│   │   │   ├── Dashboard.jsx
│   │   │   └── CRUDPage.jsx
│   │   ├── context/
│   │   │   └── AuthContext.jsx
│   │   ├── utils/
│   │   │   └── api.js
│   │   └── App.jsx
│   └── package.json
└── package.json
```

## 🛠️ Installation & Setup

### Prerequisites
- Node.js (v16 or higher)
- MongoDB (local installation or MongoDB Atlas)
- npm or yarn

### 1. Clone the repository
```bash
git clone <repository-url>
cd mern-crud-boilerplate
```

### 2. Install dependencies
```bash
# Install root dependencies
npm install

# Install server dependencies
cd server
npm install

# Install client dependencies
cd ../client
npm install
```

### 3. Environment Setup

#### Server Environment
Create a `.env` file in the `server` directory:
```env
MONGO_URI=mongodb://localhost:27017/mern-crud-boilerplate
JWT_SECRET=your-super-secret-jwt-key-change-this-in-production
PORT=5000
NODE_ENV=development
CLIENT_URL=http://localhost:5173
```

#### Client Environment
Create a `.env` file in the `client` directory:
```env
VITE_API_URL=http://localhost:5000/api
```

### 4. Start MongoDB
Make sure MongoDB is running on your system:
```bash
# For local MongoDB
mongod

# Or use MongoDB Atlas connection string in your .env file
```

### 5. Run the application

#### Development Mode (Both servers)
```bash
# From root directory
npm run dev
```

#### Or run servers separately
```bash
# Terminal 1 - Backend
cd server
npm run dev

# Terminal 2 - Frontend
cd client
npm run dev
```

The application will be available at:
- Frontend: http://localhost:5173
- Backend API: http://localhost:5000

## 📚 API Endpoints

### Authentication
- `POST /api/auth/register` - Register a new user
- `POST /api/auth/login` - Login user
- `POST /api/auth/logout` - Logout user
- `GET /api/auth/profile` - Get user profile (protected)

### Items CRUD
- `GET /api/items` - Get all items
- `GET /api/items/:id` - Get single item
- `POST /api/items` - Create new item (protected)
- `PUT /api/items/:id` - Update item (protected)
- `DELETE /api/items/:id` - Delete item (protected)

## 🎨 UI Components

### Reusable Components
- **Button** - Customizable button with variants and loading states
- **InputField** - Form input with validation and error handling
- **Modal** - Responsive modal for forms and content
- **Navbar** - Responsive navigation with authentication state
- **Hero** - Landing page hero section

### Pages
- **Home** - Landing page with features overview
- **Login** - User authentication form
- **Register** - User registration form
- **Dashboard** - User dashboard with overview
- **CRUDPage** - Full CRUD interface for items management

## 🔐 Authentication Flow

1. **Registration**: Users can create accounts with name, email, and password
2. **Login**: JWT tokens are stored in HTTP-only cookies for security
3. **Protected Routes**: Authentication required for dashboard and CRUD pages
4. **Logout**: Clears cookies and redirects to home page

## 🎯 Key Features

### Security
- Password hashing with bcrypt
- JWT tokens in HTTP-only cookies
- Protected API routes
- Input validation and sanitization
- CORS configuration

### User Experience
- Responsive design for all devices
- Smooth animations with Framer Motion
- Loading states and error handling
- Form validation with real-time feedback
- Search and filter functionality

### Developer Experience
- Clean, modular code structure
- Comprehensive error handling
- Environment-based configuration
- Hot reload for development
- ESLint configuration

## 🚀 Deployment

### Backend Deployment
1. Set up MongoDB Atlas or use a cloud MongoDB service
2. Update environment variables for production
3. Deploy to platforms like Heroku, Railway, or DigitalOcean

### Frontend Deployment
1. Build the React app: `npm run build`
2. Deploy to platforms like Vercel, Netlify, or AWS S3

## 🤝 Contributing

1. Fork the repository
2. Create a feature branch: `git checkout -b feature-name`
3. Commit changes: `git commit -m 'Add feature'`
4. Push to branch: `git push origin feature-name`
5. Submit a pull request

## 📄 License

This project is licensed under the MIT License.

## 🆘 Support

If you encounter any issues or have questions:
1. Check the existing issues in the repository
2. Create a new issue with detailed information
3. Contact the maintainers

## 🔄 Updates

This boilerplate is regularly updated with:
- Security patches
- New features
- Performance improvements
- Bug fixes

---

**Happy Coding! 🎉**
