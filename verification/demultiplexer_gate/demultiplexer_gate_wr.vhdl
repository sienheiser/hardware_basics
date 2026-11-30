library IEEE;
use IEEE.std_logic_1164.all;
use IEEE.numeric_std.all;

library work;
use work.all;

entity demultiplexer_gate_wr is
  port (
    clk: in std_logic; 
    x  : in std_logic;
    sel: in std_logic;
    o1  : out std_logic;
    o2  : out std_logic
  );
end entity demultiplexer_gate_wr;


architecture rtl of demultiplexer_gate_wr is
 
begin
  i_demultiplexer_gate: entity work.demultiplexer_gate
  port map(
    x => x,
    sel => sel,
    o1 => o1,
    o2 => o2

  );
end architecture rtl;
