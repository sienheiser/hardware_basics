library IEEE;
use IEEE.std_logic_1164.all;
use IEEE.numeric_std.all;

library work;
use work.reg;

entity ram is
  generic (
    RAM_SIZE: natural := 2;
    RAM_WIDTH: natural := 8;
    ADDRESS_WIDTH: natural := 1
  );
  port (
    clk: in std_logic;

    load: in std_logic;
    address: in std_logic_vector(ADDRESS_WIDTH-1 downto 0);

    in_data: in std_logic_vector(RAM_WIDTH-1 downto 0);
    out_data: out std_logic_vector(RAM_WIDTH-1 downto 0)
  );
end ram;

architecture rtl of ram is

    -- assert 2**ADDRESS_WIDTH = RAM_SIZE;

    type std_arr is array(natural range <>) of std_logic_vector(RAM_WIDTH-1 downto 0);

    signal loads: std_logic_vector(ADDRESS_WIDTH-1 downto 0) := (others => '0');
    signal outputs: std_arr(RAM_SIZE-1 downto 0) := (others => (others => '0'));
begin
    out_data <= outputs(to_integer(unsigned(address)));
    write_load: process(load,address)
    begin
        for i in 0 to ADDRESS_WIDTH-1 loop
            if i = (to_integer(unsigned(address))) then
                loads(i) <= load;
            else
                loads(i) <= '0';
            end if;
        end loop;
    end process;

    gen_reg: for i in 0 to RAM_SIZE-1 generate
        reg_i: entity work.reg
        generic map (
            NUM_BITS => RAM_WIDTH
        )
        port map (
            clk => clk,
            load => loads(i),
            input => in_data,
            output => outputs(i)
        );
    end generate;

    
end architecture rtl ; 

