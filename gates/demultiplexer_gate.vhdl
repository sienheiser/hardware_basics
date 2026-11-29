library IEEE;
use IEEE.std_logic_1164.all;
use IEEE.numeric_std.all;

library work;
use work.not_gate;
use work.and_gate;

entity demultiplexer_gate is
  port (
    a:   in std_logic; 
    sel: in std_logic; 
    o1:   out std_logic;
    o2:   out std_logic
  );
end entity demultiplexer_gate;


architecture behviour of demultiplexer_gate is

  signal not_sel: std_logic;
  signal and_1_o: std_logic;
  signal and_2_o: std_logic;

begin
  i_not_gate: entity work.not_gate
  port map(
    i => sel, 
    o => not_sel
  );

  i_and_gate_1: entity work.and_gate
  port map(
    x => a,
    y => not_sel,
    o => o1
  );
  
  i_and_gate_2: entity work.and_gate
  port map(
    x => a,
    y => sel,
    o => o2
  );
end architecture behviour;
