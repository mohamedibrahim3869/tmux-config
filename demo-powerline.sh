#!/bin/bash

# Tmux Powerline Demo Script
# This script demonstrates the Neovim-matching powerline statusline

echo "🚀 Testing your powerline statusline..."
echo ""

# Kill any existing demo session
tmux kill-session -t powerline-demo 2>/dev/null || true

# Test if powerline characters display correctly
echo "🔍 Testing powerline characters in terminal:"
echo "Left separators: ⮀ ⮁"
echo "Right separators: ⮂ ⮃"
echo ""

# Create new session with powerline theme
echo "📦 Creating tmux session with powerline..."
tmux new-session -d -s powerline-demo -n "main" "echo 'Powerline Demo - Press Ctrl+Space then d to detach' && bash"

# Create additional windows to show powerline effect
tmux new-window -t powerline-demo -n "editor" "echo 'Editor simulation' && bash"
tmux new-window -t powerline-demo -n "git" "echo 'Git operations' && bash"
tmux new-window -t powerline-demo -n "logs" "echo 'System logs' && bash"

# Select the first window
tmux select-window -t powerline-demo:1

echo "✨ Powerline Features Active:"
echo "   ⮀ Session name in blue (matches Neovim normal mode)"
echo "   ⮀ Active window highlighted with powerline separators"
echo "   ⮁ Window numbers with thin separators"
echo "   ⮂ Time/Date/Hostname sections on right"
echo ""
echo "🎨 Exact Catppuccin Mocha colors:"
echo "   • Blue (#89b4fa) - Session name & accents"
echo "   • Peach (#fab387) - Date section"
echo "   • Surface (#313244) - Active window background"
echo "   • Mantle (#181825) - Main background"
echo ""
echo "🎯 Your statusline should show:"
echo "   powerline-demo ⮀ 1 main ⮁ 2 editor ⮁ 3 git ⮁ 4 logs     ⮂ TIME ⮂ DATE ⮂ HOSTNAME"
echo ""
echo "📋 Controls:"
echo "   • Ctrl+Space + number - Switch windows"
echo "   • Ctrl+Space + c - New window"
echo "   • Ctrl+Space + d - Detach session"
echo ""
echo "🔗 Attaching to powerline demo..."
sleep 2

# Attach to the session
tmux attach-session -t powerline-demo
