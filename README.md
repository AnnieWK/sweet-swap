# Sweet Swap

**A clean, reusable page layout in Flutter that presents a recipe or a story, with images that never leave a blank hole.**

Sweet Swap started as a single recipe screen for a blackberry popsicle and grew into a small, data-driven content layout. The *same* page widget now renders a recipe (hero photo, ingredients, step-by-step method) or a news-style story (hero photo, subtitle, summary, "did you know"), and a **Next** button moves between them.

> **Status:** working prototype with two sample pages. Content is hard-coded.

---

## Why this app exists

Recipe and article apps all share one shape: a hero image, a title, and a few headed blocks of text. Building each page by hand means copy-pasting dozens of lines of layout code and fixing every colour or spacing change in several places.

Sweet Swap solves that by separating **what** is shown from **how** it is shown:

- Content lives in a simple `Article` list (title, image, sections, colours)
- One `ArticlePage` widget turns any `Article` into a polished, scrollable page
- Adding a new recipe or story means adding data, not writing new layout code

## What it can be used for

- A recipe app or digital cookbook, where each recipe is one entry
- A travel guide, news reader or blog reader using the same layout
- A starting template for any "detail page" in a content app
- A teaching example of data-driven UI in Flutter

## Features

- **Resilient hero image.** It tries the network image first, then falls back to a bundled photo, then to an icon, so the page always looks finished even offline
- **Flexible content blocks:** any number of headed sections per page
- **Optional subtitle** (used for schedules or timings such as "Day 1: 9 a.m. – 1:30 p.m.")
- **Per-page colour themes.** The recipe uses a soft lilac and navy palette; the story uses navy and amber
- **Next button** that cycles through pages and scrolls back to the top
- **Two sample pages:** Blackberry Popsicle (8-step recipe) and Mount Fuji (daily-news style)

## Project structure

```
lib/
  main.dart        App, Article / Section models, sample content, ArticlePage
assets/
  popcicle.jpg     Offline fallback photo for the recipe
test/
  widget_test.dart Next button moves from the recipe to the story
```

## Tech stack

- Flutter and Dart (version constraint is in `pubspec.yaml`)
- Material widgets, bundled image asset, no third-party packages

## Getting started

**Prerequisites:** the [Flutter SDK](https://docs.flutter.dev/get-started/install) and an emulator, device or Chrome.

```bash
git clone https://github.com/AnnieWK/sweet-swap.git
cd sweet-swap
flutter pub get
flutter run
flutter test
```

### Add your own page

Add another `Article(...)` to the `articles` list in `lib/main.dart`: give it a title, image URL, colours and a list of `Section`s. The layout, fallbacks and Next button pick it up automatically.

## Roadmap / ideas

- A recipe list screen with search and categories
- Favourites saved on the device
- A "swap" feature suggesting ingredient substitutions (which the name hints at)
- Loading recipes from an API or JSON file instead of code

## What this project demonstrates

- Data-driven UI: models plus one reusable layout widget
- Graceful error handling for images (`errorBuilder` chains)
- State management with `StatefulWidget`, `ScrollController` and lifecycle clean-up
- Collection-`if` and collection-`for` in widget trees
- Declaring and using bundled assets

## Where this came from

Consolidated from several iterations of the same screen (the recipe page across multiple versions) and a separate Mount Fuji news-page exercise.

*Popsicle photo from Unsplash.*
