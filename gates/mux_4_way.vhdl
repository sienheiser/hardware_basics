library IEEE;
use IEEE.std_logic_1164.all;
use IEEE.numeric_std.all;

library work;
use work.mux_2_way;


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
    o_arr: out std_logic_vector(NUM_BITS-1 downto 0)
  );
end entity mux_4_way;

architecture behaviour of mux_4_way is
  signal mux_wx_o: std_logic_vector(NUM_BITS-1 downto 0);
  signal mux_yz_o: std_logic_vector(NUM_BITS-1 downto 0);
begin
  mux_wx: entity work.mux_2_way
    generic map (
      NUM_BITS => NUM_BITS
    )
    port map (
      u_arr => w_arr,
      v_arr => x_arr,
      sel => sel(0),
      o_arr => mux_wx_o
    );

  mux_yz: entity work.mux_2_way
    generic map (
      NUM_BITS => NUM_BITS
    )
    port map (
      u_arr => y_arr,
      v_arr => z_arr,
      sel => sel(0),
      o_arr => mux_yz_o
    );

  mux_out: entity work.mux_2_way
    generic map (
      NUM_BITS => NUM_BITS
    )
    port map (
      u_arr => mux_wx_o,
      v_arr => mux_yz_o,
      sel => sel(1),
      o_arr => o_arr
    );
    
end architecture behaviour;
