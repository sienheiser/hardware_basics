library IEEE;
use IEEE.std_logic_1164.all;
use IEEE.numeric_std.all;


entity nand_gate is
  port (
    x: in std_logic;
    y: in std_logic;
    o: out std_logic
  );
end entity nand_gate;


architecture behaviour of nand_gate is
  
begin
  o <= not (x and y);
end architecture behaviour;
