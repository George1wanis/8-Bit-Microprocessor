----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 08/12/2025 01:21:15 PM
-- Design Name: 
-- Module Name: Subtractor_8_bit - Behavioral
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

entity SUBTRACTOR_8bit is
    Port (
        A    : in  STD_LOGIC_VECTOR (7 downto 0);
        B    : in  STD_LOGIC_VECTOR (7 downto 0);
        Bin  : in  STD_LOGIC := '0';
        Diff : out STD_LOGIC_VECTOR (7 downto 0);
        Bout : out STD_LOGIC
    );
end SUBTRACTOR_8bit;

architecture Behavioral of SUBTRACTOR_8bit is
    component Subtractor_1bit is
        Port (
            A, B, Bin : in  STD_LOGIC;
            Diff, Bout : out STD_LOGIC
        );
    end component;

    signal borrow : STD_LOGIC_VECTOR(8 downto 1);
begin
   

    sub0 : Subtractor_1bit port map (A(0), B(0),bin , Diff(0), borrow(1));
    sub1 : Subtractor_1bit port map (A(1), B(1), borrow(1), Diff(1), borrow(2));
    sub2 : Subtractor_1bit port map (A(2), B(2), borrow(2), Diff(2), borrow(3));
    sub3 : Subtractor_1bit port map (A(3), B(3), borrow(3), Diff(3), borrow(4));
    sub4 : Subtractor_1bit port map (A(4), B(4), borrow(4), Diff(4), borrow(5));
    sub5 : Subtractor_1bit port map (A(5), B(5), borrow(5), Diff(5), borrow(6));
    sub6 : Subtractor_1bit port map (A(6), B(6), borrow(6), Diff(6), borrow(7));
    sub7 : Subtractor_1bit port map (A(7), B(7), borrow(7), Diff(7), borrow(8));

    Bout <= borrow(8);
end Behavioral;
