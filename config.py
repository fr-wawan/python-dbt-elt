from sqlalchemy import create_engine
import os

DB_MAIN_URL = "mysql+pymysql://root:root@localhost:3306/db_main"
DB_WH_URL   = "mysql+pymysql://root:root@localhost:3306/db_staging"

engine_main = create_engine(DB_MAIN_URL)
engine_wh   = create_engine(DB_WH_URL)
