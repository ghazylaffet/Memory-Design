library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity memoire is
    Port (
        H  : in  STD_LOGIC;
        LE : in  STD_LOGIC;
        A  : in  STD_LOGIC_VECTOR (1 downto 0);
        D  : in  STD_LOGIC_VECTOR (1 downto 0);
        S  : out STD_LOGIC_VECTOR (1 downto 0)
    );
end memoire;

architecture Behavioral of memoire is

    component elementaire is
        Port (
            clk  : in  STD_LOGIC;
            E    : in  STD_LOGIC;
            RW   : in  STD_LOGIC;
            Din  : in  STD_LOGIC;
            Dout : out STD_LOGIC
        );
    end component;

    signal Sint1 : std_logic_vector(1 downto 0);
    signal Sint0 : std_logic_vector(1 downto 0);

begin

    mot1 : for i in 0 to 1 generate
        U1 : elementaire
            port map (
                clk  => H,
                E    => A(1),
                RW   => LE,
                Din  => D(i),
                Dout => Sint1(i)
            );
    end generate mot1;

    mot0 : for i in 0 to 1 generate
        U0 : elementaire
            port map (
                clk  => H,
                E    => A(0),
                RW   => LE,
                Din  => D(i),
                Dout => Sint0(i)
            );
    end generate mot0;

    S(1) <= Sint0(1) or Sint1(1);
    S(0) <= Sint0(0) or Sint1(0);

end Behavioral;
