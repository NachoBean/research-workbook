@echo off
cd /d D:\ResearchWorkbook\Website
echo Starting the Computational Modeling Workbook website...
echo.
echo The site will open at:
echo http://127.0.0.1:8000
echo.
echo Keep this window open while using the site.
echo Press Ctrl+C in this window when you want to stop the website.
echo.
start "" "http://127.0.0.1:8000"
"C:\Users\Jakec\.cache\codex-runtimes\codex-primary-runtime\dependencies\python\python.exe" -m mkdocs serve -a 127.0.0.1:8000

