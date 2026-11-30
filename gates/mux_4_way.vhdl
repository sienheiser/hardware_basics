library IEEE;
use IEEE.std_logic_1164.all;
use IEEE.numeric_std.all;

library work;
use work.not_gate;
use work.or_gate;
use work.and_gate;


entity mux_4_way is
  generic (
    NUM_BITS: natural := 16
  );
  port (
    w_arr: in std_logic_vector(NUM_BITS-1 downto 0);
    x_arr: in std_logic_vector(NUM_BITS-1 downto 0);
    y_arr: in std_logic_vector(NUM_BITS-1 downto 0);
    z_arr: in std_logic_vector(NUM_BITS-1 downto 0);
    sel:   in std_logic_vector(2-1 downto 0);
    o_arr: out std_logic_vector(NUM_BITS-1 downto 0);
  );
end entity mux_4_way;

architecture behaviour of mux_4_way is
begin


end architecture mux_4_way;
