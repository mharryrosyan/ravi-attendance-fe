# Attendance client provenance

`https://github.com/orangehrm/orangehrm.git`, tag `v5.9.1`, commit `230e9cfbe33c45a81e0186d5077709171cea2c7e`. `src/client/**` → repo root; `LICENSE` retained. OrangeHRM and contributor copyrights remain in source. Under GPL, supply corresponding source, notices and build instructions with distributions; review dependency licenses as well.

The second commit relocates the Vue CLI destination and its separate cache-buster writer. PHP, not this image, renders the HTML. Run from this checkout with Node and the vendored Yarn 4.1.0:

```sh
Y=.yarn/releases/yarn-4.1.0.cjs
node "$Y" install --immutable
node "$Y" test:unit --runInBand
node "$Y" build
docker build -t ravi-attendance-fe:local .
docker image inspect --format '{{.Id}}' ravi-attendance-fe:local
```

The image contains only static assets under `/attendance/dist/` and a license. Pass its immutable local image ID to the partner. To update, diff upstream SHAs for the imported paths, port the difference on a branch retaining this integration patch, then rerun unit, build, browser and asset outage tests with the matching PHP partner.
