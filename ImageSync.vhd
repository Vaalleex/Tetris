LIBRARY IEEE;
USE IEEE.std_logic_1164.ALL;
USE IEEE.numeric_std.ALL;
USE WORK.BasicPackage.ALL;
USE WORK.VgaPackage.ALL;

ENTITY ImageSync IS
	PORT(	Reset : IN uint01;
			Syncclk: IN uint01;
			Hsync : OUT uint01;
			VSync : OUT uint01;
			VideoOn : OUT uint01;
			PixelX : OUT uint11;
			PixelY : OUT uint11);
END ENTITY ImageSync;

ARCHITECTURE MainArch OF ImageSync IS
	CONSTANT Zero : uint11 := (OTHERS => ('0'));
    
	SIGNAL VEnable : uint01;
	SIGNAL HCount : uint11;
	SIGNAL VCount : uint11;
	SIGNAL videoVon : uint01;
	SIGNAL videoHon : uint01;
	SIGNAL TmpvideoOn : uint01;
	SIGNAL TmpHsl : uint01;
	SIGNAL TmpHs2 : uint01;
	SIGNAL TmpVsl : uint01;
	SIGNAL TmpVs2 : uint01;

BEGIN
	TmpVideoOn <= VideoVon AND VideoHOn;
	VideoOn <= TmpVideoOn;
    
	videoHOn <= '1' WHEN (UNSIGNED(HCount) <= UNSIGNED(HTime.Display)) ELSE '0';
	videoVOn <= '1' WHEN (UNSIGNED(VCount) <= UNSIGNED(VTime.Display)) ELSE '0';
    
	WITH TmpVideoOn SELECT
		PixelX <= HCount WHEN '1',
					 Zero WHEN OTHERS;
    
	WITH TmpVideoOn SELECT
		PixelY <= VCount WHEN '1',
					 Zero WHEN OTHERS;

	TmpHsl <= '1' WHEN (UNSIGNED(HCount) <= UNSIGNED(HTime.FrontPorch)) ELSE '0';
	TmpHs2 <= '1' WHEN (UNSIGNED(HCount) > UNSIGNED(HTime.Retrace)) ELSE '0';
    
	TmpVsl <= '1' WHEN (UNSIGNED(VCount) <= UNSIGNED(VTime.FrontPorch)) ELSE '0';
	TmpVs2 <= '1' WHEN (UNSIGNED(VCount) > UNSIGNED(VTime.Retrace)) ELSE '0';
    
	HSync <= TmpHsl OR TmpHs2;
	VSync <= TmpVsl OR TmpVs2;

	HCounter : ENTITY WORK.univ_bin_counter
	GENERIC MAP (N => 11)
	PORT MAP (	clk => Syncclk,
					rst => Reset,
					ena => '1',
					up_down => '0',
					load => '0',
					data_in => (OTHERS => '0'),
					syn_clr => '0',
					max_ctrl => HTime.FullScan,
					max_tick => VEnable,
					counter => HCount);

	VCounter : ENTITY WORK.univ_bin_counter
	GENERIC MAP (N => 11)
	PORT MAP (	clk => Syncclk,
					rst => Reset,
					ena => VEnable,
					up_down => '1',
					load => '0',
					data_in => (OTHERS => '0'),
					syn_clr => '0',
					max_ctrl => VTime.FullScan,
					max_tick => OPEN,
					counter => VCount);

END MainArch;