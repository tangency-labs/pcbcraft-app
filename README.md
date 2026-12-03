# pcbcraft-app

Publishes the PCBCraft web app at https://app.pcbcraft.io/.

`assemble.sh` builds the browser app from the tag of GitHub’s latest published
stable PCBcraft release. A workflow checks hourly and deploys when the tagged
commit differs from the live site. You can also run **Deploy** manually to
rebuild that release. The live site stays as it is until a stable release is
published. [PCBcraft releases](https://github.com/tangency-labs/pcbcraft/releases)

The source is in [tangency-labs/pcbcraft](https://github.com/tangency-labs/pcbcraft).
