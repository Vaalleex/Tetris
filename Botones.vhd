LIBRARY IEEE;
USE IEEE.STD_LOGIC_1164.ALL;

ENTITY Botones IS
    PORT (Clk     : IN  STD_LOGIC;
          Btn_IN  : IN  STD_LOGIC_VECTOR (5 DOWNTO 0);
          LED_PIN : OUT STD_LOGIC_VECTOR (5 DOWNTO 0));
END Botones;

ARCHITECTURE Structural OF Botones IS
    SIGNAL Btn_filtered : STD_LOGIC_VECTOR (5 DOWNTO 0);
	 SIGNAL Rst          : STD_LOGIC := '0';
BEGIN
    Btn1: ENTITY WORK.Debouncing
    PORT MAP (Clk     => Clk,
              Rst     => Rst,
              Btn_IN  => Btn_IN(0),
              Btn_OUT => Btn_filtered(0));
	 LED_PIN(0) <= Btn_filtered(0);
	 
	 Btn2: ENTITY WORK.Debouncing
    PORT MAP (Clk     => Clk,
              Rst     => Rst,
              Btn_IN  => Btn_IN(1),
              Btn_OUT => Btn_filtered(1));
	 LED_PIN(1) <= Btn_filtered(1);
				  
	 Btn3: ENTITY WORK.Debouncing
    PORT MAP (Clk     => Clk,
              Rst     => Rst,
              Btn_IN  => Btn_IN(2),
              Btn_OUT => Btn_filtered(2));
	 LED_PIN(2) <= Btn_filtered(2);
	          
	 Btn4: ENTITY WORK.Debouncing
    PORT MAP (Clk     => Clk,
              Rst     => Rst,
              Btn_IN  => Btn_IN(3),
              Btn_OUT => Btn_filtered(3));
	 LED_PIN(3) <= Btn_filtered(3);
	          
	 Btn5: ENTITY WORK.Debouncing
    PORT MAP (Clk     => Clk,
              Rst     => Rst,
              Btn_IN  => Btn_IN(4),
              Btn_OUT => Btn_filtered(4));
	 LED_PIN(4) <= Btn_filtered(4);
	 
	 Btn6: ENTITY WORK.Debouncing
    PORT MAP (Clk     => Clk,
              Rst     => Rst,
              Btn_IN  => Btn_IN(5),
              Btn_OUT => Btn_filtered(5));
	 LED_PIN(5) <= Btn_filtered(5);
END Structural;