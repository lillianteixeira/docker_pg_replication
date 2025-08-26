-- Criar banco de dados
CREATE DATABASE testDB;

-- Habilitar a replicação lógica
ALTER SYSTEM SET wal_level = logical;
ALTER SYSTEM SET max_wal_senders = 10;
ALTER SYSTEM SET max_replication_slots = 10;

-- Precisamos reiniciar o PostgreSQL para aplicar essas configs

