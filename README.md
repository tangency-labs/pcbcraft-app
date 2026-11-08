# pcbcraft-app

Publishes the PCBCraft web app at https://app.pcbcraft.io/.

`assemble.sh` builds the browser app from the newest commit on `main` in [tangency-labs/pcbcraft](https://github.com/tangency-labs/pcbcraft) and deploys it to GitHub Pages. A workflow checks for a new commit hourly, or run **Deploy** by hand. Once PCBCraft has releases, this will publish the newest release instead, the same way solidcraft-app does.

The source is in [tangency-labs/pcbcraft](https://github.com/tangency-labs/pcbcraft).
