LIBRARY IEEE;
USE IEEE.STD_LOGIC_1164.ALL;
USE IEEE.NUMERIC_STD.ALL;
USE WORK.BasicPackage.ALL;

ENTITY LFSR_Shape_Gen IS
    PORT (
        CLK          : IN  uint01;
        RST          : IN  uint01;
        gen          : IN  STD_LOGIC; 
        shape_code   : OUT uint03      
    );
END ENTITY LFSR_Shape_Gen;

ARCHITECTURE rtl OF LFSR_Shape_Gen IS

    SIGNAL lfsr_reg   : STD_LOGIC_VECTOR(2 DOWNTO 0); 
    SIGNAL lfsr_next  : STD_LOGIC_VECTOR(2 DOWNTO 0);
    SIGNAL feedback_bit : STD_LOGIC;
    
    SIGNAL output_reg : STD_LOGIC_VECTOR(2 DOWNTO 0);

BEGIN

    feedback_bit <= lfsr_reg(1) XOR lfsr_reg(0);
    lfsr_next(2) <= feedback_bit;
    lfsr_next(1) <= lfsr_reg(2);
    lfsr_next(0) <= lfsr_reg(1);


    -- ==========================================================
    -- LÓGICA SECUENCIAL (Ambos registros en un PROCESS)
    -- ==========================================================
    LFSR_PROCESS : PROCESS (CLK, RST)
    BEGIN
        IF RST = '1' THEN
            lfsr_reg   <= "001"; 
            output_reg <= "001"; 
            
        ELSIF rising_edge(CLK) THEN
            lfsr_reg <= lfsr_next;
            
            IF gen = '1' THEN
                IF lfsr_next = "000" THEN
                    output_reg <= "001";
                ELSE
                    output_reg <= lfsr_next;
                END IF;
            END IF;
            
        END IF;
    END PROCESS LFSR_PROCESS;

    shape_code <= output_reg; 
    
END ARCHITECTURE rtl;