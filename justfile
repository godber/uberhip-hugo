set dotenv-load
set positional-arguments

# List available recipes
default:
    @just --list

# Stub out a new draft post, e.g. just new "My Post Title"
new title:
    #!/usr/bin/env bash
    set -euo pipefail
    title="$1"
    slug=$(printf '%s' "$title" | tr '[:upper:]' '[:lower:]' | sed -E "s/'//g; s/[^a-z0-9]+/-/g; s/^-+//; s/-+$//")
    if [[ -z "$slug" ]]; then
        echo "error: title must contain at least one letter or number" >&2
        exit 1
    fi
    file="content/posts/$(date +%Y-%m-%d)-$slug.md"
    if [[ -e "$file" ]]; then
        echo "error: $file already exists" >&2
        exit 1
    fi
    # Escape backslashes and double quotes for the YAML title
    yaml_title=$(printf '%s' "$title" | sed 's/\\/\\\\/g; s/"/\\"/g')
    {
        echo '---'
        printf 'title: "%s"\n' "$yaml_title"
        echo "date: $(date +%Y-%m-%dT%H:%M:%S%z | sed -E 's/(..)$/:\1/')"
        echo 'draft: true'
        echo '---'
        echo
    } > "$file"
    echo "$file"

# Run the dev server with drafts and live reload; extra args go to hugo, e.g. just serve --port 1414
serve *args:
    hugo server --buildDrafts --buildFuture --navigateToChanged "$@"

# Build the production site into public/, same as CI; extra args go to hugo, e.g. just build --cleanDestinationDir
build *args:
    hugo --minify "$@"

# Build the site and rsync it to the host in .env; extra args go to rsync, e.g. just sync --delete
sync *args: (build "--cleanDestinationDir")
    rsync -avz "$@" public/ "${SYNC_HOST:?set SYNC_HOST in .env}:${SYNC_PATH:?set SYNC_PATH in .env}/"

# Show what sync would transfer without changing the remote; takes the same extra args
sync-dryrun *args:
    @just sync --dry-run "$@"

# Tag main and push the tag, which makes CI build a GitHub release, e.g. just release v1.0.2; with no version, lists previous ones
release version="":
    #!/usr/bin/env bash
    set -euo pipefail
    die() { echo "error: $1" >&2; exit 1; }
    if [[ -z "$1" ]]; then
        git fetch --quiet --tags origin || echo "warning: could not fetch tags, showing local ones" >&2
        echo "Previous releases, newest first:"
        git tag --list 'v*' --sort=-version:refname --format='  %(refname:short)  %(creatordate:short)' | head -n 10
        echo "Usage: just release vX.Y.Z"
        exit 0
    fi
    [[ "$1" =~ ^v[0-9]+\.[0-9]+\.[0-9]+$ ]] || die "version must look like v1.2.3"
    [[ "$(git branch --show-current)" == main ]] || die "not on main"
    [[ -z "$(git status --porcelain)" ]] || die "working tree is not clean"
    git fetch origin main
    [[ "$(git rev-parse HEAD)" == "$(git rev-parse origin/main)" ]] || die "main is not in sync with origin/main"
    git tag -a "$1" -m "$1"
    git push origin "$1"
