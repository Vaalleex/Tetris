LIBRARY IEEE;
USE IEEE.STD_LOGIC_1164.ALL;
USE IEEE.NUMERIC_STD.ALL;
USE WORK.BasicPackage.ALL; 

ENTITY Line_Clearer IS
    PORT (
        lines_full   : IN  STD_LOGIC_VECTOR(MATRIX_ROWS - 1 DOWNTO 0);
        ena_mat_clear : OUT STD_LOGIC_VECTOR((MATRIX_ROWS * MATRIX_COLS) - 1 DOWNTO 0)
    );
END ENTITY Line_Clearer;

ARCHITECTURE rtl OF Line_Clearer IS
BEGIN
    
    ROW_MAP_GEN : FOR row IN 0 TO MATRIX_ROWS - 1 GENERATE
        COL_MAP_GEN : FOR col IN 0 TO MATRIX_COLS - 1 GENERATE
        

            CONSTANT idx : INTEGER := (row * MATRIX_COLS) + col;
            
        BEGIN
            
            ena_mat_clear(idx) <= lines_full(row);
            
        END GENERATE COL_MAP_GEN;
    END GENERATE ROW_MAP_GEN;

END ARCHITECTURE rtl;