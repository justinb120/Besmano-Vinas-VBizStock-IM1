# VBizStock

VBizStock is a web-based sales and inventory management system for small businesses. It is built with **Node.js**, **Express**, and **PostgreSQL**, with a browser-based interface served from the `public` directory.

## Features

- **User authentication** with an initial administrator setup, sign-in, and sign-out
- **Role-based access** for Admin and Staff accounts
- **Dashboard** with product counts, low-stock information, recent inventory movements, stock overview, and sales totals (Admin)
- **Product and category management**
- **Supplier management** and product-to-supplier records (Admin)
- **Inventory movement tracking**, including stock-in, stock-out, adjustments, and returns (Admin)
- **Sales recording and sales history** for Admin and Staff
- **User account management** (Admin)

## Technology Stack

- Node.js
- Express 4
- PostgreSQL
- `pg` (PostgreSQL client)
- `bcryptjs` (password hashing)
- `jsonwebtoken` and `cookie-parser` (session authentication)
- HTML, CSS, and browser-side JavaScript

## Project Structure

```text
VbizStock/
├── db/
│   └── VBizStock_DB.sql       # PostgreSQL schema and initial roles
├── public/
│   ├── index.html
│   ├── login.html
│   ├── dashboard.html
│   ├── products.html
│   ├── suppliers.html
│   ├── sales.html
│   ├── inventory-movements.html
│   ├── users.html
│   ├── auth.js
│   ├── script.js
│   └── style.css
├── api.js                     # API routes and database operations
├── server.js                  # Express application entry point
├── package.json
└── .env                       # Local environment variables (not committed)
```

## Requirements

- Node.js (preferably a current LTS release)
- npm
- A PostgreSQL database

## Installation and Setup

1. **Download or clone the project**, then open a terminal in the project directory (`VbizStock`).

2. **Install dependencies:**

   ```bash
   npm install
   ```

3. **Create a PostgreSQL database.** You can use a local PostgreSQL installation or a hosted PostgreSQL provider such as Supabase.

4. **Create the database tables.** Run the SQL script below using your PostgreSQL client or your provider's SQL editor:

   ```text
   db/VBizStock_DB.sql
   ```

   The script creates the tables, indexes, constraints, and the default `Admin` and `Staff` roles.

5. **Configure environment variables.** Create a `.env` file in the project root with the following values:

   ```env
   DATABASE_URL=postgresql://USERNAME:PASSWORD@HOST:PORT/DATABASE_NAME
   JWT_SECRET=replace_with_a_long_random_secret
   PORT=3000
   ```

   - `DATABASE_URL`: PostgreSQL connection string.
   - `JWT_SECRET`: A long, random secret used to sign authentication tokens. Keep it private and use the same value across application restarts and deployments.
   - `PORT`: Port used by the local Express server. The application defaults to `3000` if this value is omitted.

   For a local PostgreSQL database, use its local connection string and credentials. For a hosted database, use the connection string supplied by the provider.

6. **Start the application:**

   ```bash
   npm start
   ```

   For development with Node's watch mode:

   ```bash
   npm run dev
   ```

7. **Open the application** in your browser:

   ```text
   http://localhost:3000
   ```

   The root URL redirects to the login page.

## First-Time Administrator Setup

When the database has no user accounts, the application provides the initial setup flow. Create the first administrator account through the setup screen. The setup endpoint only permits account creation while the users table is empty. After setup, sign in with the administrator credentials you created.

## User Roles

| Role | Access |
|---|---|
| **Admin** | Dashboard, user administration, product/category administration, suppliers, product-supplier records, inventory movements, and sales management |
| **Staff** | Sign in, view products, and record/view sales according to the application's access rules |

## API Overview

The backend API is mounted at `/api`. Routes require authentication unless they are part of the authentication flow.

| Area | Example endpoints | Purpose |
|---|---|---|
| Authentication | `/api/auth/status`, `/api/auth/setup`, `/api/auth/login`, `/api/auth/logout`, `/api/auth/me` | Setup and manage sign-in sessions |
| Users and roles | `/api/users`, `/api/roles` | User and role administration |
| Categories | `/api/categories` | List and manage product categories |
| Products | `/api/products` | List and manage products |
| Suppliers | `/api/suppliers`, `/api/product-suppliers` | Manage suppliers and product-supplier relationships |
| Inventory | `/api/movements` | Review and record inventory movements |
| Sales | `/api/sales`, `/api/sales/items` | Record and review sales |
| Dashboard | `/api/dashboard`, `/api/dashboard/reset-sales` | Retrieve dashboard information and reset the displayed sales total baseline |

Access to individual endpoints is controlled by the backend's authentication and role checks.

## Deployment Notes

The Express app can run as a regular Node.js server. `server.js` also exports the Express app for serverless hosting platforms. When deploying:

- Set `DATABASE_URL`, `JWT_SECRET`, and any required `PORT` value in the hosting platform's environment settings.
- Make sure the hosted PostgreSQL database has been initialized with `db/VBizStock_DB.sql`.
- Use a strong, persistent `JWT_SECRET`; do not rely on the generated fallback secret in `api.js` for production.
- Use HTTPS in production so authentication cookies and credentials are protected in transit.
- Never publish your `.env` file or commit database credentials and secrets to version control.

## Security Reminder

The project archive may contain a local `.env` file. Do not share or publish that file. If its database password or signing secret has been exposed, replace/rotate those credentials and update the deployment environment variables. Keep `.env` excluded from Git; the included `.gitignore` already lists it.

## Available npm Scripts

| Command | Description |
|---|---|
| `npm install` | Install project dependencies |
| `npm start` | Start the application with Node.js |
| `npm run dev` | Start the application with Node.js watch mode |

## License

No license is specified in the provided project files. Add a `LICENSE` file if you intend to distribute the project under a particular open-source or proprietary license.
