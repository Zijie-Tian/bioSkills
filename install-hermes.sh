#!/bin/bash
#
# Install bioSkills to Hermes Agent
#
# Usage:
#   ./install-hermes.sh                                   # Install globally to ~/.hermes/skills/bioinformatics/
#   ./install-hermes.sh --project /path/to/project        # Install to project's .hermes/skills/bioinformatics/
#   ./install-hermes.sh --skills "bio-single-cell-clustering"  # Install a specific skill
#   ./install-hermes.sh --categories "single-cell,variant-calling"  # Install specific categories
#   ./install-hermes.sh --validate                        # Validate all skills
#   ./install-hermes.sh --update                          # Only update changed skills
#   ./install-hermes.sh --uninstall                       # Remove all bio-* skills
#

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
source "$SCRIPT_DIR/install-common.sh"

TOOL_NAME="Hermes Agent"
DEFAULT_TARGET_DIR="$HOME/.hermes/skills/bioinformatics"
PROJECT_SUBDIR=".hermes/skills/bioinformatics"

print_usage() {
    echo "Usage: $0 [OPTIONS]"
    echo ""
    echo "Install bioSkills to Hermes Agent"
    echo ""
    echo "Options:"
    print_common_options
}

copy_skill_files() {
    local src_dir="$1" target_dir="$2"
    cp "$src_dir/SKILL.md" "$target_dir/SKILL.md" || return 1

    if [ -f "$src_dir/usage-guide.md" ] || [ -d "$src_dir/examples" ]; then
        mkdir -p "$target_dir/references"
    fi

    if [ -f "$src_dir/usage-guide.md" ]; then
        cp "$src_dir/usage-guide.md" "$target_dir/references/usage-guide.md" || return 1
    fi

    if [ -d "$src_dir/examples" ]; then
        mkdir -p "$target_dir/references/examples"
        rsync -a --exclude='*.pyc' --exclude='__pycache__' \
            "$src_dir/examples/" "$target_dir/references/examples/" || return 1
    fi
}

post_install_message() {
    echo "Skills are now available in Hermes Agent."
    echo "Start a new Hermes session or run /reset for skills to take effect."
}

run_installer "$@"
