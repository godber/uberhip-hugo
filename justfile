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
