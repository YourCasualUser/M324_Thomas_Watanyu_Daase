# Task 1: Dockerfile for the app

**Expected output:** The app prints these lines, then the container exits because the script is finished.

    Sum:  3
    loose comparison
    Such a baby!

**What does `--omit=dev` do?**
It skips the `devDependencies` (ESLint, Prettier, Mocha). The app doesn't need them to run, so the image stays smaller.

**What does `.dockerignore` do? What rules did you choose and why?**
It keeps files out of the build context, so they can't end up in the image.

- `node_modules`: gets installed inside the image by `npm ci`
- Tests, ESLint and Prettier config: only needed for development
- `.env*`, `*.log`: could contain secrets
- Git and Docker files: not needed by the app

**Why does the container run as `USER node` instead of `root`?**
Least privilege: if the app gets hacked, the attacker only has limited rights in the container.

**Which specific version did you choose and why?**
`node:22.24.0-slim`. A moving tag can change at any time, while a specific version keeps builds reproducible. Node 22 matches our CI, and `slim` keeps the image small. The downside is that I have to install security updates myself by changing the version.