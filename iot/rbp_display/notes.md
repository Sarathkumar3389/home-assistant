# for touch-brightness control at boot 
sudo apt update && sudo apt install -y evtest

sudo nano /etc/systemd/system/touch-brightness.service

    [Unit]
    Description=Touch Brightness Control
    After=multi-user.target

    [Service]
    ExecStart=/home/sarathkumar/home-assistant/iot/rbp_display/screen-control.sh
    Restart=always
    User=sarathkumar
    Group=sarathkumar

    [Install]
    WantedBy=multi-user.target



sudo systemctl daemon-reload
sudo systemctl enable touch-brightness.service
sudo systemctl start touch-brightness.service


# For HA auto-start at boot
sudo apt update
sudo apt install -y chromium-browser unclutter


mkdir -p ~/.config/autostart

    cat << 'EOF' > ~/.config/autostart/homeassistant.desktop
    [Desktop Entry]
    Type=Application
    Name=Home Assistant Kiosk
    Exec=sh -c "DISPLAY=:0 unclutter -idle 0 & chromium --password-store=basic --noerrdialogs --disable-infobars --kiosk http://homeassistant.local:8123"
    X-GNOME-Autostart-enabled=true
    EOF

DISPLAY=:0 pkill -9 chromium

# to rotate screen 
### find screen name
sudo libinput list-devices | grep -B 5 "Capabilities:.*touch" | head -n 1
### add configuration
mkdir -p ~/.config/labwc
    cat << 'EOF' > ~/.config/labwc/rc.xml
    <?xml version="1.0"?>
    <labwc_config>
    <touch deviceName="10-005d Goodix Capacitive TouchScreen" mapToOutput="DSI-1" />
    </labwc_config>
    EOF
### apply rotation
grep -q "wlr-randr" ~/.config/labwc/autostart || echo "wlr-randr --output DSI-1 --transform 90 &" >> ~/.config/labwc/autostart


# Type into the screen over SSH
sudo apt update && sudo apt install -y wtype

WAYLAND_DISPLAY=wayland-0 wtype "YOUR_HA_USERNAME" -k Tab

WAYLAND_DISPLAY=wayland-0 wtype "YOUR_HA_PASSWORD" -k Return

