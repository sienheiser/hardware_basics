library IEEE;
use IEEE.std_logic_1164.all;
use IEEE.numeric_std.all;

library work;
use work.not_gate;
use work.multibit_or_gate;
use work.multibit_and_gate;


entity mux_4_way is
  generic (
    NUM_BITS: natural := 16
  );
  port (
    w_arr: in std_logic_vector(NUM_BITS-1 downto 0);
    x_arr: in std_logic_vector(NUM_BITS-1 downto 0);
    y_arr: in std_logic_vector(NUM_BITS-1 downto 0);
    z_arr: in std_logic_vector(NUM_BITS-1 downto 0);
    sel:   in std_logic_vector(2-1 downto 0);
    o_arr: out std_logic_vector(NUM_BITS-1 downto 0)
  );
end entity mux_4_way;

architecture behaviour of mux_4_way is
  signal not_s1: std_logic;
  signal not_s2: std_logic;
  signal not_s1_arr: std_logic_vector(NUM_BITS-1 downto 0);
  signal not_s2_arr: std_logic_vector(NUM_BITS-1 downto 0);
  signal s1_arr    : std_logic_vector(NUM_BITS-1 downto 0);
  signal s2_arr    : std_logic_vector(NUM_BITS-1 downto 0);
  signal and_1_o   : std_logic_vector(NUM_BITS-1 downto 0);
  signal and_2_o   : std_logic_vector(NUM_BITS-1 downto 0);
  signal and_3_o   : std_logic_vector(NUM_BITS-1 downto 0);
  signal and_4_o   : std_logic_vector(NUM_BITS-1 downto 0);
  signal and_5_o   : std_logic_vector(NUM_BITS-1 downto 0);
  signal and_6_o   : std_logic_vector(NUM_BITS-1 downto 0);
  signal and_7_o   : std_logic_vector(NUM_BITS-1 downto 0);
  signal and_8_o   : std_logic_vector(NUM_BITS-1 downto 0);
  signal or_1_o    : std_logic_vector(NUM_BITS-1 downto 0);
  signal or_2_o    : std_logic_vector(NUM_BITS-1 downto 0);
  signal or_3_o    : std_logic_vector(NUM_BITS-1 downto 0);
begin
  s1_arr <= (others => sel(0));
  s2_arr <= (others => sel(1));
  not_s1_arr <= (others => not_s1);
  not_s2_arr <= (others => not_s2);

  i_not_gate_1: entity work.not_gate
    port map(
      x => sel(0),
      o => not_s1
    );
  i_not_gate_2: entity work.not_gate
    port map(
      x => sel(1),
      o => not_s2
    );
  
  i_and_gate_1: entity work.multibit_and_gate
    generic map (
      NUM_BITS => NUM_BITS
    )
    port map (
      u_arr => not_s1_arr,
      v_arr => not_s2_arr,
      o_arr => and_1_o
    );

  i_and_gate_2: entity work.multibit_and_gate
    generic map (
      NUM_BITS => NUM_BITS
    )
    port map (
      u_arr => and_1_o,
      v_arr => w_arr,
      o_arr => and_2_o
    );

  i_and_gate_3: entity work.multibit_and_gate
    generic map (
      NUM_BITS => NUM_BITS
    )
    port map (
      u_arr => s1_arr,
      v_arr => not_s2_arr,
      o_arr => and_3_o
    );

  i_and_gate_4: entity work.multibit_and_gate
    generic map (
      NUM_BITS => NUM_BITS
    )
    port map (
      u_arr => and_3_o,
      v_arr => x_arr,
      o_arr => and_4_o
    );

  i_and_gate_5: entity work.multibit_and_gate
    generic map (
      NUM_BITS => NUM_BITS
    )
    port map (
      u_arr => not_s1_arr,
      v_arr => s2_arr,
      o_arr => and_5_o
    );

  i_and_gate_6: entity work.multibit_and_gate
    generic map (
      NUM_BITS => NUM_BITS
    )
    port map (
      u_arr => and_5_o,
      v_arr => y_arr,
      o_arr => and_6_o
    );

  i_and_gate_7: entity work.multibit_and_gate
    generic map (
      NUM_BITS => NUM_BITS
    )
    port map (
      u_arr => s1_arr,
      v_arr => s2_arr,
      o_arr => and_7_o
    );

  i_and_gate_8: entity work.multibit_and_gate
    generic map (
      NUM_BITS => NUM_BITS
    )
    port map (
      u_arr => and_7_o,
      v_arr => z_arr,
      o_arr => and_8_o
    );
  
  i_or_gate_1: entity work.multibit_or_gate
    generic map (
      NUM_BITS => NUM_BITS
    )
    port map (
      u_arr => and_2_o,
      v_arr => and_4_o,
      o_arr => or_1_o 
    );

  i_or_gate_2: entity work.multibit_or_gate
    generic map (
      NUM_BITS => NUM_BITS
    )
    port map (
      u_arr => and_6_o,
      v_arr => and_8_o,
      o_arr => or_2_o 
    );

  i_or_gate_3: entity work.multibit_or_gate
    generic map (
      NUM_BITS => NUM_BITS
    )
    port map (
      u_arr => or_1_o,
      v_arr => or_2_o,
      o_arr => o_arr 
    );
end architecture behaviour;
