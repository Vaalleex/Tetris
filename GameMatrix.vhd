LIBRARY IEEE;
USE IEEE.STD_LOGIC_1164.ALL;

ENTITY GameMatrix IS
    GENERIC (
        ROWS : INTEGER := 20;
        COLS : INTEGER := 10;
        BITS : INTEGER := 3
    );
    PORT (
        clk        : IN  STD_LOGIC;
        rst        : IN  STD_LOGIC;
        ena_mat    : IN  STD_LOGIC_VECTOR((ROWS*COLS)-1 DOWNTO 0);  
        data_in    : IN  STD_LOGIC_VECTOR(BITS-1 DOWNTO 0);     
        matrix_out : OUT STD_LOGIC_VECTOR((ROWS*COLS*BITS)-1 DOWNTO 0)	
    );
END ENTITY;

ARCHITECTURE rtl OF GameMatrix IS

    COMPONENT my_dff IS
        PORT (
            clk : IN  STD_LOGIC;
            rst : IN  STD_LOGIC;
            ena : IN  STD_LOGIC;
            d   : IN  STD_LOGIC_VECTOR(2 DOWNTO 0);
            q   : OUT STD_LOGIC_VECTOR(2 DOWNTO 0)
        );
    END COMPONENT;

    SIGNAL matrix_flat : STD_LOGIC_VECTOR((ROWS*COLS*BITS)-1 DOWNTO 0);

BEGIN


    gen_cells: FOR idx IN 0 TO (ROWS*COLS)-1 GENERATE
        cell_inst: my_dff
            PORT MAP (
                clk => clk,
                rst => rst,
                ena => ena_mat(idx),
                d   => data_in,
                q   => matrix_flat((idx+1)*BITS-1 DOWNTO idx*BITS)
            );
    END GENERATE;

    matrix_out <= matrix_flat;

END ARCHITECTURE;
