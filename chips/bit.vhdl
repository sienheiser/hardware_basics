library IEEE;
use IEEE.std_logic_1164.all;
use IEEE.numeric_std.all;

library work;
use work.dff;
--use work.multiplexer_gate;

entity bit is
  port (
  clk: std_logic;
  
  input: in std_logic;
  load: in std_logic;
  output: out std_logic
  );
end entity bit;


architecture rtl of bit is
  signal dff_o: std_logic;  
  signal mux_o: std_logic;
begin
  
  output <= dff_o;

  --mux: entity work.multiplexer_gate
  --  port map (
  --    x => input,
  --    y => dff_o,
  --    sel => load,
  --    o => mux_o
  --  );

  mux: process(load)
  begin
    if load = '1' then
      mux_o <= input;
    else
      mux_o <= dff_o;
    end if;
  end process mux;

  i_dff: entity dff
    port map (
      clk => clk,
      input => mux_o,
      output => dff_o
    );

  
  
end architecture rtl;


