LIBRARY IEEE;
USE IEEE.STD_LOGIC_1164.ALL;
USE IEEE.NUMERIC_STD.ALL;

ENTITY Debouncing IS
    PORT(Clk      : IN  STD_LOGIC;
         Rst      : IN  STD_LOGIC;
         Btn_IN   : IN  STD_LOGIC;
         Btn_OUT  : OUT STD_LOGIC);
END Debouncing;

ARCHITECTURE Behavioral OF Debouncing IS
    CONSTANT DEBOUNCE_TIME : INTEGER := 1000000;

    TYPE State_type IS (IDLE, ESPERAR, PRESSED);
    SIGNAL State : State_type := IDLE;

    SIGNAL Counter : INTEGER RANGE 0 TO DEBOUNCE_TIME := 0;
    SIGNAL Btn_filtered : STD_LOGIC := '0';
BEGIN
    PROCESS(clk, rst)
    BEGIN
        IF Rst = '1' THEN
           State <= IDLE;
           Counter <= 0;
           Btn_filtered <= '0';
          
        ELSIF RISING_EDGE(Clk) THEN
            CASE State IS
                WHEN IDLE => Btn_filtered <= '0';
                    IF Btn_IN = '1' THEN
                        State <= ESPERAR;
                        Counter <= 0;
                    END IF;
                   
                WHEN ESPERAR => Counter <= Counter + 1;
                    IF Counter >= DEBOUNCE_TIME THEN
                        IF Btn_IN = '1' THEN
                           State <= PRESSED;
                        ELSE
                           State <= IDLE;
                        END IF;
                        Counter <= 0;
                    END IF;
                   
                WHEN PRESSED => Btn_filtered <= '1';
                    IF Btn_IN = '0' THEN
                        State <= ESPERAR;
                        Counter <= 0;
                    END IF;
            END CASE;
        END IF;
    END PROCESS;
    
    Btn_OUT <= Btn_filtered;
END Behavioral;