# The Patil Photography & Film's — Full-Stack Architecture & Developer Guide

This document describes the modern, refactored full-stack architecture of **The Patil Photography & Film's** platform, designed to be scalable, modular, maintainable, and robust.

---

## 1. High-Level System Architecture

The platform consists of three main sub-systems orchestrated together:

1. **Customer-Facing Website (`website/`)**:
   - Modern React 18 single-page application (SPA).
   - Tailored editorial dark luxury visual aesthetic (CSS variables tokens in `website/src/styles/variables.css`).
   - Integrated with GLightbox, Swiper, and AOS animations.
   - Built to run at `/` (production) or `/stagging/` (staging).

2. **Admin Management Dashboard (`client/`)**:
   - React 18 + TailwindCSS 3 + Radix UI application.
   - Manages Quotations, Invoices, Enquiries, Portfolio Gallery, Love Stories, Films, Testimonials, Team, and System Settings.
   - Hosted under `/admin/` (or `/stagging/admin/`).

3. **Backend API (`server/`)**:
   - CodeIgniter 4 RESTful PHP backend.
   - MySQL database with normalized relational schemas.
   - Serves endpoints under `/api/*` and image uploads under `/api/uploads/*`.

```mermaid
graph TD
  User[Website Visitor] -->|SPA Routes /| WebApp[Customer Website - React 18]
  Admin[Studio Admin] -->|SPA Routes /admin| AdminApp[Admin Dashboard - React 18]
  
  WebApp -->|Hooks / Services| ApiClient[apiClient.js / apiFetch.js]
  AdminApp -->|Hooks / Services| ApiClient
  
  ApiClient -->|REST API /api/*| CI4[CodeIgniter 4 Backend]
  CI4 -->|ActiveRecord / Models| MySQL[(MySQL Database)]
  
  CI4 -->|Static Uploads| DiskStorage[Uploads Storage /api/uploads/]
  WebApp -->|Direct Static Requests| DiskStorage
```

---

## 2. Directory Structure & Responsibilities

```
the-patil-photography/
├── client/                     # Admin Dashboard (React 18 + TailwindCSS + Radix UI)
│   ├── components/             # Reusable UI component library (forms, modals, tables)
│   ├── context/                # Admin auth & application context
│   ├── hooks/                  # Custom admin hooks
│   ├── lib/                    # apiFetch client & subfolder URL resolution
│   ├── pages/                  # Admin route views (Dashboard, Quotations, Invoices, etc.)
│   └── services/               # Admin API service modules
├── website/                    # Customer-Facing Website
│   ├── src/
│   │   ├── components/         # Reusable presentational components
│   │   │   ├── common/         # ImageWithFallback, LoadingSpinner, ErrorMessage, SectionHeader
│   │   │   ├── layout/         # Header, Footer, ScrollToTop
│   │   │   └── ui/             # LuxGallery, StoryModal, TributeModal, WhatsAppButton
│   │   ├── config/             # env.js (Validated, centralized environment settings)
│   │   ├── context/            # SettingsContext.jsx (Global cached business & branding data)
│   │   ├── hooks/              # Custom hooks (useGallery, useSliders, useStories, etc.)
│   │   ├── lib/                # apiClient.js (Scalable API client with error handling)
│   │   ├── pages/              # Route views (Home, Portfolio, Stories, Services, Quote, etc.)
│   │   ├── services/           # Pure business logic services (galleryService, enquiryService, etc.)
│   │   └── styles/             # Global CSS & luxury design tokens (variables.css)
├── server/                     # CodeIgniter 4 API Server
│   ├── app/
│   │   ├── Config/             # Routes.php, Database.php, Paths.php
│   │   ├── Controllers/        # REST controllers (Gallery, Enquiries, LoveStories, etc.)
│   │   ├── Helpers/            # Helper functions (image processing, CORS, responses)
│   │   └── Models/             # Active Record models
│   └── public/                 # Entry point (index.php) and uploads directory
├── scripts/                    # Automation & deployment scripts
│   ├── prepare-staging.js      # Isolated staging packager -> deploy-staging/
│   ├── prepare-hostinger.js    # Production packager -> deploy-hostinger/
│   └── crypto-hash-polyfill.cjs # Node crypto MD5 hash polyfill for legacy Vite builds
├── deploy-staging/             # Dedicated staging build directory (NEVER touches live)
├── deploy-hostinger/           # Live production build directory
├── .env.development            # Local dev environment configuration
├── .env.staging                # Staging environment configuration
├── .env.production             # Production environment configuration
└── package.json                # Root build and orchestration scripts
```

---

## 3. Clean Architectural Patterns

### 3.1 Strict Separation of Concerns (UI vs. Business Logic)

Components should **never** directly call `fetch()`, manually parse database delimiters, or juggle complex HTTP status codes.

```
┌──────────────────────────────────────────────┐
│        Presentational UI Component           │
│   (e.g., Portfolio.jsx, Home.jsx, etc.)      │
└──────────────────────┬───────────────────────┘
                       │ uses
┌──────────────────────▼───────────────────────┐
│              Custom React Hook               │
│   (e.g., useGallery(), useSliders(), etc.)    │
└──────────────────────┬───────────────────────┘
                       │ calls
┌──────────────────────▼───────────────────────┐
│               Service Module                 │
│  (e.g., galleryService.js, enquiryService)   │
│   • Data sanitization                        │
│   • Delimiter normalization (~%~ / JSON)     │
│   • Default fallbacks                        │
└──────────────────────┬───────────────────────┘
                       │ calls
┌──────────────────────▼───────────────────────┐
│             Standardized ApiClient           │
│  (apiClient.js with ApiError & buildApiUrl)  │
└──────────────────────────────────────────────┘
```

### 3.2 Robust Image Delimiter Normalization

In legacy records and staging exports (`u686584126_photographystagging.sql`), gallery and story images may be stored in multiple formats:
- Arrays of strings (`["img1.jpg", "img2.jpg"]`)
- Delimited strings (`img1.jpg~%~img2.jpg`)
- JSON string arrays (`"[\"img1.jpg\",\"img2.jpg\"]"`)
- Bare single strings (`"img1.jpg"`)

The centralized `normalizeImageField` function in `website/src/services/galleryService.js` handles all these cases automatically, guaranteeing a clean, flat array of URLs.

### 3.3 Safe Image Rendering with `ImageWithFallback`

All images across customer pages use `<ImageWithFallback />`. If an image fails to load (e.g. an image exists in the database record but the physical file is missing on the staging server), the component gracefully falls back to the branding logo (`/assets/img/logo.PNG`) without crashing or showing an ugly broken image placeholder.

---

## 4. Multi-Environment & Deployment Workflow

### 4.1 Environment Configurations

| Environment | Base URL | Mode | Build Command | Output Folder |
|---|---|---|---|---|
| **Development** | `/` | `development` | `npm run dev` | In-memory Vite server |
| **Staging** | `/stagging/` | `staging` | `npm run prepare:staging` | `deploy-staging/` & `staging_upload.zip` |
| **Production** | `/` | `production` | `npm run prepare:hostinger` | `deploy-hostinger/` |

> [!IMPORTANT]
> **Strict Isolation Rule:** `deploy-hostinger` is the LIVE site build. Never copy staging assets or configurations into `deploy-hostinger`. Staging builds must strictly be compiled into `deploy-staging`.

### 4.2 Safe Staging Deployment Steps

1. **Build Staging Bundle**:
   ```bash
   npm run prepare:staging
   ```
   This will:
   - Build client and website with `BASE_URL=/stagging/`.
   - Organize files into `deploy-staging/`.
   - Auto-generate Apache rewrite `.htaccess` rules for both root and `/api`.
   - Create `staging_upload.zip` ready for one-click upload.

2. **Upload to Hostinger**:
   - Open Hostinger File Manager or FileZilla.
   - Navigate to `/domains/thepatilphotography.com/public_html/stagging/`.
   - Upload either the contents of `deploy-staging/` or extract `staging_upload.zip` into `/stagging/`.
   - **Database Note:** Never overwrite `/stagging/ci-core/.env` with local blank passwords. The staging packager generates `.env.example` so remote credentials remain untouched.

---

## 5. Summary of Refactoring Accomplishments

1. **Dead Code Removed:** Deleted `website/.node_modules_backup/` (~350MB), duplicate `client/src/`, legacy `website/forms/*.php`, and unused backup files.
2. **Business Logic Extracted:** Created dedicated pure services in `website/src/services/` for galleries, sliders, stories, services, enquiries, testimonials, films, and team.
3. **Custom Hooks:** Created reusable hooks (`useGallery`, `useSliders`, `useStories`, `useServices`, `useEnquiry`, `useTestimonials`, `useFilms`, `useTeam`).
4. **State Management:** Implemented `SettingsContext` to fetch and cache system settings, avoiding redundant API calls across pages.
5. **Component Modularization:** Added `ImageWithFallback`, `LoadingSpinner`, `ErrorMessage`, and `SectionHeader`.
6. **Subfolder Prefix Bug Fixed:** Resolved duplicate `/stagging/stagging/` URL bugs and added `.htaccess` static file rewrites with fallback to live uploads.
7. **Production vs. Staging Safety:** Completely decoupled staging deployment from production build directories.
