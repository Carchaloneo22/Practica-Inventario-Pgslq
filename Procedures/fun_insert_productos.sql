CREATE OR REPLACE FUNCTION fun_insert_productos() RETURNS BOOLEAN AS
$$
    DECLARE wid_produ       SMALLINT;
    DECLARE wval_marca      SMALLINT;
    DECLARE wid_prod        tab_prod.id_prod%TYPE;
    DECLARE wnom_prod       tab_prod.nom_prod%TYPE;
    DECLARE wref_prod       tab_prod.ref_prod%TYPE;
	DECLARE wid_marca       tab_prod.id_marca%TYPE;
    DECLARE wval_stock_min  tab_prod.val_stock_min%TYPE;
    DECLARE wval_stock_max  tab_prod.val_stock_max%TYPE;
    DECLARE wval_pto_reord  tab_prod.val_pto_reord%TYPE;
    DECLARE wval_stock  	tab_prod.val_stock%TYPE;
    BEGIN
        wval_marca = 0;
        SELECT COUNT(*) INTO wid_produ FROM tab_prod AS a;
        IF FOUND AND wid_produ IS NOT NULL THEN
            wid_produ = wid_produ + 1;
        ELSE
            wid_produ = 1;
        END IF;
        wid_prod   = 'P-' || wid_produ;
        wnom_prod  = 'Prod.' || wid_produ;
        wref_prod  = 'Ref.' || ' ' || wid_produ;
        IF wid_produ >= 6 THEN
            wval_marca = wval_marca + 1;
        ELSE
            wval_marca = 1;
        END IF;
        wid_marca = wval_marca;
        wval_stock_min = wid_produ * 100;
        wval_stock_max = wid_produ * 200;
        wval_pto_reord = wid_produ * 150;
        wval_stock     = wid_produ * 200;
        INSERT INTO tab_prod VALUES(wid_prod,wnom_prod,wref_prod,wid_marca,wval_stock_min,wval_stock_max,wval_pto_reord,wval_stock);
        IF FOUND THEN
            RAISE NOTICE 'Insertado el registro con ID %  nom_prod %',wid_prod,wnom_prod;
			RETURN TRUE;
		ELSE
            RAISE NOTICE 'Do not be brutation... Please review the procedure, cause you have a brain problem..';
			RETURN FALSE;
        END IF;
    END;
$$
LANGUAGE PLPGSQL;

SELECT fun_insert_productos();
SELECT * FROM tab_prod;