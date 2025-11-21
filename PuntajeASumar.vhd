LIBRARY IEEE;
USE IEEE.STD_LOGIC_1164.ALL;
USE IEEE.NUMERIC_STD.ALL;
USE WORK.BasicPackage.ALL;

ENTITY PuntajeASumar IS
	PORT(	Act_lev		 	 : IN  uint02;
			Cant_lin			 : IN  uint03;
			Punt_a_sum		 : OUT uint12);
			
END ENTITY PuntajeASumar;

ARCHITECTURE behavioral OF PuntajeASumar IS
	SIGNAL Punt_temp : uint12;
	SIGNAL selector : uint05;
BEGIN

	selector <= STD_LOGIC_VECTOR(Act_lev) & STD_LOGIC_VECTOR(Cant_lin);
    
	WITH (selector) SELECT
		Punt_temp <= 
		
			-- NIVEL 0 (00)
         Int2Slv(  0, 12) WHEN "00000",  -- 0 líneas: 0 puntos
         Int2Slv(  4, 12) WHEN "00001",  -- 1 línea: 40 puntos
         Int2Slv( 10, 12) WHEN "00010",  -- 2 líneas: 100 puntos
         Int2Slv( 30, 12) WHEN "00011",  -- 3 líneas: 300 puntos
         Int2Slv(120, 12) WHEN "00100",  -- 4 líneas: 1200 puntos
            
         -- NIVEL 1 (01)  
         Int2Slv(  8, 12) WHEN "01001",  -- 1 línea: 80 puntos
         Int2Slv( 20, 12) WHEN "01010",  -- 2 líneas: 200 puntos
         Int2Slv( 60, 12) WHEN "01011",  -- 3 líneas: 600 puntos
         Int2Slv(240, 12) WHEN "01100",  -- 4 líneas: 2400 puntos
         
         -- NIVEL 2 (10)
         Int2Slv( 12, 12) WHEN "10001",  -- 1 línea: 120 puntos
         Int2Slv( 30, 12) WHEN "10010",  -- 2 líneas: 300 puntos
         Int2Slv( 90, 12) WHEN "10011",  -- 3 líneas: 900 puntos
         Int2Slv(360, 12) WHEN "10100",  -- 4 líneas: 3600 puntos
         
         Int2Slv(  0, 12) WHEN OTHERS;       -- Cualquier otra combinación: 0 puntos
			
		Punt_a_sum <= STD_LOGIC_VECTOR(Punt_temp);

END ARCHITECTURE behavioral;