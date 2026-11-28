library IEEE;
use IEEE.std_logic_1164.all;
use IEEE.numeric_std.all;

library work;
use work.nand_gate;



entity not_gate is
  port (
    i: in std_logic;
    o: out std_logic
  );
end entity not_gate;


architecture behaviour of not_gate is
  signal x: std_logic := '1';  
begin
  i_nand_gate: entity work.nand_gate
    port map(
      x => x,
      y => i,
      o => o
    );
end architecture behaviour;
