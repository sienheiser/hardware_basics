library IEEE;
use IEEE.std_logic_1164.all;
use IEEE.numeric_std.all;

library work;
use work.or_gate;


entity multibit_or_gate is
  generic (
    NUM_BITS: natural := 8
  );

  port (
    u_arr: in std_logic_vector(NUM_BITS-1 downto 0);     
    v_arr: in std_logic_vector(NUM_BITS-1 downto 0);     
    o_arr: out std_logic_vector(NUM_BITS-1 downto 0)
  );
end entity multibit_or_gate;

architecture behaviour of multibit_or_gate is
  
begin
  gen_or_gates : for i in 0 to NUM_BITS-1 generate
    i_or_gate : entity work.or_gate
      port map (
        x => u_arr(i),
        y => v_arr(i),
        o => o_arr(i)
      );
  end generate;
end architecture behaviour;
