#!/bin/bash

USER="root"
PASS="password"
BASEDIR="/mnt/data/backup_per_tabel_semua_db"

mkdir -p "$BASEDIR"

# ambil semua database kecuali system
databases=$(mysql -u$USER -p$PASS -N -e "SHOW DATABASES;" | grep -Ev "information_schema|performance_schema|mysql|sys")

for db in $databases
do
    echo "Database: $db"
    OUTDIR="$BASEDIR/$db"
    mkdir -p "$OUTDIR"

    tables=$(mysql -u$USER -p$PASS -N -e "SHOW TABLES IN $db;")

    for t in $tables
    do
        echo "  Backup tabel: $db.$t"
        mysqldump -u$USER -p$PASS $db $t --skip-lock-tables --force > "$OUTDIR/${t}.sql"
    done
done

echo "Backup selesai. Semua file ada di: $BASEDIR"
