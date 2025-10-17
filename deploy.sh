#!/bin/bash

echo "🚀 MERN CRUD Boilerplate Deployment Script"
echo "=========================================="

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# Function to print colored output
print_status() {
    echo -e "${BLUE}[INFO]${NC} $1"
}

print_success() {
    echo -e "${GREEN}[SUCCESS]${NC} $1"
}

print_warning() {
    echo -e "${YELLOW}[WARNING]${NC} $1"
}

print_error() {
    echo -e "${RED}[ERROR]${NC} $1"
}

# Check if required tools are installed
check_requirements() {
    print_status "Checking requirements..."
    
    if ! command -v node &> /dev/null; then
        print_error "Node.js is not installed. Please install Node.js first."
        exit 1
    fi
    
    if ! command -v npm &> /dev/null; then
        print_error "npm is not installed. Please install npm first."
        exit 1
    fi
    
    print_success "Node.js and npm are installed"
}

# Setup environment files
setup_env() {
    print_status "Setting up environment files..."
    
    # Server environment
    if [ ! -f "server/.env" ]; then
        if [ -f "server/env.example" ]; then
            cp server/env.example server/.env
            print_success "Created server/.env from example"
        else
            print_warning "No server/env.example found. Please create server/.env manually"
        fi
    else
        print_warning "server/.env already exists"
    fi
    
    # Client environment
    if [ ! -f "client/.env" ]; then
        if [ -f "client/env.example" ]; then
            cp client/env.example client/.env
            print_success "Created client/.env from example"
        else
            print_warning "No client/env.example found. Please create client/.env manually"
        fi
    else
        print_warning "client/.env already exists"
    fi
}

# Install dependencies
install_deps() {
    print_status "Installing dependencies..."
    
    # Install root dependencies
    npm install
    if [ $? -eq 0 ]; then
        print_success "Root dependencies installed"
    else
        print_error "Failed to install root dependencies"
        exit 1
    fi
    
    # Install server dependencies
    cd server
    npm install
    if [ $? -eq 0 ]; then
        print_success "Server dependencies installed"
    else
        print_error "Failed to install server dependencies"
        exit 1
    fi
    cd ..
    
    # Install client dependencies
    cd client
    npm install
    if [ $? -eq 0 ]; then
        print_success "Client dependencies installed"
    else
        print_error "Failed to install client dependencies"
        exit 1
    fi
    cd ..
}

# Deploy to Railway
deploy_railway() {
    print_status "Deploying backend to Railway..."
    
    if command -v railway &> /dev/null; then
        cd server
        railway up
        if [ $? -eq 0 ]; then
            print_success "Backend deployed to Railway"
            RAILWAY_URL=$(railway domain)
            print_status "Railway URL: $RAILWAY_URL"
        else
            print_error "Failed to deploy to Railway"
            exit 1
        fi
        cd ..
    else
        print_warning "Railway CLI not installed. Please install it first:"
        print_warning "npm install -g @railway/cli"
        print_warning "Then run: railway login && railway up"
    fi
}

# Deploy to Vercel
deploy_vercel() {
    print_status "Deploying frontend to Vercel..."
    
    if command -v vercel &> /dev/null; then
        cd client
        vercel --prod
        if [ $? -eq 0 ]; then
            print_success "Frontend deployed to Vercel"
        else
            print_error "Failed to deploy to Vercel"
            exit 1
        fi
        cd ..
    else
        print_warning "Vercel CLI not installed. Please install it first:"
        print_warning "npm install -g vercel"
        print_warning "Then run: vercel login && vercel --prod"
    fi
}

# Main deployment function
deploy_all() {
    print_status "Starting full deployment..."
    
    check_requirements
    setup_env
    install_deps
    
    echo ""
    print_status "Choose deployment option:"
    echo "1) Deploy backend only (Railway)"
    echo "2) Deploy frontend only (Vercel)"
    echo "3) Deploy both (Railway + Vercel)"
    echo "4) Setup only (no deployment)"
    
    read -p "Enter your choice (1-4): " choice
    
    case $choice in
        1)
            deploy_railway
            ;;
        2)
            deploy_vercel
            ;;
        3)
            deploy_railway
            echo ""
            deploy_vercel
            ;;
        4)
            print_success "Setup complete. You can now deploy manually."
            ;;
        *)
            print_error "Invalid choice"
            exit 1
            ;;
    esac
    
    echo ""
    print_success "Deployment process completed!"
    print_status "Next steps:"
    print_status "1. Update environment variables in your deployment platforms"
    print_status "2. Test your deployed application"
    print_status "3. Check the DEPLOYMENT.md file for detailed instructions"
}

# Run the script
deploy_all
