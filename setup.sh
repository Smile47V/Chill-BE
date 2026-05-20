#!/bin/bash

echo "========================================="
echo "Creating Chilloutly Backend Architecture"
echo "========================================="

# -----------------------------
# PROJECT NAME
# -----------------------------
PROJECT_NAME="chill-be"

mkdir $PROJECT_NAME
cd $PROJECT_NAME || exit

echo "Initializing Node project..."

npm init -y

# -----------------------------
# INSTALL CORE DEPENDENCIES
# -----------------------------
echo "Installing core dependencies..."

npm install \
express \
cors \
dotenv \
helmet \
morgan \
cookie-parser \
compression \
bcrypt \
jsonwebtoken \
zod \
pg \
uuid \
date-fns \
express-rate-limit

# -----------------------------
# INSTALL DEV DEPENDENCIES
# -----------------------------
echo "Installing dev dependencies..."

npm install -D \
typescript \
ts-node-dev \
prisma \
@prisma/client \
@types/node \
@types/express \
@types/cors \
@types/morgan \
@types/cookie-parser \
@types/bcrypt \
@types/jsonwebtoken \
@types/compression \
eslint \
prettier \
eslint-config-prettier \
jest \
ts-jest \
@types/jest \
supertest \
swagger-ui-express \
swagger-jsdoc \
@types/swagger-ui-express

# -----------------------------
# INITIALIZE TYPESCRIPT
# -----------------------------
echo "Initializing TypeScript..."

npx tsc --init

# -----------------------------
# INITIALIZE PRISMA
# -----------------------------
echo "Initializing Prisma..."

npx prisma init

# -----------------------------
# CREATE FOLDER STRUCTURE
# -----------------------------
echo "Creating folder structure..."

mkdir -p src/config
mkdir -p src/common/constants
mkdir -p src/common/enums
mkdir -p src/common/helpers
mkdir -p src/common/utils
mkdir -p src/common/types
mkdir -p src/common/errors
mkdir -p src/common/validators

mkdir -p src/middleware

mkdir -p src/infrastructure/database
mkdir -p src/infrastructure/cache
mkdir -p src/infrastructure/storage
mkdir -p src/infrastructure/mail
mkdir -p src/infrastructure/queue

mkdir -p src/modules/auth
mkdir -p src/modules/users
mkdir -p src/modules/events
mkdir -p src/modules/requests
mkdir -p src/modules/reports
mkdir -p src/modules/financials
mkdir -p src/modules/ads
mkdir -p src/modules/notifications
mkdir -p src/modules/analytics
mkdir -p src/modules/admin

mkdir -p src/routes
mkdir -p src/jobs
mkdir -p src/sockets
mkdir -p src/docs

mkdir -p src/tests/unit
mkdir -p src/tests/integration
mkdir -p src/tests/e2e

mkdir -p uploads
mkdir -p docker

# -----------------------------
# CREATE BASE FILES
# -----------------------------
echo "Creating starter files..."

touch src/app.ts
touch src/server.ts

touch src/config/env.ts
touch src/config/db.ts

touch src/routes/index.ts

touch docker/Dockerfile
touch docker/docker-compose.yml

touch .env
touch .env.example

# -----------------------------
# CREATE MODULE FILES
# -----------------------------
create_module() {
  MODULE=$1

  touch src/modules/$MODULE/$MODULE.controller.ts
  touch src/modules/$MODULE/$MODULE.service.ts
  touch src/modules/$MODULE/$MODULE.repository.ts
  touch src/modules/$MODULE/$MODULE.routes.ts
  touch src/modules/$MODULE/$MODULE.validation.ts
  touch src/modules/$MODULE/$MODULE.types.ts
}

echo "Generating module architecture..."

create_module auth
create_module users
create_module events
create_module requests
create_module reports
create_module financials
create_module ads
create_module notifications
create_module analytics
create_module admin

# -----------------------------
# UPDATE PACKAGE.JSON SCRIPTS
# -----------------------------
echo "Updating package.json scripts..."

node -e "
const fs = require('fs');
const pkg = require('./package.json');

pkg.scripts = {
  dev: 'ts-node-dev --respawn --transpile-only src/server.ts',
  build: 'tsc',
  start: 'node dist/server.js',
  'prisma:studio': 'prisma studio',
  'prisma:migrate': 'prisma migrate dev',
  'prisma:generate': 'prisma generate',
  test: 'jest'
};

fs.writeFileSync('package.json', JSON.stringify(pkg, null, 2));
"

# -----------------------------
# CREATE BASIC SERVER FILE
# -----------------------------
echo "Creating starter server..."

cat > src/server.ts <<EOL
import app from './app';

const PORT = process.env.PORT || 5000;

app.listen(PORT, () => {
  console.log(\`Server running on port \${PORT}\`);
});
EOL

# -----------------------------
# CREATE BASIC APP FILE
# -----------------------------
cat > src/app.ts <<EOL
import express from 'express';
import cors from 'cors';
import helmet from 'helmet';
import morgan from 'morgan';
import cookieParser from 'cookie-parser';
import compression from 'compression';

const app = express();

app.use(cors());
app.use(helmet());
app.use(morgan('dev'));
app.use(express.json());
app.use(cookieParser());
app.use(compression());

app.get('/', (_req, res) => {
  res.send('Chilloutly Backend API Running');
});

export default app;
EOL

# -----------------------------
# CREATE ENV EXAMPLE
# -----------------------------
cat > .env.example <<EOL
PORT=5003
DATABASE_URL=""
JWT_SECRET=""
NODE_ENV=development
EOL

# -----------------------------
# JEST SETUP
# -----------------------------
echo "Initializing Jest..."

npx ts-jest config:init

# -----------------------------
# DONE
# -----------------------------
echo ""
echo "========================================="
echo "Chilloutly Backend Setup Complete"
echo "========================================="
echo ""
echo "Next Steps:"
echo ""
echo "1. cd $PROJECT_NAME"
echo "2. Add your Prisma Postgres DATABASE_URL to .env"
echo "3. Run:"
echo "   npm run dev"
echo ""
echo "4. Create your first Prisma model"
echo "5. Run migration:"
echo "   npx prisma migrate dev --name init"
echo ""