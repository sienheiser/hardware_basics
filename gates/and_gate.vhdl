library IEEE;
use IEEE.std_logic_1164.all;
use IEEE.numeric_std.all;

library work;
use work.nand_gate;
use work.not_gate;


entity and_gate is
  port (
    x: in std_logic;
    y: in std_logic;
    o: out std_logic
  );
end entity and_gate;


architecture behaviour of and_gate is
  signal nand_o: std_logic; 
begin
  
  i_nand_gate: entity work.nand_gate
  port map(
    x => x,
    y => y,
    o => nand_o
  );

  i_not_gate: entity work.not_gate
  port map(
    i => nand_o,
    o => o
  );
  
  
end architecture behaviour;
