library IEEE;
use IEEE.std_logic_1164.all;
use IEEE.numeric_std.all;

library work;
use work.all;

entity not_gate_wr is
  port (
    clk: in std_logic; 
    i  : in std_logic;
    o  : out std_logic
  );
end entity not_gate_wr;


architecture rtl of not_gate_wr is
 
begin
  i_not_gate: entity work.not_gate
  port map(
    i => i,
    o => o
  );
end architecture rtl;
