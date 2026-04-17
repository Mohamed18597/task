#!/bin/bash
echo "========================================"
echo "  Mini Task AI — Setup"
echo "========================================"
echo ""

if ! command -v node &> /dev/null; then
    echo "ERROR: Node.js not found!"
    echo "Install from: cPanel > Software > Setup Node.js App"
    echo "Requires: Node.js 18+"
    exit 1
fi

NODE_VERSION=$(node -v)
MAJOR=$(echo $NODE_VERSION | cut -d'.' -f1 | sed 's/v//')
echo "Node.js: $NODE_VERSION"

if [ "$MAJOR" -lt 18 ]; then
    echo "ERROR: Node.js 18+ required (found $NODE_VERSION)"
    exit 1
fi

if [ ! -f .env ]; then
    cp .env.example .env
    echo "Copied .env.example to .env"
    echo ""
    echo "IMPORTANT: Edit .env and update NEXTAUTH_SECRET and NEXTAUTH_URL"
    echo ""
fi

mkdir -p db
echo "Installing Prisma Client..."
npx prisma generate 2>&1 | tail -3
echo "Setting up database..."
npx prisma db push 2>&1 | tail -5
echo ""
echo "Setup complete! Start: node server.js"
echo "Then restart from cPanel > Setup Node.js App"
