# The Patil Photography & Film's

A full-stack photography portfolio, booking, and studio management system built with **React 18**, **TailwindCSS**, and **CodeIgniter 4**.

---

## Architecture Overview

For full architectural documentation, structural patterns, and layer diagrams, refer to [ARCHITECTURE.md](file:///c:/Users/Administrator/Ganesh/Project/the-patil-photography-codeignetor/ARCHITECTURE.md).

- **Customer Website (`website/`)**: React 18 SPA with dark luxury editorial styling, GLightbox galleries, love story showcases, interactive booking forms, and dynamic services.
- **Admin Dashboard (`client/`)**: React 18 SPA with TailwindCSS & Radix UI for managing enquiries, quotations, invoices, galleries, testimonials, and studio team members.
- **API Server (`server/`)**: CodeIgniter 4 RESTful PHP backend with MySQL.
- **Service Layer (`website/src/services/`)**: Pure business logic modules with robust image delimiter normalizers (`normalizeImageField`) and data sanitizers.
- **Custom Hooks (`website/src/hooks/`)**: Clean UI-to-service connectors (`useGallery`, `useSliders`, `useStories`, `useServices`, `useEnquiry`, `useTestimonials`, `useFilms`, `useTeam`).
- **State Management (`website/src/context/`)**: `SettingsContext` provides centralized caching of business branding and configurations.

---

## Quickstart

### Prerequisites
- Node.js >= 18
- PHP >= 8.1
- MySQL >= 8.0

### Development Server
```bash
npm run dev
```

### Staging Build & Package
To create an isolated staging build targeting `https://thepatilphotography.com/stagging/`:
```bash
npm run prepare:staging
```
- Outputs to `deploy-staging/`
- Generates `staging_upload.zip` for drag-and-drop upload to Hostinger
- Isolated completely from live production (`deploy-hostinger`)

### Production Build
```bash
npm run prepare:hostinger
```
- Outputs to `deploy-hostinger/`

---

## Safe Staging Deployment Guide

1. Run `npm run prepare:staging`.
2. In Hostinger File Manager or FileZilla, open `/public_html/stagging/`.
3. Drag & drop the files from `deploy-staging/` (or upload and extract `staging_upload.zip`).
4. **Important**: The remote database config in `/stagging/ci-core/.env` is preserved automatically.
