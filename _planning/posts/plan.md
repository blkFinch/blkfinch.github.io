# Implementation handoff for Posts

Read [intent.md](intent.md) first. The defaults below are implementation choices for this pass. No new plugins, JavaScript filtering, collections or build steps are needed.

## 0. Check the starting point

- Run `git status -sb`. The working tree used to write this plan has local setup changes in `Gemfile`, `Gemfile.lock`, `.gitattributes` and `utilities/dev.sh`. The README commit alone lacks those fixes. Use this working tree. Preserve unrelated changes and keep setup files separate from the feature.
- Check whether the preview is already running at <http://localhost:4000/>. Follow the README for WSL commands. Avoid two processes writing `_site/` at once.
- Inspect `pages/posts.md`, `_layouts/Post.html`, `_includes/Nav.html`, `_includes/Homepage.html` and the posts defaults in `_config.yml`. Jekyll already sets layout, content type and `/post/:title`. Keep the dated filenames and existing paths.

## 1. Decide which entries appear

Use `site.posts` in descending date order. Include untagged posts by default. Add only `listed: false` to the front matter of these three files, leaving their bodies and URLs intact.

| File in `_posts/` | Keep accessible at |
| --- | --- |
| `2022-11-28-about.md` | `/post/about` |
| `2020-03-01-features.md` | `/post/features` |
| `2020-03-01-how-to.md` | `/post/how-to` |

Use the same visibility rule everywhere in this feature, e.g. `site.posts | where_exp: "post", "post.listed != false"`. Filter **before** limiting the results. For the directory, iterate over sorted `site.tags` pairs, apply the same filter to each group's posts and skip empty groups. Never include `site.notes`. The flag only controls these lists. Unlisted files remain public and may still appear in feeds.

## 2. Render two views

1. Keep `pages/posts.md` at `/posts`, title it Posts and put an ordered `featured_tags` list of key/label pairs in its front matter. Start with `project` → Projects, `essay` → Essays and `ephemera` → Ephemera. Use one key per tag consistently.
2. Add `pages/archive.md` with layout `Post`, title Post archive and permalink `/archive`. The repo ignores `pages/tags.md`. Use `/archive#tags` for the full tag directory instead. This keeps the archive and tag links static and bookmarkable.
3. Replace only the Post Feed branch of `_layouts/Post.html` with a shared wrapper for those two paths and a small include for the lists. Remove its orphan `<ul>`. Keep the existing centered column, use an h1 styled like the current title and h2 section headings. Don't run generated lists through the garden's wikilink parser. Leave the home, notes and static branches alone.
4. On `/posts`, show Recent (up to five), All posts → `/archive`, Browse tags → `/archive#tags`, then up to five posts per featured tag in configured order. Omit empty groups. For more than five matches, link to the complete group with descriptive text such as “All projects”. Hide Browse tags when there are no visible tags.
5. On `/archive`, provide a link back to Posts, a compact alphabetical tag directory at `#tags`, a full chronological list and one complete list per tag. Link each tag to its heading, e.g. `#tag-chess`. Omit the directory and tag groups if empty. If there are no listed posts, show “No posts yet.” on both pages.
6. Reuse one row template for all lists. Use semantic lists, a `time` element with ISO datetime and visible YYYY-MM-DD, and an escaped linked title. Use the post URL through `relative_url`. If the title is blank, use a short plain-text excerpt or the date as accessible link text. No duplication within a list. Repetition across relevant lists is intentional.

## 3. Wire the links

- In `_includes/Nav.html` use **Posts · Notes · About · YouTube · GitHub**, in that order. Replace Evergreen Notes with Notes and remove Games. Use `relative_url` with `/posts`, `/notes` and `/post/about`. Preserve external destinations, site title, mobile menu targets and theme controls.
- In `_includes/Homepage.html` add a short inline link to Posts near the existing notes link. Keep the intro, newsletter and contact details. Avoid a larger rewrite.
- In the individual post branch of `_layouts/Post.html`, give listed posts a real “← Posts” link in place of history-only Back. Show linked tags beneath the title when present. Preserve rendering of content and backlinks. Leave unlisted utility pages and note navigation alone.
- For tag URLs use the same ID expression everywhere, e.g. `tag-{{ tag | slugify }}`. Apply `relative_url` to the path before adding the fragment. Use lowercase hyphenated tag keys such as `game-design` for new posts. Escape displayed labels. Check that every fragment resolves uniquely.
- Scope any small CSS additions in `assets/css/custom_styles.css` to the new components. Let titles wrap and let dates stack if necessary. Keep visible keyboard focus and contrast in both themes.

## 4. Test and report

1. From PowerShell run `wsl -d Ubuntu-26.04 -- bash utilities/dev.sh build`, then `wsl -d Ubuntu-26.04 -- bash utilities/dev.sh serve`. If a preview is running, stop it before the standalone build or use its rebuild first. Wait for generation to finish.
2. With the real data verify that `/posts` and `/archive` list only The Beginning → `/post/hello-world`, no empty sections or broken tag links. Check the three unlisted URLs directly. Verify `/`, `/notes`, an existing note, and `/feed.xml` still load. Confirm the shared menu has no Anguish Club link.
3. Temporarily test with six past-dated sample posts tagged `project`, one also tagged `chess`, plus one `[devlog, chess]` update. Include a long title containing an ampersand. Expect five recent rows, five project rows plus All projects, six entries in the project group and two in chess. Test a tag found only on an unlisted sample. It must be absent. Follow links from a post opened directly, including fragment jumps. Remove only your test files and rebuild.
4. Check desktop and phone widths, mobile menu, light/dark modes, keyboard links, long titles and horizontal overflow. Run `git diff --check` and review `git status --short`. Report the tested paths and any checks you could not run. Leave commits and deployment to the user unless requested.

## Authoring example

Document the final convention briefly in the README. A new file such as `_posts/2026-12-16-chess-rpg.md` needs only the following front matter and its Markdown body.

```markdown
---
title: Chess RPG
tags: [project, chess]
---

What happens if you give chess pieces hit points?
```

Jekyll gets the date from the filename. Keep filename slugs unique across dates because the current permalink omits the date.
