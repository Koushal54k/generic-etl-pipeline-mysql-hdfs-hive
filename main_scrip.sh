# ======================#
# group 3 project       #
# mysql → hdfs data     #
# ======================#

# group members:
# 1. kaushal
# 2. chetan
# 3. parag
# 4. krushna
# 5. pooja


# =========================================#
# if any error occurs the script will stop #
# =========================================#

set -e

trap 'update_audit_failed_' ERR


# =========================#
# loading files in script  #
# =========================#

source config.conf
source utility.sh

config_file_checking_
utility_file_checking_


# =======================#
# create log directory   #
# =======================#

mkdir -p logs


# =================#
# project header   #
# =================#

project_banner


# =======================================================#
# step 1 : check whether the database exists or not     #
# =======================================================#

log_information "check weather the database (exists or not)"

check_weather_database_exists_or_not_


# ==================================================#
# step 2 : check whether the table exists or not   #
# ==================================================#

log_information "check weather the table (exists or not)"

check_weather_table_exists_or_not_


# ====================================#
# step 3 : checking hadoop services   #
# ====================================#

log_information "checking hadoop services"

checking_all_demons_running_or_not_


# ==================================#
# step 4 : display hadoop services  #
# ==================================#

log_information "displaying hadoop services"

showing_running_hadoop_services


# ==================================================#
# step 5 : checking hdfs directory (exists or not)  #
# ==================================================#

log_information "checking hdfs target directory"

checking_hdfs_directory


# ================================================#
# step 6 : insert audit start entry               #
# ================================================#

log_information "Adding audit starting entry"

_audit_checking_start_


# ================================================#
# fetching incremental values                     #
# ================================================#

fetch_last_incremental_value_

fetch_last_hive_load_time_


# ====================================================================#
# step 7 : running sqoop import (to import data from mysql to hdfs)   #
# ====================================================================#

log_information "starting sqoop, importing data from mysql to hdfs"

if starting_sqoop_command_
then

    log_information "data successfully imported in hdfs"

    update_audit_success_

else

    log_error "sqoop import failed"

    update_audit_failed_

    exit 1

fi


# ====================================================================#
# step 8 : checking whether the data is successfully imported or not  #
# ====================================================================#

log_information "checking files is successfully import or not"

checking_imported_data_

log_information "checking completed data imported"


# =======================================================================#
# step 9 : verifying incremental loaded records from imported data       #
# =======================================================================#

log_information "verifying incremental imported records"

showing_incremental_records_

log_information "incremental load verification completed"


# ======================================================#
# step 10 : showing audit table                         #
# ======================================================#

log_information "displaying audit table"

show_audit_table_


# ======================================================#
# step 11 : checking hive database                      #
# ======================================================#

log_information "checking hive database"

create_hive_database_


# ======================================================#
# step 12 : creating hive external table                #
# ======================================================#

log_information "checking hive external table"

create_hive_external_table_


# ======================================================#
# step 13 : creating hive managed table                 #
# ======================================================#

log_information "checking hive managed table"

create_hive_managed_table_


# ======================================================#
# step 14 : load data into managed table                #
# ======================================================#

log_information "loading data into managed table"

load_data_into_managed_table_