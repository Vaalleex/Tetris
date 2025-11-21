LIBRARY IEEE;
USE ieee.std_logic_1164.all;
USE ieee.numeric_std.all;
---------------------------------------
ENTITY univ_bin_counter IS
	GENERIC (	N         : INTEGER    := 28);
	PORT    ( 	clk       : IN   STD_LOGIC;
					rst       : IN   STD_LOGIC;
					ena       : IN   STD_LOGIC;
					up_down   : IN   STD_LOGIC;
					load      : IN   STD_LOGIC;
					data_in   : IN   STD_LOGIC_VECTOR(N-1 DOWNTO 0);
					syn_clr   : IN   STD_LOGIC;
					max_ctrl  : IN   STD_LOGIC_VECTOR(N-1 DOWNTO 0);
					max_tick  : OUT  STD_LOGIC;
					counter   : OUT  STD_LOGIC_VECTOR(N-1 DOWNTO 0));
END ENTITY;

ARCHITECTURE  rtl OF univ_bin_counter IS    
	CONSTANT all_zeros   : STD_LOGIC_VECTOR(N-1 DOWNTO 0) := (OTHERS => '0');
	SIGNAL   count_s     : UNSIGNED(N-1 DOWNTO 0);
	SIGNAL   count_next  : UNSIGNED(N-1 DOWNTO 0);
	SIGNAL   max_reg     : UNSIGNED(N-1 DOWNTO 0);
BEGIN 

	PROCESS(clk, rst)
	BEGIN
		IF(rst = '1') THEN
			max_reg <= (OTHERS => '0');
		ELSIF (rising_edge(clk)) THEN
			IF (ena = '1') THEN
				max_reg <= unsigned(max_ctrl);
			END IF;
		END IF;
	END PROCESS;

	count_next <= 
		unsigned(data_in) WHEN (load = '1' AND ena = '1') ELSE
		unsigned(all_zeros) WHEN (syn_clr = '1' AND ena = '1') ELSE
		unsigned(all_zeros) WHEN (ena = '1' AND up_down = '1' AND count_s = max_reg) ELSE
		(count_s + 1) WHEN (ena = '1' AND up_down = '1') ELSE
		max_reg WHEN (ena = '1' AND up_down = '0' AND count_s = unsigned(all_zeros)) ELSE
		(count_s - 1) WHEN (ena = '1' AND up_down = '0') ELSE
		count_s;

   PROCESS(clk, rst)
		VARIABLE temp : UNSIGNED(N-1 DOWNTO 0);
	BEGIN 
		IF(rst = '1') THEN 
			temp := (OTHERS => '0');
		ELSIF (rising_edge(clk)) THEN 
			IF (ena = '1') THEN 
				temp := count_next;
			END IF;
		END IF;
		counter <= STD_LOGIC_VECTOR(temp);
		count_s <= temp;
	END PROCESS;

   max_tick <= '1' WHEN (count_s = max_reg AND ena = '1') ELSE '0';
        
END ARCHITECTURE;