library IEEE;
use IEEE.std_logic_1164.all;
use IEEE.numeric_std.all;

library work;
use work.xor_gate;
use work.and_gate;


entity half_adder is
  port (
    x    : in std_logic;
    y    : in std_logic;
    carry: out std_logic;
    sum  : out std_logic
  );
end entity half_adder;

architecture structure of half_adder is
  
begin
  i_xor: entity xor_gate
  port map (
    x => x,
    y => y,
    o => sum
  );

  i_and: entity and_gate
    port map (
      x => x,
      y => y,
      o => carry
    );
end architecture structure;
