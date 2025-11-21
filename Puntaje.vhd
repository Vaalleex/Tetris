LIBRARY IEEE;
USE IEEE.STD_LOGIC_1164.ALL;
USE IEEE.NUMERIC_STD.ALL;
USE WORK.BasicPackage.ALL;

ENTITY Puntaje IS
	PORT(	Act_levP  : IN  uint02;
			Cant_linP : IN  uint03;
			Ant_punt  : IN  uint12;
			Tot_punt  : OUT uint12;
			Dig3 		 : OUT uint04;
			Dig2 		 : OUT uint04;
			Dig1 		 : OUT uint04;
			Dig0 		 : OUT uint04);
			
END ENTITY Puntaje;

ARCHITECTURE behavioral OF Puntaje IS  
	SIGNAL Punt_a_sumP : uint12;
   SIGNAL Punt_ac 		 : UNSIGNED(11 DOWNTO 0);
BEGIN

	CALCULADOR: ENTITY work.PuntajeASumar 
		PORT MAP(	Act_lev => Act_levP,
						Cant_lin => Cant_linP,
						Punt_a_sum => Punt_a_sumP);
		  
	Punt_ac <= unsigned(Ant_punt) + unsigned(Punt_a_sumP);
    
	Tot_punt <= STD_LOGIC_VECTOR(Punt_ac);
    
	Dig3 <= Int2Slv((to_integer(Punt_ac) / 1000) MOD 10, 4);
	Dig2 <= Int2Slv((to_integer(Punt_ac) / 100) MOD 10, 4);
	Dig1 <= Int2Slv((to_integer(Punt_ac) / 10) MOD 10, 4);
	Dig0 <= Int2Slv(to_integer(Punt_ac) MOD 10, 4);

END ARCHITECTURE behavioral;