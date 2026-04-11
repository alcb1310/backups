source .env
FILENAME=$(date +"%Y-%m-%d").dump

echo "Generating BCA backups..."

pg_dump -d $DATABASE_URL --no-password -Fc > $PWD/$FILENAME

echo "Done!"
