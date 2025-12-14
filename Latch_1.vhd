LIBRARY ieee;
USE ieee.std_logic_1164.all;

ENTITY LATCH_1 IS
    PORT (
        A       : IN  STD_LOGIC_VECTOR(7 DOWNTO 0);
        Resetn  : IN  STD_LOGIC;
        Clock   : IN  STD_LOGIC;
        Q       : OUT STD_LOGIC_VECTOR(7 DOWNTO 0)
    );
END LATCH_1;

ARCHITECTURE Behavior OF LATCH_1 IS
BEGIN
    PROCESS (Resetn, Clock)
    BEGIN
        IF Resetn = '1' THEN
            Q <= "00000000";
        ELSIF Clock'EVENT AND ClOCK = '1' THEN
            Q <= A;
        END IF;
    END PROCESS;
END Behavior;