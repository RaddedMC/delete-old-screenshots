# delete-old-screenshots

As someone who screenshots regularly, it would be nice for Gnome's screenshot tool to offer the option of copy only. This is my alternative to that.
A simple bash script that deletes screenshots over a month old on my linux system.
Pair with a cronjob 
`@daily /path/to/delete-old-screenshots.sh`

And all of your 1 month+ old screenshots will be moved to your Trash.

You will need to download https://github.com/tonywalker1/notify-send-all and plate it to your `/bin` or `/usr/bin` directory and make it executable.
