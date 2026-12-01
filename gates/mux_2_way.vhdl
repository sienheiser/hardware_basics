library IEEE;
use IEEE.std_logic_1164.all;
use IEEE.numeric_std.all;

library work;
use work.multibit_multiplexer_gate;


entity mux_2_way is
  generic (
    NUM_BITS: natural := 8
  );
  port (
    u_arr: in std_logic_vector(NUM_BITS-1 downto 0);
    v_arr: in std_logic_vector(NUM_BITS-1 downto 0);
    sel  : in std_logic;
    o_arr: out std_logic_vector(NUM_BITS-1 downto 0)
  );
end entity mux_2_way;


architecture behaviour of mux_2_way is
begin

  i_mux: entity work.multibit_multiplexer_gate
    generic map (
      NUM_BITS => NUM_BITS
    )
    port map (
      a_arr => u_arr,
      b_arr => v_arr,
      sel => sel,
      o_arr => o_arr
    );
end architecture behaviour;
