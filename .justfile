# source .venv/bin/activate
# deactivate

set windows-shell := ["pwsh", "-c"]
set default-list := true

build:
    zensical build

serve:
    zensical serve
