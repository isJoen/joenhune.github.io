# joen.site

Personal homepage of Yang Kong, built with [VitePress](https://vitepress.dev/).

## Development

```bash
pnpm install
pnpm dev
```

## Build & Preview

```bash
pnpm build
pnpm preview
```

## Deployment

Push to `main` to publish the website to GitHub Pages. The Pages build
also includes the released files from [isJoen/home](https://github.com/isJoen/home)
under `/home/`, including the `scale/` experiment. This keeps browser storage
and extension access on `joen.site`. No tour files are committed here.

After updating the tour alone, run “Deploy to GitHub Pages” again in this
repository. For a local integration build, run `TOUR_SOURCE=../home pnpm build`
with the tour checked out alongside this repository.

## License

© Yang Kong
