library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity elementaire is
    Port (
        clk  : in  STD_LOGIC;
        E    : in  STD_LOGIC;
        RW   : in  STD_LOGIC;
        Din  : in  STD_LOGIC;
        Dout : out STD_LOGIC
    );
end elementaire;

architecture Behavioral of elementaire is
    signal Q : std_logic := '1';

    type Etat is (idle, Reading, Writing);
    signal E_present, E_futur : Etat;
begin

    process(RW, E_present)
    begin
        case E_present is

            when idle =>
                Dout <= '0';
                Q <= Q;

                if RW = '1' then
                    E_futur <= Reading;
                else
                    E_futur <= Writing;
                end if;

            when Reading =>
                Dout <= Q;
                Q <= Q;

                if RW = '0' then
                    E_futur <= Writing;
                end if;

            when Writing =>
                Dout <= '0';
                Q <= Din;

                if RW = '1' then
                    E_futur <= Reading;
                end if;

        end case;
    end process;

    process(clk, E)
    begin
        if E = '0' then
            E_present <= idle;
        elsif clk'event and clk = '1' then
            E_present <= E_futur;
        end if;
    end process;

end Behavioral;
