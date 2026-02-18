CREATE TRIGGER auditoria_trigger_tab_ciudades
AFTER INSERT OR UPDATE OR DELETE ON tab_ciudades
FOR EACH ROW EXECUTE FUNCTION registrar_auditoria();

CREATE TRIGGER auditoria_trigger_tab_kardex
AFTER INSERT OR UPDATE OR DELETE ON tab_kardex
FOR EACH ROW EXECUTE FUNCTION registrar_auditoria();

CREATE TRIGGER auditoria_trigger_tab_marcas
AFTER INSERT OR UPDATE OR DELETE ON tab_marcas
FOR EACH ROW EXECUTE FUNCTION registrar_auditoria();

CREATE TRIGGER auditoria_trigger_tab_prod
AFTER INSERT OR UPDATE OR DELETE ON tab_prod
FOR EACH ROW EXECUTE FUNCTION registrar_auditoria();

CREATE TRIGGER auditoria_trigger_tab_prov
AFTER INSERT OR UPDATE OR DELETE ON tab_prov
FOR EACH ROW EXECUTE FUNCTION registrar_auditoria();

CREATE TRIGGER auditoria_trigger_tab_prodprov
AFTER INSERT OR UPDATE OR DELETE ON tab_prodprov
FOR EACH ROW EXECUTE FUNCTION registrar_auditoria();
