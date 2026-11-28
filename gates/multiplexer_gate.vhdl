library IEEE;
use IEEE.std_logic_1164.all;
use IEEE.numeric_std.all;

library work;
use work.not_gate;
use work.or_gate;
use work.and_gate;

entity multiplexer_gate is
  port (
    a:   in std_logic; 
    b:   in std_logic; 
    sel: in std_logic; 
    o:   out std_logic
  );
end entity multiplexer_gate;


architecture behviour of multiplexer_gate is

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
    o => and_1_o
  );
  
  i_and_gate_2: entity work.and_gate
  port map(
    x => b,
    y => sel,
    o => and_2_o
  );

  i_or_gate: entity work.or_gate
  port map(
    x => and_1_o,
    y => and_2_o,
    o => o
  );
  
end architecture behviour;
