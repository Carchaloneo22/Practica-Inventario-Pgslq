--SELECT fun_suma_sucesiva();
CREATE OR REPLACE FUNCTION fun_suma_sucesiva(wnum_ini INTEGER,wnum_fin INTEGER) RETURNS VARCHAR AS
$BODY$
    DECLARE windice INTEGER;
    DECLARE wres    INTEGER;
    BEGIN
        wres = 0;
        FOR windice IN wnum_ini..wnum_fin LOOP
            wres = wres + windice;
            RAISE NOTICE 'La suma desde % hasta % va en: %',wnum_ini,wnum_fin,wres;
            RAISE NOTICE 'Y elíndice va en: %',windice;
        END LOOP;
        RETURN 'La cosa terminó... Verifique que le quedó bien...'
    END;
$BODY$
LANGUAGE PLPGSQL;