CREATE OR REPLACE FUNCTION kardex_trigger() 
RETURNS TRIGGER AS
$$
BEGIN
    -- Si se inserta un nuevo registro, se puede hacer una acción específica
    IF TG_OP = 'INSERT' THEN
        INSERT INTO audit_kardex (id_prod, action, old_value, new_value, change_date)
        VALUES (NEW.id_prod, 'INSERT', NULL, NEW.val_nove, CURRENT_TIMESTAMP);
    ELSIF TG_OP = 'UPDATE' THEN
        INSERT INTO audit_kardex (id_prod, action, old_value, new_value, change_date)
        VALUES (NEW.id_prod, 'UPDATE', OLD.val_nove, NEW.val_nove, CURRENT_TIMESTAMP);
    END IF;
    RETURN NEW;
END;
$$
LANGUAGE plpgsql;
CREATE TRIGGER kardex_trigger
AFTER INSERT OR UPDATE ON tab_kardex
FOR EACH ROW
EXECUTE FUNCTION kardex_trigger();