library IEEE;
use IEEE.std_logic_1164.all;
use IEEE.numeric_std.all;

library work;
use work.all;

entity multiplexer_gate_wr is
  port (
    clk: in std_logic; 
    x  : in std_logic;
    y  : in std_logic;
    sel: in std_logic;
    o  : out std_logic
  );
end entity multiplexer_gate_wr;


architecture rtl of multiplexer_gate_wr is
 
begin
  i_multiplexer_gate: entity work.multiplexer_gate
  port map(
    x => x,
    y => y,
    sel => sel,
    o => o
  );
end architecture rtl;
