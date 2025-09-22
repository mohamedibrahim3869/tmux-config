#!/bin/bash

# Tmux Powerline Arrow Test Script
# This script tests if your powerline arrows display correctly

echo "🏹 TMUX POWERLINE ARROW TEST"
echo "=========================="
echo ""

# Test 1: Terminal arrow display
echo "1. Testing arrow display in terminal:"
echo "   Standard arrows: ► ◄ ▶ ◀"
echo "   Powerline arrows: $(printf '\ue0b0\ue0b1\ue0b2\ue0b3')"
echo "   Triangle arrows: ▸ ◂ ▹ ◃"
echo ""

# Test 2: Environment check
echo "2. Environment check:"
echo "   LANG: ${LANG:-not set}"
echo "   TERM: ${TERM:-not set}"
echo "   Font: $(fc-list | grep -i jetbrains | head -1 | cut -d: -f1 | xargs basename 2>/dev/null || echo "Font check failed")"
echo ""

# Test 3: Kill any existing test sessions
tmux kill-session -t powerline-arrows 2>/dev/null || true

# Test 4: Create test session
echo "3. Creating tmux test session..."
tmux new-session -d -s powerline-arrows -c "$HOME" "echo 'Powerline Test Session - Look at the status bar!' && bash"

# Create additional windows
tmux new-window -t powerline-arrows -n "editor"
tmux new-window -t powerline-arrows -n "logs"
tmux new-window -t powerline-arrows -n "git"

# Select first window
tmux select-window -t powerline-arrows:1

echo "4. Session created with 4 windows!"
echo ""

# Test 5: Show configuration
echo "5. Current powerline configuration:"
echo "   Status-left: $(tmux show-options -g status-left 2>/dev/null | cut -d'"' -f2)"
echo "   Active window: $(tmux show-options -g window-status-current-format 2>/dev/null | cut -d'"' -f2)"
echo ""

# Test 6: Instructions
echo "6. WHAT YOU SHOULD SEE:"
echo "   ┌─────────────────────────────────────────────────────────┐"
echo "   │ powerline-arrows ► 1 bash ▸ 2 editor ▸ 3 logs ▸ 4 git │"
echo "   └─────────────────────────────────────────────────────────┘"
echo ""

echo "7. TROUBLESHOOTING:"
echo "   If you see squares (□) or missing chars:"
echo "   • Check terminal font is set to a Nerd Font"
echo "   • Try: export LANG=en_US.UTF-8"
echo "   • Restart terminal application"
echo ""

echo "8. ATTACHING TO TEST SESSION:"
echo "   Press ENTER to attach, or Ctrl+C to cancel"
read -r

echo "🔗 Attaching to test session..."
echo "   Use 'Ctrl+Space + d' to detach"
echo "   Use 'Ctrl+Space + [1-4]' to switch windows"
sleep 1

# Attach to session
tmux attach-session -t powerline-arrows
