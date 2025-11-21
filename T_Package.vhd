library ieee; use ieee.std_logic_1164.all; 
use work.BasicPackage.all;
 package T_Package is 

 ----------------------------------------------------------------- 
 -- Rotaciones de la pieza I
 ----------------------------------------------------------------- 
 -- ROT0: vertical 
constant T_ROT0 : TetrominoCoords := ( 
(x => 0, y => 1), 
(x => 1, y => 1), 
(x => 1, y => 0), 
(x => 2, y => 1) ); 
-- ROT1: horizontal 
constant T_ROT1 : TetrominoCoords := ( 
(x => 1, y => 0), 
(x => 1, y => 1), 
(x => 1, y => 2), 
(x => 2, y => 1) ); 
-- ROT2: vertical desplazada a la izquierda 
constant T_ROT2 : TetrominoCoords := ( 
(x => 0, y => 1), 
(x => 1, y => 1), 
(x => 2, y => 1), 
(x => 1, y => 2) );
 -- ROT3: horizontal desplazada arriba
constant T_ROT3 : TetrominoCoords := ( 
(x => 1, y => 0), 
(x => 1, y => 1), 
(x => 1, y => 2), 
(x => 0, y => 1) ); 
-----------------------------------------------------------------
CONSTANT CianSqrR : ImageMatrix(0 TO 24, 0 TO 24) := (
( x"0" , x"B" , x"B" , x"B" , x"B" , x"B" , x"B" , x"B" , x"B" , x"B" , x"B" , x"B" , x"B" , x"B" , x"B" , x"B" , x"B" , x"B" , x"B" , x"B" , x"B" , x"B" , x"B" , x"B" , x"B" ),
( x"0" , x"0" , x"B" , x"B" , x"B" , x"B" , x"B" , x"B" , x"B" , x"B" , x"B" , x"B" , x"B" , x"B" , x"B" , x"B" , x"B" , x"B" , x"B" , x"B" , x"B" , x"B" , x"B" , x"B" , x"0" ),
( x"0" , x"0" , x"0" , x"B" , x"B" , x"B" , x"B" , x"B" , x"B" , x"B" , x"B" , x"B" , x"B" , x"B" , x"B" , x"B" , x"B" , x"B" , x"B" , x"B" , x"B" , x"B" , x"B" , x"0" , x"0" ),
( x"0" , x"0" , x"0" , x"0" , x"B" , x"B" , x"B" , x"B" , x"B" , x"B" , x"B" , x"B" , x"B" , x"B" , x"B" , x"B" , x"B" , x"B" , x"B" , x"B" , x"B" , x"B" , x"0" , x"0" , x"0" ),
( x"0" , x"0" , x"0" , x"0" , x"0" , x"B" , x"B" , x"B" , x"B" , x"B" , x"B" , x"B" , x"B" , x"B" , x"B" , x"B" , x"B" , x"B" , x"B" , x"B" , x"B" , x"0" , x"0" , x"0" , x"0" ),
( x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" ),
( x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" ),
( x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" ),
( x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" ),
( x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" ),
( x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" ),
( x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" ),
( x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" ),
( x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" ),
( x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" ),
( x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" ),
( x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" ),
( x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" ),
( x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" ),
( x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" ),
( x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" ),
( x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" ),
( x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" ),
( x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" ),
( x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" , x"0" ));

CONSTANT CianSqrG : ImageMatrix(0 TO 24, 0 TO 24) := (
( x"F" , x"B" , x"B" , x"B" , x"B" , x"B" , x"B" , x"B" , x"B" , x"B" , x"B" , x"B" , x"B" , x"B" , x"B" , x"B" , x"B" , x"B" , x"B" , x"B" , x"B" , x"B" , x"B" , x"B" , x"B" ),
( x"F" , x"F" , x"B" , x"B" , x"B" , x"B" , x"B" , x"B" , x"B" , x"B" , x"B" , x"B" , x"B" , x"B" , x"B" , x"B" , x"B" , x"B" , x"B" , x"B" , x"B" , x"B" , x"B" , x"B" , x"F" ),
( x"F" , x"F" , x"F" , x"B" , x"B" , x"B" , x"B" , x"B" , x"B" , x"B" , x"B" , x"B" , x"B" , x"B" , x"B" , x"B" , x"B" , x"B" , x"B" , x"B" , x"B" , x"B" , x"B" , x"F" , x"F" ),
( x"F" , x"F" , x"F" , x"F" , x"B" , x"B" , x"B" , x"B" , x"B" , x"B" , x"B" , x"B" , x"B" , x"B" , x"B" , x"B" , x"B" , x"B" , x"B" , x"B" , x"B" , x"B" , x"F" , x"F" , x"F" ),
( x"F" , x"F" , x"F" , x"F" , x"F" , x"B" , x"B" , x"B" , x"B" , x"B" , x"B" , x"B" , x"B" , x"B" , x"B" , x"B" , x"B" , x"B" , x"B" , x"B" , x"B" , x"F" , x"F" , x"F" , x"F" ),
( x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" ),
( x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" ),
( x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" ),
( x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" ),
( x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" ),
( x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" ),
( x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" ),
( x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" ),
( x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" ),
( x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" ),
( x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" ),
( x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" ),
( x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" ),
( x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" ),
( x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" ),
( x"F" , x"F" , x"F" , x"F" , x"F" , x"8" , x"8" , x"8" , x"8" , x"8" , x"8" , x"8" , x"8" , x"8" , x"8" , x"8" , x"8" , x"8" , x"8" , x"8" , x"8" , x"F" , x"F" , x"F" , x"F" ),
( x"F" , x"F" , x"F" , x"F" , x"8" , x"8" , x"8" , x"8" , x"8" , x"8" , x"8" , x"8" , x"8" , x"8" , x"8" , x"8" , x"8" , x"8" , x"8" , x"8" , x"8" , x"8" , x"F" , x"F" , x"F" ),
( x"F" , x"F" , x"F" , x"8" , x"8" , x"8" , x"8" , x"8" , x"8" , x"8" , x"8" , x"8" , x"8" , x"8" , x"8" , x"8" , x"8" , x"8" , x"8" , x"8" , x"8" , x"8" , x"8" , x"F" , x"F" ),
( x"F" , x"F" , x"8" , x"8" , x"8" , x"8" , x"8" , x"8" , x"8" , x"8" , x"8" , x"8" , x"8" , x"8" , x"8" , x"8" , x"8" , x"8" , x"8" , x"8" , x"8" , x"8" , x"8" , x"8" , x"F" ),
( x"F" , x"8" , x"8" , x"8" , x"8" , x"8" , x"8" , x"8" , x"8" , x"8" , x"8" , x"8" , x"8" , x"8" , x"8" , x"8" , x"8" , x"8" , x"8" , x"8" , x"8" , x"8" , x"8" , x"8" , x"8" ));

CONSTANT CianSqrB : ImageMatrix(0 TO 24, 0 TO 24) := (
( x"F" , x"B" , x"B" , x"B" , x"B" , x"B" , x"B" , x"B" , x"B" , x"B" , x"B" , x"B" , x"B" , x"B" , x"B" , x"B" , x"B" , x"B" , x"B" , x"B" , x"B" , x"B" , x"B" , x"B" , x"B" ),
( x"F" , x"F" , x"B" , x"B" , x"B" , x"B" , x"B" , x"B" , x"B" , x"B" , x"B" , x"B" , x"B" , x"B" , x"B" , x"B" , x"B" , x"B" , x"B" , x"B" , x"B" , x"B" , x"B" , x"B" , x"F" ),
( x"F" , x"F" , x"F" , x"B" , x"B" , x"B" , x"B" , x"B" , x"B" , x"B" , x"B" , x"B" , x"B" , x"B" , x"B" , x"B" , x"B" , x"B" , x"B" , x"B" , x"B" , x"B" , x"B" , x"F" , x"F" ),
( x"F" , x"F" , x"F" , x"F" , x"B" , x"B" , x"B" , x"B" , x"B" , x"B" , x"B" , x"B" , x"B" , x"B" , x"B" , x"B" , x"B" , x"B" , x"B" , x"B" , x"B" , x"B" , x"F" , x"F" , x"F" ),
( x"F" , x"F" , x"F" , x"F" , x"F" , x"B" , x"B" , x"B" , x"B" , x"B" , x"B" , x"B" , x"B" , x"B" , x"B" , x"B" , x"B" , x"B" , x"B" , x"B" , x"B" , x"F" , x"F" , x"F" , x"F" ),
( x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" ),
( x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" ),
( x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" ),
( x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" ),
( x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" ),
( x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" ),
( x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" ),
( x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" ),
( x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" ),
( x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" ),
( x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" ),
( x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" ),
( x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" ),
( x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" ),
( x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" , x"F" ),
( x"F" , x"F" , x"F" , x"F" , x"F" , x"8" , x"8" , x"8" , x"8" , x"8" , x"8" , x"8" , x"8" , x"8" , x"8" , x"8" , x"8" , x"8" , x"8" , x"8" , x"8" , x"F" , x"F" , x"F" , x"F" ),
( x"F" , x"F" , x"F" , x"F" , x"8" , x"8" , x"8" , x"8" , x"8" , x"8" , x"8" , x"8" , x"8" , x"8" , x"8" , x"8" , x"8" , x"8" , x"8" , x"8" , x"8" , x"8" , x"F" , x"F" , x"F" ),
( x"F" , x"F" , x"F" , x"8" , x"8" , x"8" , x"8" , x"8" , x"8" , x"8" , x"8" , x"8" , x"8" , x"8" , x"8" , x"8" , x"8" , x"8" , x"8" , x"8" , x"8" , x"8" , x"8" , x"F" , x"F" ),
( x"F" , x"F" , x"8" , x"8" , x"8" , x"8" , x"8" , x"8" , x"8" , x"8" , x"8" , x"8" , x"8" , x"8" , x"8" , x"8" , x"8" , x"8" , x"8" , x"8" , x"8" , x"8" , x"8" , x"8" , x"F" ),
( x"F" , x"8" , x"8" , x"8" , x"8" , x"8" , x"8" , x"8" , x"8" , x"8" , x"8" , x"8" , x"8" , x"8" , x"8" , x"8" , x"8" , x"8" , x"8" , x"8" , x"8" , x"8" , x"8" , x"8" , x"8" ));

END PACKAGE T_Package;
PACKAGE BODY T_Package IS
END PACKAGE BODY T_Package;