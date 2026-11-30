library IEEE;
use IEEE.std_logic_1164.all;
use IEEE.numeric_std.all;

library work;
use work.all;

entity or_8_way_wr is
  port (
    clk: in std_logic;
    i: in std_logic_vector(8-1 downto 0);
    o: out std_logic
  );
end entity or_8_way_wr;


architecture behaviour of or_8_way_wr is
  
begin
  i_or_8_way: entity work.or_8_way
  port map (
    i => i,
    o => o
  );
end architecture behaviour;
