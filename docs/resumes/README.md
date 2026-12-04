# Resume Variants

This folder holds generated markdown for role-specific resume variants. Don't edit
these files by hand; CI regenerates them from `src/resumes/` on every push to `main`.

## Source convention

- Variant YAML sources live in `src/resumes/`, named `Lucas_Howard_<Role>_CV.yaml`
  (e.g. `Lucas_Howard_Security_Engineer_CV.yaml`).

## Render behavior

- `src/Lucas_Howard_CV.yaml` is the main resume and is the only source that updates
  the project `README.md` and root `Lucas_Howard_CV.pdf`.
- Every variant in `src/resumes/*_CV.yaml` renders to a matching markdown file here.
  Removing or renaming a variant removes its old markdown on the next render.
