LIBRARY IEEE;
USE IEEE.STD_LOGIC_1164.ALL;
USE IEEE.NUMERIC_STD.ALL;
USE WORK.BasicPackage.ALL;

ENTITY LineasTotales IS
	PORT(	Act_lines	: IN  uint03;
			Ant_lines 	: IN  uint12;
			Act_level  	: IN  uint02;
			Tot_lines	: OUT uint12;
			Cmp_level	: OUT uint01;
			Dig0Lv		: OUT uint04;
			Dig1Lv		: OUT uint04);
END ENTITY LineasTotales;

ARCHITECTURE behavioral OF LineasTotales IS
	SIGNAL Tot_tmp   : UNSIGNED(11 DOWNTO 0);
	SIGNAL tmp		  : UNSIGNED(11 DOWNTO 0);
   SIGNAL Level_tmp : uint02;
BEGIN

	tmp <= "000000000" & unsigned(Act_lines);
   Tot_tmp <= unsigned(Ant_lines) + unsigned(tmp);
   Tot_lines <= STD_LOGIC_VECTOR(Tot_tmp);
   Level_tmp <= "00" WHEN Tot_tmp < 10 ELSE
                "01" WHEN Tot_tmp < 20 ELSE  
                "10";
    
	Cmp_level <= '1' WHEN (Act_level = "00" AND Tot_tmp >= 10) OR
                         (Act_level = "01" AND Tot_tmp >= 20) OR
                         (Act_level = "10" AND Tot_tmp >= 30) ELSE
                '0';
					 
	Dig1Lv <= Int2Slv((to_integer(unsigned(Level_tmp)) / 10) MOD 10, 4);
   Dig0Lv <= Int2Slv(to_integer(unsigned(Level_tmp)) MOD 10, 4);
	
END ARCHITECTURE behavioral;