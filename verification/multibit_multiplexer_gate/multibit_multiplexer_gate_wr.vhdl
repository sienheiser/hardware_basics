library IEEE;
use IEEE.std_logic_1164.all;
use IEEE.numeric_std.all;

library work;
use work.all;


entity multibit_multiplexer_gate_wr is
  generic (
    NUM_BITS: natural := 8
  );
  port (
    clk  : in std_logic;
    a_arr: in std_logic_vector(NUM_BITS-1 downto 0);
    b_arr: in std_logic_vector(NUM_BITS-1 downto 0);
    sel  : in std_logic;
    o_arr: out std_logic_vector(NUM_BITS-1 downto 0)
  );
end entity multibit_multiplexer_gate_wr;

architecture behaviour of multibit_multiplexer_gate_wr is
  
begin

  i_multibit_mux: entity work.multibit_multiplexer_gate
    generic map (
      NUM_BITS => NUM_BITS
    )
    port map (
      a_arr => a_arr,
      b_arr => b_arr,
      sel => sel,
      o_arr => o_arr
    );
end architecture behaviour;
