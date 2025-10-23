@echo off
echo 🔧 Исправление проблем с зависимостями для PDF конвертера...

echo 📦 Обновление pip...
python -m pip install --upgrade pip

echo 🗑️  Удаление проблемных пакетов...
pip uninstall -y pdf2docx pymupdf

echo 📥 Установка совместимых версий...
pip install pymupdf==1.22.5
pip install pdf2docx==0.5.8

echo 📋 Проверка установленных версий...
echo PyMuPDF версия:
pip show pymupdf | findstr Version
echo pdf2docx версия:
pip show pdf2docx | findstr Version

echo ✅ Установка завершена!
echo.
echo 🚀 Теперь можно запустить бота:
echo python bot.py
pause
