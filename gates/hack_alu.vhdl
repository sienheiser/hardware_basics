library IEEE;
use IEEE.std_logic_1164.all;
use IEEE.numeric_std.all;




entity hack_alu is
  generic (
    NUM_BITS: natural := 8
  );
  port (
    u_arr: in std_logic_vector(NUM_BITS-1 downto 0); 
    v_arr: in std_logic_vector(NUM_BITS-1 downto 0);
    zu   : in std_logic; -- zero the u input
    nu   : in std_logic; -- negate the u input
    zv   : in std_logic; -- zero the v input
    nv   : in std_logic; -- negate the v input
    f    : in std_logic;  -- 1 for Add; 0 for And
    no   : in std_logic; -- negate the output

    o_arr: out std_logic_vector(NUM_BITS-1 downto 0); 
    zr   : out std_logic; -- True iff out = 0
    ng   : out std_logic -- True iff out < 0
  );
end entity hack_alu;


architecture structure of hack_alu is
  signal u_selector: std_logic_vector (1 downto 0); 
  signal not_u_arr: std_logic_vector (NUM_BITS-1 downto 0);
  signal u_arr_selected: std_logic_vector(NUM_BITS-1 downto 0);
  signal zero_arr: std_logic_vector(NUM_BITS-1 downto 0) := (others => '0');
begin
  u_selector(0) <= nu; 
  u_selector(1) <= zu; 
  
  i_not: entity work.multibit_not_gate
    generic map (
      NUM_BITS => NUM_BITS
    )
    port map (
      u_arr => u_arr,
      o_arr => not_u_arr
    );

  u_arr_or_not_u_arr: entity work.mux_4_way
    generic map (
      NUM_BITS => NUM_BITS
    )
    port map (
      w_arr => u_arr,
      x_arr => not_u_arr,
      y_arr => zero_arr,
      z_arr => zero_arr,
      sel => u_selector,
      o_arr => u_arr_selected
    );

  
  
  
end architecture structure;
