library IEEE;
use IEEE.std_logic_1164.all;
use IEEE.numeric_std.all;

library work;
use work.all;

entity full_adder_wr is
  port (
    clk   : in std_logic; 
    x     : in std_logic;
    y     : in std_logic;
    z     : in std_logic;
    carry : out std_logic;
    sum   : out std_logic
  );
end entity full_adder_wr;


architecture rtl of full_adder_wr is
 
begin
  i_full_adder: entity work.full_adder
  port map(
    x => x,
    y => y,
    z => z,
    carry => carry,
    sum => sum
  );
end architecture rtl;
