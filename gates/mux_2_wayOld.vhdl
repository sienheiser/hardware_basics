library IEEE;
use IEEE.std_logic_1164.all;
use IEEE.numeric_std.all;

library work;
use work.not_gate;
use work.multibit_or_gate;
use work.multibit_and_gate;


entity mux_2_way is
  generic (
    NUM_BITS: natural := 8
  );
  port (
    u_arr: in std_logic_vector(NUM_BITS-1 downto 0);
    v_arr: in std_logic_vector(NUM_BITS-1 downto 0);
    sel  : in std_logic;
    o_arr: out std_logic_vector(NUM_BITS-1 downto 0)
  );
end entity mux_2_way;


architecture behaviour of mux_2_way is
  signal not_sel: std_logic; 
  signal not_sel_arr: std_logic_vector(NUM_BITS-1 downto 0);
  signal sel_arr: std_logic_vector(NUM_BITS-1 downto 0);
  signal and_1_o: std_logic_vector(NUM_BITS-1 downto 0);
  signal and_2_o: std_logic_vector(NUM_BITS-1 downto 0);
begin

  sel_arr <= (others => sel);
  not_sel_arr <= (others => not_sel);

  i_not_gate: entity work.not_gate
  port map (
    x => sel,
    o => not_sel
  );

  i_and_gate_1: entity work.multibit_and_gate
  generic map (
    NUM_BITS => NUM_BITS
  )
  port map (
    u_arr => u_arr,
    v_arr => not_sel_arr,
    o_arr => and_1_o
  );

  i_and_gate_2: entity work.multibit_and_gate
  generic map (
    NUM_BITS => NUM_BITS
  )
  port map (
    u_arr => v_arr,
    v_arr => sel_arr,
    o_arr => and_2_o
  );

  i_or_gate : entity work.multibit_or_gate
  generic map (
    NUM_BITS => NUM_BITS
  )
  port map (
    u_arr => and_1_o,
    v_arr => and_2_o,
    o_arr => o_arr
  );
end architecture behaviour;
