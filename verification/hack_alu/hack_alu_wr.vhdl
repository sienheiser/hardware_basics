library IEEE;
use IEEE.std_logic_1164.all;
use IEEE.numeric_std.all;

library work;
use work.all;

entity hack_alu_wr is
  generic (
    NUM_BITS: natural := 8
  );
  port (
    clk  : in std_logic; 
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
end entity hack_alu_wr;


architecture rtl of hack_alu_wr is
 
begin
  i_hack_alu: entity work.hack_alu
  generic map (
    NUM_BITS => NUM_BITS
  )
  port map(
    u_arr => u_arr,
    v_arr => v_arr,
    zu    => zu,
    nu    => nu,
    zv    => zv,
    nv    => nv,
    f     => f,
    no    => no,
    o_arr => o_arr,
    zr    => zr,
    ng    => ng
  );
end architecture rtl;
