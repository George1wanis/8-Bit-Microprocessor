----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 08/12/2025 02:03:54 PM
-- Design Name: 
-- Module Name: Top_Module - Behavioral
-- Project Name: 
-- Target Devices: 
-- Tool Versions: 
-- Description: 
-- 
-- Dependencies: 
-- 
-- Revision:
-- Revision 0.01 - File Created
-- Additional Comments:
-- 
----------------------------------------------------------------------------------

library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity ALU is
    Port (
        A      : in  STD_LOGIC_VECTOR (7 downto 0); -- Operand A
        B      : in  STD_LOGIC_VECTOR (7 downto 0); -- Operand B
        S      : in  STD_LOGIC_VECTOR (2 downto 0); -- Operation select
        Y      : out STD_LOGIC_VECTOR (7 downto 0); -- Result
        status : out STD_LOGIC_VECTOR (3 downto 0)  -- Flags: [Zero, Negative, Carry, Unused]
    );
end ALU;

architecture Structural of ALU is

    component SUBTRACTOR_8bit is
        Port (
            A    : in  STD_LOGIC_VECTOR (7 downto 0);
            B    : in  STD_LOGIC_VECTOR (7 downto 0);
            Bin  : in  STD_LOGIC;
            Diff : out STD_LOGIC_VECTOR (7 downto 0);
            Bout : out STD_LOGIC
        );
    end component;

    component ADDER_8bit is
        Port (
            A    : in  STD_LOGIC_VECTOR (7 downto 0);
            B    : in  STD_LOGIC_VECTOR (7 downto 0);
            Cin  : in  STD_LOGIC;
            Sum  : out STD_LOGIC_VECTOR (7 downto 0);
            Cout : out STD_LOGIC
        );
    end component;

    component Greater_Than is
        Port (
            A      : in  STD_LOGIC_VECTOR (7 downto 0);
            B      : in  STD_LOGIC_VECTOR (7 downto 0);
            Result : out STD_LOGIC_VECTOR (7 downto 0)
        );
    end component;

    component Less_than is
        Port (
            A      : in  STD_LOGIC_VECTOR (7 downto 0);
            B      : in  STD_LOGIC_VECTOR (7 downto 0);
            Result : out STD_LOGIC_VECTOR (7 downto 0)
        );
    end component;

    component MULTIPLIER_8bit is
        Port (
            A      : in  STD_LOGIC_VECTOR (7 downto 0);
            B      : in  STD_LOGIC_VECTOR (7 downto 0);
            Result : out STD_LOGIC_VECTOR (7 downto 0)
        );
    end component;

    component anding is
        Port (
            A : in  STD_LOGIC_VECTOR(7 downto 0);
            B : in  STD_LOGIC_VECTOR(7 downto 0);
            Y : out STD_LOGIC_VECTOR(7 downto 0)
        );
    end component;

    component odd_parity is
        Port (
            A : in  STD_LOGIC_VECTOR(7 downto 0);
            B : in  STD_LOGIC_VECTOR(7 downto 0);
            Y : out STD_LOGIC_VECTOR(7 downto 0)
        );
    end component;

    signal sum_res     : STD_LOGIC_VECTOR(7 downto 0);
    signal sub_res     : STD_LOGIC_VECTOR(7 downto 0);
    signal mult_res    : STD_LOGIC_VECTOR(7 downto 0);
    signal gt_res      : STD_LOGIC_VECTOR(7 downto 0);
    signal lt_res      : STD_LOGIC_VECTOR(7 downto 0);
    signal cout_add    : STD_LOGIC;
    signal bout_sub    : STD_LOGIC;
    signal Y_internal  : STD_LOGIC_VECTOR(7 downto 0);
    signal odd_p_res   : STD_LOGIC_VECTOR(7 downto 0);
    signal and_res     : STD_LOGIC_VECTOR(7 downto 0);

begin
    ADD_U : ADDER_8bit port map (
        A => A, B => B, Cin => '0',
        Sum => sum_res, Cout => cout_add
    );

    SUB_U : SUBTRACTOR_8bit port map (
        A => A, B => B, Bin => '0',
        Diff => sub_res, Bout => bout_sub
    );

    MULT_U : MULTIPLIER_8bit port map (
        A => A, B => B, Result => mult_res
    );

    GT_U : Greater_Than port map (
        A => A, B => B, Result => gt_res
    );

    LT_U : Less_than port map (
        A => A, B => B, Result => lt_res
    );

    odd_p : odd_parity port map (
        A => A, B => B, Y => odd_p_res
    );

    and_U : anding port map (
        A => A, B => B, Y => and_res
    );

    -- Operation selector
    process(S, sum_res, sub_res, mult_res, gt_res, lt_res, odd_p_res, and_res)
    begin
        case S is
            when "000" => Y_internal <= sum_res;   -- ADD
            when "001" => Y_internal <= sub_res;   -- SUBTRACT
            when "010" => Y_internal <= mult_res;  -- MULTIPLY
            when "011" => Y_internal <= gt_res;    -- GREATER THAN
            when "100" => Y_internal <= lt_res;    -- LESS THAN
            when "101" => Y_internal <= odd_p_res; -- ODD PARITY
            when "110" => Y_internal <= and_res;   -- AND
            when others => Y_internal <= (others => '0');
        end case;
    end process;

    Y <= Y_internal;
  -- Status flags
-- status(0): Zero flag (Y = 0)
-- status(1): Negative flag (MSB of Y)
-- status(2): Carry/Borrow flag
-- status(3): overflow in ADD/sub/mult flag
status(0) <= '1' when Y_internal <= "00000000" else '0';
status(1) <= Y_internal(7) when S = "001" else '0' ;
status(2) <= cout_add when S = "000" else  
             bout_sub when S = "001" else  
             '0';                         
status(3) <= '1' when (S = "010" and unsigned(A) * unsigned(B) > 255) else 
                cout_add when S = "000" else 
             bout_sub when S = "001" else  
             '0';                          
end Structural;