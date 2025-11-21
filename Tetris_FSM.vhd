LIBRARY IEEE;
USE IEEE.STD_LOGIC_1164.ALL;
USE IEEE.NUMERIC_STD.ALL;
USE WORK.BasicPackage.ALL;

ENTITY Tetris_FSM IS
    PORT (
        -- Reloj y Reset
        clk             : IN  uint01;
        rst             : IN  uint01;
        
        -- Entradas de Control (Pulsos)
        pulse_izq       : IN  uint01;
        pulse_der       : IN  uint01;
        pulse_rot       : IN  uint01;
        pulse_pause     : IN  uint01;
        fast_mode       : IN  STD_LOGIC;
        
        -- Entradas de Sensores
        collision_abajo : IN  STD_LOGIC;
        collision_der   : IN  STD_LOGIC;
        collision_izq   : IN  STD_LOGIC;
        pieza_coords    : IN  TetrominoCoords;
        lines_full      : IN  STD_LOGIC_VECTOR(MATRIX_ROWS - 1 DOWNTO 0);
        ena_mat_clear   : IN  STD_LOGIC_VECTOR((MATRIX_ROWS * MATRIX_COLS) - 1 DOWNTO 0);
        random_shape    : IN  uint03;
        
        -- Salidas
        pos_x_int       : OUT INTEGER RANGE 0 TO 9;
        pos_y_int       : OUT INTEGER RANGE 0 TO 19;
        shape_actual    : OUT uint03;
        rot_actual      : OUT uint02;
        ena_mat_next    : OUT STD_LOGIC_VECTOR((MATRIX_ROWS * MATRIX_COLS) - 1 DOWNTO 0);
        data_in_next    : OUT uint03;
        generate_pulse  : OUT STD_LOGIC
    );
END ENTITY Tetris_FSM;

ARCHITECTURE rtl OF Tetris_FSM IS

    CONSTANT C_NORMAL_LIMIT : INTEGER := 25_000_000 - 1;
    CONSTANT C_FAST_LIMIT   : INTEGER :=  2_500_000 - 1;
    
    SIGNAL limit_normal     : unsigned(25 DOWNTO 0);
    SIGNAL limit_fast       : unsigned(25 DOWNTO 0);

    TYPE t_game_state IS (s_SPAWN, s_MOVIENDO, s_ESPERANDO_CAIDA, s_LOCKING, s_CHECK_LINES, s_CLEARING_LINES, s_PAUSA);
    SIGNAL current_state, next_state : t_game_state;
    
    SIGNAL pos_x_reg, pos_x_next : uint04;
    SIGNAL pos_y_reg, pos_y_next : uint05;
    SIGNAL rot_reg, rot_next     : uint02;
    SIGNAL shape_reg, shape_next : uint03;
    SIGNAL wait_counter_reg, wait_counter_next : unsigned(25 DOWNTO 0);

BEGIN

    limit_normal <= to_unsigned(C_NORMAL_LIMIT, 26);
    limit_fast   <= to_unsigned(C_FAST_LIMIT, 26);
    
    pos_x_int    <= Uns2Int(pos_x_reg);
    pos_y_int    <= Uns2Int(pos_y_reg);
    shape_actual <= shape_reg;
    rot_actual   <= rot_reg;
    
    generate_pulse <= '1' WHEN current_state = s_SPAWN ELSE '0';

    STATE_REGISTERS : PROCESS (clk, rst)
    BEGIN
        IF rst = '1' THEN
            current_state    <= s_SPAWN;
            pos_x_reg        <= "0100"; 
            pos_y_reg        <= "00000";
            rot_reg          <= "00";
            shape_reg        <= "001";
            wait_counter_reg <= (OTHERS => '0');
        ELSIF rising_edge(clk) THEN
            current_state    <= next_state;
            pos_x_reg        <= pos_x_next;
            pos_y_reg        <= pos_y_next;
            rot_reg          <= rot_next;
            shape_reg        <= shape_next;
            wait_counter_reg <= wait_counter_next;
        END IF;
    END PROCESS STATE_REGISTERS;

    COMBINATIONAL_BRAIN : PROCESS (current_state, wait_counter_reg, 
                                   pos_x_reg, pos_y_reg, rot_reg, shape_reg,
                                   pulse_der, pulse_izq, pulse_rot, pulse_pause, 
                                   fast_mode, collision_abajo, collision_der, collision_izq,
                                   pieza_coords, limit_normal, limit_fast,
                                   random_shape, lines_full, ena_mat_clear)
                                   
        VARIABLE v_ena_mat : STD_LOGIC_VECTOR((MATRIX_ROWS * MATRIX_COLS) - 1 DOWNTO 0);
        VARIABLE idx0, idx1, idx2, idx3 : INTEGER;
        VARIABLE current_limit : unsigned(25 DOWNTO 0);
        
    BEGIN
        
        CASE current_state IS
        
            WHEN s_SPAWN =>
                pos_x_next        <= "0100";
                pos_y_next        <= "00000";
                rot_next          <= "00";
                shape_next        <= random_shape;
                wait_counter_next <= (OTHERS => '0');
                ena_mat_next      <= (OTHERS => '0');
                data_in_next      <= "000";
                next_state        <= s_MOVIENDO;

            WHEN s_MOVIENDO =>
                pos_x_next        <= pos_x_reg;
                pos_y_next        <= pos_y_reg;
                rot_next          <= rot_reg;
                
                IF pulse_der = '1' AND collision_der = '0' THEN
                    pos_x_next <= STD_LOGIC_VECTOR(unsigned(pos_x_reg) + 1);
                ELSIF pulse_izq = '1' AND collision_izq = '0' THEN
                    pos_x_next <= STD_LOGIC_VECTOR(unsigned(pos_x_reg) - 1);
                END IF;
                
                IF pulse_rot = '1' THEN
                    rot_next <= STD_LOGIC_VECTOR(unsigned(rot_reg) + 1);
                END IF;
                
                shape_next        <= shape_reg;
                wait_counter_next <= wait_counter_reg;
                ena_mat_next      <= (OTHERS => '0');
                data_in_next      <= "000"; 
                
                IF pulse_pause = '1' THEN
                    next_state <= s_PAUSA;
                ELSE
                    next_state <= s_ESPERANDO_CAIDA;
                END IF;

            WHEN s_ESPERANDO_CAIDA =>
                pos_x_next        <= pos_x_reg;
                pos_y_next        <= pos_y_reg;
                rot_next          <= rot_reg;
                shape_next        <= shape_reg;
                wait_counter_next <= wait_counter_reg;
                ena_mat_next      <= (OTHERS => '0');
                data_in_next      <= "000";
                next_state        <= s_ESPERANDO_CAIDA;

                IF fast_mode = '1' THEN
                    current_limit := limit_fast;
                ELSE
                    current_limit := limit_normal;
                END IF;

                IF (pulse_der='1' OR pulse_izq='1' OR pulse_rot='1' OR pulse_pause='1') THEN
                    next_state <= s_MOVIENDO;
                
                ELSIF wait_counter_reg < current_limit THEN
                    wait_counter_next <= wait_counter_reg + 1;
                ELSE
                    wait_counter_next <= (OTHERS => '0');
                    IF collision_abajo = '1' THEN
                        next_state <= s_LOCKING;
                    ELSE
                        pos_y_next <= STD_LOGIC_VECTOR(unsigned(pos_y_reg) + 1);
                        next_state <= s_MOVIENDO;
                    END IF;
                END IF;

            WHEN s_PAUSA =>
                pos_x_next        <= pos_x_reg;
                pos_y_next        <= pos_y_reg;
                rot_next          <= rot_reg;
                shape_next        <= shape_reg;
                wait_counter_next <= wait_counter_reg;
                ena_mat_next      <= (OTHERS => '0');
                data_in_next      <= "000";
                
                IF pulse_pause = '1' THEN
                    next_state <= s_MOVIENDO;
                ELSE
                    next_state <= s_PAUSA;
                END IF;

            WHEN s_LOCKING =>
                v_ena_mat := (OTHERS => '0');
                
                IF (pieza_coords(0).y < MATRIX_ROWS AND pieza_coords(0).x < MATRIX_COLS) THEN
                    idx0 := (pieza_coords(0).y * MATRIX_COLS) + pieza_coords(0).x;
                    v_ena_mat(idx0) := '1';
                END IF;
                IF (pieza_coords(1).y < MATRIX_ROWS AND pieza_coords(1).x < MATRIX_COLS) THEN
                    idx1 := (pieza_coords(1).y * MATRIX_COLS) + pieza_coords(1).x;
                    v_ena_mat(idx1) := '1';
                END IF;
                IF (pieza_coords(2).y < MATRIX_ROWS AND pieza_coords(2).x < MATRIX_COLS) THEN
                    idx2 := (pieza_coords(2).y * MATRIX_COLS) + pieza_coords(2).x;
                    v_ena_mat(idx2) := '1';
                END IF;
                IF (pieza_coords(3).y < MATRIX_ROWS AND pieza_coords(3).x < MATRIX_COLS) THEN
                    idx3 := (pieza_coords(3).y * MATRIX_COLS) + pieza_coords(3).x;
                    v_ena_mat(idx3) := '1';
                END IF;
                
                ena_mat_next      <= v_ena_mat;
                data_in_next      <= shape_reg;
                pos_x_next        <= pos_x_reg;
                pos_y_next        <= pos_y_reg;
                rot_next          <= rot_reg;
                shape_next        <= shape_reg;
                wait_counter_next <= (OTHERS => '0');
                next_state        <= s_CHECK_LINES;

            WHEN s_CHECK_LINES =>
                pos_x_next        <= pos_x_reg;
                pos_y_next        <= pos_y_reg;
                rot_next          <= rot_reg;
                shape_next        <= shape_reg;
                wait_counter_next <= wait_counter_reg;
                ena_mat_next      <= (OTHERS => '0');
                data_in_next      <= "000";
                
                -- Verifica si hay líneas llenas (vector)
                IF lines_full = (lines_full'RANGE => '0') THEN
                    next_state <= s_SPAWN;
                ELSE
                    next_state <= s_CLEARING_LINES;
                END IF;

            WHEN s_CLEARING_LINES =>
                pos_x_next        <= pos_x_reg;
                pos_y_next        <= pos_y_reg;
                rot_next          <= rot_reg;
                shape_next        <= shape_reg;
                wait_counter_next <= (OTHERS => '0');
                
                -- Borra las líneas
                ena_mat_next      <= ena_mat_clear;
                data_in_next      <= "000";
                
                next_state        <= s_SPAWN;
                
            WHEN OTHERS =>
                pos_x_next        <= "0100";
                pos_y_next        <= "00000";
                rot_next          <= "00";
                shape_next        <= "001";
                wait_counter_next <= (OTHERS => '0');
                ena_mat_next      <= (OTHERS => '0');
                data_in_next      <= "000";
                next_state        <= s_SPAWN;

        END CASE;
    END PROCESS COMBINATIONAL_BRAIN;
    
END ARCHITECTURE rtl;