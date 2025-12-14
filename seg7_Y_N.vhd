LIBRARY ieee;
USE ieee.std_logic_1164.all;

ENTITY seg7_Y_N IS
	PORT (
    	YORN : IN STD_LOGIC;
    	leds1 : OUT STD_LOGIC_VECTOR(1 TO 7)
	);
END seg7_Y_N;

ARCHITECTURE Behavior OF seg7_Y_N IS
BEGIN
	PROCESS(YORN)
	BEGIN
    	-- Handle BCD to 7-segment conversion (leds1)
    	CASE YORN IS
        	WHEN '1' => leds1 <= NOT("0111011");
        	WHEN '0' => leds1 <= NOT("0010101"); 
			WHEN OTHERS => leds1 <= NOT("0000000");
    	END CASE;
	END PROCESS;
END Behavior;
