# ProjectSetup

A bash script that bootstraps a new GitHub project from a single command — creates the local directory, initializes git, and publishes a public repo to GitHub.

## What it does

1. Validates the project name (letters, numbers, hyphens, and underscores only)
2. Creates a new local directory and initializes a git repository
3. Adds an initial `README.md` with the project name as the heading
4. Makes the first commit
5. Creates a public GitHub repository via the `gh` CLI
6. Pushes the initial commit and sets the upstream tracking branch

## Prerequisites

- [`git`](https://git-scm.com/)
- [`gh`](https://cli.github.com/) (GitHub CLI, authenticated via `gh auth login`)

## Make the script executable

Before running the script for the first time, give it execute permission:

```bash
chmod +x setup_project.sh
```

## Usage

```bash
./setup_project.sh <project-name>
```

**Example:**

```bash
./setup_project.sh MyAwesomeApp
```

This creates a `MyAwesomeApp/` directory in the current folder, initializes a git repo, and pushes it to `github.com/<your-username>/MyAwesomeApp`.

## Run it from anywhere (add to PATH via `.bashrc`)

To call `setup_project` from any directory without specifying the full path:

1. Move or copy the script to a permanent location, e.g. `~/bin/`:

    ```bash
    mkdir -p ~/bin
    cp setup_project.sh ~/bin/setup_project
    chmod +x ~/bin/setup_project
    ```

2. Add `~/bin` to your `PATH` in `~/.bashrc`:

    ```bash
    echo 'export PATH="$HOME/bin:$PATH"' >> ~/.bashrc
    ```

3. Reload your shell:

    ```bash
    source ~/.bashrc
    ```

4. Now you can run it from anywhere:

    ```bash
    setup_project MyNewProject
    ```
