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
  signal zero_arr: std_logic_vector(NUM_BITS-1 downto 0) := (others => '0');

  signal u_selector: std_logic_vector (1 downto 0); 
  signal not_u_arr: std_logic_vector (NUM_BITS-1 downto 0);
  signal u_arr_selected: std_logic_vector(NUM_BITS-1 downto 0);

  signal v_selector: std_logic_vector (1 downto 0); 
  signal not_v_arr: std_logic_vector (NUM_BITS-1 downto 0);
  signal v_arr_selected: std_logic_vector(NUM_BITS-1 downto 0);

  signal o_adder_arr: std_logic_vector (NUM_BITS-1 downto 0);
  signal o_and_arr  : std_logic_vector (NUM_BITS-1 downto 0);

  signal o_final: std_logic_vector(NUM_BITS-1 downto 0);
  signal o_or_reduction: std_logic;
begin
  u_selector(0) <= nu; 
  u_selector(1) <= zu; 

  o_arr <= o_final;
  ng <= o_final(NUM_BITS-1);
  
  i_not_u: entity work.multibit_not_gate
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
      sel   => u_selector,
      o_arr => u_arr_selected
    );


  v_selector(0) <= nv; 
  v_selector(1) <= zv; 
  
  i_not_v: entity work.multibit_not_gate
    generic map (
      NUM_BITS => NUM_BITS
    )
    port map (
      u_arr => v_arr,
      o_arr => not_v_arr
    );

  v_arr_or_not_v_arr: entity work.mux_4_way
    generic map (
      NUM_BITS => NUM_BITS
    )
    port map (
      w_arr => v_arr,
      x_arr => not_v_arr,
      y_arr => zero_arr,
      z_arr => zero_arr,
      sel   => v_selector,
      o_arr => v_arr_selected
    );

    i_adder: entity work.adder
      generic map (
        NUM_BITS => NUM_BITS
      )
      port map (
        u_arr => u_arr_selected,
        v_arr => v_arr_selected,
        o_arr => o_adder_arr
      );

    i_and: entity work.multibit_and_gate
    generic map (
      NUM_BITS => NUM_BITS
    )
    port map (
      u_arr => u_arr_selected,
      v_arr => v_arr_selected,
      o_arr => o_and_arr
    );

    o_and_arr_or_o_adder_arr: entity work.mux_2_way
      generic map (
        NUM_BITS => NUM_BITS  
      )
      port map (
        u_arr => o_and_arr,
        v_arr => o_adder_arr,
        sel => f,
        o_arr => o_final
      );
    
    gen_one_or_8_way : if (NUM_BITS = 8) generate
      i_or_8_way : entity work.or_8_way
        port map (
          i => o_final,
          o => o_or_reduction
        );
      
      or_not : entity work.not_gate
      port map (
        x => o_or_reduction,
        o => zr
      );
    end generate;

    gen_one_or_16_way : if (NUM_BITS = 16) generate
      i_or_16_way : entity work.or_16_way
        port map (
          i => o_final,
          o => o_or_reduction
        );
      
      or_not : entity work.not_gate
      port map (
        x => o_or_reduction,
        o => zr
      );
    end generate;



end architecture structure;
