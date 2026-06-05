-- Validar objetos invalidos del esquema INFRAE
SET PAGESIZE 200;
SET LINESIZE 200;
COLUMN OBJECT_NAME FORMAT A40;
COLUMN OBJECT_TYPE FORMAT A25;

SELECT owner, object_type, object_name, status
FROM all_objects
WHERE owner = 'INFRAE'
  AND status <> 'VALID'
ORDER BY object_type, object_name;
