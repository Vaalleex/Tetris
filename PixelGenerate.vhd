LIBRARY IEEE;
USE IEEE.std_logic_1164.ALL;
USE IEEE.numeric_std.ALL;
USE WORK.BasicPackage.ALL;
USE WORK.I_Package.ALL;
USE WORK.J_Package.ALL;
USE WORK.L_Package.ALL;
USE WORK.O_Package.ALL;
USE WORK.S_Package.ALL;
USE WORK.T_Package.ALL;
USE WORK.Z_Package.ALL;
USE WORK.LettersPackage.ALL;
USE WORK.NumbersPackage.ALL;
USE WORK.ScorePackage.ALL;

ENTITY PixelGenerate IS
	PORT(clk         : IN  uint01;
        i_matrix_2d : IN  game_matrix_type;
		  Punt0		  : IN  uint04;
		  Punt1		  : IN  uint04;
		  Punt2		  : IN  uint04;
		  Punt3		  : IN  uint04;
		  Lines0		  : IN  uint04;
		  Lines1		  : IN  uint04;
		  Level0      : IN  uint04;
		  Level1      : IN  uint04;
        R           : OUT uint04;
        G           : OUT uint04;
        B           : OUT uint04;
        hsync       : OUT uint01;
        vsync       : OUT uint01);
END ENTITY PixelGenerate;

ARCHITECTURE behavior OF PixelGenerate IS
	SIGNAL video_on : uint01;
	SIGNAL pixel_x, pixel_y : uint11;
	SIGNAL reset    : uint01;
	SIGNAL posX, posY : integer;
    
	-- Coordenadas para el marco
   CONSTANT MARCO_START_X : integer := 430;
   CONSTANT MARCO_START_Y : integer := 27;
   CONSTANT MARCO_WIDTH   : integer := 256;
   CONSTANT MARCO_HEIGHT  : integer := 506;
   CONSTANT BORDER_WIDTH  : integer := 3;
	
	-- Marco del próximo tetrominó
	CONSTANT MARCON_START_X : integer := 215;
   CONSTANT MARCON_START_Y : integer := 186;
   CONSTANT MARCON_WIDTH   : integer := 106;
   CONSTANT MARCON_HEIGHT  : integer := 106;
   
   -- Coordenadas para SCORE
   CONSTANT SCORE_START_X : integer := 150;
   CONSTANT SCORE_START_Y : integer := 41;
   CONSTANT SCORE_WIDTH   : integer := 232;
   CONSTANT SCORE_HEIGHT  : integer := 41;
   CONSTANT SCORE_END_X   : integer := SCORE_START_X + SCORE_WIDTH;
   CONSTANT SCORE_END_Y   : integer := SCORE_START_Y + SCORE_HEIGHT;
	
	-- Coordenadas para NEXT
   CONSTANT NEXT_START_X : integer := 170;
   CONSTANT NEXT_START_Y : integer := 140;
   CONSTANT NEXT_WIDTH   : integer := 179;
   CONSTANT NEXT_HEIGHT  : integer := 41;
   CONSTANT NEXT_END_X   : integer := NEXT_START_X + NEXT_WIDTH;
   CONSTANT NEXT_END_Y   : integer := NEXT_START_Y + NEXT_HEIGHT;
	
	-- Coordenadas para LEVEL
   CONSTANT LEVEL_START_X : integer := 150;
   CONSTANT LEVEL_START_Y : integer := 310;
   CONSTANT LEVEL_WIDTH   : integer := 232;
   CONSTANT LEVEL_HEIGHT  : integer := 41;
   CONSTANT LEVEL_END_X   : integer := LEVEL_START_X + LEVEL_WIDTH;
   CONSTANT LEVEL_END_Y   : integer := LEVEL_START_Y + LEVEL_HEIGHT;
   
   -- Parámetros de la matriz de bloques
   CONSTANT MATRIX_COLS   : integer := 10;
   CONSTANT MATRIX_ROWS   : integer := 20;
   CONSTANT BLOCK_SIZE    : integer := 25;
   
   -- Coordenadas calculadas para la matriz
   CONSTANT MATRIX_START_X : integer := MARCO_START_X + BORDER_WIDTH;
   CONSTANT MATRIX_START_Y : integer := MARCO_START_Y + BORDER_WIDTH;
   CONSTANT MATRIX_END_X   : integer := MATRIX_START_X + (MATRIX_COLS * BLOCK_SIZE);
   CONSTANT MATRIX_END_Y   : integer := MATRIX_START_Y + (MATRIX_ROWS * BLOCK_SIZE);
	
	-- Parámetros para poner los números de SCORE
	CONSTANT NUM_SIZE          : integer := 41;
	CONSTANT SCORE_NUM_START_X : integer := SCORE_START_X + 9;
   CONSTANT SCORE_NUM_START_Y : integer := 86;
   CONSTANT SCORE_NUM_END_X   : integer := NUM_SIZE * 5;
   CONSTANT SCORE_NUM_END_Y   : integer := 86 + NUM_SIZE;
	
	-- Parámetros para poner los números de LEVEL
	CONSTANT LEVEL_NUM_START_X : integer := 235;
   CONSTANT LEVEL_NUM_START_Y : integer := LEVEL_START_Y + 45;
   CONSTANT LEVEL_NUM_END_X   : integer := NUM_SIZE * 2;
   CONSTANT LEVEL_NUM_END_Y   : integer := LEVEL_NUM_START_Y + NUM_SIZE;
	
	-- Coordenadas para LINES
   CONSTANT LINES_START_X : integer := 150;
   CONSTANT LINES_START_Y : integer := LEVEL_NUM_START_Y + 70;
   CONSTANT LINES_WIDTH   : integer := 227;
   CONSTANT LINES_HEIGHT  : integer := 41;
   CONSTANT LINES_END_X   : integer := LINES_START_X + LINES_WIDTH;
   CONSTANT LINES_END_Y   : integer := LINES_START_Y + LINES_HEIGHT;
	
	-- Parámetros para poner los números de LINES
	CONSTANT LINES_NUM_START_X : integer := 235;
   CONSTANT LINES_NUM_START_Y : integer := LINES_START_Y + 45;
   CONSTANT LINES_NUM_END_X   : integer := NUM_SIZE * 2;
   CONSTANT LINES_NUM_END_Y   : integer := LINES_NUM_START_Y + NUM_SIZE;
	
	SIGNAL DIG_LINES_0 : INTEGER;
	SIGNAL DIG_LINES_1 : INTEGER;
	
	SIGNAL DIG_LEVEL_0 : INTEGER;
	SIGNAL DIG_LEVEL_1 : INTEGER;
	
	SIGNAL DIG_SCORE_0 : INTEGER;
	SIGNAL DIG_SCORE_1 : INTEGER;
	SIGNAL DIG_SCORE_2 : INTEGER;
	SIGNAL DIG_SCORE_3 : INTEGER;
   
BEGIN
	DIG_LINES_0 <= TO_INTEGER(unsigned(Lines0));
	DIG_LINES_1 <= TO_INTEGER(unsigned(Lines1));
	DIG_LEVEL_0 <= TO_INTEGER(unsigned(Level0));
	DIG_LEVEL_1 <= TO_INTEGER(unsigned(Level1));
	DIG_SCORE_0 <= TO_INTEGER(unsigned(Punt0));
	DIG_SCORE_1 <= TO_INTEGER(unsigned(Punt1));
	DIG_SCORE_2 <= TO_INTEGER(unsigned(Punt2));
	DIG_SCORE_3 <= TO_INTEGER(unsigned(Punt3));
   reset <= '0';
   posX <= Uns2Int(pixel_x);
   posY <= Uns2Int(pixel_y);
    
   sync_module: ENTITY WORK.ImageSync
   PORT MAP(Reset => reset,
            Syncclk => clk,
            Hsync => hsync,
            VSync => vsync,
            VideoOn => video_on,
            PixelX => pixel_x,
            PixelY => pixel_y);

    PROCESS(video_on, posX, posY, i_matrix_2d)
        VARIABLE block_local_x, block_local_y 	  : INTEGER;
        VARIABLE current_block_x, current_block_y : INTEGER;
        VARIABLE relative_x, relative_y 		 	  : INTEGER;
        VARIABLE score_local_x, score_local_y 	  : INTEGER;
		  VARIABLE score_num_rel_x, score_num_rel_y : INTEGER;
		  VARIABLE current_dig_x, current_dig_y 	  : INTEGER;
		  VARIABLE dig_local_x, dig_local_y 		  : INTEGER;
		  VARIABLE next_local_x, next_local_y 		  : INTEGER;
		  VARIABLE level_local_x, level_local_y 	  : INTEGER;
		  VARIABLE level_num_rel_x, level_num_rel_y : INTEGER;
		  VARIABLE current_dig_lv_x 					  : INTEGER;
		  VARIABLE dig_lv_local_x, dig_lv_local_y   : INTEGER;
		  VARIABLE lines_local_x, lines_local_y 	  : INTEGER;
		  VARIABLE lines_num_rel_x, lines_num_rel_y : INTEGER;
		  VARIABLE current_dig_ln_x					  : INTEGER;
		  VARIABLE dig_ln_local_x, dig_ln_local_y   : INTEGER;
        VARIABLE block_type : uint03;
    BEGIN
        IF video_on = '1' THEN
        
            -- PRIMERO: Verificar si estamos en el área de SCORE
            IF posX >= SCORE_START_X AND posX < SCORE_END_X AND
               posY >= SCORE_START_Y AND posY < SCORE_END_Y THEN
                
                score_local_x := posX - SCORE_START_X;
                score_local_y := posY - SCORE_START_Y;
                
                R <= SCORER(score_local_y, score_local_x);
                G <= SCOREG(score_local_y, score_local_x);
                B <= SCOREB(score_local_y, score_local_x);
					 
					 
				-- SEGUNDO: Verificar si estamos en el área de NEXT
            ELSIF posX >= NEXT_START_X AND posX < NEXT_END_X AND
                  posY >= NEXT_START_Y AND posY < NEXT_END_Y THEN
                
                next_local_x := posX - NEXT_START_X;
                next_local_y := posY - NEXT_START_Y;
                
                R <= NEXTR(next_local_y, next_local_x);
                G <= NEXTG(next_local_y, next_local_x);
                B <= NEXTB(next_local_y, next_local_x);
					 
					 
				-- TERCERO: Verificar si estamos en el área de LEVEL
            ELSIF posX >= LEVEL_START_X AND posX < LEVEL_END_X AND
                  posY >= LEVEL_START_Y AND posY < LEVEL_END_Y THEN
                
                level_local_x := posX - LEVEL_START_X;
                level_local_y := posY - LEVEL_START_Y;
                
                R <= LEVELR(level_local_y, level_local_x);
                G <= LEVELG(level_local_y, level_local_x);
                B <= LEVELB(level_local_y, level_local_x);
					 
				-- CUARTO: Verificar si estamos en el área de LINES
            ELSIF posX >= LINES_START_X AND posX < LINES_END_X AND
                  posY >= LINES_START_Y AND posY < LINES_END_Y THEN
                
                lines_local_x := posX - LINES_START_X;
                lines_local_y := posY - LINES_START_Y;
                
                R <= LINESR(lines_local_y, lines_local_x);
                G <= LINESG(lines_local_y, lines_local_x);
                B <= LINESB(lines_local_y, lines_local_x);
            
				-- QUINTO: Verificar si estamos en la parte de score num
				ELSIF posX >= SCORE_NUM_START_X AND posX < SCORE_NUM_START_X + (NUM_SIZE * 5) AND
						posY >= SCORE_NUM_START_Y AND posY < SCORE_NUM_END_Y THEN
					 
					 score_num_rel_x := posX - SCORE_NUM_START_X;
					 score_num_rel_y := posY - SCORE_NUM_START_Y;
					 current_dig_x := score_num_rel_x / NUM_SIZE;
					 dig_local_x := score_num_rel_x - (current_dig_x * NUM_SIZE);
					 dig_local_y := score_num_rel_y;
					 
					 CASE current_dig_x IS
						 WHEN 0 => 
							  R <= get_digit_R(0, dig_local_y, dig_local_x);
							  G <= get_digit_G(0, dig_local_y, dig_local_x);
							  B <= get_digit_B(0, dig_local_y, dig_local_x);
						 WHEN 1 => 
							  R <= get_digit_R(DIG_SCORE_0, dig_local_y, dig_local_x);
							  G <= get_digit_G(DIG_SCORE_0, dig_local_y, dig_local_x);
							  B <= get_digit_B(DIG_SCORE_0, dig_local_y, dig_local_x);
						 WHEN 2 => 
							  R <= get_digit_R(DIG_SCORE_1, dig_local_y, dig_local_x);
							  G <= get_digit_G(DIG_SCORE_1, dig_local_y, dig_local_x);
							  B <= get_digit_B(DIG_SCORE_1, dig_local_y, dig_local_x);
						 WHEN 3 => 
							  R <= get_digit_R(DIG_SCORE_2, dig_local_y, dig_local_x);
							  G <= get_digit_G(DIG_SCORE_2, dig_local_y, dig_local_x);
							  B <= get_digit_B(DIG_SCORE_2, dig_local_y, dig_local_x);
						 WHEN 4 => 
							  R <= get_digit_R(DIG_SCORE_3, dig_local_y, dig_local_x);
							  G <= get_digit_G(DIG_SCORE_3, dig_local_y, dig_local_x);
							  B <= get_digit_B(DIG_SCORE_3, dig_local_y, dig_local_x);
						 WHEN OTHERS =>
							  R <= (OTHERS => '0');
							  G <= (OTHERS => '0');
							  B <= (OTHERS => '0');
					END CASE;
				
				-- SEXTO: Verificar si estamos en la parte de level num
				ELSIF posX >= LEVEL_NUM_START_X AND posX < LEVEL_NUM_START_X + (NUM_SIZE * 2) AND
						posY >= LEVEL_NUM_START_Y AND posY < LEVEL_NUM_END_Y THEN
					 
					 level_num_rel_x := posX - LEVEL_NUM_START_X;
					 level_num_rel_y := posY - LEVEL_NUM_START_Y;
					 current_dig_lv_x := level_num_rel_x / NUM_SIZE;
					 dig_lv_local_x := level_num_rel_x - (current_dig_lv_x * NUM_SIZE);
					 dig_lv_local_y := level_num_rel_y;
					 
					 CASE current_dig_lv_x IS
						 WHEN 0 => 
							  R <= get_digit_R(DIG_LEVEL_0, dig_lv_local_y, dig_lv_local_x);
							  G <= get_digit_G(DIG_LEVEL_0, dig_lv_local_y, dig_lv_local_x);
							  B <= get_digit_B(DIG_LEVEL_0, dig_lv_local_y, dig_lv_local_x);
						 WHEN 1 => 
							  R <= get_digit_R(DIG_LEVEL_1, dig_lv_local_y, dig_lv_local_x);
							  G <= get_digit_G(DIG_LEVEL_1, dig_lv_local_y, dig_lv_local_x);
							  B <= get_digit_B(DIG_LEVEL_1, dig_lv_local_y, dig_lv_local_x);
						 WHEN OTHERS =>
							  R <= get_digit_R(DIG_LEVEL_0, dig_lv_local_y, dig_lv_local_x);
							  G <= get_digit_G(DIG_LEVEL_0, dig_lv_local_y, dig_lv_local_x);
							  B <= get_digit_B(DIG_LEVEL_0, dig_lv_local_y, dig_lv_local_x);
					END CASE;
					
				-- SÉPTIMO: Verificar si estamos en la parte de lines num
				ELSIF posX >= LINES_NUM_START_X AND posX < LINES_NUM_START_X + (NUM_SIZE * 2) AND
						posY >= LINES_NUM_START_Y AND posY < LINES_NUM_END_Y THEN
					 
					 lines_num_rel_x := posX - LINES_NUM_START_X;
					 lines_num_rel_y := posY - LINES_NUM_START_Y;
					 current_dig_ln_x := lines_num_rel_x / NUM_SIZE;
					 dig_ln_local_x := lines_num_rel_x - (current_dig_ln_x * NUM_SIZE);
					 dig_ln_local_y := lines_num_rel_y;
					 
					 CASE current_dig_ln_x IS
						 WHEN 0 => 
							  R <= get_digit_R(DIG_LINES_0, dig_ln_local_y, dig_ln_local_x);
							  G <= get_digit_G(DIG_LINES_0, dig_ln_local_y, dig_ln_local_x);
							  B <= get_digit_B(DIG_LINES_0, dig_ln_local_y, dig_ln_local_x);
						 WHEN 1 => 
							  R <= get_digit_R(DIG_LINES_1, dig_ln_local_y, dig_ln_local_x);
							  G <= get_digit_G(DIG_LINES_1, dig_ln_local_y, dig_ln_local_x);
							  B <= get_digit_B(DIG_LINES_1, dig_ln_local_y, dig_ln_local_x);
						 WHEN OTHERS =>
							  R <= get_digit_R(DIG_LINES_0, dig_ln_local_y, dig_ln_local_x);
							  G <= get_digit_G(DIG_LINES_0, dig_ln_local_y, dig_ln_local_x);
							  B <= get_digit_B(DIG_LINES_0, dig_ln_local_y, dig_ln_local_x);
					END CASE;
				
            -- OCTAVO: Verificar si estamos en la matriz de bloques
            ELSIF posX >= MATRIX_START_X AND posX < MATRIX_END_X AND
               posY >= MATRIX_START_Y AND posY < MATRIX_END_Y THEN
                
                relative_x := posX - MATRIX_START_X;
                relative_y := posY - MATRIX_START_Y;
                current_block_x := relative_x / BLOCK_SIZE;
                current_block_y := relative_y / BLOCK_SIZE;
                block_local_x := relative_x - (current_block_x * BLOCK_SIZE);
                block_local_y := relative_y - (current_block_y * BLOCK_SIZE);
                
                block_type := i_matrix_2d(current_block_y, current_block_x);
                    
                CASE block_type IS
                    WHEN "001" =>  -- Bloque azul (I)
                        R <= BlueSqrR(block_local_y, block_local_x);
                        G <= BlueSqrG(block_local_y, block_local_x);
                        B <= BlueSqrB(block_local_y, block_local_x);
                      
                    WHEN "010" =>  -- Bloque naranja (J)
                        R <= OrangeSqrR(block_local_y, block_local_x);
                        G <= OrangeSqrG(block_local_y, block_local_x);
                        B <= OrangeSqrB(block_local_y, block_local_x);
                      
                    WHEN "011" =>  -- Bloque rojo (L)
                        R <= RedSqrR(block_local_y, block_local_x);
                        G <= RedSqrG(block_local_y, block_local_x);
                        B <= RedSqrB(block_local_y, block_local_x);
                            
                    WHEN "100" =>  -- Bloque morado (O)
                        R <= PurpleSqrR(block_local_y, block_local_x);
                        G <= PurpleSqrG(block_local_y, block_local_x);
                        B <= PurpleSqrB(block_local_y, block_local_x);
                            
                    WHEN "101" =>  -- Bloque verde (S)
                        R <= GreenSqrR(block_local_y, block_local_x);
                        G <= GreenSqrG(block_local_y, block_local_x);
                        B <= GreenSqrB(block_local_y, block_local_x);
                      
                    WHEN "110" =>  -- Bloque cian (T)
                        R <= CianSqrR(block_local_y, block_local_x);
                        G <= CianSqrG(block_local_y, block_local_x);
                        B <= CianSqrB(block_local_y, block_local_x);
                        
                    WHEN "111" =>  -- Bloque gris (Z)
                        R <= GreySqrR(block_local_y, block_local_x);
                        G <= GreySqrG(block_local_y, block_local_x);
                        B <= GreySqrB(block_local_y, block_local_x);
                      
                    WHEN OTHERS =>
                        R <= (OTHERS => '0');
                        G <= (OTHERS => '0');
                        B <= (OTHERS => '0');
                END CASE;
            
				-- NOVENO: Verificar si estamos en el marco
            ELSIF posX >= MARCON_START_X AND posX < MARCON_START_X + MARCON_WIDTH AND
                    posY >= MARCON_START_Y AND posY < MARCON_START_Y + MARCON_HEIGHT THEN
                
                IF (posX - MARCON_START_X) < BORDER_WIDTH OR
                   (posX - MARCON_START_X) >= MARCON_WIDTH - BORDER_WIDTH OR
                   (posY - MARCON_START_Y) < BORDER_WIDTH OR
                   (posY - MARCON_START_Y) >= MARCON_HEIGHT - BORDER_WIDTH THEN
                    
                    R <= (OTHERS => '1');
                    G <= (OTHERS => '1');
                    B <= (OTHERS => '1');
                ELSE
                    R <= (OTHERS => '0');
                    G <= (OTHERS => '0');
                    B <= (OTHERS => '0');
                END IF;		
					 
            -- DÉCIMO: Verificar si estamos en el marco
            ELSIF posX >= MARCO_START_X AND posX < MARCO_START_X + MARCO_WIDTH AND
                    posY >= MARCO_START_Y AND posY < MARCO_START_Y + MARCO_HEIGHT THEN
                
                IF (posX - MARCO_START_X) < BORDER_WIDTH OR
                   (posX - MARCO_START_X) >= MARCO_WIDTH - BORDER_WIDTH OR
                   (posY - MARCO_START_Y) < BORDER_WIDTH OR
                   (posY - MARCO_START_Y) >= MARCO_HEIGHT - BORDER_WIDTH THEN
                    
                    R <= (OTHERS => '1');
                    G <= (OTHERS => '1');
                    B <= (OTHERS => '1');
                ELSE
                    R <= (OTHERS => '0');
                    G <= (OTHERS => '0');
                    B <= (OTHERS => '0');
                END IF;		
					 
            ELSE
                R <= (OTHERS => '0');
                G <= (OTHERS => '0');
                B <= (OTHERS => '0');
            END IF;
            
        ELSE
            R <= (OTHERS => '0');
            G <= (OTHERS => '0');
            B <= (OTHERS => '0');
        END IF;
    END PROCESS;

END ARCHITECTURE;