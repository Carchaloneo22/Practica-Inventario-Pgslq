--SELECT fun_kardex('P-1','1',TRUE,'50');
--SELECT * FROM tab_kardex;
--SELECT * FROM tab_prod;
CREATE OR REPLACE FUNCTION fun_kardex(wid_prod tab_prod.id_prod%TYPE,
                                      wid_prov tab_prov.id_prov%TYPE,
                                      wind_nove tab_kardex.ind_nove%TYPE,
                                      wcan_nove tab_kardex.val_nove%TYPE) RETURNS VARCHAR AS
$$
	DECLARE wid_prod1	tab_prod.id_prod%TYPE;
	DECLARE wid_prov1	tab_prov.id_prov%TYPE;
    DECLARE wval_conse  tab_kardex.val_conse%TYPE;
    DECLARE wval_prod   tab_prodprov.val_prod%TYPE;
    DECLARE wval_nove   tab_kardex.val_nove%TYPE;
    DECLARE wval_stock  tab_prod.val_stock%TYPE;
	BEGIN
        SELECT a.id_prod INTO wid_prod1 FROM tab_prod AS a
        WHERE a.id_prod = wid_prod;
        IF NOT FOUND THEN
            RAISE NOTICE 'No sea bruto... El producto no existe.. haga algo que sirva';
            RETURN 'Esta vaina no sirvió... Producto no existe';
        END IF;
        SELECT a.id_prov,a.id_prod INTO wid_prov1,wid_prod1 FROM tab_prodprov AS a
        WHERE a.id_prov = wid_prov AND
              a.id_prod = wid_prod;
        IF NOT FOUND THEN
            RAISE NOTICE 'Mire llave... si  no existe el prov. para este prod... Qué espera?... Hágalo bien';
            RETURN 'Esta vaina no sirvió... Proveedor no existe para el prod.';
	   	END IF;
		IF wcan_nove <= 0 THEN
			RAISE NOTICE 'Vaya a hacerle goles a su abuelita... No puede ser 0 o menor';
			RETURN 'Deme valores que valgan la pena... Toche...';
		END IF;

-- ACÁ SE PREPARA LA INSERCIÓN DEL REGISTRO O TUPLA O FILA EN LA TABLA DE KARDEX.
		SELECT MAX(a.val_conse) INTO wval_conse FROM tab_kardex AS a;
        IF FOUND AND wval_conse IS NOT NULL THEN
            wval_conse = wval_conse + 1;
        ELSE
            wval_conse = 1;
        END IF;
        SELECT a.val_prod INTO wval_prod FROM tab_prodprov AS a
        WHERE a.id_prov = wid_prov AND
              a.id_prod = wid_prod;
        IF NOT FOUND THEN
            RAISE NOTICE 'A ver angelito.. O lo hace bien o láaaaarrrrguese';
            RETURN 'Corrija y vuelva Idiotica...';
		END IF;
        wval_nove = wcan_nove * wval_prod;
   		INSERT INTO tab_kardex VALUES(wval_conse,wid_prod,CURRENT_DATE,wind_nove,wcan_nove,wval_nove);
        IF  FOUND THEN
            RAISE NOTICE 'Por fin hizo algo bueno el tontico....';
--            RETURN 'Funcionó la vaina... Ni tan bruto era el niño';
        ELSE
            RAISE NOTICE 'Se murió y no fue de la risa.. Revise..';
            RETURN 'No Funcionó la vaina... Bien bruto era el niño';
        END IF;

-- ACÁ SE INICIA LA ACTUALIZACIÓN DEL STOCK EN LA TAB_PROD
        SELECT a.val_stock INTO wval_stock FROM tab_prod AS a
        WHERE a.id_prod = wid_prod;
        IF FOUND THEN
		    IF wind_nove = TRUE AND wval_stock IS NOT NULL THEN
                wval_stock = wval_stock + wcan_nove;
            ELSE
                wval_stock = wval_stock - wcan_nove;
            END IF;

            IF wval_stock >= 0 THEN
                UPDATE tab_prod SET val_stock = wval_stock
                WHERE id_prod = wid_prod;
                IF NOT FOUND THEN
                    RAISE NOTICE 'Error en la actualización.. O Usted se equivocó o esta vaina fue tocada por un ET';
                    RETURN 'La lleva... quedó algo mal... Revise o cámbiese de carrera... peluquería puede ser...';
                ELSE
                    RETURN 'Actualización hecha en TAB_PROD... Tiene idea de lo que está haciendo...';
                END IF;
            ELSE
                RAISE NOTICE 'Cómo carajos pretende guardar un negativo???? Piense llave...';
                RETURN 'Go to the elementary school...Ass hole';
            END IF;
	    ELSE
            RAISE NOTICE 'Revise la tabal de productos porque algo anda mal.... Nomes que sea culpa suya, pero trabaja CARAJO!!!';
            RETURN 'Esta vaina se totió por el lado del val_stock... Revise y vuelva... Si quiere...';
		END IF;
    END;
$$
LANGUAGE PLPGSQL;