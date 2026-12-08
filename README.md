# daylife

A small, minimal blog about studying Economics & Business Economics at Utrecht University,
and the tricky questions about **politics**, **life** and **economics** that come with it.
It's built with [Jekyll](https://jekyllrb.com), which GitHub Pages supports out of the box,
so you write posts as plain text files and GitHub turns them into a website.

## Make it yours

1. Open `_config.yml` and change `title`, `author`, `description` and `tagline`.
2. Rewrite `about.md` with your own introduction.
3. Replace the three example posts in `_posts/` with your own ideas.

## Write a new post

Create a file in `_posts/` named `YEAR-MONTH-DAY-short-title.md`, for example
`_posts/2026-12-10-should-voting-be-mandatory.md`:

```markdown
---
layout: post
title: Should voting be mandatory?
categories: [politics]
question: If voting were mandatory, would democracy become stronger or just noisier?
---

Write your post here. Separate paragraphs with an empty line.
Use **bold**, *italics* and > quotes if you like.
```

- `categories`: one or more of `university`, `politics`, `life`, `economics`.
- `question`: the tricky question shown in a box at the end of the post. It also appears
  on the Questions page and in the random question card on the home page.

## Drafts

Files in `_drafts/` are not published. There's one waiting for you,
`_drafts/my-first-year-at-utrecht.md`, with prompts to help you write about your
experience at Utrecht University. Move it to `_posts/` (with a date in the name) when it's ready.

## Add a quick question

For a question that doesn't need a whole post, add two lines to `_data/questions.yml`:

```yaml
- question: Is it fair to inherit wealth you did nothing to earn?
  topic: economics
```

## Publish it with GitHub Pages (free)

1. On GitHub, open the repository's **Settings → Pages**.
2. Under **Build and deployment**, choose **Deploy from a branch**, pick the branch that
   holds the site, and the `/ (root)` folder, then **Save**.
3. In `_config.yml`, set `baseurl: "/1"` (the repository's name).
4. After a minute or two the site is live at `https://<your-username>.github.io/1/`.

On a free GitHub account, Pages only works for **public** repositories.

## Preview on your computer (optional)

Install Ruby and Jekyll (see https://jekyllrb.com/docs/installation/), then run:

```bash
jekyll serve
```

and open http://localhost:4000.
