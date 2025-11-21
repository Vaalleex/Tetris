LIBRARY IEEE;
USE IEEE.STD_LOGIC_1164.ALL;
USE IEEE.NUMERIC_STD.ALL;
USE WORK.BasicPackage.ALL; -- (Para uint01)

ENTITY Button_Processor IS
    PORT (
        CLK         : IN  uint01;
        RST         : IN  uint01;
        
        -- Botón físico (entrada "ruidosa" / larga)
        i_button_in : IN  STD_LOGIC;
        
        -- Pulso limpio (salida a la FSM)
        o_pulse_out : OUT STD_LOGIC
    );
END ENTITY Button_Processor;

ARCHITECTURE rtl OF Button_Processor IS

    -- Constantes de tiempo (puedes ajustarlas)
    -- (Valores para 50MHz)
    CONSTANT DAS_DELAY_LIMIT  : INTEGER := 10_000_000; -- Delay inicial (200ms)
    CONSTANT AUTO_SHIFT_LIMIT : INTEGER := 2_500_000;  -- Repetición rápida (50ms)
    
    -- Tipo de estados para el delay
    TYPE t_das_state IS (s_IDLE, s_FIRST_PRESS, s_DAS_WAIT, s_AUTO_SHIFT);
    SIGNAL current_state, next_state : t_das_state;
    
    -- Registros (Flip-Flops)
    SIGNAL counter_reg  : INTEGER RANGE 0 TO DAS_DELAY_LIMIT;
    SIGNAL button_sync  : STD_LOGIC_VECTOR(1 DOWNTO 0);
    
    -- Señales de cable
    SIGNAL counter_next : INTEGER RANGE 0 TO DAS_DELAY_LIMIT;
    SIGNAL pulse_out_next : STD_LOGIC;
    SIGNAL button_pressed : STD_LOGIC;

BEGIN

    -- ==========================================================
    -- 1. SINCRONIZADOR DE BOTÓN (Limpia la señal)
    -- ==========================================================
    Sync_Proc : PROCESS(CLK, RST)
    BEGIN
        IF RST = '1' THEN
            button_sync <= "00";
        ELSIF rising_edge(CLK) THEN
            button_sync(0) <= i_button_in;
            button_sync(1) <= button_sync(0);
        END IF;
    END PROCESS Sync_Proc;
    
    -- (La señal limpia)
    button_pressed <= button_sync(0);

    -- ==========================================================
    -- 2. REGISTROS DE LA FSM (Los Flip-Flops)
    -- ==========================================================
    FSM_Registers : PROCESS(CLK, RST)
    BEGIN
        IF RST = '1' THEN
            current_state <= s_IDLE;
            counter_reg   <= 0;
        ELSIF rising_edge(CLK) THEN
            current_state <= next_state;
            counter_reg   <= counter_next;
        END IF;
    END PROCESS FSM_Registers;
    
    -- La salida de pulso es síncrona
    o_pulse_out <= pulse_out_next;

    -- ==========================================================
    -- 3. LÓGICA DE ESTADO COMBINACIONAL (El Cerebro del DAS)
    -- ==========================================================
    FSM_Logic : PROCESS(current_state, counter_reg, button_pressed)
    BEGIN
        -- Valores por defecto (para evitar latches)
        next_state     <= current_state;
        counter_next   <= counter_reg;
        pulse_out_next <= '0';
        
        CASE current_state IS
        
            WHEN s_IDLE =>
                -- Esperando a que se presione el botón
                IF button_pressed = '1' THEN
                    next_state     <= s_FIRST_PRESS;
                    pulse_out_next <= '1'; -- ¡PRIMER PULSO! (El "Tap")
                    counter_next   <= 0;
                END IF;
                
            WHEN s_FIRST_PRESS =>
                -- Esperando a que suelte el botón O que pase el delay
                IF button_pressed = '0' THEN
                    next_state <= s_IDLE; -- Botón soltado
                ELSIF counter_reg < DAS_DELAY_LIMIT THEN
                    counter_next <= counter_reg + 1; -- Contando para el "delay"
                ELSE
                    next_state <= s_AUTO_SHIFT; -- Se cumplió el tiempo
                END IF;

            WHEN s_AUTO_SHIFT =>
                -- Enviando pulsos rápidos mientras esté presionado
                IF button_pressed = '0' THEN
                    next_state <= s_IDLE; -- Botón soltado
                ELSIF counter_reg < AUTO_SHIFT_LIMIT THEN
                    counter_next <= counter_reg + 1; -- Contando para el pulso rápido
                ELSE
                    pulse_out_next <= '1'; -- ¡PULSO RÁPIDO!
                    counter_next   <= 0;
                    next_state     <= s_AUTO_SHIFT; -- (Se queda aquí)
                END IF;
                
            WHEN OTHERS =>
                next_state <= s_IDLE;
        
        END CASE;
    END PROCESS FSM_Logic;

END ARCHITECTURE rtl;