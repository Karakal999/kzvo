#!/bin/bash

# Скрипт для швидкого створення .env файлу

echo ""
echo "╔═══════════════════════════════════════════════════════╗"
echo "║     СТВОРЕННЯ ФАЙЛУ .env ДЛЯ FIREBASE                 ║"
echo "╚═══════════════════════════════════════════════════════╝"
echo ""

# Перевірка чи існує .env
if [ -f .env ]; then
    echo "⚠️  Файл .env вже існує!"
    echo ""
    read -p "Перезаписати? (y/n): " -n 1 -r
    echo ""
    if [[ ! $REPLY =~ ^[Yy]$ ]]; then
        echo "Скасовано."
        exit 0
    fi
fi

echo "Введіть дані з Firebase Console:"
echo "(Project Settings → Your apps → Config)"
echo ""

read -p "API Key: " api_key
read -p "Auth Domain: " auth_domain
read -p "Project ID: " project_id
read -p "Storage Bucket: " storage_bucket
read -p "Messaging Sender ID: " sender_id
read -p "App ID: " app_id

# Створення .env файлу
cat > .env << EOF
# Firebase Configuration
# Створено: $(date)

VITE_FIREBASE_API_KEY=$api_key
VITE_FIREBASE_AUTH_DOMAIN=$auth_domain
VITE_FIREBASE_PROJECT_ID=$project_id
VITE_FIREBASE_STORAGE_BUCKET=$storage_bucket
VITE_FIREBASE_MESSAGING_SENDER_ID=$sender_id
VITE_FIREBASE_APP_ID=$app_id
EOF

echo ""
echo "✅ Файл .env створено успішно!"
echo ""
echo "Наступні кроки:"
echo "1. Перевірте Firebase Console:"
echo "   - Authentication → Email/Password ✓"
echo "   - Firestore Database ✓"
echo "   - Storage ✓"
echo ""
echo "2. Перезапустіть сервер розробки:"
echo "   npm run dev"
echo ""
echo "3. Відкрийте: http://localhost:5173/uk/resources"
echo ""

