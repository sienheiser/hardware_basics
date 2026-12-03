library IEEE;
use IEEE.std_logic_1164.all;
use IEEE.numeric_std.all;

library work;
use work.all;

entity half_adder_wr is
  port (
    clk   : in std_logic; 
    x     : in std_logic;
    y     : in std_logic;
    carry : out std_logic;
    sum   : out std_logic
  );
end entity half_adder_wr;


architecture rtl of half_adder_wr is
 
begin
  i_half_adder: entity work.half_adder
  port map(
    x => x,
    y => y,
    carry => carry,
    sum => sum
  );
end architecture rtl;
