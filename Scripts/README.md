## Scripts
### Directory Structure
```
# User Management
user_management/
    create_user.sh (script used to add a new user)

# Database Management
db_management/
    generate_fake_data.py (script to generate fake data and insert them into the database)
    export_db.sh (script to export database)
    import_db.sh (script to import database)

# Import Organisations
import_organisations/
    crawl_orgrs.py (script used to get organisation descriptors)
    import_organisations.sh (script used to import initial organisations)
    import_organisationsv2.sh (updated script used to import initial organisations)
    active_ageing_centres.json (initial organisations)
    active_ageing_centresv2.json (updated organisations)

# Miscellaneous
README.md (this file)
```

### Script Usage
1. Ensure that each script has executable permissions.
    ```
    chmod +x <script>.sh
    ```

2. Run the script
    ```
    ./<script>.sh
    ```

#### Import Organisations
Use the new `v2` scripts to import organisations into the database!

1. The organisation data has been scraped into `active_ageing_centresv2.json`. No further processing is needed to generate the data. If you want to generate description info for these organisations, run the following:
    ```
    python3 crawl_orgs.py
    ```

2. To import the organisations into the MongoDB database, run the following:
    ```
    chmod +x import_organisationsv2.sh
    ./import_organisationsv2.sh
    ```

