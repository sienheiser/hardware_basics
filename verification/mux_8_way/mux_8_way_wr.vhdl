library IEEE;
use IEEE.std_logic_1164.all;
use IEEE.numeric_std.all;

library work;
use work.all;


entity mux_8_way_wr is
  generic (
    NUM_BITS: natural := 8
  );
  port (
    clk  : in std_logic;
    i0_arr: in std_logic_vector(NUM_BITS-1 downto 0);
    i1_arr: in std_logic_vector(NUM_BITS-1 downto 0);
    i2_arr: in std_logic_vector(NUM_BITS-1 downto 0);
    i3_arr: in std_logic_vector(NUM_BITS-1 downto 0);
    i4_arr: in std_logic_vector(NUM_BITS-1 downto 0);
    i5_arr: in std_logic_vector(NUM_BITS-1 downto 0);
    i6_arr: in std_logic_vector(NUM_BITS-1 downto 0);
    i7_arr: in std_logic_vector(NUM_BITS-1 downto 0);
    sel:    in std_logic_vector(3-1 downto 0);
    o_arr: out std_logic_vector(NUM_BITS-1 downto 0)
  );
end entity mux_8_way_wr;

architecture behaviour of mux_8_way_wr is
  
begin

  i_mux_8_way: entity work.mux_8_way
    generic map (
      NUM_BITS => NUM_BITS
    )
    port map (
      i0_arr => i0_arr,
      i1_arr => i1_arr,
      i2_arr => i2_arr,
      i3_arr => i3_arr,
      i4_arr => i4_arr,
      i5_arr => i5_arr,
      i6_arr => i6_arr,
      i7_arr => i7_arr,
      sel    => sel,
      o_arr  => o_arr
    );
end architecture behaviour;
