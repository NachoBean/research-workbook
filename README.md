# Research Workbook Website

This folder contains a MkDocs Material scaffold for a point-and-click version of the research workbook.

## Preview Locally

Easiest option:

Double-click:

```text
Start_Workbook_Website.bat
```

This starts the website and opens:

```text
http://127.0.0.1:8000
```

Keep the command window open while using the site.

Manual option:

Install MkDocs Material:

```powershell
python -m pip install mkdocs-material
```

Then from this folder:

```powershell
mkdocs serve
```

Open the local URL shown in the terminal, usually:

```text
http://127.0.0.1:8000
```

## Build Static Site

Easiest option:

Double-click:

```text
Build_Workbook_Website.bat
```

Manual option:

```powershell
mkdocs build
```

The static website will be created in:

```text
site
```

## Publish With GitHub Pages

This folder is ready to publish with GitHub Pages using the workflow in:

```text
.github/workflows/deploy.yml
```

Recommended repository name:

```text
research-workbook
```

After pushing to GitHub, open the repository settings:

1. Go to `Settings`.
2. Go to `Pages`.
3. Under `Build and deployment`, choose `GitHub Actions`.
4. Wait for the `Deploy MkDocs Site` workflow to finish.

The public URL will usually look like:

```text
https://NachoBean.github.io/research-workbook/
```
