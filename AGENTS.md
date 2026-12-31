# AGENTS.md

Instructions for AI agents and people working on this repository, the platform of OpenRoSDE for the Fetch of Fetch Robotics, which `README.md` describes.

## Repository Overview

This repository is an extension that the core of OpenRoSDE finds once it is cloned into `extensions/openrosde-platform-fetch/` of the core, where `bash ./SWITCH-ROBOT-PLATFORM.bash fetch-ros1` selects it.
It holds the robot as sold, with its public drivers, on ROS 1 Noetic, and nothing else.

- `env/fetch-ros1.env`, `docker/fetch-ros1-devel/Dockerfile`, and `docker/docker-compose-fetch-ros1.yaml`: The variables, the image layer, and the overlay of the platform.
- `ros1/fetch_catkin_ws/src/`: The packages `openrosde_fetch_launch`, `openrosde_fetch_teleop`, and `openrosde_fetch_behaviors`, beside the submodule `fetch_gazebo`.
- `patches/`: The patch of the submodule, which adds the Cartesian twist controller.
- `scripts/fetch-ros1/`: The script that `RESTART-CHRONY-SERVICE.bash` of the core calls.
- `tmux/fetch-ros1.panes`: The panes of the `tmux` sessions of the platform.
- `docs/robot-platforms/fetch-ros1.md`: The guide of the platform.
- `ci/`: The check of `rosbridge` with the robot in Gazebo.

<!-- shared-conventions:start -->

## Shared Conventions

These rules are the same in every repository of OpenRoSDE, for people and AI agents alike.
This copy is complete, so nothing outside this repository is needed to follow it.
Its source is `AGENTS.md` of `openrosde/openrosde`, at https://github.com/openrosde/openrosde/blob/dev/AGENTS.md.
The maintainers update every copy at once from that source, so propose a change there, and never edit a copy.
Another section of this file can add to these rules or name an exception, and that section then wins.

### Permission & Review

- Ask the person you work for before every `git add`, `git commit`, `git push`, `git merge`, `git rebase`, `git reset`, and branch deletion, and show the diff first.
- Ask before opening, editing, closing, or merging an issue or a pull request, before publishing a tag or a release, and before raising a version, since everything here is public.
- Treat a permission as given for one change only, never for the next one, and never a finished task as permission to commit it.
- Leave every change in the working tree until a person has reviewed it, then summarize what changed and propose the commit message.
- Check `git status` and the current branch before starting, and ask before switching branches in a working tree that holds changes you did not make.
- Never stash, reset, restore, check out over, or clean a change that you did not make.

### Unattended Work

- Treat every session as attended unless the request says otherwise, and ask as [Permission & Review](#permission--review) describes.
- Take a request to work unattended, whether for an hour or overnight, as the permission to commit and push on the branches of that task, never on `dev` or `main`, and to open its pull requests, without asking for each step.
- Set aside during unattended work every merge into `dev` or `main`, tag, release, deletion of a branch or of data, use of a real device, and command that can move a real robot, unless the request names it, then carry on with the rest and list in the final report what waits for a person.
- Count as a real device any hardware outside the simulation, such as a robot, its computer, a gripper, or a camera.

### Branches & Commits

- Land every change on `dev`, through a pull request from a branch of its own that starts from the latest `dev` of the remote.
- Leave `main` to the maintainers, since it is the default branch and holds only what is released or published, and `dev` reaches it only through a pull request that a maintainer asks for, such as the one of a release.
- Never push to `dev` or `main`, which change only through pull requests, since GitHub does not stop the account of a maintainer.
- Never delete `main` or `dev`, the two permanent branches of every repository.
- Never force push to `dev` or `main`, and never rewrite published history.
- Write a commit message as a [Conventional Commit](https://www.conventionalcommits.org/en/v1.0.0/), `type: subject` or `type(scope): subject`, with one of the types `feat`, `fix`, `docs`, `refactor`, `perf`, `test`, `build`, `ci`, `chore`, or `revert`, and an imperative, lowercase subject with no final period.
- Mark a breaking change with `!` after the type and a `BREAKING CHANGE:` footer.
- Keep one logical change per commit.
- Close a commit written by an agent with a `Co-authored-by: <agent and model> <noreply address>` trailer after a blank line, as [GitHub documents it](https://docs.github.com/en/pull-requests/committing-changes-to-your-project/creating-and-editing-commits/creating-a-commit-with-multiple-authors), while the person who asked for the work stays the author.
- Name a branch `<type>/<description>`, as [Conventional Branch](https://conventionalbranch.org/) does, with the type of a Conventional Commit and a lowercase, hyphenated description that opens with a verb in the imperative mood, such as `feat/add-extension-parts` or `fix/allow-anonymous-pull`.
- Name a release branch `release/vX.Y.Z`, the one name without a verb.
- Leave a branch that already exists under its name.
- Never put a secret, such as a token, a password, or an API key, in a tracked file, a commit message, or a log, and stop and ask when a value looks like one.

### Pull Requests & Issues

- Read the [Shared Workflow](https://github.com/openrosde/.github/blob/main/CONTRIBUTING.md#-shared-workflow) before opening a pull request or an issue, which `CONTRIBUTING.md` of this repository carries too, where it holds one.
- Title a pull request as a Conventional Commit, and describe it with the sections Summary, Changes, Testing, Related, and Changelog.
- Add one line under `## [Unreleased]` of `CHANGELOG.md` in a repository that keeps one, in the format of [Keep a Changelog 2.0.0](https://keepachangelog.com/en/2.0.0/), and write `None` under Changelog in one that keeps none.
- Title an issue with a plain descriptive sentence, never in the format of a commit, and categorize it with the labels of the repository.
- Describe an issue with the sections Context, Decisions, Tasks, Outcome, and Related, leaving out those that do not apply.

### Real Robots

- Never publish a topic, call a service or an action, or start a node or a launch file that can move a real robot or its gripper, unless a person is with the robot and has asked for it.
- Never run a script or open a layout that reaches the computer of a real robot or starts its drivers, such as `BRINGUP-ROS-ROBOT.bash` or `openrosde bringup`, `RESTART-CHRONY-SERVICE.bash` or `openrosde restart-chrony`, or a `default-realworld` layout, unless a person is with the robot and has asked for it.
- Check a change in simulation first, and leave the test on the real robot to a person standing by it.

### Working Rules

- Change only what was asked, match the style of the file, and never reflow or reformat a line that the change does not touch.
- Make a script safe to run twice, and guard every step that deletes or overwrites something.
- Keep every working file, such as a script, a download, a log, or a draft, in the folder `_tmp/` at the root of the repository, which Git ignores, and never in `/tmp`, in another folder outside the repository, or in the scratch folder that an agent proposes, since a restart of the computer can erase them.
- Empty `_tmp/` once its content has served, and move out first whatever is worth keeping.
- Run the checks of the repository before reporting a change as done, and say plainly what was not checked.
- Never invent a fact, a version, a path, a link, or a citation.
- Update the documentation in the same change as the behavior it describes.

### Writing Style

- Write US English.
- Write one sentence per line in Markdown, comments, commit bodies, and GitHub texts, and never wrap a sentence to fit a width.
- Use no em dash, en dash, or semicolon in prose, and use a comma, a colon, parentheses, or a new sentence instead, while the hyphen stays in compound words, identifiers, and CLI flags.
- Put code in backticks in Markdown and GitHub texts, such as a file name, a path, a command, a variable, a function, or a ROS package, and use single quotes for it only in the comments of a Bash script or a launch file.
- Write a heading in Title Case, with articles, short prepositions, and short conjunctions in lowercase unless they open it.
- State in a guide or a document only what holds today, and leave history to the changelog and the commits.
- Link a convention or a standard to its official website wherever a document relies on it, such as [Semantic Versioning](https://semver.org/), so that a reader or an agent can follow the link to the rules themselves.
- Link every mention of a section or a page to it, with its title as the text of the link, such as `[Branch Names](#branch-names)` in the same file and `[Branch Names](source-code.md#branch-names)` from another file.
- Write the address of a section as its heading in lowercase, with a hyphen for each space and without punctuation or emoji, so that `## 🔐 Signing Key` gives `#-signing-key`.
- Copy the address of a section from its rendered page when the emoji of its heading is one such as `⚙️` or `🗂️`, since such an emoji leaves an invisible character in the address.
- Use the address that a heading sets by hand where it has one, as the headings of the website do, such as `## ✅ Released {/* #released */}`.

<!-- shared-conventions:end -->

## Repository Rules

- Write a commit message without a scope.
- Add the number of the pull request to its line of `CHANGELOG.md`, such as `- The simulation runs without a screen (#4).`.
- Follow [Code Style](https://github.com/openrosde/openrosde/blob/dev/AGENTS.md#code-style) of the `AGENTS.md` of the core for every Bash script, Dockerfile, Docker Compose file, launch file, and ROS package.

## Safety Rules

- Never run `scripts/fetch-ros1/restart-chrony-service.bash` or open the `default-realworld` layout unless a person is with the robot and has asked for it, since the script reaches the computer of the robot by SSH and the layout connects to the real robot.
- Start no launch file from a script of `ci/`, unless it is a simulation that `ci/allowed-simulation-launches.txt` names.
- Add no setup, serial number, network address, or product binding of a company, since these live in a private extension of that company.
- Record any new third-party software in `NOTICE`, and keep this repository under the Apache License 2.0.
- Never edit a submodule in place, and change it through a patch in `patches/`, as [Submodule Patches](https://github.com/openrosde/openrosde/blob/dev/AGENTS.md#submodule-patches) of the `AGENTS.md` of the core describes.
- Open an issue before changing the topic `fetch_ee_cmd_vel`, since other products use it.

## Checking Commands

- The workflow `test-with-openrosde.yml` tests every pull request with `dev` of the core on the setups that use this platform, and publishes nothing.
- Check that no script of `ci/` can move a robot with `bash ./ci/check-no-motion.bash extensions/openrosde-platform-fetch/ci`, run from the core that holds this clone in `extensions/`.
- Build the images and the workspaces on the Ubuntu development machine, as the [Quick Start](README.md#-quick-start) of `README.md` describes, or leave the full build to the CI and say so.
- The core tests the commit of this repository that its `ci/extensions.repos` pins, so a merged change reaches the CI of the core only once a pull request of the core moves that pin.
