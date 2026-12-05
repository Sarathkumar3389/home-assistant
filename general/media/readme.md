
- Connect the exteral HDD  and mount it
- Find UUID:
    sudo blkid /dev/sde2
    /dev/sde2: LABEL="Pers01_Mirr" UUID="678C-FCED" BLOCK_SIZE="512" TYPE="exfat" PARTLABEL="Elements" PARTUUID="95963a72-79c5-4bfe-b083-eb445add4b73"
  Configure it:
     sudo nano /etc/fstab
   
   Mount it:
      sudo mount /media/sarathkumar/Pers01_Mirr

    Test it in DLNA:
       sudo -u minidlna ls /media/sarathkumar/Pers01_Mirr
    Start DLNA server:
        sudo systemctl restart minidlna
    After finished using:
        sudo systemctl stop minidlna
        sudo umount /media/sarathkumar/Pers01_Mirr

    Next time mount:
        sudo mount /media/sarathkumar/Pers01_Mirr
    Rescan it:
       sudo minidlnad -R


