---
name: codebase-xray
description: Execute a complete, read-only Product & Technical X-Ray of the codebase, generating a standard suite of 7 documentation files mapping architecture, screens, features, APIs, database schemas, and user flows.
---

# Codebase X-Ray Framework

Use this skill when the user asks to "audit the codebase," "create a codebase map," or "run an X-Ray."

## Rules
1. **READ ONLY**: DO NOT modify, refactor, or delete any application code. Do not run any formatters or migrations.
2. **Source of Truth**: The actual source code and database schemas are the ground truth. Do not silently reconcile differences between code and existing documentation.
3. **No Guessing**: If something cannot be determined, explicitly state "NOT DETERMINABLE FROM CURRENT CODEBASE".

## Execution Plan
First, inspect the repository structure and key architectural files (e.g., `pubspec.yaml`, `pom.xml`, `package.json`, `ARCHITECTURE.md`).

Then, generate the following 7 files in the repository root:
1. `01_SYSTEM_OVERVIEW.md`: High-level architecture, tech stack, and module list.
2. `02_SCREEN_AND_UX_MAP.md`: Inventory of all user-facing screens and navigation flows.
3. `03_FEATURE_MATRIX.md`: Mapping of features across Frontend, Backend, and Database.
4. `04_API_BACKEND_MAP.md`: API endpoints, their backend logic, and database interactions.
5. `05_DATABASE_SCHEMA.md`: Core tables, relationships, and data quality risks.
6. `06_USER_BUSINESS_FLOWS.md`: End-to-end mapping of major user journeys.
7. `07_TECHNICAL_PRODUCT_AUDIT.md`: Diagnostic summary of technical debt, risks, strengths, and UX observations.

Also, create a `SCREENSHOTS/SCREENSHOT_REQUIRED.md` file listing screens that require manual screenshot capture.
