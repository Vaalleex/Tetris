LIBRARY IEEE;
USE IEEE.STD_LOGIC_1164.ALL;
USE IEEE.NUMERIC_STD.ALL;
USE WORK.BasicPackage.ALL; 

ENTITY CONTADOR_LINEAS IS
    PORT (
        lineas_vector : IN STD_LOGIC_VECTOR(MATRIX_ROWS - 1 DOWNTO 0);
        
        -- =============================================
        -- =============================================
        cantidad_lineas : OUT STD_LOGIC_VECTOR(2 DOWNTO 0)
    );
END ENTITY CONTADOR_LINEAS;

ARCHITECTURE behavioral OF CONTADOR_LINEAS IS
BEGIN
    PROCESS(lineas_vector)

        VARIABLE count : INTEGER RANGE 0 TO MATRIX_ROWS := 0; 
    BEGIN
        count := 0;
        
        FOR i IN 0 TO MATRIX_ROWS - 1 LOOP
            IF lineas_vector(i) = '1' THEN 
                count := count + 1;
            END IF;
        END LOOP;
        
       
        -- a la salida de 3 BITS.
        cantidad_lineas <= STD_LOGIC_VECTOR(TO_UNSIGNED(count, 3));
        
    END PROCESS;
END ARCHITECTURE behavioral;