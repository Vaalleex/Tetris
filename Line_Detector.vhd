LIBRARY IEEE;
USE IEEE.STD_LOGIC_1164.ALL;
USE IEEE.NUMERIC_STD.ALL;
USE WORK.BasicPackage.ALL;

ENTITY Line_Detector IS
    PORT (
        matrix_fondo : IN  game_matrix_type;
        lines_full   : OUT STD_LOGIC_VECTOR(MATRIX_ROWS - 1 DOWNTO 0)
    );
END ENTITY Line_Detector;

ARCHITECTURE rtl OF Line_Detector IS

    SIGNAL row_full : STD_LOGIC_VECTOR(MATRIX_ROWS - 1 DOWNTO 0);
BEGIN


    
    ROW_CHECK_GEN : FOR row IN 0 TO MATRIX_ROWS - 1 GENERATE
    BEGIN

        row_full(row) <= '1' WHEN   (matrix_fondo(row, 0) /= "000") AND
                                    (matrix_fondo(row, 1) /= "000") AND
                                    (matrix_fondo(row, 2) /= "000") AND
                                    (matrix_fondo(row, 3) /= "000") AND
                                    (matrix_fondo(row, 4) /= "000") AND
                                    (matrix_fondo(row, 5) /= "000") AND
                                    (matrix_fondo(row, 6) /= "000") AND
                                    (matrix_fondo(row, 7) /= "000") AND
                                    (matrix_fondo(row, 8) /= "000") AND
                                    (matrix_fondo(row, 9) /= "000")
                               ELSE '0';
                                        
    END GENERATE ROW_CHECK_GEN;

    lines_full <= row_full;

END ARCHITECTURE rtl;