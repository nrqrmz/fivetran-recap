# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Project Overview

Rails 7.1.6 web application with Devise authentication and Bootstrap 5.3 UI, generated from the Le Wagon Rails template.

**Stack:** Ruby 3.3.5, PostgreSQL, Stimulus.js/Turbo (Hotwire), Simple Form, Font Awesome 6.1

**Purpose:** E-commerce demo application for Le Wagon Data Analytics bootcamp. Used to demonstrate a complete data pipeline: Rails → Fivetran → BigQuery → dbt → Looker.

## Common Commands
```bash
# Setup
bin/setup                    # Complete development environment setup

# Development
bin/rails server             # Start dev server on port 3000
rails db:migrate             # Run database migrations
rails console                # Interactive Rails console

# Database
rails db:seed                # Load seed data (products)
rails db:reset               # Drop, create, migrate, and seed

# Testing
rails test                   # Run all tests (minitest)
rails test test/models/user_test.rb           # Run single test file
rails test test/models/user_test.rb:10        # Run specific test at line

# Linting
rubocop                      # Run RuboCop (max line length: 120)
rubocop -a                   # Auto-fix safe violations

# Docker
docker build -t fivetran-recap .
docker run -p 3000:3000 fivetran-recap
```

## Architecture

### Authentication Pattern
- `ApplicationController` enforces authentication by default via `before_action :authenticate_user!`
- Public pages must explicitly skip: `skip_before_action :authenticate_user!`
- User model configured with Devise (database_authenticatable, registerable, recoverable, rememberable, validatable)
- Users act as customers in the e-commerce context

### Domain Models

#### User (Customer)
Devise-managed model representing customers in the store.
- `name:string` - Customer display name (required for dashboard leaderboards)
- `country:string` - Customer country (for geographic analytics, e.g., "Mexico", "USA", "Colombia")
- Standard Devise fields (email, encrypted_password, etc.)
- Has many orders
- Has many order_items through orders

#### Product
Items available for purchase in the store.
- `name:string` - Product name
- `category:string` - Product category (Electronics, Clothing, Home, Sports, Books)
- `price_cents:integer` - Price in cents (avoids floating point issues)
- Has many order_items
- Has many orders through order_items

#### Order
Represents a checkout transaction (shopping cart converted to purchase).
- `user:references` - The customer who made the purchase
- `status:string` - Order status: "cart" (active cart), "completed" (checked out)
- Has many order_items
- Timestamps used for time-based analytics

#### OrderItem
Individual line items within an order (join table with extra data).
- `order:references` - Parent order
- `product:references` - The product purchased
- `quantity:integer` - Number of units (default: 1)
- `unit_price_cents:integer` - Snapshot of product price at purchase time (prevents price change issues)

### Shopping Cart Flow
1. User browses products
2. User clicks "Add to Cart" → Creates/finds order with status "cart", adds order_item
3. User views cart → Shows all order_items for current cart
4. User clicks "Checkout" → Order status changes to "completed", timestamps mark the purchase
5. User can continue shopping → New cart created on next "Add to Cart"

### Cart Implementation Notes
- Each user has at most ONE order with status "cart" at any time
- `current_cart` helper method: `current_user.orders.find_or_create_by(status: 'cart')`
- On checkout, set `status = 'completed'` and use `updated_at` as purchase timestamp
- `unit_price_cents` is copied from `product.price_cents` when adding to cart (price snapshot)

### Key Metrics (for Looker dashboards)
The data model supports these KPIs:
- **Total Revenue:** `SUM(order_items.unit_price_cents * order_items.quantity)` for completed orders
- **AOV (Average Order Value):** `Total Revenue / COUNT(DISTINCT orders)` where status = 'completed'
- **Units Sold:** `SUM(order_items.quantity)` for completed orders
- **Items per Order:** `AVG(COUNT(order_items) GROUP BY order_id)`
- **Top Products:** Products ranked by revenue or units sold
- **Sales by Category:** Revenue grouped by product category
- **Sales by Country:** Revenue grouped by user country
- **Customer Leaderboard:** Customers ranked by lifetime value
- **Basket Analysis:** Products frequently purchased together

### Styling (SCSS Only)
All styles use SCSS in `app/assets/stylesheets/`:
- `application.scss` - main entry point, imports all partials
- `config/` - Bootstrap variable overrides, colors, fonts
- `components/` - reusable component styles (navbar, avatar, alerts, forms)
- `pages/` - page-specific styles

**Important:** Never create CSS files; always use SCSS.

### View Organization
- `app/views/layouts/` - application layout
- `app/views/shared/` - partials (_navbar, _flashes)
- `app/views/devise/` - authentication views (customized)
- `app/views/pages/` - static pages
- `app/views/products/` - product listing (index) and detail (show)
- `app/views/orders/` - cart view and order confirmation
- `app/views/order_items/` - (no views, handled via orders or AJAX)

### Key Configuration
- `config/routes.rb` - URL routing (root set to pages#home)
- `config/initializers/devise.rb` - authentication settings
- `.rubocop.yml` - relaxed linting rules (many cops disabled)

## Data Pipeline Integration

This app is the data source for a Fivetran → dbt → Looker pipeline demonstration.

### Database Schema for Analytics
```
users (customers)
├── id
├── email
├── name
├── country
├── created_at
└── updated_at

products
├── id
├── name
├── category
├── price_cents
├── created_at
└── updated_at

orders
├── id
├── user_id → users.id
├── status (cart | completed)
├── created_at
└── updated_at (used as purchase timestamp when completed)

order_items
├── id
├── order_id → orders.id
├── product_id → products.id
├── quantity
├── unit_price_cents
├── created_at
└── updated_at
```

### Seed Data
Products are pre-seeded with 5 categories and varied price points. Run `rails db:seed` to populate.

Categories: Electronics, Clothing, Home, Sports, Books (15 products total, 3 per category)

### Demo Flow
1. Students register as users (select their country during registration)
2. Students browse products and add items to cart
3. Students checkout (converts cart to completed order)
4. Fivetran syncs PostgreSQL to BigQuery
5. dbt transforms raw data into analytics marts
6. Looker displays real-time dashboards with student data

### dbt Transformation Notes
When building dbt models, filter orders by `status = 'completed'` to exclude active carts from analytics. The `order_items` table is the fact table for most revenue calculations.
