STORE=/home/backups/
source $STORE.env

find $STORE -type f ! -name ".env" -mtime +30 -delete

FILENAME=$STORE$(date +"%Y-%m-%d").dump

echo "Generating BCA backups..."

pg_dump -d $DATABASE_URL --no-password -Fc > $FILENAME

echo "Done!"
