# Assume a Can Opener

A minimal blog for the questions and doubts I run into every day while studying
Economics & Business Economics at Utrecht University. Later, readers will be able to
answer the questions and open debates (not built yet).

Built with [Jekyll](https://jekyllrb.com), which GitHub Pages supports out of the box:
each question is a plain text file, and GitHub turns them into the website.

## Make it yours

1. In `_config.yml`, change `author` (and `title`, `description` or `tagline` if you like).
2. Rewrite `about.md` in your own words.

## Post a question

Create a file in `_posts/` named `YEAR-MONTH-DAY-short-title.md`, for example
`_posts/2026-12-10-why-assume-rationality.md`:

```markdown
---
layout: post
title: Why do we assume people are rational if we know they often aren't?
course: Microeconomics
status: open
---

Where it came up, what confuses you, and what you think so far.
Separate paragraphs with an empty line. Use **bold** and *italics* if you like.
```

- `title`: the question itself.
- `course`: the course it came from, for example `Macroeconomics` or `Econometrics`.
  Use the same spelling as in the `courses:` list in `_config.yml`. To add a new course,
  add its name to that list: it then gets a filter button and a section on the Courses page.
- `status`: `open`, or `answered` once you've figured it out.

There's a full example in `_drafts/example-question.md`. Files in `_drafts/` are never published.

## Publish it with GitHub Pages (free)

1. GitHub Pages on a free account only works for **public** repositories. If the
   repository is private, make it public in **Settings → General → Danger Zone →
   Change visibility** (or use GitHub Pro).
2. Open **Settings → Pages**. Under **Build and deployment**, choose **Deploy from a branch**,
   pick the branch that holds the site and the `/ (root)` folder, then **Save**.
3. After a minute or two the site is live at https://econdoubts.online (custom domain,
   set in **Settings → Pages → Custom domain** and saved in the `CNAME` file).

## Preview on your computer (optional)

Install Ruby and Jekyll (see https://jekyllrb.com/docs/installation/), then run
`jekyll serve --drafts` and open http://localhost:4000.
