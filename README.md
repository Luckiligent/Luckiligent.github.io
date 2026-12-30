# Linxiao Cao's Academic Homepage

This repository contains the Jekyll source for [luckiligent.github.io](https://luckiligent.github.io/), hosted on GitHub Pages.

## Update the site

- Edit the homepage biography and its recent news in index.md and _data/news.yml. The newest news goes first; the homepage shows the five most recent items and keeps older items in a collapsible list.
- Edit publication metadata in _data/publications.yml. Each entry's month uses YYYY-MM; first_author controls its section on Publications, and featured_order controls its optional position on the homepage. Use † for equal contribution and # for corresponding author.
- Edit experience-service.md and achievements.md for professional activities and achievements.
- Replace or add source figures in assets/img/, then run python3 scripts/optimize-images.py to refresh WebP previews. Keep source files so the previews can be regenerated.
- Life is temporarily excluded from the public build in _config.yml. Its page, album data, photos, styles, and gallery script remain in the repository. Remove the three Life-related exclude entries together to restore it.

## Build and check

Install the Ruby dependencies in Gemfile, then run bundle install, bundle exec jekyll build --safe --strict_front_matter, and ruby scripts/verify-site.rb.

The checker validates generated navigation and canonicals, Life exclusion, publication counts and order, homepage news, and local resource links. It reports the legacy CV URL separately because the existing CV file is intentionally unchanged.

## License

The repository's LICENSE applies CC0 1.0 Universal to the project. Publication figures and other third-party material may have separate rights; consult their original sources before reuse.
