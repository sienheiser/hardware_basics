library IEEE;
use IEEE.std_logic_1164.all;
use IEEE.numeric_std.all;

library work;
use work.all;

entity xor_gate_wr is
  port (
    clk: in std_logic; 
    x  : in std_logic;
    y  : in std_logic;
    o  : out std_logic
  );
end entity xor_gate_wr;


architecture rtl of xor_gate_wr is
 
begin
  i_xor_gate: entity work.xor_gate
  port map(
    x => x,
    y => y,
    o => o
  );
end architecture rtl;
