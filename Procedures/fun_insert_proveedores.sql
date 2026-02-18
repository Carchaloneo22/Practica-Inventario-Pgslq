CREATE OR REPLACE FUNCTION fun_insert_proveedores() RETURNS BOOLEAN AS
$$
    DECLARE wid_prov   tab_prov.id_prov%TYPE;
    DECLARE wnom_prov  tab_prov.nom_prov%TYPE;
    DECLARE wape_prov  tab_prov.ape_prov%TYPE;
    DECLARE wdir_prov  tab_prov.dir_prov%TYPE;
    DECLARE wid_ciudad tab_prov.id_ciudad%TYPE;
    DECLARE wtel_prov  tab_prov.tel_prov%TYPE;
    BEGIN
        SELECT MAX(a.id_prov) INTO wid_prov FROM tab_prov AS a;
        IF FOUND AND wid_prov IS NOT NULL THEN
            wid_prov = wid_prov + 1;
        ELSE
            wid_prov = 1;
        END IF;
        wnom_prov  = 'prov';
        wape_prov  = 'apel' || ' ' || wid_prov;
        wdir_prov  = 'Direc.' || ' ' || wid_prov;
        wid_ciudad = wid_prov;
        wtel_prov  = wid_prov;
        INSERT INTO tab_prov VALUES(wid_prov,wnom_prov,wape_prov,wdir_prov,wid_ciudad,wtel_prov);
        IF FOUND THEN
            RAISE NOTICE 'Insertado el registro con ID %  nom_prov %',wid_prov,wnom_prov;
			RETURN TRUE;
		ELSE
            RAISE NOTICE 'Do not be brutation... Please review the procedure, cause you have a brain problem..';
			RETURN FALSE;
        END IF;
    END;
$$
LANGUAGE PLPGSQL;

SELECT fun_insert_proveedores();
SELECT * FROM tab_prov;