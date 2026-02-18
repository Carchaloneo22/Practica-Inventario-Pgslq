--SELECT fun_suma();
CREATE OR REPLACE FUNCTION fun_sumar_numeros(wsum1 INTEGER,wsum2 INTEGER) RETURNS VARCHAR AS
$$
 DECLARE wres   INTEGER;
 BEGIN
    wres = wsum1 + wsum2;
	RAISE NOTICE 'El resultado de sumar % más % es igual a %', wsum1,wsum2,wres;
	RETURN 'Esta vaina terminó... Si funcionó averíguelo....';
 END;
$$
LANGUAGE PLPGSQL;