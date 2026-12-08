library IEEE;
use IEEE.std_logic_1164.all;
use IEEE.numeric_std.all;

library work;
use work.bit;

entity reg is
  generic (
    NUM_BITS: natural := 8
  );
  port (
    clk: in std_logic;

    load: in std_logic;
    input: in std_logic_vector(NUM_BITS-1  downto 0);
    output: out std_logic_vector(NUM_BITS-1  downto 0)
  );
end entity reg;


architecture structure of reg is
  
begin
  generate_bits: for i in 0 to NUM_BITS-1 generate
    i_bit: entity work.bit
    port map (
      clk => clk,
      load => load,
      input => input(i),
      output => output(i)
    );
  end generate;
end architecture structure;
