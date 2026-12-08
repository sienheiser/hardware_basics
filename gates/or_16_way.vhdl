library IEEE;
use IEEE.std_logic_1164.all;
use IEEE.numeric_std.all;


library work;
use work.or_8_way;
use work.or_gate;

entity or_16_way is
  port (
    i : in  std_logic_vector(15 downto 0);
    o : out std_logic
  );
end entity or_16_way;

architecture rtl of or_16_way is
  signal o_1: std_logic;
  signal o_2: std_logic;
begin
  o_8_way_1: entity work.or_8_way
  port map (
    i => i(7 downto 0),
    o => o_1
  );
  o_9_way_1: entity work.or_8_way
  port map (
    i => i(15 downto 8),
    o => o_2
  );
  o_1_or_o_2: entity work.or_gate
  port map (
    x => o_1,
    y => o_2,
    o => o
  );
end architecture rtl;
