----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 08/12/2025 10:45:14 AM
-- Design Name: 
-- Module Name: Adder_1bit - Behavioral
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

entity Adder_1bit is
    Port ( A,B,CIn : in STD_LOGIC;
           sum,COut : out STD_LOGIC);
end Adder_1bit;

architecture Behavioral of Adder_1bit is

begin

Sum  <= A xor B xor Cin;
    Cout <= (A and B) or (Cin and (A xor B));
    
end Behavioral;
