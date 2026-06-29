@echo off
cd /d D:\ResearchWorkbook\Website
echo Building the Computational Modeling Workbook website...
"C:\Users\Jakec\.cache\codex-runtimes\codex-primary-runtime\dependencies\python\python.exe" -m mkdocs build
echo.
echo Build complete. Static files are in:
echo D:\ResearchWorkbook\Website\site
pause

