library IEEE;
use IEEE.std_logic_1164.all;
use IEEE.numeric_std.all;

library work;
use work.mux_4_way;


entity mux_8_way is
  generic (
    NUM_BITS: natural := 8
  );
  port (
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
end entity mux_8_way;

architecture behaviour of mux_8_way is
  signal mux_0123_o: std_logic_vector(NUM_BITS-1 downto 0);
  signal mux_4567_o: std_logic_vector(NUM_BITS-1 downto 0);
begin
  mux_0123: entity work.mux_4_way
    generic map (
      NUM_BITS => NUM_BITS
    )
    port map (
      w_arr => i0_arr,
      x_arr => i1_arr,
      y_arr => i2_arr,
      z_arr => i3_arr,
      sel => sel(1 downto 0),
      o_arr => mux_0123_o
    );

  mux_4567: entity work.mux_4_way
    generic map (
      NUM_BITS => NUM_BITS
    )
    port map (
      w_arr => i4_arr,
      x_arr => i5_arr,
      y_arr => i6_arr,
      z_arr => i7_arr,
      sel => sel(1 downto 0),
      o_arr => mux_4567_o
    );

  mux_out: entity work.mux_2_way
    generic map (
      NUM_BITS => NUM_BITS
    )
    port map (
      u_arr => mux_0123_o,
      v_arr => mux_4567_o,
      sel => sel(2),
      o_arr => o_arr
    );
    
end architecture behaviour;
