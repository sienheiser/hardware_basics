library IEEE;
use IEEE.std_logic_1164.all;
use IEEE.numeric_std.all;

library work;
use work.full_adder;

entity adder is
  generic (
    NUM_BITS: natural := 8
  );
  port (
    u_arr: in std_logic_vector(NUM_BITS-1 downto 0); 
    v_arr: in std_logic_vector(NUM_BITS-1 downto 0); 
    o_arr: out std_logic_vector(NUM_BITS-1 downto 0)
  );
end entity adder;


architecture structure of adder is
  signal carry_arr: std_logic_vector(NUM_BITS downto 0) := (others => '0');
begin
  gen_full_adders: for i in 0 to NUM_BITS-1 generate
    i_full_adder: entity work.full_adder
      port map (
        x => u_arr(i),
        y => v_arr(i),
        z => carry_arr(i),
        sum => o_arr(i),
        carry => carry_arr(i+1)
      );
  end generate;
end architecture structure;
