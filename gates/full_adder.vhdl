library IEEE;
use IEEE.std_logic_1164.all;
use IEEE.numeric_std.all;


library work;
use work.half_adder;


entity full_adder is
  port (
    x    : in std_logic;
    y    : in std_logic;
    z    : in std_logic;
    carry: out std_logic;
    sum  : out std_logic
    
  );
end entity full_adder;

architecture structure of full_adder is
  signal sum_xy: std_logic; 
  signal carry_xy: std_logic;
  signal carry_xyz: std_logic;
begin
  add_xy: entity work.half_adder
    port map (
      x => x,
      y => y,
      carry => carry_xy,
      sum => sum_xy
    );

  add_xyz: entity work.half_adder
    port map (
      x => sum_xy,
      y => z,
      carry => carry_xyz,
      sum => sum
    );

  or_carry: entity work.or_gate
    port map (
      x => carry_xy,
      y => carry_xyz,
      o => carry
    );
end architecture structure;
