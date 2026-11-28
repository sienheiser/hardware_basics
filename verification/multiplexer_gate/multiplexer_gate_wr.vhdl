library IEEE;
use IEEE.std_logic_1164.all;
use IEEE.numeric_std.all;

library work;
use work.all;

entity multiplexer_gate_wr is
  port (
    clk: in std_logic; 
    a  : in std_logic;
    b  : in std_logic;
    sel: in std_logic;
    o  : out std_logic
  );
end entity multiplexer_gate_wr;


architecture rtl of multiplexer_gate_wr is
 
begin
  i_multiplexer_gate: entity work.multiplexer_gate
  port map(
    a => a,
    b => b,
    sel => sel,
    o => o
  );
end architecture rtl;
