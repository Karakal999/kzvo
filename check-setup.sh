#!/bin/bash

# Скрипт для перевірки налаштування Firebase

echo ""
echo "╔═══════════════════════════════════════════════════════╗"
echo "║     ПЕРЕВІРКА НАЛАШТУВАННЯ FIREBASE                   ║"
echo "╚═══════════════════════════════════════════════════════╝"
echo ""

# Перевірка .env файлу
if [ -f .env ]; then
    echo "✅ Файл .env існує"
    
    # Перевірка наявності всіх змінних
    required_vars=(
        "VITE_FIREBASE_API_KEY"
        "VITE_FIREBASE_AUTH_DOMAIN"
        "VITE_FIREBASE_PROJECT_ID"
        "VITE_FIREBASE_STORAGE_BUCKET"
        "VITE_FIREBASE_MESSAGING_SENDER_ID"
        "VITE_FIREBASE_APP_ID"
    )
    
    all_present=true
    for var in "${required_vars[@]}"; do
        if grep -q "^$var=" .env; then
            value=$(grep "^$var=" .env | cut -d'=' -f2)
            if [[ $value == *"your"* ]] || [[ $value == *"ваш"* ]] || [[ $value == *"YOUR"* ]]; then
                echo "⚠️  $var - містить шаблонне значення (треба замінити)"
                all_present=false
            else
                echo "✅ $var - налаштовано"
            fi
        else
            echo "❌ $var - відсутній"
            all_present=false
        fi
    done
    
    echo ""
    if [ "$all_present" = true ]; then
        echo "✅ Всі змінні налаштовані!"
        echo ""
        echo "Наступні кроки:"
        echo "1. Перевірте Firebase Console:"
        echo "   - Authentication ✓"
        echo "   - Firestore Database ✓"
        echo "   - Storage ✓"
        echo ""
        echo "2. Якщо сервер не запущено:"
        echo "   npm run dev"
        echo ""
        echo "3. Зареєструйтеся та змініть роль на 'teacher'"
    else
        echo "⚠️  Деякі змінні не налаштовані!"
        echo ""
        echo "Відредагуйте файл .env та додайте реальні дані з Firebase Console"
    fi
else
    echo "❌ Файл .env НЕ ІСНУЄ!"
    echo ""
    echo "Створіть файл .env:"
    echo "  ./create-env.sh"
    echo ""
    echo "Або вручну створіть файл .env з даними з Firebase Console"
    echo "Дивіться: START_HERE.md"
fi

echo ""
echo "──────────────────────────────────────────────────────"
echo "Документація: START_HERE.md"
echo "──────────────────────────────────────────────────────"
echo ""

