#!/usr/bin/env bash
# paper: graphite on parchment (boxy variant, mirrors matrix.sh layout)
bg="#EDE4D0"          # parchment
graphite="#55524C"
border="#C8B99D"
selection="#D8C9AC"   # same as nvim Visual
ink="#493D2D"

pane_active_border_fg="$graphite"
pane_border_fg="$border"
message_style_fg="$ink"
message_style_bg="$selection"
status_style_fg="$graphite"
status_style_bg="$bg"
status_x_fg="$graphite"
status_x_bg="$bg"
status_y_fg="$graphite"
status_y_bg="$bg"
status_z_fg="$graphite"
status_z_bg="$bg"
flags_fg="$bg"

# none text before separator
window_x_fg="$bg"
window_x_bg="$graphite"

# other windows
window_y_fg="$bg"
window_y_bg="$graphite"

# flag symbols
window_z_bg="$graphite"
window_z_fg="$bg"

window_fmt_fg="$graphite"
window_fmt_bg="$bg"

client_prefix_bg="$graphite"
client_prefix_fg="$bg"

# boxy separators
left_sep=" "
right_sep=" "

# selection / copy-mode highlighting matches nvim's Visual
window_sel_fg="$ink"
window_sel_bg="$selection"

copy_mode_match_fg="$ink"
copy_mode_match_bg="$selection"
copy_mode_current_match_fg="$ink"
copy_mode_current_match_bg="#E6D6B2"
