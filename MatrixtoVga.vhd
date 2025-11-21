LIBRARY IEEE;
USE IEEE.STD_LOGIC_1164.ALL;
USE IEEE.NUMERIC_STD.ALL;

USE WORK.BasicPackage.ALL; 

ENTITY MatrixtoVga IS
    PORT (
        matrix_flat : IN  STD_LOGIC_VECTOR((MATRIX_ROWS * MATRIX_COLS * 3) - 1 DOWNTO 0);
        matrix_2d   : OUT game_matrix_type 
    );
END ENTITY MatrixtoVga;

ARCHITECTURE rtl OF MatrixtoVga IS
    
    CONSTANT BITS : INTEGER := 3;
    
BEGIN

    UNFLATTEN_MATRIX : FOR row IN 0 TO MATRIX_ROWS - 1 GENERATE
        COL_GEN : FOR col IN 0 TO MATRIX_COLS - 1 GENERATE
         
            CONSTANT idx      : INTEGER := (row * MATRIX_COLS) + col;
            CONSTANT high_bit : INTEGER := ((idx + 1) * BITS) - 1;
            CONSTANT low_bit  : INTEGER := idx * BITS;
            
        BEGIN
            
            matrix_2d(row, col) <= matrix_flat(high_bit DOWNTO low_bit);
            
        END GENERATE COL_GEN;
    END GENERATE UNFLATTEN_MATRIX;

END ARCHITECTURE rtl;
