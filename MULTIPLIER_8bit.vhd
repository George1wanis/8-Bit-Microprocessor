----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 08/13/2025 01:51:49 PM
-- Design Name: 
-- Module Name: MULTIPLIER_8bit - Behavioral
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
use IEEE.numeric_std.all;
-- Uncomment the following library declaration if using
-- arithmetic functions with Signed or Unsigned values
--use IEEE.NUMERIC_STD.ALL;

-- Uncomment the following library declaration if instantiating
-- any Xilinx leaf cells in this code.
--library UNISIM;
--use UNISIM.VComponents.all;

entity MULTIPLIER_8bit is
    Port ( A,B : in STD_LOGIC_VECTOR (0 to 7);
           Result : out STD_LOGIC_VECTOR (0 to 7)           
            );
end MULTIPLIER_8bit;
architecture Behavioral of MULTIPLIER_8bit is

signal mult : std_logic_vector (15 downto 0);
begin

mult <= std_logic_vector(unsigned(A)*unsigned(b));

result <= mult (7 downto 0);



end Behavioral;
