-- Purpose: rollback the SET TRUE membership granted to postgres for elveo_runtime.
-- This removes only the grant made by postgres and preserves the separate
-- pre-existing elveo_runtime membership granted by supabase_admin.
-- Effect: ELVEO's server adapter can no longer SET LOCAL ROLE elveo_runtime;
-- database-backed application requests may fail until the grant is restored.
REVOKE elveo_runtime FROM postgres GRANTED BY postgres;
