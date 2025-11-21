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

entity PiecePositioner is
  port (
    shape_sel : in  std_logic_vector(2 downto 0);
    rot_sel   : in  std_logic_vector(1 downto 0);
    pos_x     : in  integer range 0 to 9;   -- columna base
    pos_y     : in  integer range 0 to 19;  -- fila base
    coords_abs : out TetrominoCoords        -- coordenadas absolutas
  );
end entity;

architecture rtl of PiecePositioner is
  signal rel_coords : TetrominoCoords;
begin

  -------------------------------------------------------------------
  -- Instancia directa del ShapeSelector
  -------------------------------------------------------------------
  ShapeSel_inst: entity work.ShapeSelector
    port map (
      shape_sel => shape_sel,
      rot_sel   => rot_sel,
      coords    => rel_coords,
      colorR    => open,
      colorG    => open,
      colorB    => open
    );

  -------------------------------------------------------------------
  -- Cálculo de coordenadas absolutas
  -------------------------------------------------------------------
  coords_abs(0).x <= pos_x + rel_coords(0).x;
  coords_abs(0).y <= pos_y + rel_coords(0).y;

  coords_abs(1).x <= pos_x + rel_coords(1).x;
  coords_abs(1).y <= pos_y + rel_coords(1).y;

  coords_abs(2).x <= pos_x + rel_coords(2).x;
  coords_abs(2).y <= pos_y + rel_coords(2).y;

  coords_abs(3).x <= pos_x + rel_coords(3).x;
  coords_abs(3).y <= pos_y + rel_coords(3).y;

end architecture;

