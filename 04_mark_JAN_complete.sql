-- MANUAL checkpoint. Run ONLY after successful January builds/tests,
-- expected counts, and equal before/after replay counts and signatures.
UPDATE ISE558_D3.CONTROL.NATIVE_BATCH
SET STATUS='COMPLETE', UPDATED_AT=CURRENT_TIMESTAMP()
WHERE EXTRACT_DATE='2025-01-31'::DATE AND STATUS='LOADED';
