#/bin/bash
export DISPLAY=:0
sudo /etc/init.d/x11-common start
rm -Rf /tmp/.X0-lock
./killall.sh
export INC=/usr/share/perl5
nohup dbus-launch
nohup Xvfb :0 -screen 0 1920x1080x24 &
sleep 2;
nohup xkbevd -d 0 -bg &
xhost +
nohup fvwm & 
nohup firefox & 
nohup xterm -rv & 
nohup xterm -rv &
sleep 2 &
xwd -root -display :0 -out screen.xwd ; convert screen.xwd screen.jpg 
while true;
do
  ncat --sh-exec "./response.sh" --allow 127.0.0.1 -p 8888 -l --keep-open -m 100
done
