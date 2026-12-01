library IEEE;
use IEEE.std_logic_1164.all;
use IEEE.numeric_std.all;

library work;
use work.not_gate;

entity multibit_not_gate is
  generic (
    NUM_BITS: natural := 2
  );
  port (
    u_arr: in std_logic_vector(NUM_BITS-1 downto 0);
    o_arr: out std_logic_vector(NUM_BITS-1 downto 0)
  );
end entity multibit_not_gate;


architecture behaviour of multibit_not_gate is
  signal x: std_logic := '1';  
begin
  gen_not_gate: for i in 0 to NUM_BITS-1 generate
    i_not_gate: entity work.not_gate
      port map(
        x => u_arr(i),
        o => o_arr(i)
      );
  end generate;
end architecture behaviour;
