library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity testbench is
end testbench;

architecture behavior of testbench is

    component memoire
        Port (
            H  : in  std_logic;
            LE : in  std_logic;
            A  : in  std_logic_vector(1 downto 0);
            D  : in  std_logic_vector(1 downto 0);
            S  : out std_logic_vector(1 downto 0)
        );
    end component;

    signal b_H  : std_logic := '0';
    signal b_LE : std_logic := '0';
    signal b_A  : std_logic_vector(1 downto 0) := "10";
    signal b_D  : std_logic_vector(1 downto 0) := "01";
    signal b_S  : std_logic_vector(1 downto 0);

    constant T : time := 10 ns;

begin

    uut : memoire
        port map (
            H  => b_H,
            LE => b_LE,
            A  => b_A,
            D  => b_D,
            S  => b_S
        );

    clk_process : process
    begin
        b_H <= '0';
        wait for T/2;
        b_H <= '1';
        wait for T/2;
    end process;

    LE_proc : process
    begin
        b_LE <= '1';
        wait for 2*T;
        b_LE <= '0';
        wait for 3*T;
        b_LE <= '1';
        wait;
    end process;

end behavior;
