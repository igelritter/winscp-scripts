On October 2nd, 2025 I discovered that winscp supports a scripting language that can be called from the cmd. Here's an example:

winscp.com /script=sync_music.txt /ini=nul /log=winscp.log

Once you've started creating and writing scripts there's nothing for it but to create a git repo and keep it in version control. 

This initial script is just to sync the music on a windows machine with the music on my phone over FTP. 

I immediately noticed that users and passwords were being stored in the winscp plain text file. So, the wrapper batch script is here to provide these at runtime.

I used a lot of help from AI to put this together. Full admission. 
