# Abstractive Machines Homebrew Tap

Homebrew formulae for Abstractive Machines projects.

## Installation

```bash
brew tap abstractivemachines/tap
```

## Available Formulae

### Perch

Terminal dashboard for Git repositories, worktrees, and live diffs.

```bash
brew install abstractivemachines/tap/perch
perch
```

Homebrew installs Go to build Perch and Git to run it. The formula currently pins a source snapshot; it will move to tagged releases when they are available.

### ToskaStore

Disk-backed string KV store with HTTP/JSON API.

```bash
brew install abstractivemachines/tap/toska
```

After installation:

```bash
toska start
curl http://localhost:4000/health
```

## More Information

- [Perch Repository](https://github.com/abstractivemachines/perch)
- [ToskaStore Repository](https://github.com/abstractivemachines/toska_store)
