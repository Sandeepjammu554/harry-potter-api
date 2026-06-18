# Harry Potter Character Management API

Production-grade REST API for managing Harry Potter characters with authentication, image uploads, and comprehensive search capabilities.

## Architecture

**Layered Architecture**: Controllers → Services → Repositories → Database

**Tech Stack**:
- **Runtime**: Node.js v18+, ES Modules
- **Framework**: Express.js v4.18.2
- **Database**: MongoDB with Mongoose v8.0.0
- **Authentication**: JWT with bcryptjs
- **File Storage**: Cloudinary v1.40.0
- **Security**: Helmet, CORS, Rate Limiting
- **Validation**: Express Validator v7.0.0
- **Logging**: Morgan v1.10.0

## Installation

1. **Clone repository and install dependencies**:
```bash
npm install
```

2. **Configure environment variables**:
```bash
cp .env.example .env
```

Edit `.env` with your configuration:
```
PORT=5000
NODE_ENV=development
MONGODB_URI=mongodb+srv://username:password@cluster.mongodb.net/dbname
JWT_SECRET=your_jwt_secret_key_min_32_chars
JWT_EXPIRES_IN=7d
CLOUDINARY_CLOUD_NAME=your_cloud_name
CLOUDINARY_API_KEY=your_api_key
CLOUDINARY_API_SECRET=your_api_secret
```

3. **Start development server**:
```bash
npm run dev
```

Production:
```bash
npm start
```

## API Endpoints

### Authentication
- `POST /api/auth/register` - Register new user
- `POST /api/auth/login` - Login and get JWT token
- `GET /api/auth/profile` - Get user profile (requires auth)

### Characters
- `GET /api/characters` - Get all characters with pagination/search/filter
- `GET /api/characters/:id` - Get character by ID
- `POST /api/characters` - Create character with image (requires auth)
- `PUT /api/characters/:id` - Update character (requires auth)
- `DELETE /api/characters/:id` - Delete character (requires auth)
- `GET /api/characters/statistics` - Get character statistics

## Authentication

Include JWT token in Authorization header:
```
Authorization: Bearer <your_jwt_token>
```

## Cloudinary Setup

1. Sign up at [Cloudinary](https://cloudinary.com)
2. Get credentials from dashboard
3. Add to `.env` file
4. API automatically uploads images to `harry-potter/characters` folder

## Features

- JWT-based authentication with password hashing
- Role-based access control (user/admin)
- Cloudinary integration for image management
- Advanced search across character names and biographies
- Filtering by house, species, blood status, gender
- Pagination with configurable page size
- Sorting by multiple fields
- Comprehensive error handling
- Rate limiting (100 requests per 15 minutes)
- Security headers with Helmet
- Request logging with Morgan

## Error Handling

All errors follow standardized format:
```json
{
  "success": false,
  "message": "Error description",
  "errors": []
}
```

## Status Codes

- `200` - Success
- `201` - Created
- `400` - Bad Request
- `401` - Unauthorized
- `403` - Forbidden
- `404` - Not Found
- `409` - Conflict
- `500` - Server Error
