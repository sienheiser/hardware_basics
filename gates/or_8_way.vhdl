library IEEE;
use IEEE.std_logic_1164.all;
use IEEE.numeric_std.all;


library work;
use work.or_gate;

entity or_8_way is
  port (
    i : in  std_logic_vector(7 downto 0);
    o : out std_logic
  );
end entity or_8_way;

architecture rtl of or_8_way is
  type stage1_t is array (0 to 3) of std_logic;
  type stage2_t is array (0 to 1) of std_logic;

  signal s1 : stage1_t;
  signal s2 : stage2_t;
begin
  gen_stage1 : for idx in 0 to 3 generate
    u_or1 : entity work.or_gate
      port map (
        x => i(2*idx),
        y => i(2*idx + 1),
        o => s1(idx)
      );
  end generate gen_stage1;

  gen_stage2 : for idx in 0 to 1 generate
    u_or2 : entity work.or_gate
      port map (
        x => s1(2*idx),
        y => s1(2*idx + 1),
        o => s2(idx)
      );
  end generate gen_stage2;

  u_or3 : entity work.or_gate
    port map (
      x => s2(0),
      y => s2(1),
      o => o
    );
end architecture rtl;
