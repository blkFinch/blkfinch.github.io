# Posts and navigation

## What we want

Give visitors to This Darkly Splendid World one place to browse what Finch makes. A two-line observation, a long essay, a software project and its later development updates are all posts. Writing one Markdown file should be enough to publish and index any of them.

Keep the simple paragraph on the landing page. Borrow the spare lists from [ZM Blog](https://zm-blog.neocities.org/), using this site's typography, spacing and light and dark themes. A reader should be able to scan titles on a phone, follow an interest across different kinds of work, and find their way back from a direct link.

## Settled direction

- One Posts link. Projects and microblog entries share Jekyll's existing `_posts/` and use tags. No separate Projects or Microblog destination.
- Keep Notes as the digital garden, separate from the posts index. Preserve existing URLs.
- Remove the deprecated Games link to Anguish Club. Keep About, YouTube and GitHub.
- Keep publishing simple enough for Vim and Git today. The future Obsidian exporter can produce the same Markdown.

## Proposed defaults for the first pass

Show the five latest entries, then a few featured tags. Offer a complete archive with links to every tag. A project introduction might have `[project, chess]` and a later update `[devlog, chess]`. Following `chess` should find both. Following `project` should show just the introduction.

Illustrative layout, using fictional entries for scale only

```text
Posts    Notes    About    YouTube    GitHub

← Home
Posts

Recent
2026-12-17   Giving chess pieces personalities
2026-12-16   Chess RPG
2026-12-15   A short thought on attention
All posts · Browse tags

Projects
2026-12-16   Chess RPG

Ephemera
2026-12-15   A short thought on attention
```

Keep it text-only. Skip cards, summaries, thumbnails, tag clouds and filter controls. With the current content, a short list containing only *The Beginning* is a good first screen. Don't invent content or assign tags to personal writing to fill the page.

This pass covers browsing and navigation. Leave the garden, homepage biography, About copy, RSS behavior, newsletter delivery, deployment and Obsidian integration for separate work.
