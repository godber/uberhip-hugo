# Uberhip.com Blog - Hugo Edition

## TODO

- [ ] Setup a static.uberhip.com domain for the things that fall outside of the
  generated blog.

## Initial Setup

### InstallGit LFS

Brief notes on installing git-lfs and getting it to work.

```bash
# Install git-lfs
brew install git-lfs
# Install the git-lfs hooks
git lfs install
# How to track new file types
git lfs track "*.jpg"
git lfs track "*.gif"
git lfs track "*.png"
```

## Setup

### The PaperMode Theme

```bash
git clone git@github.com:godber/uberhip-hugo.git
cd uberhip-hugo
git submodule update --init --recursive # needed when you reclone your repo (submodules may not get cloned automatically)
```

## Custom Styles

These are additions on top of the PaperMod theme. They live in this repo rather
than in `themes/PaperMod`, so theme updates won't overwrite them.

### Callouts

Callout boxes use the GitHub-style alert syntax:

```markdown
> [!NOTE]
> Useful information that readers should know, even when skimming.

> [!WARNING] Custom title
> Text after the type replaces the default title.
```

| Type        | Color  | Use for                                       |
| ----------- | ------ | --------------------------------------------- |
| `NOTE`      | Blue   | Useful information, asides                    |
| `TIP`       | Green  | Helpful advice                                |
| `IMPORTANT` | Purple | Key information readers need                  |
| `WARNING`   | Amber  | Urgent information, to avoid problems         |
| `CAUTION`   | Red    | Risks or negative outcomes of an action       |

Leave a blank line between callouts, or they merge into one. Inside a callout,
use a bare `>` line to separate paragraphs, lists and code blocks. Blockquotes
without a `[!TYPE]` marker render as normal quotes.

The code is in:

- `layouts/_default/_markup/render-blockquote.html`: the HTML (a Hugo blockquote
  render hook)
- `assets/css/extended/callout.css`: the colors and styling

## Sync

Copy `.env.example` to `.env` and set `SYNC_HOST` (an SSH config alias or
`user@host`) and `SYNC_PATH` (the remote directory). `.env` is not committed.

```bash
just sync-dryrun # build, then show what would be transferred
just sync        # build, then rsync public/ to the remote host
```

Files removed from the site stay on the remote host. To delete them, pass
`--delete`, but check `just sync-dryrun --delete` first: it removes anything in
the remote directory that isn't part of the generated site.

## Releases

This repository automatically creates releases when version tags are pushed. 
Each release includes a tarball of the built site.

To create a new release:

1. Tag the commit you want to release:

   ```bash
   git tag v1.0.0
   ```

2. Push the tag:

   ```bash
   git push origin v1.0.0
   ```

3. The GitHub Action will automatically build the site and create a release
with the built files.
