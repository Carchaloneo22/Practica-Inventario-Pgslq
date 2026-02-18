--SELECT fun_tablas_mult(10,1000);
CREATE OR REPLACE FUNCTION fun_tablas_mult(wnum_ini INTEGER,wnum_fin INTEGER) RETURNS VARCHAR AS
$BODY$
    DECLARE windice  INTEGER;
    DECLARE windice2 INTEGER;
    DECLARE wres     INTEGER;
    BEGIN
        wres = 1;
        FOR windice IN wnum_ini..wnum_fin LOOP
            RAISE NOTICE 'Esta es la Tabla del %',windice;
            FOR windice2 IN 1..10 LOOP
                wres = windice * windice2;
                RAISE NOTICE ' % x % = %',windice,windice2,wres;
            END LOOP; 
        END LOOP;
        RETURN 'La cosa terminó... Verifique que le quedó bien...';
    END;
$BODY$
LANGUAGE PLPGSQL;