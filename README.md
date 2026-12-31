# csc4726-final-2312424

Name: Mahnoor Abbas

Registration number: 2312424

Section: C

N: 424

## setup.sh
This script makes the sales424 and hr424 groups, two users for each team,
and a shared folder for each team under /srv. Only the team (and root) can
use its folder. It also makes /srv/backups for root only. It can be run
again without breaking anything.

Run: `sudo ./setup.sh 424`

## backup.sh
This script takes a team name and saves that team's folder as a compressed
file in /srv/backups, with today's date in the name. It stops with a message
if no team is given or the folder does not exist.

Run: `sudo ./backup.sh sales424`

## Cron jobs
```
30 2 * * * /home/mahnoor/csc4726-final-2312424/backup.sh sales424
30 2 * * * /home/mahnoor/csc4726-final-2312424/backup.sh hr424
```
Both teams are backed up automatically every night at 2:30 am.

## On a real office server
I would follow the 3-2-1 rule: keep 3 copies of the data, on 2 different
types of storage, with 1 copy away from the office, such as in the cloud.
I would also test restoring files regularly and check that backups succeed.
