#!/usr/bin/env bash
# Usage: ./set-domain.sh https://www.yourdomain.com
# Replaces the __SITE_URL__ placeholder (canonical, social preview, sitemap) with your live domain.
set -euo pipefail
url="${1:?Give the full domain, e.g. https://www.horussupply.com}"; url="${url%/}"
grep -rl '__SITE_URL__' site | xargs sed -i "s#__SITE_URL__#${url}#g"
echo "Domain set to ${url}"
