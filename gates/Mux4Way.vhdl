library IEEE;
use IEEE.std_logic_1164.all;
use IEEE.numeric_std.all;


library work;
use work.multiplexor_gate;


entity Mux4Way is
  generic (
    NUM_BITS: natural := 8
  );
  port (
    a_arr: in std_logic_vector(NUM_BITS-1 downto 0);
    b_arr: in std_logic_vector(NUM_BITS-1 downto 0);
    c_arr: in std_logic_vector(NUM_BITS-1 downto 0);
    d_arr: in std_logic_vector(NUM_BITS-1 downto 0);
    sel_arr: in std_logic_vector(1 downto 0);
    o_arr: out std_logic_vector(NUM_BITS-1 downto 0)
  );
end entity Mux4Way;



architecture rtl of Mux4Way is
  
begin
  i_mux_1: entity work.multiplexor_gate
    port map (
    );
  
  
end architecture rtl;
