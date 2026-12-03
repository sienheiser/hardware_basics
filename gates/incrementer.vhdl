library IEEE;
use IEEE.std_logic_1164.all;
use IEEE.numeric_std.all;

library work;
use work.adder;

entity incrementer is
  generic (
    NUM_BITS: natural := 8
  );
  port (
    u_arr: in std_logic_vector(NUM_BITS-1 downto 0);
    o_arr: out std_logic_vector(NUM_BITS-1 downto 0)
  );
end entity incrementer;


architecture structure of incrementer is
  signal v_arr: std_logic_vector(NUM_BITS-1 downto 0) := (0 => '1', others => '0'); 
begin
  i_adder: entity work.adder
    generic map (
      NUM_BITS => NUM_BITS
    )
    port map (
      u_arr => u_arr,
      v_arr => v_arr,
      o_arr => o_arr
    );
end architecture structure;
