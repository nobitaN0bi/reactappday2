# Grocery App - Full Stack Project

This is a full-stack grocery application with a Node/Express/MongoDB backend and a React Native frontend using Expo Router.

## Project Structure

```
groceryapp/
├── backend/                    # Node.js + Express + MongoDB backend
│   ├── models/
│   │   └── Product.js          # Product model
│   ├── routes/
│   │   └── products.js         # Product routes
│   ├── server.js               # Main server file
│   ├── seed.js                 # Seed script
│   └── package.json
└── frontend/                   # React Native + Expo frontend
    ├── app/
    │   ├── _layout.tsx         # Root layout for Expo Router
    │   ├── index.tsx           # Redirect to main page
    │   ├── (main)/
    │   │   ├── _layout.tsx     # Main tab layout
    │   │   ├── home.tsx        # Home screen with products
    │   │   └── categories.tsx  # Categories page
    │   └── category/
    │       └── [name].tsx      # Dynamic category page
    ├── components/             # Reusable components
    ├── package.json
    └── app.json
```

## Setup Instructions

### Backend Setup

1. Navigate to the backend directory:
```bash
cd backend
```

2. Install dependencies:
```bash
npm install
```

3. Make sure MongoDB is running locally (or set up a MongoDB Atlas account)

4. Seed the database with sample products:
```bash
npm run seed
```

5. Start the backend server:
```bash
npm start
```
The server will run on `http://localhost:5000`

### Frontend Setup

1. Navigate to the frontend directory:
```bash
cd frontend
```

2. Install dependencies:
```bash
npm install
```

3. Start the Expo development server:
```bash
npx expo start
```

4. Choose your preferred platform:
   - For Android: scan the QR code with the Expo Go app on your Android device
   - For iOS: scan the QR code with the Expo Go app on your iOS device
   - For web: press `w` in the Metro bundler terminal

### API Endpoints

The backend provides the following REST API endpoints:

- `GET /products` - Get all products (with optional query params: ?q=, ?category=)
- `GET /products/:id` - Get a single product
- `POST /products` - Create a new product

### Connecting Frontend to Backend

The frontend is configured to connect to the backend API:

- **For Android Emulator**: Uses `http://10.0.2.2:5000` to connect to the host machine
- **For iOS Simulator**: Uses `http://localhost:5000` (if using simulator)
- **For Real Devices**: Replace the API_BASE in the frontend files with your computer's local IP address (e.g. `http://192.168.1.100:5000`)

To find your local IP address:
- On Linux/Mac: `ifconfig | grep inet`
- On Windows: `ipconfig`

### Common Gotchas & Tips

- **CORS**: The backend is configured with CORS to allow all origins
- **Device vs Emulator**: Use the correct host IP as mentioned above
- **MongoDB Connection**: Make sure your MongoDB instance is running before starting the server
- **API Base URL**: Update `API_BASE` in frontend components if needed

### Features Implemented

1. **Backend**:
   - Product model with name, price, imageUrl, category, description, and stock
   - REST API with GET, POST endpoints
   - Search and filtering capabilities
   - Database seeding with sample data

2. **Frontend**:
   - Home screen showing all products from the API
   - Categories page with 2-column grid layout
   - Category detail screen showing filtered products
   - Loading and error states
   - Responsive design with NativeWind

3. **Navigation**:
   - Tab navigation between Home and Categories
   - Dynamic routing for category details
   - Back navigation functionality

### Testing API Endpoints

You can test the API endpoints using curl:

```bash
# Get all products
curl http://localhost:5000/products

# Get a specific product
curl http://localhost:5000/products/<PRODUCT_ID>

# Create a product
curl -X POST http://localhost:5000/products \
  -H "Content-Type: application/json" \
  -d '{"name":"Test Product","price":99,"category":"Test"}'
```

### Bonus Features

- Search functionality in the API (query parameter `q`)
- Category filtering in the API (query parameter `category`)
- NativeWind/Tailwind CSS styling
- Responsive grid layout for categories
- Proper navigation between screens
- Error and loading states handling