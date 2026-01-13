----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 08/12/2025 01:04:00 PM
-- Design Name: 
-- Module Name: 1-bit Subtractor - Behavioral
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

entity Subtractor_1bit is
    Port (
        A, B, Bin : in  STD_LOGIC;
        Diff, Bout : out STD_LOGIC
    );
end Subtractor_1bit;

architecture Behavioral of Subtractor_1bit is
begin
    Diff  <= A xor B xor Bin;
    Bout  <= (not A and (B or Bin)) or (B and Bin);

end Behavioral;
