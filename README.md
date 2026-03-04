# Name

## About

/_..._/

## Stack

/_..._/

## Resources

/_..._/

## Naming rules

### Branches

The branches should be named according to the functionality and task you are working on using the kebab case. Examples:

- `feature/SAMPLE-123`
- `fix/SAMPLE-321`

Possible branch names:

- `feature/` : new functionality
- `fix/` : bug fixes
- `hotfix/` : urgent fixes in production
- `docs/` : changes in project documentation

### Commits

Commits should be as atomic as possible and reflect the changes made. Examples:

- `[SAMPLE-123] Added a login form`
- `[SAMPLE-321] Fix payment request`

### Variables

Use camelCase to name variables, objects and functions.
Use SCREAMING_SNAKE_CASE to name global variables and constants.

## Project folder structure

```
project/
│
├── src/                # Source code
│   ├── api/            # API logic
│   ├── assets/         # Media files, fonts, etc.
│   ├── cases/          # App processes and flows - based on rtk thunks
│   │   ├── main/       # Main page
│   │   └── signIn/     # Sign-in page
│   ├── components/     # Reusable UI components
│   │   ├── base/       # Base components
│   │   │   ├── backgrounds/
│   │   │   ├── buttons/
│   │   │   ├── cards/
│   │   │   └── inputs/
│   │   ├── layout/     # Page layout components
│   │   │   ├── Footer/
│   │   │   ├── Header/
│   │   │   └── PageWrapper/
│   │   └── modules/    # Feature-specific components
│   │       ├── Interests/ # Interests module
│   │       └── Main/   # Main module - use Atomics Design
│   │           ├── atoms/
│   │           ├── molecules/
│   │           ├── organisms/
│   │           ├── templates/
│   │           └── pages/
│   ├── core/           # Core application setting
│   │   ├── store/      # Redux store
│   │   ├── theme/      # Themes and styles
│   ├── features/       # Application features - This is the domain level. It implements states and pure methods.
│   │   ├── main/
│   │   └── signIn/
│   ├── pages/
│   ├── shared/         # Shared utilities and resources
│   │   ├── contexts/   # React contexts
│   │   ├── hooks/      # Custom hooks
│   │   ├── types/      # TypeScript type definitions
│   │   ├── utils/      # Utility functions
│   │   └── constants.ts # Constants
│   └── styles/         # Global styles
│
├── public/             # Public files
├── .husky/             # Git hooks scripts
├── .next/              # Next.js build folder
├── node_modules/       # Project dependencies
├── tools/              # Helper scripts and utilities
├── .env                # Environment variables
├── .env.sample         # Example environment variables
├── .eslintrc.json      # ESLint configuration
├── .gitignore          # Git ignore rules
├── .gitlab-ci.yml      # GitLab CI/CD configuration
├── .prettierrc         # Prettier configuration
├── package.json        # Project dependencies and scripts
├── package-lock.json
├── tsconfig.json       # TS configuration
└── README.md          # <- You are here
```

All ui and shared folders have same structure.

## Pre-commit hooks

The project has pre-commit hooks configured using Husky. When you try to commit, the following tasks will be automatically launched:

- Linting committed files
- Code formatting with Prettier

Make sure all hooks succeed before pushing your changes.

## Getting start

### How to run and build locally

1. Cloning the repository
   ```sh
   git clone https://gitlab.65apps.com/mtss/mychess-ui.git
   ```
2. Install NPM packages
   ```sh
   npm ci
   ```
3. Initialize husky for pre-commit hooks (optional, since they should be automatically initialized when installing packages)
   ```sh
   npm run prepare
   ```
4. Launching the dev build
   ```sh
   npm run dev
   ```
5. We are building a production version
   ```sh
   npm run build
   ```

## Developing

API:

Responsible for providing data and interacting with external services.
Cases make calls to the API to fetch or update data.
(Отвечает за предоставление данных и взаимодействие с внешними сервисами. Кейсы обращаются к API для получения или обновления данных.)

Cases:

Handle the logic for specific flows or business use cases.
(Обрабатывают логику для конкретных потоков или бизнес-кейсов.)

Store:

Manages the state of the application.
Supplies data to the UI and updates based on cases logic.
(Управляет состоянием приложения. Поставляет данные для UI и обновляется в зависимости от логики кейсов.)

UI(React):

Represents the user interface of the application.
Displays data, handles loading/error states, and triggers actions in Cases.
(Представляет пользовательский интерфейс приложения. Отображает данные, обрабатывает состояния загрузки/ошибок и вызывает действия в кейсах.)

🔄 Data Flow

UI → Cases: Trigger actions and events. (Вызов действий и событий.)
Cases ↔ API: Fetch and update data. (Запрос и обновление данных.)
Cases ↔ Store: Manage and update application state. (Управление и обновление состояния приложения.)
Store → UI: Provide state for manage display. (Предоставление состояния для управление отображением.)
API → UI: Provide data for display and provide state request. (Предоставление данных для отображения и предоставление состояния запросов)

(c) 2025 MobileUp LLC
