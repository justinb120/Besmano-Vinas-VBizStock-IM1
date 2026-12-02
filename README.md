# VBizStock

VBizStock is a web-based sales and inventory management system for small businesses. It uses a Node.js and Express backend, a PostgreSQL database, and a browser-based interface.

## Features

- **User authentication** – first-run administrator setup, login, logout, and session handling.
- **Role-based access** – Admin and Staff roles with permission checks.
- **Dashboard** – overview of stock and recent inventory activity.
- **Product management** – manage products, categories, prices, stock quantities, reorder levels, and product status.
- **Supplier management** – maintain supplier records and associate suppliers with products.
- **Inventory movements** – record and review stock-in, stock-out, adjustment, and return transactions.
- **Sales management** – create sales and manage sale items.
- **User management** – administer system users and their roles.

## Technology Stack

| Component | Technology |
|---|---|
| Backend | Node.js, Express |
| Database | PostgreSQL |
| Database driver | `pg` |
| Authentication | JSON Web Tokens (`jsonwebtoken`) |
| Password hashing | `bcryptjs` |
| Cookie handling | `cookie-parser` |
| Environment configuration | `dotenv` |
| Frontend | HTML, CSS, JavaScript |

## Project Structure

```text
VbizStock/
├── db/
│   └── VBizStock_DB.sql       # PostgreSQL schema
├── public/
│   ├── index.html
│   ├── login.html
│   ├── dashboard.html
│   ├── products.html
│   ├── sales.html
│   ├── suppliers.html
│   ├── users.html
│   ├── inventory-movements.html
│   ├── auth.js
│   ├── script.js
│   └── style.css
├── api.js                     # API routes and application logic
├── server.js                  # Express application entry point
├── package.json
├── package-lock.json
└── .env                       # Local environment variables (do not commit)
```

## Requirements

Before running the project, install:

- [Node.js](https://nodejs.org/) (an LTS release is recommended)
- npm (included with Node.js)
- A PostgreSQL database. The project can use a hosted PostgreSQL database such as Supabase or a local PostgreSQL installation.

## Setup and Installation

### 1. Get the project

Extract the project ZIP file, then open a terminal in the `VbizStock` folder.

### 2. Install dependencies

```bash
npm install
```

### 3. Configure environment variables

Create a `.env` file in the project root:

```env
DATABASE_URL=your_postgresql_connection_string
JWT_SECRET=replace_with_a_long_random_secret
PORT=3000
```

- `DATABASE_URL` – PostgreSQL connection string for your database.
- `JWT_SECRET` – secret used to sign authentication tokens. Use a long, random value and keep it private.
- `PORT` – local server port. The application defaults to `3000` if this variable is not set.

Do not share your `.env` file or commit it to a public repository. Never use the example values above as production secrets.

### 4. Create the database tables

Create a PostgreSQL database, then run the SQL script:

```text
db/VBizStock_DB.sql
```

For Supabase, open the project's **SQL Editor**, paste the contents of the script, and run it. For a local PostgreSQL setup, execute the script against the database configured in `DATABASE_URL`.

The schema creates the tables used for roles, users, categories, suppliers, products, product-supplier relationships, sales, sale items, inventory movements, and application settings. It also inserts the default `Admin` and `Staff` roles.

### 5. Start the application

For normal use:

```bash
npm start
```

For development with Node's watch mode:

```bash
npm run dev
```

The application should be available at:

```text
http://localhost:3000
```

Open the address in a browser. The root page redirects to the login page.

### 6. Set up the administrator account

On the first run, open the login page and use the **Create admin account** setup option. Create the initial administrator account, then sign in.

Keep administrator credentials private.

## Main Application Pages

| Page | Purpose |
|---|---|
| Login | Sign in or create the first administrator account |
| Dashboard | View stock overview and recent inventory movements |
| Products | Manage products and product categories |
| Sales | Create sales and manage sale items |
| Suppliers | Manage suppliers and product-supplier details |
| Users | Manage system users |
| Inventory Movements | Record and review inventory transactions |

## API Overview

The backend exposes its API under `/api`.

| Endpoint group | Purpose |
|---|---|
| `/api/auth` | Setup, login, logout, session status, and current-user information |
| `/api/roles` | Retrieve available roles |
| `/api/users` | User administration |
| `/api/categories` | Category management |
| `/api/products` | Product management |
| `/api/suppliers` | Supplier management |
| `/api/product-suppliers` | Manage supplier links for products |
| `/api/movements` | Inventory movement records |
| `/api/sales` | Sales and sale-item operations |
| `/api/dashboard` | Dashboard data and sales-total reset operation |

Most application operations require an authenticated session. Some administrative operations are restricted by role.

## Database Notes

The database schema is defined in `db/VBizStock_DB.sql`. It uses primary keys, foreign keys, unique indexes, and check constraints to help maintain data integrity. Product stock and prices, sale quantities, discounts, and inventory movement types are subject to database constraints.

Back up the PostgreSQL database regularly, especially before applying schema changes or deploying a new version.

## Troubleshooting

- **Database connection error:** Check that `DATABASE_URL` is correct, the database is running, and the database accepts connections from your environment.
- **Missing environment variable:** Confirm that `.env` is in the project root and contains `DATABASE_URL` and `JWT_SECRET`.
- **Port already in use:** Set `PORT` to another available port in `.env`.
- **Tables or relation not found:** Make sure `db/VBizStock_DB.sql` has been executed against the same database referenced by `DATABASE_URL`.
- **Login or session problems:** Check that the account is active and that the application is using a consistent `JWT_SECRET`.

## Security Notes

- Keep `.env` and database credentials private.
- Use a strong, unique `JWT_SECRET`.
- Use HTTPS in production.
- Restrict database access to trusted services and users.
- Use least-privilege database credentials where practical.
- Do not expose administrator credentials or production connection strings in source control.

## Development

The main server entry point is `server.js`. API routes and database operations are in `api.js`, while browser-facing files are in `public/`. Database changes should be reflected in `db/VBizStock_DB.sql`.

## License

No license information was included in the supplied project files. Add a `LICENSE` file before distributing the project if you intend to publish it as open source.
