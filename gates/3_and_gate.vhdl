library IEEE;
use IEEE.std_logic_1164.all;
use IEEE.numeric_std.all;

library work;
use work.and_gate;

entity 3_and_gate is
  port (
    x: in std_logic;
    y: in std_logic;
    z: in std_logic;
    o: out std_logic;
  );
end 3_and_gate;

architecture behaviour of 3_and_gate is
    signal and_o1: std_logic;
begin
    i_and_1 : entity work.and_gate
        port map (
            x => x,
            y => y,
            o => and_o1
        );
    i_and_2 : entity work.and_gate
        port map (
            x => and_o1,
            y => z,
            o => o
        );
end behaviour ; 