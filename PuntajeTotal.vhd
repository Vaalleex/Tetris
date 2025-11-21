LIBRARY IEEE;
USE IEEE.STD_LOGIC_1164.ALL;
USE IEEE.NUMERIC_STD.ALL;
USE WORK.BasicPackage.ALL;

ENTITY PuntajeTotal IS
	PORT(	Ini_level  : IN  uint02;
			Cmp_ln_vec : IN  uint20;
			Ant_puntT  : IN  uint12;
			Ant_linesT : IN  uint12;
			Ant_levelT : IN  uint02;
			Tot_puntT  : OUT uint12;
			Tot_linesT : OUT uint12;
			Cmp_levelT : OUT uint01;
			Dig0LvT    : OUT uint04;
			Dig1LvT	  : OUT uint04;
			Dig3P, Dig2P, Dig1P, Dig0P : OUT uint04;
			Dig3L, Dig2L, Dig1L, Dig0L : OUT uint04);
END ENTITY PuntajeTotal;

ARCHITECTURE behavioral OF PuntajeTotal IS 
	SIGNAL Cant_linT : uint03;
	SIGNAL Tot_lines_tmp : uint12;
BEGIN
    
	CONTADOR: ENTITY work.CONTADOR_LINEAS 
		PORT MAP(	lineas_vector   => Cmp_ln_vec,
						cantidad_lineas => Cant_linT);
    
	PUNTAJE: ENTITY work.Puntaje 
		PORT MAP(	Act_levP => Ant_levelT,
						Cant_linP => Cant_linT,
						Ant_punt => Ant_puntT,
						Tot_punt => Tot_puntT,
						Dig3 => Dig3P,
						Dig2 => Dig2P, 
						Dig1 => Dig1P,
						Dig0 => Dig0P);
    
	LINEAS: ENTITY work.LineasTotales
		PORT MAP(	Act_lines => Cant_linT,
						Ant_lines => Ant_linesT,
						Act_level => Ant_levelT,
						Tot_lines => Tot_lines_tmp,
						Cmp_level => Cmp_levelT,
						Dig0Lv	 => Dig0LvT,
						Dig1Lv    => Dig1LvT);
    
	Tot_linesT <= Tot_lines_tmp;
    
	Dig3L <= Int2Slv((to_integer(unsigned(Tot_lines_tmp)) / 1000) MOD 10, 4);
   Dig2L <= Int2Slv((to_integer(unsigned(Tot_lines_tmp)) / 100) MOD 10, 4);
   Dig1L <= Int2Slv((to_integer(unsigned(Tot_lines_tmp)) / 10) MOD 10, 4);
   Dig0L <= Int2Slv(to_integer(unsigned(Tot_lines_tmp)) MOD 10, 4);

END ARCHITECTURE behavioral;