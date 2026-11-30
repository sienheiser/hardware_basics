library IEEE;
use IEEE.std_logic_1164.all;
use IEEE.numeric_std.all;

library work;
use work.not_gate;

entity multi_bit_not_gate is
  generic (
    num_bits: natural := 2
  );
  port (
    x_arr: in std_logic_vector(num_bits-1 downto 0);
    o_arr: out std_logic_vector(num_bits-1 downto 0)
  );
end entity multi_bit_not_gate;


architecture behaviour of multi_bit_not_gate is
begin
  gen_not_gate: for i in 0 to num_bits-1 generate
    i_not_gate: entity work.not_gate
      port map(
        x => x_arr(i),
        o => o_arr(i)
      );
  end generate;
end architecture behaviour;
