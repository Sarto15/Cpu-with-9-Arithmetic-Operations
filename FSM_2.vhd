LIBRARY ieee;
USE ieee.std_logic_1164.all;
USE ieee.numeric_std.all;

ENTITY FSM_2 IS
    PORT (
        clk           : IN  STD_LOGIC;
        resetn        : IN  STD_LOGIC;       -- active-low from KEY[0] (note: your reset logic uses '1' as reset in original)
        data_in       : IN  STD_LOGIC;       -- SW[0] ? controls state advance
        student_id    : OUT STD_LOGIC_VECTOR(3 DOWNTO 0);  -- to HEX3 (5102)
        YORN          : OUT STD_LOGIC;
        current_state : OUT STD_LOGIC_VECTOR(3 DOWNTO 0)   -- to 4x16 decoder
    );
END FSM_2;

ARCHITECTURE build OF FSM_2 IS
    TYPE state_type IS (s0, s1, s2, s3, s4, s5, s6, s7, s8);
    SIGNAL yfsm : state_type := s0;

    -- internal signals (use these inside processes; drive OUT ports from them)
    SIGNAL student_id_int   : STD_LOGIC_VECTOR(3 DOWNTO 0) := (others => '0');
    SIGNAL current_state_int: STD_LOGIC_VECTOR(3 DOWNTO 0) := (others => '0');

    -- Renamed constant to avoid conflict
    TYPE digit_array IS ARRAY (0 TO 8) OF STD_LOGIC_VECTOR(3 DOWNTO 0);
    CONSTANT ID_DIGITS : digit_array := (
        0 => "0101",  -- 5
        1 => "0000",  -- 0
        2 => "0001",  -- 1
        3 => "0011",  -- 3
        4 => "0001",  -- 1
        5 => "0101",  -- 5
        6 => "0001",  -- 1
        7 => "0000",  -- 0
        8 => "0010"   -- 2
    );
BEGIN
    -- State update process (synchronous)
    PROCESS (resetn, clk)
    BEGIN
        IF resetn = '1' THEN
            yfsm <= s0;
        ELSIF rising_edge(clk) THEN
            IF data_in = '1' THEN
                -- stay in current state (your original behavior)
                CASE yfsm IS
                    WHEN s0 => yfsm <= s0;
                    WHEN s1 => yfsm <= s1;
                    WHEN s2 => yfsm <= s2;
                    WHEN s3 => yfsm <= s3;
                    WHEN s4 => yfsm <= s4;
                    WHEN s5 => yfsm <= s5;
                    WHEN s6 => yfsm <= s6;
                    WHEN s7 => yfsm <= s7;
                    WHEN s8 => yfsm <= s8;
                END CASE;
            ELSE
                -- advance states when data_in = '0'
                CASE yfsm IS
                    WHEN s0 => yfsm <= s1;
                    WHEN s1 => yfsm <= s2;
                    WHEN s2 => yfsm <= s3;
                    WHEN s3 => yfsm <= s4;
                    WHEN s4 => yfsm <= s5;
                    WHEN s5 => yfsm <= s6;
                    WHEN s6 => yfsm <= s7;
                    WHEN s7 => yfsm <= s8;
                    WHEN s8 => yfsm <= s0;
                END CASE;
            END IF;
        END IF;
    END PROCESS;

    -- Moore outputs drive internal signals (combinational with yfsm)
    PROCESS (yfsm)
    BEGIN
        CASE yfsm IS
            WHEN s0 => 
                student_id_int    <= ID_DIGITS(0);
                current_state_int <= "0000";
            WHEN s1 =>
                student_id_int    <= ID_DIGITS(1);
                current_state_int <= "0001";
            WHEN s2 =>
                student_id_int    <= ID_DIGITS(2);
                current_state_int <= "0010";
            WHEN s3 =>
                student_id_int    <= ID_DIGITS(3);
                current_state_int <= "0011";
            WHEN s4 =>
                student_id_int    <= ID_DIGITS(4);
                current_state_int <= "0100";
            WHEN s5 =>
                student_id_int    <= ID_DIGITS(5);
                current_state_int <= "0101";
            WHEN s6 =>
                student_id_int    <= ID_DIGITS(6);
                current_state_int <= "0110";
            WHEN s7 =>
                student_id_int    <= ID_DIGITS(7);
                current_state_int <= "0111";
            WHEN s8 =>
                student_id_int    <= ID_DIGITS(8);
                current_state_int <= "1000";
        END CASE;
    END PROCESS;

    -- Drive OUT ports from internal signals (concurrent assignments)
    student_id    <= student_id_int;
    current_state <= current_state_int;

    -- YORN = '1' when student_id is odd (LSB = '1'), '0' when even
    YORN <= student_id_int(0);

END build;
