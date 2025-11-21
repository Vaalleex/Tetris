LIBRARY IEEE;
USE IEEE.STD_LOGIC_1164.ALL;
USE IEEE.NUMERIC_STD.ALL;
USE WORK.BasicPackage.ALL;

ENTITY Main_Tetris IS
    PORT (CLK    : IN  uint01;
		    rst    : IN  STD_LOGIC;
          Btn_IN : IN  STD_LOGIC_VECTOR(5 DOWNTO 0);
          
          hsync : OUT uint01;
          vsync : OUT uint01;
          vga_R : OUT uint04;
          vga_G : OUT uint04;
          vga_B : OUT uint04);
END ENTITY Main_Tetris;

ARCHITECTURE ArchTetris OF Main_Tetris IS
    SIGNAL LED_PIN   : STD_LOGIC_VECTOR(5 DOWNTO 0); 
    SIGNAL last_btns : STD_LOGIC_VECTOR(5 DOWNTO 0);
    
    SIGNAL pulse_izq       : STD_LOGIC;
    SIGNAL pulse_der       : STD_LOGIC;
    SIGNAL pulse_rot       : STD_LOGIC;
    SIGNAL pulse_pause     : STD_LOGIC;
    SIGNAL fast_mode_level : STD_LOGIC; 
    
    SIGNAL tablero       : STD_LOGIC_VECTOR((MATRIX_ROWS * MATRIX_COLS * 3) - 1 DOWNTO 0);
    SIGNAL tablero_fondo : game_matrix_type;
    SIGNAL matriz_final  : game_matrix_type;
    SIGNAL pieza_coords  : TetrominoCoords;
    
    SIGNAL pos_x_int    : INTEGER RANGE 0 TO 9;
    SIGNAL pos_y_int    : INTEGER RANGE 0 TO 19;
    SIGNAL shape_actual : uint03;
    SIGNAL rot_actual   : uint02;
    
    SIGNAL ena_mat_next : STD_LOGIC_VECTOR((MATRIX_ROWS * MATRIX_COLS) - 1 DOWNTO 0);
    SIGNAL data_in_next : uint03;
    
    SIGNAL collision_abajo   : STD_LOGIC;
    SIGNAL collision_der     : STD_LOGIC;
    SIGNAL collision_izq     : STD_LOGIC;
    SIGNAL generate_pulse    : STD_LOGIC;
    SIGNAL random_shape_code : uint03;
    
    SIGNAL lines_full    : STD_LOGIC_VECTOR(MATRIX_ROWS - 1 DOWNTO 0);
    SIGNAL ena_mat_clear : STD_LOGIC_VECTOR((MATRIX_ROWS * MATRIX_COLS) - 1 DOWNTO 0);
	 
	 SIGNAL Act_levP   : uint02;
	 SIGNAL Cant_linP  : uint03;
    SIGNAL Ant_punt   : uint12;
	 SIGNAL Tot_punt   : uint12;
	 SIGNAL Dig3 		 : uint04;
	 SIGNAL Dig2 		 : uint04;
	 SIGNAL Dig1 		 : uint04;
	 SIGNAL Dig0 		 : uint04;
	 SIGNAL Punt_a_sum : uint12;
	 SIGNAL Act_lines	 : uint03;
	 SIGNAL Ant_lines  : uint12;
	 SIGNAL Tot_lines	 : uint12;
	 SIGNAL Cmp_level	 : uint01;
	 SIGNAL Ini_level  : uint02;
	 SIGNAL Cmp_ln_vec : uint20;
	 SIGNAL Ant_puntT  : uint12;
	 SIGNAL Ant_levelT : uint02;
	 SIGNAL Tot_puntT  : uint12;
	 SIGNAL Dig0Lv, Dig1Lv : uint04;
	 SIGNAL Dig3P, Dig2P, Dig1P, Dig0P : uint04;
	 SIGNAL Dig3L, Dig2L, Dig1L, Dig0L : uint04;
BEGIN
-- ==========================================================
-- 1. Botones
-- ==========================================================
    Botones : ENTITY WORK.Botones
    PORT MAP (Clk     => CLK,
              Btn_IN  => Btn_IN,
              LED_PIN => LED_PIN);
             
				 
  -- Detector de Flancos
    EDGE_DETECTOR : PROCESS (CLK)
    BEGIN
       IF rising_edge(CLK) THEN
          last_btns <= LED_PIN;
       END IF;
    END PROCESS;
    
    pulse_izq       <= LED_PIN(0) AND (NOT last_btns(0)); 
    pulse_der       <= LED_PIN(1) AND (NOT last_btns(1)); 
    pulse_rot       <= LED_PIN(2) AND (NOT last_btns(2)); 
    fast_mode_level <= LED_PIN(3);
    pulse_pause     <= LED_PIN(4) AND (NOT last_btns(4)); 
    
-- ==========================================================
-- 2. FSM principal
-- ==========================================================
    Tetris : ENTITY WORK.Tetris_FSM
    PORT MAP (clk             => CLK,
              rst             => rst,
              pulse_izq       => pulse_izq,
              pulse_der       => pulse_der,
              pulse_rot       => pulse_rot,
              pulse_pause     => pulse_pause,
              fast_mode       => fast_mode_level,
              collision_abajo => collision_abajo,
              collision_der   => collision_der,
              collision_izq   => collision_izq,
              pieza_coords    => pieza_coords,
              lines_full      => lines_full,
              ena_mat_clear   => ena_mat_clear,
              random_shape    => random_shape_code,
              pos_x_int       => pos_x_int,
              pos_y_int       => pos_y_int,
              shape_actual    => shape_actual,
              rot_actual      => rot_actual,
              ena_mat_next    => ena_mat_next,
              data_in_next    => data_in_next,
              generate_pulse  => generate_pulse);
             
-- ==========================================================
-- 3. Siguiente bloque
-- ==========================================================				 
    SigBloque : ENTITY WORK.LFSR_Shape_Gen
    PORT MAP (CLK        => CLK,
              RST        => rst,
              gen        => generate_pulse,
              shape_code => random_shape_code);
				  
-- ==========================================================
-- 4. Creas matriz
-- ==========================================================
    CrearMat : ENTITY WORK.GameMatrix
    GENERIC MAP (ROWS => MATRIX_ROWS, 
                 COLS => MATRIX_COLS, 
                 BITS => 3)
    PORT MAP (clk        => CLK,
              rst        => rst,
              ena_mat    => ena_mat_next,
              data_in    => data_in_next,
              matrix_out => tablero);
              
-- ==========================================================
-- 5. Matriz para la VGA
-- ==========================================================
    MatrixtoVGA : ENTITY WORK.MatrixtoVga
    PORT MAP (matrix_flat => tablero,
              matrix_2d   => tablero_fondo);
             
-- ==========================================================
-- 6. Calculador de Coordenadas
-- ==========================================================
    PosicionPieza : ENTITY WORK.PiecePositioner
    PORT MAP (shape_sel  => shape_actual,
              rot_sel    => rot_actual,
              pos_x      => pos_x_int,
              pos_y      => pos_y_int,
              coords_abs => pieza_coords);
             
-- ==========================================================
-- 7. Detectar colisiones
-- ==========================================================
    Colisiones : ENTITY WORK.Collision_Detector
    PORT MAP (pieza_coords    => pieza_coords,
              matrix_fondo    => tablero_fondo,
              collision_abajo => collision_abajo,
              collision_der   => collision_der,
              collision_izq   => collision_izq);
             
-- ==========================================================
-- 8. Buscar líneas llenas
-- ==========================================================
    RevisarLin : ENTITY WORK.Line_Detector
    PORT MAP (matrix_fondo => tablero_fondo,
              lines_full   => lines_full);
             
-- ==========================================================
-- 9. Borrar líneas llenas
-- ==========================================================
    BorrarLin : ENTITY WORK.Line_Clearer
    PORT MAP (lines_full    => lines_full,
              ena_mat_clear => ena_mat_clear);
              
-- ==========================================================
-- 10. Límites
-- ==========================================================
    Limites : ENTITY WORK.Matrix_Merger
    PORT MAP (matrix_fondo => tablero_fondo,
              pieza_coords => pieza_coords,
              pieza_color  => shape_actual,
              matrix_final => matriz_final);
				  
-- ==========================================================
-- 11. Puntaje total
-- ==========================================================
    PuntajeTotal : ENTITY WORK.PuntajeTotal
	 PORT MAP (Ini_level  => Ini_level,
              Cmp_ln_vec => Cmp_ln_vec,
	           Ant_puntT  => Ant_punt,
	           Ant_linesT => Ant_lines,
				  Ant_levelT => Ant_levelT,
              Tot_puntT  => Tot_puntT,
				  Tot_linesT => Tot_lines,
	           Cmp_levelT => Cmp_level,
	           Dig3P      => Dig3P,
				  Dig2P      => Dig2P,
				  Dig1P      => Dig1P,
				  Dig0P      => Dig0P,
				  Dig3L      => Dig3L,
				  Dig2L      => Dig2L,
				  Dig1L      => Dig1L,
				  Dig0L      => Dig0L,
				  Dig0LvT    => Dig0Lv,
				  Dig1LvT    => Dig1Lv);
             
-- ==========================================================
-- 12. Dibujar en la pantalla
-- ==========================================================
    Dibujar : ENTITY WORK.PixelGenerate
    PORT MAP (clk         => CLK,
              i_matrix_2d => matriz_final,
				  Punt0		  =>Dig0P,
				  Punt1		  =>Dig1P,
				  Punt2		  =>Dig2P,
				  Punt3		  =>Dig3P,
				  Lines0		  =>Dig0L,
				  Lines1		  =>Dig1L,
		        Level0      =>Dig0Lv,
				  Level1      =>Dig1Lv,
              R           => vga_R,
              G           => vga_G,
              B           => vga_B,
              hsync       => hsync,
              vsync       => vsync);
             
-- ==========================================================
-- 13. Contador líneas
-- ==========================================================
    ContLineas : ENTITY WORK.CONTADOR_LINEAS
	 PORT MAP (lineas_vector   => Cmp_ln_vec,
              cantidad_lineas => Cant_linP);
END ARCHITECTURE ArchTetris;