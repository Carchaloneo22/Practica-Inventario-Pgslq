CREATE OR REPLACE FUNCTION fun_listar_prod(wid_prod tab_prod.id_prod%TYPE) 
RETURNS VOID AS
$$
DECLARE 
    wcur_prod   REFCURSOR;
    wreg_prod   RECORD;
BEGIN
    -- Validar que el ID del producto no sea nulo
    IF wid_prod IS NULL THEN
        RAISE EXCEPTION 'El ID del producto no puede ser nulo';
    END IF;

    -- Abrir el cursor para la consulta SQL
    OPEN wcur_prod FOR 
        SELECT 
            a.id_prod,
            a.nom_prod,
            SUM(CASE WHEN b.ind_nove THEN b.cantidad ELSE 0 END) AS total_entradas,
            SUM(CASE WHEN NOT b.ind_nove THEN b.cantidad ELSE 0 END) AS total_salidas,
            a.val_stock 
        FROM tab_prod a
        JOIN tab_kardex b ON a.id_prod = b.id_prod
        WHERE a.id_prod = wid_prod
        GROUP BY a.id_prod, a.nom_prod, a.val_stock
        ORDER BY a.id_prod;

    -- Recuperar y procesar resultados
    LOOP
        FETCH wcur_prod INTO wreg_prod;
        EXIT WHEN NOT FOUND;  
        RAISE NOTICE 'Product ID: %, Name: %, Total Entradas: %, Total Salidas: %, Stock Inicial: %, Stock Restante: %', 
            wreg_prod.id_prod, wreg_prod.nom_prod, wreg_prod.total_entradas, wreg_prod.total_salidas, wreg_prod.val_stock, wreg_prod.val_stock + wreg_prod.total_entradas - wreg_prod.total_salidas;
    END LOOP;

    -- Cerrar el cursor
    CLOSE wcur_prod;

EXCEPTION
    WHEN OTHERS THEN
        RAISE EXCEPTION 'Error al listar el producto: %', SQLERRM;
END;
$$ LANGUAGE plpgsql;