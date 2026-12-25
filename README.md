# pdtgct.github.io

Source of <https://pdtgct.github.io>, a blog about streaming inference in vLLM and vLLM-Omni.

## Add a post

1. Copy `_drafts/post-template.md` to `_posts/YYYY-MM-DD-slug.md`.
2. Put its figures, including the hero image, in `assets/figures/slug/`.
3. Open a pull request. The check validates the front matter and builds the site.
4. Merge to publish. The post appears at `https://pdtgct.github.io/blog/slug/`.

This repository is public, so a post is readable as soon as its branch is pushed.

## Submit a post to the vLLM blog

The [vLLM blog](https://github.com/vllm-project/vllm-project.github.io) takes posts as pull
requests. This site uses its theme, plugins, front matter and figure paths, so copy the post
to `_posts/` and its figures to `assets/figures/slug/` there without changes to either.

## Preview

With Docker, from the repository root:

```sh
docker run --rm -it -p 4000:4000 -v "$PWD:/site" -w /site -e BUNDLE_PATH=vendor/bundle ruby:3.4 \
  sh -c 'bundle install && bundle exec jekyll serve --host 0.0.0.0 --drafts'
```

Then open <http://localhost:4000>. `--drafts` also shows the template.

## Project pages

GitHub serves each project site, such as
[pdtgct-vllm-contrib-docs](https://pdtgct.github.io/pdtgct-vllm-contrib-docs/), from its own
repository under this address. Do not add a page here whose path starts with the name of a
repository that has a project site.
