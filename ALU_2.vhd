LIBRARY IEEE;
USE IEEE.STD_LOGIC_1164.ALL;
USE IEEE.NUMERIC_STD.ALL;

ENTITY ALU_2 IS
    PORT (
        Clock       : IN  STD_LOGIC;                                      -- input clock signal
        A, B        : IN  UNSIGNED(7 DOWNTO 0);                           -- 8-bit inputs from latches A and B
        student_id  : IN  UNSIGNED(3 DOWNTO 0);                           -- 4-bit student id from FSM
        OP          : IN  UNSIGNED(15 DOWNTO 0);                          -- 16-bit selector for Operation from Decoder
        Neg         : OUT STD_LOGIC;                                      -- is the result negative? Set-ve bit output
        R1          : OUT UNSIGNED(3 DOWNTO 0);                           -- lower 4-bits of 8-bit Result Output
        R2          : OUT UNSIGNED(3 DOWNTO 0)                            -- higher 4-bits of 8-bit Result Output
    );
END ALU_2;

ARCHITECTURE calculation OF ALU_2 IS
    SIGNAL Reg1, Reg2, Result : UNSIGNED(7 DOWNTO 0) := (OTHERS => '0');
    SIGNAL Reg4               : UNSIGNED(0 TO 7);

BEGIN
    Reg1 <= A;  -- temporarily store A in Reg1 local variable
    Reg2 <= B;  -- temporarily store B in Reg2 local variable

    PROCESS (Clock, OP)
    BEGIN
        IF rising_edge(Clock) THEN  -- Do the calculation @ positive edge of clock cycle.
            CASE OP IS
                WHEN "0000000000000001" => 
                    -- Increment A by 2
                    Result <= Reg1 + "00000010"; -- 53
						  Neg <= '0';
                WHEN "0000000000000010" => 
						  -- Shift B to right by two bits, input bit = 0 (SHR)
                    Result <= "00" & Reg2(7 downto 2); -- 00
                WHEN "0000000000000100" => 
                    Result <= "1111" & Reg1(7 downto 4); -- F5
						  Neg <= '0';
                WHEN "0000000000001000" => 
                    -- Find the smaller value of A and B and produce the results ( Min(A,B) )
                    IF Reg1 > Reg2 THEN -- 02
								Result <= Reg2;
						  ELSE
								Result <= Reg1;
						  END IF;
						  Neg <= '0';
                WHEN "0000000000010000" => 
                    -- Rotate A to right by two bits (ROR)
                    Result <= A(1 downto 0) & A(7 downto 2); -- 54 04 45
						  Neg <= '0';
                WHEN "0000000000100000" => 
                    -- Invert the bit-significance order of B
                    Result <= B(0) & B(1) & B(2) & B(3) & B(4) & B(5) & B(6) & B(7); -- 40 
						  Neg <= '0';
                WHEN "0000000001000000" =>
                    -- Produce the result of XORing A and B
                    Result <= Reg1 XOR Reg2; 
						  Neg <= '0';
                WHEN "0000000010000000" => 
                    -- Produce the summation of A and B, then decrease it by 4
                    Result <= Reg1 + Reg2 + ((NOT "00000100") + 1); -- 4F
						  IF Reg1 < Reg2 THEN
                        Neg <= '1';
                    ELSE
                        Neg <= '0';
                    END IF;
                WHEN "0000000100000000" => 
                    -- Produce all high bits on the output
                    Result <= "11111111"; -- FF
						  Neg <= '0';
                WHEN OTHERS => 
                    -- Don't care, do nothing
                    Result <= "00000000";
						  Neg <= '0';
            END CASE;
        END IF;
    END PROCESS;

    R1 <= Result(3 DOWNTO 0);   -- Since the output seven segments can only 4-bits...
    R2 <= Result(7 DOWNTO 4);   -- split the 8-bit to two 4-bits.
END calculation;