FROM ankane/pgvector:latest

# Initial SQL script to create tables
COPY ./SQL/init.sql /docker-entrypoint-initdb.d/init.sql
