# 1. Создаем файл с именем upload_to_github.sh и записываем в него ваш код
cat <<'EOF' > upload_to_github.sh
#!/bin/bash

REPO_NAME="hyprland-dotfiles" # Имя нового репозитория на GitHub
CONFIG_DIR="$HOME/.config"

echo "--- Подготовка и загрузка dotfiles на GitHub ---"

# Переходим в директорию с конфигами
cd "$CONFIG_DIR" || { echo "Ошибка: директория .config не найдена."; exit 1; }

# Инициализируем Git, если еще не инициализирован
if [ ! -d ".git" ]; then
    echo "Инициализация нового локального Git-репозитория..."
    git init
    git branch -M main
fi

# Добавляем все файлы (игнорируя ненужные с помощью .gitignore, если он есть)
git add .

# Делаем коммит
git commit -m "Initial commit of Hyprland dotfiles"

# Создаем новый репозиторий на GitHub (публичный) и связываем с локальным
echo "Создание удаленного репозитория на GitHub с именем '$REPO_NAME'..."

# Используем GitHub CLI для создания репо и автоматической настройки remote origin
gh repo create "$REPO_NAME" --public --source=. --push

if [ $? -eq 0 ]; then
    echo "✅ Успех! Ваши dotfiles загружены на GitHub."
    echo "Вы можете увидеть их здесь: github.com(gh api user | jq -r '.login')/$REPO_NAME"
else
    echo "❌ Произошла ошибка при загрузке. Убедитесь, что вы вошли через 'gh auth login' и репозиторий '$REPO_NAME' еще не существует."
fi
EOF

# 2. Делаем файл исполняемым
chmod +x upload_to_github.sh

# 3. Запускаем скрипт
./upload_to_github.sh
