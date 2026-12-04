#!/usr/bin/env bash
# Render the main resume and every tailored variant.
#
#   src/Lucas_Howard_CV.yaml        -> README.md, Lucas_Howard_CV.pdf (repo root)
#   src/resumes/*_CV.yaml           -> docs/resumes/<name>.md
#   all PDFs                        -> rendercv_output/<name>.pdf
#
# Usage: scripts/render.sh   (run from anywhere; requires `rendercv` on PATH)
set -euo pipefail

root="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
out="$root/rendercv_output"
main_cv="$root/src/Lucas_Howard_CV.yaml"

if [ ! -f "$main_cv" ]; then
  echo "Main resume file not found: $main_cv" >&2
  exit 1
fi

mkdir -p "$out" "$root/docs/resumes"
# Clear generated variant markdown so removed/renamed variants don't linger.
rm -f "$root"/docs/resumes/*_CV.md

# RenderCV resolves relative output paths against the YAML file's folder,
# so always pass absolute paths.
rendercv render "$main_cv" \
  --pdf-path "$out/Lucas_Howard_CV.pdf" \
  --markdown-path "$root/README.md"
cp "$out/Lucas_Howard_CV.pdf" "$root/Lucas_Howard_CV.pdf"

shopt -s nullglob
variants=("$root"/src/resumes/*_CV.yaml)
for cv_file in "${variants[@]}"; do
  cv_name="$(basename "$cv_file" .yaml)"
  if [ "$cv_name" = "Lucas_Howard_CV" ]; then
    echo "src/resumes/$cv_name.yaml collides with the main resume's output name; rename it." >&2
    exit 1
  fi
  rendercv render "$cv_file" \
    --pdf-path "$out/${cv_name}.pdf" \
    --markdown-path "$root/docs/resumes/${cv_name}.md"
done

echo "Rendered main resume and ${#variants[@]} variant(s)."
