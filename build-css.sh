#!/bin/sh
# Rebuild static/css/tailwind.css with the theme's colours and fonts.
cd "$(dirname "$0")" || exit 1
printf '@tailwind base;\n@tailwind components;\n@tailwind utilities;\n' |
  npx -y tailwindcss@3 -c tailwind.config.js -i - \
    --minify -o static/css/tailwind.css
