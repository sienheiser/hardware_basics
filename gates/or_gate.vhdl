library IEEE;
use IEEE.std_logic_1164.all;
use IEEE.numeric_std.all;

library work;
use work.nand_gate;
use work.not_gate;

entity or_gate is
  port (
    x: in std_logic;
    y: in std_logic;
    o: out std_logic
  );
end entity or_gate;

architecture behaviour of or_gate is
  signal not_x: std_logic;
  signal not_y: std_logic;
begin
 
  i_not_x: entity work.not_gate
  port map (
    x => x,
    o => not_x
  );

  i_not_y: entity work.not_gate
  port map (
    x => y,
    o => not_y
  );

  i_nand_gate: entity work.nand_gate
  port map (
    x => not_x,
    y => not_y,
    o => o
  );
  
end architecture behaviour;
