library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity dummy is
  port(
    clk   : in  std_logic;
    rst_n : in  std_logic;
    q     : out std_logic  -- Prevents the module from being optimized away as empty
  );
end entity dummy;

architecture rtl of dummy is
begin
  process(clk) is
  begin
    if rising_edge(clk) then
      if rst_n = '0' then
        q <= '0';
      else
        q <= '1';
      end if;
    end if;
  end process;
end architecture rtl;

