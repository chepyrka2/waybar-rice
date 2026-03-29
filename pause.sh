idk=$(playerctl status)
if [[ "$idk" == "Playing" ]]; then
echo "󰏤"
else
echo "󰐊"
fi
