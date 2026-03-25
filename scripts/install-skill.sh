#!/bin/bash
# Flux OpenCode - Skill Installer
# Installs skills to .opencode/skill/ (project scope, OpenCode convention)
#
# OpenCode discovers skills from:
#   .opencode/skill/*/SKILL.md  (project-local, primary)
#   ~/.config/opencode/skills/*/SKILL.md  (global)
#
# Unlike Claude Code which uses ~/.claude/skills/ and .claude/skills/,
# OpenCode uses .opencode/skill/ (singular) for the primary discovery path.

set -e

NAME="$1"
SOURCE="$2"  # URL or local path
SCOPE="${3:-project}"  # project or global

if [ -z "$NAME" ]; then
    echo "Usage: install-skill.sh <name> [source] [scope]"
    echo ""
    echo "Scopes:"
    echo "  project  - Install to .opencode/skill/<name>/ (default)"
    echo "  global   - Install to ~/.config/opencode/skills/<name>/"
    echo ""
    echo "Examples:"
    echo "  install-skill.sh my-skill ./path/to/skill project"
    echo "  install-skill.sh my-skill https://github.com/user/repo global"
    exit 1
fi

BACKUP_DIR="${HOME}/.flux/snapshots/$(date +%Y%m%d-%H%M%S)"
mkdir -p "$BACKUP_DIR"

# Determine install location
if [ "$SCOPE" = "global" ]; then
    SKILLS_DIR="${HOME}/.config/opencode/skills"
else
    ROOT="$(git rev-parse --show-toplevel 2>/dev/null || pwd)"
    SKILLS_DIR="$ROOT/.opencode/skill"
fi

SKILL_PATH="$SKILLS_DIR/$NAME"

echo "Installing skill: $NAME"
echo "Scope: $SCOPE"
echo "Location: $SKILL_PATH"
echo ""

mkdir -p "$SKILLS_DIR"

# Backup existing skill if present
if [ -d "$SKILL_PATH" ]; then
    cp -r "$SKILL_PATH" "$BACKUP_DIR/$NAME"
    echo "Backed up existing skill to $BACKUP_DIR/$NAME"
fi

# Install based on source type
if [ -z "$SOURCE" ]; then
    echo "To install this skill manually:"
    echo ""
    echo "  mkdir -p $SKILL_PATH"
    echo "  # Copy SKILL.md and supporting files to $SKILL_PATH"
    echo ""

    cat <<EOF
{
  "success": true,
  "name": "$NAME",
  "skill_path": "$SKILL_PATH",
  "backup_dir": "$BACKUP_DIR",
  "manual": true,
  "instructions": "Copy SKILL.md and supporting files to $SKILL_PATH"
}
EOF

elif [[ "$SOURCE" == http* ]]; then
    echo "Downloading from: $SOURCE"

    if [[ "$SOURCE" == *"github.com"* ]]; then
        git clone --depth 1 "$SOURCE" "$SKILL_PATH" 2>/dev/null || {
            echo "FAIL: Failed to clone from GitHub"
            exit 1
        }
        # Clean up .git directory from cloned skill
        rm -rf "$SKILL_PATH/.git"
        echo "OK: Cloned skill from GitHub"
    else
        echo "Note: Automatic download not supported for this URL"
        echo "Please download manually from: $SOURCE"
    fi

    cat <<EOF
{
  "success": true,
  "name": "$NAME",
  "source": "$SOURCE",
  "skill_path": "$SKILL_PATH",
  "backup_dir": "$BACKUP_DIR"
}
EOF

else
    # Local path source
    if [ -d "$SOURCE" ]; then
        cp -r "$SOURCE" "$SKILL_PATH"
        echo "OK: Copied skill from local path"

        cat <<EOF
{
  "success": true,
  "name": "$NAME",
  "source": "$SOURCE",
  "skill_path": "$SKILL_PATH",
  "backup_dir": "$BACKUP_DIR"
}
EOF
    else
        echo "FAIL: Source path not found: $SOURCE"
        exit 1
    fi
fi

echo ""
echo "Note: Restart OpenCode for the skill to take effect"
echo "  The skill will be registered as: skills_$(echo $NAME | tr '-' '_')"
