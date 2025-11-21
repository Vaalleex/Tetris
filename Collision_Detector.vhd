LIBRARY IEEE;
USE IEEE.STD_LOGIC_1164.ALL;
USE IEEE.NUMERIC_STD.ALL;
USE WORK.BasicPackage.ALL;

ENTITY Collision_Detector IS
    PORT (

        pieza_coords    : IN  TetrominoCoords;
        matrix_fondo    : IN  game_matrix_type;
        collision_abajo : OUT STD_LOGIC;
        collision_der   : OUT STD_LOGIC;
        collision_izq   : OUT STD_LOGIC
    );
END ENTITY Collision_Detector;

ARCHITECTURE rtl OF Collision_Detector IS


    SIGNAL check_down0, check_down1, check_down2, check_down3 : STD_LOGIC;
    SIGNAL check_right0, check_right1, check_right2, check_right3 : STD_LOGIC;
    SIGNAL check_left0, check_left1, check_left2, check_left3 : STD_LOGIC;

BEGIN

    check_down0 <= '1' WHEN (pieza_coords(0).y = 19) OR
                             (matrix_fondo(pieza_coords(0).y + 1, pieza_coords(0).x) /= "000")
                         ELSE '0';
    check_down1 <= '1' WHEN (pieza_coords(1).y = 19) OR
                             (matrix_fondo(pieza_coords(1).y + 1, pieza_coords(1).x) /= "000")
                         ELSE '0';
    check_down2 <= '1' WHEN (pieza_coords(2).y = 19) OR
                             (matrix_fondo(pieza_coords(2).y + 1, pieza_coords(2).x) /= "000")
                         ELSE '0';
    check_down3 <= '1' WHEN (pieza_coords(3).y = 19) OR
                             (matrix_fondo(pieza_coords(3).y + 1, pieza_coords(3).x) /= "000")
                         ELSE '0';
    
    -- La colisión final es '1' si CUALQUIERA de los 4 bloques choca
    collision_abajo <= check_down0 OR check_down1 OR check_down2 OR check_down3;


    -- ==========================================================
    -- LÓGICA DE COLISIÓN DERECHA
    -- ==========================================================
    check_right0 <= '1' WHEN (pieza_coords(0).x = 9) OR
                              (matrix_fondo(pieza_coords(0).y, pieza_coords(0).x + 1) /= "000")
                          ELSE '0';
    check_right1 <= '1' WHEN (pieza_coords(1).x = 9) OR
                              (matrix_fondo(pieza_coords(1).y, pieza_coords(1).x + 1) /= "000")
                          ELSE '0';
    check_right2 <= '1' WHEN (pieza_coords(2).x = 9) OR
                              (matrix_fondo(pieza_coords(2).y, pieza_coords(2).x + 1) /= "000")
                          ELSE '0';
    check_right3 <= '1' WHEN (pieza_coords(3).x = 9) OR
                              (matrix_fondo(pieza_coords(3).y, pieza_coords(3).x + 1) /= "000")
                          ELSE '0';
                          
    collision_der <= check_right0 OR check_right1 OR check_right2 OR check_right3;

    -- ==========================================================
    -- LÓGICA DE COLISIÓN IZQUIERDA
    -- ==========================================================
    check_left0 <= '1' WHEN (pieza_coords(0).x = 0) OR
                             (matrix_fondo(pieza_coords(0).y, pieza_coords(0).x - 1) /= "000")
                         ELSE '0';
    check_left1 <= '1' WHEN (pieza_coords(1).x = 0) OR
                             (matrix_fondo(pieza_coords(1).y, pieza_coords(1).x - 1) /= "000")
                         ELSE '0';
    check_left2 <= '1' WHEN (pieza_coords(2).x = 0) OR
                             (matrix_fondo(pieza_coords(2).y, pieza_coords(2).x - 1) /= "000")
                         ELSE '0';
    check_left3 <= '1' WHEN (pieza_coords(3).x = 0) OR
                             (matrix_fondo(pieza_coords(3).y, pieza_coords(3).x - 1) /= "000")
                         ELSE '0';

    collision_izq <= check_left0 OR check_left1 OR check_left2 OR check_left3;

END ARCHITECTURE rtl;