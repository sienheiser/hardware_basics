library IEEE;
use IEEE.std_logic_1164.all;
use IEEE.numeric_std.all;

library work;

entity counter is
  generic (
    NUM_BITS: natural := 8
  );
  port (
    clk: in std_logic;
    rst: in std_logic;
    load: in std_logic;
    inc: in std_logic;

    in_data: in std_logic_vector(NUM_BITS-1 downto 0); 
    out_data: in std_logic_vector(NUM_BITS-1 downto 0)
  );
end entity counter;

architecture rtl of counter is
  signal reg: std_logic_vector(NUM_BITS-1 downto 0);
begin
  process(clk,rst,load,inc)
  begin
    if rising_edge(clk) then
      if rst = '1' then
        reg <= (others => '0');
      end if;
      if load = '1' then
        reg <= in_data;
      end if;
      if inc = '1' then
        reg <= std_logic_vector(to_unsigned(to_integer(unsigned(reg)) + 1,NUM_BITS-1));
      end if;
    end if;
  end process;
  
end architecture rtl;
