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

## Task 2: Docker Hub account and token

**What is the difference between a GitHub Actions variable and a secret?**
A variable is for non-sensitive settings. It is stored as readable text and can show up in logs. A secret is encrypted, can't be viewed again after saving, and is masked as `***` in logs. The username isn't sensitive, so it is a variable. The token gives access to the account, so it is a secret.

**What do you do if the token is leaked?**
1. Revoke it on Docker Hub immediately.
2. Create a new token and update the `DOCKERHUB_TOKEN` secret.
3. Check Docker Hub for images or tags I didn't push, and replace them if needed.
4. Find out how it leaked and fix the cause. Deleting it from a file isn't enough, because it stays in the Git history.

## Task 3: Build and push in the workflow

**What does `needs` do? What happens to the `docker` job if a test fails?**
`needs` makes the `docker` job wait until `quality-checks` has passed. If a test fails, the `docker` job is skipped, so no image is built or pushed.

**Why does the script push only on `push` to `main`, but only build on a pull request?**
Code in a pull request isn't reviewed or merged yet, so it must not replace the published image. Building it still shows whether the Dockerfile works. After the merge, the code is approved and can be published.

**Why `--password-stdin`?**
A token passed as a command argument could show up in the process list, shell history or logs. With stdin, it isn't part of the `docker login` command.

Workflow: [workflow-link](https://github.com/YourCasualUser/M324_Thomas_Watanyu_Daase/actions/runs/50271800217/job/155055962770?pr=9)
