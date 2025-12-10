#!/bin/bash
# Test script to verify the grocery app setup

echo "Grocery App Setup Test"
echo "======================"

# Check backend files
echo "Checking backend files..."
if [ -f "backend/server.js" ] && [ -f "backend/models/Product.js" ] && [ -f "backend/routes/products.js" ] && [ -f "backend/seed.js" ] && [ -f "backend/package.json" ]; then
    echo "✓ Backend files are present"
else
    echo "✗ Missing backend files"
    exit 1
fi

# Check frontend files
echo "Checking frontend files..."
if [ -f "frontend/app/_layout.tsx" ] && [ -f "frontend/app/(main)/home.tsx" ] && [ -f "frontend/app/(main)/categories.tsx" ] && [ -f "frontend/app/(main)/category/[name].tsx" ]; then
    echo "✓ Frontend files are present"
else
    echo "✗ Missing frontend files"
    exit 1
fi

# Check package.json files
echo "Checking package.json files..."
if [ -f "backend/package.json" ] && [ -f "frontend/package.json" ]; then
    echo "✓ Both package.json files are present"
else
    echo "✗ Missing package.json files"
    exit 1
fi

# Check README
if [ -f "README.md" ]; then
    echo "✓ README.md is present"
else
    echo "✗ README.md is missing"
    exit 1
fi

echo ""
echo "All checks passed! The grocery app project is properly set up."
echo ""
echo "To run the application:"
echo "1. Start MongoDB (if not running): sudo systemctl start mongod"
echo "2. In one terminal, go to backend/: cd backend && npm install && npm run seed && npm start"
echo "3. In another terminal, go to frontend/: cd frontend && npm install && npx expo start"
echo ""
echo "For Android emulator, the API is configured to use http://10.0.2.2:5000"
echo "For real devices, replace with your computer's IP address"