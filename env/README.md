# Environment Notes

This repository is designed to run with base R through `Rscript`.

## Runtime expectations

- `Rscript` available on the system path
- write access to `tables/`, `manifests/`, and `env/`

## Generated environment artifacts

After running:

```bash
Rscript r/run_all.R
```

the repository will write:

- `env/session_info.txt`
- `env/package_manifest.csv`

These files are the lightweight environment manifest for this curated publication repository and should be treated as the lockfile-equivalent record for this release.
