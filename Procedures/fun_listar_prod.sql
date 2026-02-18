--SELECT fun_listar_prod('500');
CREATE OR REPLACE FUNCTION fun_listar_prod(wvalor SMALLINT) RETURNS VOID AS
$$
    DECLARE wcur_prod   REFCURSOR;
    DECLARE wreg_prod   RECORD;
	DECLARE wval_acum	tab_prod.val_stock%TYPE;
    BEGIN
		wval_acum = 0;
        OPEN wcur_prod FOR SELECT a.id_prod,a.nom_prod,a.val_stock FROM tab_prod a
                            WHERE a.val_stock >= wvalor
							ORDER BY 1;
            FETCH wcur_prod INTO wreg_prod;
            WHILE FOUND LOOP
				wval_acum = wval_acum + wreg_prod.val_stock;
                RAISE NOTICE 'El producto % tiene un stock de %, y un acumulado de %',wreg_prod.id_prod || '-' || wreg_prod.nom_prod,wreg_prod.val_stock,wval_acum;
                FETCH wcur_prod INTO wreg_prod;
            END LOOP;
        CLOSE wcur_prod;
    END;
$$
LANGUAGE PLPGSQL;