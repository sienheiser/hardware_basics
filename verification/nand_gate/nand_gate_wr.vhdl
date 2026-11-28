library IEEE;
use IEEE.std_logic_1164.all;
use IEEE.numeric_std.all;

library work;
use work.all;

entity nand_gate_wr is
  port (
    clk: in std_logic; 
    x  : in std_logic;
    y  : in std_logic;
    o  : out std_logic
  );
end entity nand_gate_wr;


architecture rtl of nand_gate_wr is
 
begin
  i_nand_gate: entity work.nand_gate
  port map(
    x => x,
    y => y,
    o => o
  );
end architecture rtl;
