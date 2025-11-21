library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;


use work.BasicPackage.all;


use work.I_Package.all;
use work.O_Package.all;
use work.T_Package.all;
use work.L_Package.all;
use work.J_Package.all;
use work.S_Package.all;
use work.Z_Package.all;

entity ShapeSelector is
  port (
    shape_sel : in  std_logic_vector(2 downto 0);  
    rot_sel   : in  std_logic_vector(1 downto 0);
    coords    : out TetrominoCoords;               
    colorR    : out ImageMatrix(0 to 24, 0 to 24);
    colorG    : out ImageMatrix(0 to 24, 0 to 24); 
    colorB    : out ImageMatrix(0 to 24, 0 to 24)
  );
end entity ShapeSelector;

architecture comb of ShapeSelector is
  signal shape_code : std_logic_vector(4 downto 0);  
begin


  shape_code <= shape_sel & rot_sel;

  -------------------------------------------------------------------
  -- Selección de coordenadas (forma + rotación)
  -------------------------------------------------------------------
  with shape_code select
    coords <=
      -- PIEZA I (shape_sel = "001")
      I_ROT0 when "00100",
      I_ROT1 when "00101",
      I_ROT2 when "00110",
      I_ROT3 when "00111",

      -- PIEZA J (shape_sel = "010")
		
      J_ROT0 when "01000",
      J_ROT1 when "01001",
      J_ROT2 when "01010",
      J_ROT3 when "01011",      

      -- PIEZA L (shape_sel = "011")
      L_ROT0 when "01100",
      L_ROT1 when "01101",
      L_ROT2 when "01110",
      L_ROT3 when "01111",

      -- PIEZA O (shape_sel = "100")
      O_ROT0 when "10000",
      O_ROT1 when "10001",
      O_ROT2 when "10010",
      O_ROT3 when "10011",
		
      -- PIEZA S (shape_sel = "101")
      S_ROT0 when "10100",
      S_ROT1 when "10101",
      S_ROT2 when "10110",
      S_ROT3 when "10111",

      -- PIEZA T (shape_sel = "110")		
		T_ROT0 when "11000",
      T_ROT1 when "11001",
      T_ROT2 when "11010",
      T_ROT3 when "11011",

      -- PIEZA Z (shape_sel = "111")
      Z_ROT0 when "11100",
      Z_ROT1 when "11101",
      Z_ROT2 when "11110",
      Z_ROT3 when "11111",

      -- Valor por defecto (si no hay coincidencia)
      (others => (x => 0, y => 0)) when others;

  -------------------------------------------------------------------
  -- Selección de color por figura (sin depender de la rotación)
  -------------------------------------------------------------------
  with shape_sel select
    colorR <=  BlueSqrR  when "000",  -- I
               PurpleSqrR when "001", -- O
               CianSqrR   when "010", -- T
               RedSqrR    when "011", -- L
               OrangeSqrR when "100", -- J
               GreenSqrR  when "101", -- S
               GreySqrR   when "110", -- Z
               (others => (others => x"0")) when others;

  with shape_sel select
    colorG <= BlueSqrG  when "000",
               PurpleSqrG when "001",
               CianSqrG   when "010",
               RedSqrG    when "011",
               OrangeSqrG when "100",
               GreenSqrG  when "101",
               GreySqrG   when "110",
               (others => (others => x"0")) when others;

  with shape_sel select
    colorB <= BlueSqrB  when "000",
               PurpleSqrB when "001",
               CianSqrB   when "010",
               RedSqrB    when "011",
               OrangeSqrB when "100",
               GreenSqrB  when "101",
               GreySqrB   when "110",
               (others => (others => x"0")) when others;

end architecture comb;
