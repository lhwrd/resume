# Resume Variant Sources

Store role-specific (tailored) resume YAML files in this folder. The main resume
lives at `src/Lucas_Howard_CV.yaml` — do not copy it here.

## Naming convention

- `Lucas_Howard_<Role>_CV.yaml`, e.g. `Lucas_Howard_Security_Engineer_CV.yaml`.
- The filename becomes the PDF name recruiters see, so keep your name in it.
- The `_CV.yaml` suffix is required; other files here are ignored.
- `Lucas_Howard_CV.yaml` is reserved for the main resume and will fail the build.

## Render behavior (`scripts/render.sh`)

- Main source `src/Lucas_Howard_CV.yaml` renders to the project `README.md` and
  `Lucas_Howard_CV.pdf` at the repo root.
- Each variant `src/resumes/*_CV.yaml` renders to `docs/resumes/<filename>.md`.
- All PDFs go to `rendercv_output/<filename>.pdf` and are attached to GitHub
  releases when a tag is pushed.
