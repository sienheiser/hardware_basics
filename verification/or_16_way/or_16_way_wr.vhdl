library IEEE;
use IEEE.std_logic_1164.all;
use IEEE.numeric_std.all;

library work;
use work.all;

entity or_16_way_wr is
  port (
    clk: in std_logic;
    i: in std_logic_vector(15 downto 0);
    o: out std_logic
  );
end entity or_16_way_wr;


architecture behaviour of or_16_way_wr is
  
begin
  i_or_16_way: entity work.or_16_way
  port map (
    i => i,
    o => o
  );
end architecture behaviour;
