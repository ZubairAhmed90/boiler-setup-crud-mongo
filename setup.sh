#!/bin/bash

echo "🚀 Setting up MERN CRUD Boilerplate..."

# Install root dependencies
echo "📦 Installing root dependencies..."
npm install

# Install server dependencies
echo "📦 Installing server dependencies..."
cd server
npm install
cd ..

# Install client dependencies
echo "📦 Installing client dependencies..."
cd client
npm install
cd ..

echo "✅ Setup complete!"
echo ""
echo "📝 Next steps:"
echo "1. Create .env files:"
echo "   - server/.env (see README for required variables)"
echo "   - client/.env (VITE_API_URL=http://localhost:5000/api)"
echo ""
echo "2. Start MongoDB (local or Atlas)"
echo ""
echo "3. Run the application:"
echo "   npm run dev"
echo ""
echo "🌐 Application will be available at:"
echo "   Frontend: http://localhost:5173"
echo "   Backend: http://localhost:5000"
echo ""
echo "📚 Check README.md for detailed setup instructions"
