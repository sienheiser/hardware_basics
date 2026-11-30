library IEEE;
use IEEE.std_logic_1164.all;
use IEEE.numeric_std.all;

library work;
use work.or_gate;
use work.and_gate;
use work.not_gate;


entity xor_gate is
  port (
    x: in std_logic;
    y: in std_logic;
    o: out std_logic
  );
end entity xor_gate;


architecture behaviour of xor_gate is
  signal not_x: std_logic;
  signal not_y: std_logic;
  signal and_1_o: std_logic;
  signal and_2_o: std_logic;
begin
  
  i_not_gate_1: entity work.not_gate
    port map (
      x => x,
      o => not_x
  );

  i_not_gate_2: entity work.not_gate
    port map (
      x => y,
      o => not_y
  );

  i_and_gate_1: entity work.and_gate
    port map (
      x => not_x,
      y => y,
      o => and_1_o
  );

  i_and_gate_2: entity work.and_gate
    port map (
      x => x,
      y => not_y,
      o => and_2_o
  );

  i_or_gate: entity work.or_gate
  port map (
    x => and_1_o,
    y => and_2_o,
    o => o
  );
  
end architecture behaviour;
