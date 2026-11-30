  library IEEE;
  use IEEE.std_logic_1164.all;
  use IEEE.numeric_std.all;

  library work;
  use work.all;

  entity multibit_and_gate_wr is
    generic (
      NUM_BITS: integer := 8
    );
    port (
      clk: in std_logic; 
      u_arr  : in std_logic_vector(NUM_BITS-1 downto 0);
      v_arr  : in std_logic_vector(NUM_BITS-1 downto 0);
      o_arr  : out std_logic_vector(NUM_BITS-1 downto 0)
    );
  end entity multibit_and_gate_wr;


  architecture rtl of multibit_and_gate_wr is
  begin
    i_multibit_and_gate: entity work.multibit_and_gate
    generic map(
      NUM_BITS => NUM_BITS
    )
    port map(
      u_arr => u_arr,
      v_arr => v_arr,
      o_arr => o_arr
    );
  end architecture rtl;
