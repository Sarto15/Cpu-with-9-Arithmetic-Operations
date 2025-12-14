LIBRARY ieee;
USE ieee.std_logic_1164.all;

ENTITY seg7 IS
	PORT (
    	bcd : IN STD_LOGIC_VECTOR(3 DOWNTO 0);
    	sign : IN STD_LOGIC;
    	leds1 : OUT STD_LOGIC_VECTOR(1 TO 7);
    	leds2 : OUT STD_LOGIC_VECTOR(1 TO 7)
	);
END seg7;

ARCHITECTURE Behavior OF seg7 IS
BEGIN
	PROCESS(bcd, sign)
	BEGIN
    	-- Handle sign display (leds2)
    	IF sign = '0' THEN
        	leds2 <= NOT("0000000"); -- Off or blank
    	ELSE
        	leds2 <= NOT("0000001"); -- Negative sign (e.g., dash)
    	END IF;

    	-- Handle BCD to 7-segment conversion (leds1)
    	CASE bcd IS
        	WHEN "0000" => leds1 <= NOT("1111110"); -- 0
        	WHEN "0001" => leds1 <= NOT("0110000"); -- 1
        	WHEN "0010" => leds1 <= NOT("1101101"); -- 2
        	WHEN "0011" => leds1 <= NOT("1111001"); -- 3
        	WHEN "0100" => leds1 <= NOT("0110011"); -- 4
        	WHEN "0101" => leds1 <= NOT("1011011"); -- 5
        	WHEN "0110" => leds1 <= NOT("1011111"); -- 6
        	WHEN "0111" => leds1 <= NOT("1110000"); -- 7
        	WHEN "1000" => leds1 <= NOT("1111111"); -- 8
        	WHEN "1001" => leds1 <= NOT("1110011"); -- 9
        	WHEN "1010" => leds1 <= NOT("1110111"); -- A
        	WHEN "1011" => leds1 <= NOT("0011111"); -- b
        	WHEN "1100" => leds1 <= NOT("1001110"); -- C
        	WHEN "1101" => leds1 <= NOT("0111101"); -- d
        	WHEN "1110" => leds1 <= NOT("1001111"); -- E
         WHEN "1111" => leds1 <= NOT("1000111"); -- F
        	WHEN OTHERS => leds1 <= NOT("0000000"); -- Blank for invalid inputs
    	END CASE;
	END PROCESS;
END Behavior;
