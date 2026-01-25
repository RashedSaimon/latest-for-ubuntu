sed -i 's/\r$//' sync-latest-file.sh
chmod +x sync-latest-file.sh 
./sync-latest-file.sh
sudo apt install rclone
rclone config
rclone sync /home/rashed/latest_backup gdrive:LatestBackup --progress -vv

crontab -e
*/5 * * * * /bin/bash /home/user/Public/sync-latest-file.sh>> /home/user/Public/sync-latest-file.sh.log 2>&1
 */5 * * * * /usr/bin/rclone sync /home/user/Public/Labcare_LatestBackup labcare_LatestBackup:Labcare_LatestBackup >> /home/user/rclone.log 2>&1




