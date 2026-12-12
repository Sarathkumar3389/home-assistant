# Install (Debian/Ubuntu)
sudo apt install mbpfan

# Or build from source:
git clone https://github.com/linux-on-mac/mbpfan.git
cd mbpfan
make
sudo make install

# Configure /etc/mbpfan.conf — lower the temps so it ramps up earlier:
[general]
low_temp = 50
high_temp = 60
max_temp = 80
polling_interval = 1

[applesmc.768]
min_fan1_speed = 2000
max_fan1_speed = 6200   


sudo systemctl enable --now mbpfan   


Use this to check sensor temperatures:
sensors


