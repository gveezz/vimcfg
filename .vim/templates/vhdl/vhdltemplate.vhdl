-- Libraries
library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

-- Entity declaration
entity $COMPONENT_NAME is
    -- Generic declaration
    generic(
        DATA_W : integer := 32;
    ); 
    -- I/O declaration 
    port ( 
        clk_i : in std_logic;
        srst_i: in std_logic;
        data_i : in std_logic_vector(DATA_W-1 downto 0);
        data_o : out std_logic_vector(DATA_W-1 downto 0)
    );
end entity $COMPONENT_NAME;

-- Architecture 
architecture rtl of $COMPONENT_NAME is
begin
    process (clk_i)
        if (srst_i = '0') then
            data_out(DATA_W-1 downto 0) <= (others => '0');
        else
            data_out(DATA_W-1 downto 0) <= data_i(DATA_W-1 downto 0);
        end if;
    end process;
end architecture rtl;
