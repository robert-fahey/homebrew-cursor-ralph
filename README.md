# Homebrew Tap for cursor-ralph

This is the official Homebrew tap for [cursor-ralph](https://github.com/robert-fahey/wiggum), an autonomous AI agent loop for Cursor IDE.

## Installation

```bash
brew tap robert-fahey/cursor-ralph
brew install cursor-ralph
```

## Usage

```bash
# Navigate to your project
cd ~/my-project

# Create a PRD.md describing your feature
cat > PRD.md << 'EOF'
# My Feature
Description of what I want to build...
EOF

# Run plan mode to generate user stories
cursor-ralph --plan

# Run execute mode to implement stories
cursor-ralph --execute

# Or combine both
cursor-ralph --plan --execute
```

## Requirements

- **jq** (installed automatically as dependency)
- **cursor-agent** (optional, for autonomous execution)
- **Docker** (optional, for container mode)

## Updating

```bash
brew upgrade cursor-ralph
```

## Uninstalling

```bash
brew uninstall cursor-ralph
brew untap robert-fahey/cursor-ralph
```

## More Information

See the [full documentation](https://github.com/robert-fahey/wiggum) for detailed usage instructions.
