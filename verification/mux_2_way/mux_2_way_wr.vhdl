library IEEE;
use IEEE.std_logic_1164.all;
use IEEE.numeric_std.all;

library work;
use work.all;


entity mux_2_way_wr is
  generic (
    NUM_BITS: natural := 8
  );
  port (
    clk  : in std_logic;
    u_arr: in std_logic_vector(NUM_BITS-1 downto 0);
    v_arr: in std_logic_vector(NUM_BITS-1 downto 0);
    sel  : in std_logic;
    o_arr: out std_logic_vector(NUM_BITS-1 downto 0)
  );
end entity mux_2_way_wr;

architecture behaviour of mux_2_way_wr is
  
begin

  i_mux_2_way: entity work.mux_2_way
    generic map (
      NUM_BITS => NUM_BITS
    )
    port map (
      u_arr => u_arr,
      v_arr => v_arr,
      sel   => sel,
      o_arr => o_arr
    );
end architecture behaviour;
