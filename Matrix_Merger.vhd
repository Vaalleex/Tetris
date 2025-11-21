LIBRARY IEEE;
USE IEEE.STD_LOGIC_1164.ALL;
USE IEEE.NUMERIC_STD.ALL;
USE WORK.BasicPackage.ALL; 

ENTITY Matrix_Merger IS
    PORT (
   
        matrix_fondo : IN  game_matrix_type;
        pieza_coords : IN  TetrominoCoords;
        pieza_color  : IN  uint03;
        matrix_final : OUT game_matrix_type
    );
END ENTITY Matrix_Merger;

ARCHITECTURE rtl OF Matrix_Merger IS
    
BEGIN
    
    ROW_GEN : FOR row IN 0 TO MATRIX_ROWS - 1 GENERATE
        COL_GEN : FOR col IN 0 TO MATRIX_COLS - 1 GENERATE
            
            
        BEGIN
            
            matrix_final(row, col) <= pieza_color WHEN
                ( 
                  ((col = pieza_coords(0).x) AND (row = pieza_coords(0).y)) OR
                  ((col = pieza_coords(1).x) AND (row = pieza_coords(1).y)) OR
                  ((col = pieza_coords(2).x) AND (row = pieza_coords(2).y)) OR
                  ((col = pieza_coords(3).x) AND (row = pieza_coords(3).y))
                )
            ELSE
                matrix_fondo(row, col);
                                        
        END GENERATE COL_GEN;
    END GENERATE ROW_GEN;

END ARCHITECTURE rtl;