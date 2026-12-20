-- 1. Create the dedicated rag-practice user if it does not exist
DO $$
BEGIN
  IF NOT EXISTS (SELECT FROM pg_catalog.pg_roles WHERE rolname = 'rag_practice_user') THEN
    CREATE USER rag_practice_user WITH PASSWORD 'rag_practice_password';
  END IF;
END
$$;

-- 2. Create the database if it does not exist
SELECT 'CREATE DATABASE rag_practice_db OWNER rag_practice_user'
WHERE NOT EXISTS (SELECT FROM pg_database WHERE datname = 'rag_practice_db')\gexec

-- 3. Grant privileges
GRANT ALL PRIVILEGES ON DATABASE rag_practice_db TO rag_practice_user;
\c rag_practice_db
GRANT ALL ON SCHEMA public TO rag_practice_user;
