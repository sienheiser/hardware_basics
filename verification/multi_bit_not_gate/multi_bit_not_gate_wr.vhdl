library IEEE;
use IEEE.std_logic_1164.all;
use IEEE.numeric_std.all;

library work;
use work.all;

entity multi_bit_not_gate_wr is
  generic (
    num_bits: integer := 2
  );
  port (
    clk: in std_logic; 
    i_arr  : in std_logic_vector(num_bits-1 downto 0);
    o_arr  : out std_logic_vector(num_bits-1 downto 0)
  );
end entity multi_bit_not_gate_wr;


architecture rtl of multi_bit_not_gate_wr is
 
begin
  i_multi_bit_not_gate: entity work.multi_bit_not_gate
  generic map(
    num_bits => num_bits
  )
  port map(
    i_arr => i_arr,
    o_arr => o_arr
  );
end architecture rtl;
