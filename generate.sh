STORE=/backups/
source $STORE.env

FILENAME=$STORE$(date +"%Y-%m-%d").dump

echo "Generating BCA backups..."

pg_dump -d $DATABASE_URL --no-password -Fc > $FILENAME

echo "Done!"
