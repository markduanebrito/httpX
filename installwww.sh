yes | apt-get update
yes | apt-get upgrade
apt-get -y install xwd
apt-get -y install lsof
  apt-get -y install nmap
apt-get -y install imagemagick
  apt-get -y install ncat
  apt-get -y install netcat
apt-get -y install xvfb
  apt-get -y install xdotool
  apt-get -y install xterm
  apt-get -y install xvkbd
 apt-get -y install x11-apps
 apt-get -y install x11-xserver-tools
  apt-get -y install firefox-esr
  apt-get -y install firefox
  apt-get -y install twm
  apt-get -y install mwm
  apt-get -y install fvwm
  apt-get -y install x11vnc
 apt-get -y install dbus-x11
apt-get -y install screengrab
apt-get -y install nautilus
  #apt-get install novnc
#apt-get install kde-spectacle
dpkg --configure -a
#printf "x\n"|./novnc.sh
#x11vnc -display :0 -rfbport 5901 --loop --forever
# ./novnc.sh
./www.sh
