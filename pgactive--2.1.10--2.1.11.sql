/* pgactive--2.1.10--2.1.11.sql */

-- complain if script is sourced in psql, rather than via ALTER EXTENSION
\echo Use "ALTER EXTENSION pgactive UPDATE TO '2.1.11'" to load this file. \quit

SET pgactive.skip_ddl_replication = true;
SET LOCAL search_path = pgactive;
-- Start Upgrade SQLs/Functions/Procedures

-- The 6-argument variant reads pgactive_connections, which public cannot read.
REVOKE ALL ON FUNCTION pgactive_get_connection_replication_sets(text, oid, oid, text, oid, oid) FROM public;

-- Finish Upgrade SQLs/Functions/Procedures
RESET pgactive.skip_ddl_replication;
RESET search_path;
