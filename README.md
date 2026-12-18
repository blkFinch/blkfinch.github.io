# This Darkly Splendid World

[Personal blog and digital garden](https://blkfinch.github.io/) built with Jekyll.

## Local preview on Windows

After setup, run this from the repository root in PowerShell.

```powershell
wsl -d Ubuntu-26.04 -- bash utilities/dev.sh serve
```

Open [localhost:4000](http://localhost:4000/) when Jekyll prints the server address.
Leave the terminal open. Save a file, wait for regeneration, then refresh the browser.
Restart after editing `_config.yml`. Press Ctrl+C to stop.

## First-time setup

Use Ubuntu 26.04 in WSL with Ruby 3.3 and Bundler 2.6. Check the distro name
with `wsl -l -q`. From PowerShell in the repository root, enter Ubuntu with
`wsl -d Ubuntu-26.04` and run the following in Bash.

```bash
sudo apt update
sudo apt install build-essential ruby-full ruby-bundler libffi-dev zlib1g-dev libssl-dev nodejs
bash utilities/dev.sh install
bash utilities/dev.sh serve
```

The first install compiles native extensions and can take several minutes.
The helper uses the system Bundler with the versions in `Gemfile.lock` and stores
gems under `~/.local/share/tdspw/bundle` in Ubuntu. Repeat the install step
after pulling dependency changes. Run the helper as your regular user.

## Working on the site

| To change | Edit |
| --- | --- |
| Landing page and menu | `_includes/Homepage.html` and `_includes/Nav.html` |
| Page routes and content | `pages/` |
| Shared page layout | `_layouts/Post.html` |
| Blog entries | `_posts/YYYY-MM-DD-slug.md` |
| Public garden notes | `_notes/` |
| Styles, scripts and images | `assets/` |

Only copy material intended for publication into this repository. The search
index reads note contents even when a note is hidden from the feed.

For a one-time build, stop the preview and run `bash utilities/dev.sh build`
in Ubuntu. Jekyll generates `_site/` locally. Edit the source files and leave
the generated directory out of commits. These commands never push or deploy.

## Writing posts

Create `_posts/YYYY-MM-DD-slug.md` with a title, optional tags and a Markdown body.
`rake "post[Chess RPG]"` (or `bash utilities/post.sh Chess RPG`) creates
`_posts/<today>-chess-rpg.md` with the front matter filled in and prints its path.
It refuses to reuse an existing slug.

```markdown
---
title: Chess RPG
tags: [project, chess]
---

What happens if you give chess pieces hit points?
```

The post appears at `/post/slug`, in [Posts](http://localhost:4000/posts) and in the
[archive](http://localhost:4000/archive). Use lowercase hyphenated tags such as
`game-design`. Posts shows the five most recent entries, then a section for
every tag in alphabetical order. Each section lists all matching posts, newest
first. New tags appear automatically. Add `listed: false`
to keep a post public but out of the lists. Keep slugs unique, because the URL omits the date.

## Notes index

When you revise a public note, set `updated: YYYY-MM-DD` in its front matter.
Older notes fall back to their original `date`. Recently Updated and Stumble
Upon use `feed: show` notes. Public notes tagged `index` appear in Indexes,
including those with `feed: hide`.
