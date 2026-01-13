----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 08/12/2025 12:45:07 PM
-- Design Name: 
-- Module Name: ADDER_8bit - Behavioral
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

-- Uncomment the following library declaration if using
-- arithmetic functions with Signed or Unsigned values
--use IEEE.NUMERIC_STD.ALL;

-- Uncomment the following library declaration if instantiating
-- any Xilinx leaf cells in this code.
--library UNISIM;
--use UNISIM.VComponents.all;
entity ADDER_8bit is
    Port (
        A    : in  STD_LOGIC_VECTOR (7 downto 0);
        B    : in  STD_LOGIC_VECTOR (7 downto 0);
        Cin  : in  STD_LOGIC;
        Sum  : out STD_LOGIC_VECTOR (7 downto 0);
        Cout : out STD_LOGIC
    );
end ADDER_8bit;

architecture Behavioral of ADDER_8bit is
    component Adder_1bit is
        Port (
            A, B, Cin : in  STD_LOGIC;
            Sum, Cout : out STD_LOGIC
        );
    end component;

    signal carry : STD_LOGIC_VECTOR(8 downto 1);
begin
    

    add0 : Adder_1bit port map (A(0), B(0), '0' , Sum(0), carry(1));
    add1 : Adder_1bit port map (A(1), B(1), carry(1), Sum(1), carry(2));
    add2 : Adder_1bit port map (A(2), B(2), carry(2), Sum(2), carry(3));
    add3 : Adder_1bit port map (A(3), B(3), carry(3), Sum(3), carry(4));
    add4 : Adder_1bit port map (A(4), B(4), carry(4), Sum(4), carry(5));
    add5 : Adder_1bit port map (A(5), B(5), carry(5), Sum(5), carry(6));
    add6 : Adder_1bit port map (A(6), B(6), carry(6), Sum(6), carry(7));
    add7 : Adder_1bit port map (A(7), B(7), carry(7), Sum(7), carry(8));

    Cout <= carry(8);
end Behavioral;
