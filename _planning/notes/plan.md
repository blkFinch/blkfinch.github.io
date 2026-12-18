# Living Grimoire — Notes page

## Goal

Make `/notes` a sparse starting point for exploring the public Slipbox. Readers can search for something specific, enter through a subject index like [Magic](/note/Magic), or follow a chance connection. Keep the typography, blue links, fine rules and spacing of `/posts`.

## Agreed scope

Keep the Living Grimoire title and search. Replace the two-column excerpt grid with exactly three sections in this order. Each row is a linked note title followed by its update date. Each individual note has a direct **← Notes** link to `/notes`.

```text
← HOME
LIVING GRIMOIRE

Search notes…

RECENTLY UPDATED
    Note title                                  YYYY-MM-DD
    Another note                                YYYY-MM-DD

INDEXES
    Magic                                       YYYY-MM-DD
    Programming                                 YYYY-MM-DD

STUMBLE UPON
    A note                                      YYYY-MM-DD
    Another note                                YYYY-MM-DD
    A third note                                YYYY-MM-DD
```

No excerpts, cards, additional row metadata, Browse by Type, alphabetical archive or separate Start Here section. Keep the option to add metadata later by sharing one row template. Leave note bodies, backlinks, Posts, RSS and the Obsidian export workflow alone.

## Proposed defaults

| Section | Selection | Order |
| --- | --- | --- |
| Recently Updated | Five public notes with `feed: show` and a usable date | Newest first, title for ties |
| Indexes | Every public note with the exact tag `index` | Alphabetical by title |
| Stumble Upon | Three distinct public, non-index notes with `feed: show` | Random per page load |

- **Visibility.** Work only with notes already published in Jekyll's `site.notes`. Respect `published: false` and build exclusions everywhere. The existing `feed` flag controls listing, not publication. A public index with `feed: hide` can appear in Indexes only. This deliberately makes previously unlisted subject indexes easier to discover. Review the resulting list before deployment. Never expand the other two sections to all hidden notes.
- **Indexes.** Support both `tags: index` and YAML lists containing `index`. Avoid substring matches. Flag malformed legacy values such as `-index` for review without editing the source notes. Remove the stale introduction and broken `[[Main Index]]` link from `pages/notes.md`. When an explicitly approved public Slipbox Main Index exists, pin it first within Indexes. Never copy the private vault dashboard or publish linked notes automatically.
- **Dates.** Prefer an explicit `updated: YYYY-MM-DD` supplied by the author or future exporter. Existing notes mostly have only `date`, which may be the original date. Use that as a legacy fallback, mark it as “Original note date” in the time element's accessible description and tooltip, and explain the fallback in the authoring instructions. Sort and display using the same effective date. Never infer updates from checkout time, build time or file modification time. With neither date, show an em dash and omit the note from Recently Updated.
- **Random selection.** Prefer notes outside Recently Updated. If needed, fill from the remaining eligible notes without repeating a URL in Stumble Upon. With fewer than three eligible notes, show all available. Avoid empty headings. A repeat across page loads is valid.

## Implementation

1. In `pages/notes.md` and the notes feed branch of `_layouts/Post.html`, retain the current route and use the Posts index column and heading styles. Keep the existing search input and results IDs, Lunr scripts, keyboard shortcut and search scope. Give search an accessible label and a simple underline.
2. Replace only the card branch of `_includes/Feed.html`. Preserve the row branch used by `/lists`. Prepare the eligible sets at build time with Liquid. Use one effective-date rule for mixed legacy and updated notes. Sorting solely by either front matter key will give the wrong order.
3. Add a reusable note row include with escaped title, `note.url | relative_url` and a semantic `time` element. Keep title first in the markup. In `assets/css/custom_styles.css`, align dates to the right, use subdued tabular numerals and stack dates below titles on narrow screens. Long titles must wrap without pushing dates off-screen.
4. Render three eligible fallback rows with Liquid so the section works without JavaScript. For fresh picks on a static site, pass only eligible row data to a small local script on `/notes`. Sample without replacement once on load. Use safe DOM construction and avoid fetching all note bodies. Keep the selection stable during search and scrolling.
5. In the `page.content-type == "notes"` branch of `_layouts/Post.html`, replace the history-dependent Back control with a normal anchor to `{{ '/notes' | relative_url }}`. Include subject indexes and list-format notes. Leave browser Back and individual post navigation intact.

## Acceptance checks

- Build using the README workflow. Check light and dark themes, desktop and 375px mobile. Verify the three headings, title-first rows, long titles and keyboard-accessible links.
- Verify mixed update dates, original dates, missing dates and ties. Confirm an updated older note can outrank a newer original note.
- Confirm Magic appears in Indexes, a hidden non-index note appears in none of the three lists, and unpublished notes are absent from both HTML and random candidates.
- Test Stumble Upon with three or more eligible notes, a small pool and JavaScript disabled. Confirm no duplicates and verify the selection can vary without rebuilding.
- Search for a known note, open it, follow a wikilink and return via **← Notes**. Repeat from a direct visit to `/note/Magic`. Check `/lists`, `/posts` and the footer for regressions.
- Report which public indexes became newly listed and how many notes used fallback dates. Leave the implementation uncommitted for visual review.
