# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Project Overview

Rails 7.1.6 web application with Devise authentication and Bootstrap 5.3 UI, generated from the Le Wagon Rails template.

**Stack:** Ruby 3.3.5, PostgreSQL, Stimulus.js/Turbo (Hotwire), Simple Form, Font Awesome 6.1

## Common Commands

```bash
# Setup
bin/setup                    # Complete development environment setup

# Development
bin/rails server             # Start dev server on port 3000
rails db:migrate             # Run database migrations
rails console                # Interactive Rails console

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

### Key Configuration
- `config/routes.rb` - URL routing (root set to pages#home)
- `config/initializers/devise.rb` - authentication settings
- `.rubocop.yml` - relaxed linting rules (many cops disabled)
