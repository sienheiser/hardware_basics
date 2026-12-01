library IEEE;
use IEEE.std_logic_1164.all;
use IEEE.numeric_std.all;

library work;
use work.multiplexer_gate;

entity multibit_multiplexer_gate is
  generic (
    NUM_BITS : natural := 8
  );
  port (
    a_arr : in  std_logic_vector(NUM_BITS-1 downto 0);
    b_arr : in  std_logic_vector(NUM_BITS-1 downto 0);
    sel   : in  std_logic;
    o_arr : out std_logic_vector(NUM_BITS-1 downto 0)
  );
end entity multibit_multiplexer_gate;

architecture behaviour of multibit_multiplexer_gate is
begin
  gen_multiplexers: for i in 0 to NUM_BITS-1 generate
    mux: entity work.multiplexer_gate
      port map (
        x => a_arr(i),
        y => b_arr(i),
        sel => sel,
        o => o_arr(i)
      );
  end generate;
end architecture behaviour;
