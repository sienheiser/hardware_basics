library IEEE;
use IEEE.std_logic_1164.all;
use IEEE.numeric_std.all;

library work;
use work.all;


entity mux_4_way_wr is
  generic (
    NUM_BITS: natural := 8
  );
  port (
    clk  : in std_logic;
    w_arr: in std_logic_vector(NUM_BITS-1 downto 0);
    x_arr: in std_logic_vector(NUM_BITS-1 downto 0);
    y_arr: in std_logic_vector(NUM_BITS-1 downto 0);
    z_arr: in std_logic_vector(NUM_BITS-1 downto 0);
    sel  : in std_logic_vector(2-1 downto 0);
    o_arr: out std_logic_vector(NUM_BITS-1 downto 0)
  );
end entity mux_4_way_wr;

architecture behaviour of mux_4_way_wr is
  
begin

  i_mux_4_way: entity work.mux_4_way
    generic map (
      NUM_BITS => NUM_BITS
    )
    port map (
      w_arr => w_arr,
      x_arr => x_arr,
      y_arr => y_arr,
      z_arr => z_arr,
      sel   => sel,
      o_arr => o_arr
    );
end architecture behaviour;
