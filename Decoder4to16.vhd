LIBRARY ieee;
USE ieee.std_logic_1164.all;

ENTITY Decoder4to16 IS
    PORT (
        S   : IN  STD_LOGIC_VECTOR(3 DOWNTO 0);   -- current_state from FSM
        En  : IN  STD_LOGIC;                      -- Enable (connect to '1')
        OP  : OUT STD_LOGIC_VECTOR(15 DOWNTO 0)   -- one-hot to ALU
    );
END Decoder4to16;

ARCHITECTURE struct OF Decoder4to16 IS
    SIGNAL En_low, En_high : STD_LOGIC;
    SIGNAL Y_low, Y_high   : STD_LOGIC_VECTOR(7 DOWNTO 0);
BEGIN
    -- Enable logic from Figure 3
    En_low  <= En AND NOT S(3);
    En_high <= En AND S(3);

    -- Lower 3-to-8 decoder (OP0 to OP7)
    PROCESS (En_low, S(2 DOWNTO 0))
    BEGIN
        IF En_low = '1' THEN
            CASE S(2 DOWNTO 0) IS
                WHEN "000" => Y_low <= "00000001";  -- OP0
                WHEN "001" => Y_low <= "00000010";  -- OP1
                WHEN "010" => Y_low <= "00000100";  -- OP2
                WHEN "011" => Y_low <= "00001000";  -- OP3
                WHEN "100" => Y_low <= "00010000";  -- OP4
                WHEN "101" => Y_low <= "00100000";  -- OP5
                WHEN "110" => Y_low <= "01000000";  -- OP6
                WHEN "111" => Y_low <= "10000000";  -- OP7
                WHEN OTHERS => Y_low <= "00000000";
            END CASE;
        ELSE
            Y_low <= "00000000";
        END IF;
    END PROCESS;

    -- Upper 3-to-8 decoder (OP8 to OP15)
    PROCESS (En_high, S(2 DOWNTO 0))
    BEGIN
        IF En_high = '1' THEN
            CASE S(2 DOWNTO 0) IS
                WHEN "000" => Y_high <= "00000001";  -- OP8
                WHEN "001" => Y_high <= "00000010";  -- OP9
                WHEN "010" => Y_high <= "00000100";  -- OP10
                WHEN "011" => Y_high <= "00001000";  -- OP11
                WHEN "100" => Y_high <= "00010000";  -- OP12
                WHEN "101" => Y_high <= "00100000";  -- OP13
                WHEN "110" => Y_high <= "01000000";  -- OP14
                WHEN "111" => Y_high <= "10000000";  -- OP15
                WHEN OTHERS => Y_high <= "00000000";
            END CASE;
        ELSE
            Y_high <= "00000000";
        END IF;
    END PROCESS;

    -- Final output
    OP(7  DOWNTO 0)  <= Y_low;
    OP(15 DOWNTO 8)  <= Y_high;

END struct;