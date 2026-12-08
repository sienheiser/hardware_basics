library IEEE;
use IEEE.std_logic_1164.all;
use IEEE.numeric_std.all;


entity dff is
  port (
    clk   : in std_logic;
    input : in std_logic;
    output: out std_logic
  );
end entity dff;

architecture rtl of dff is
  
begin
  
  prc: process(clk)
  begin
    if rising_edge(clk) then
      output <= input;
    end if;
  end process;
end architecture rtl;
