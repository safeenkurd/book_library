# Library — Flutter Book App

Apple Books–inspired digital library built with the Safeen Flutter stack style.

## Stack
- **Provider** + **GetStorage**
- Local JSON catalog (`assets/data/books.json` — 100 books)
- Folder layout: `controller` / `storage` / `screen` / `widget` / `utility`

## Screens
- **Home** — featured carousel, category previews, recently added / opened shelves
- **Discover** — search + category / genre / author filters
- **Book detail** — cover, metadata, description (opened with a book-flip animation)

## Run
```bash
cd /Users/safeen/code/book_library
flutter pub get
flutter run
```

## Style guide
Follows `/Users/safeen/code/FLUTTER_AI_STYLE_GUIDE.md` (Provider architecture, splash init, snake_case files).
