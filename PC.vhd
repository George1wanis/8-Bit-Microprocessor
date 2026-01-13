----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 08/13/2025 07:57:17 PM
-- Design Name: 
-- Module Name: PC - Behavioral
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

entity PC is
    Port ( 
    CLK : in std_logic ;
    reset: in std_logic;
    PC_out : out std_logic_vector (2 downto 0)
    );
end PC;

architecture Behavioral of PC is

signal cout : std_logic_vector(2 downto 0) := "000";  

begin
process(reset, clk)
begin
    if (reset = '1') then
        cout <= "000";
    elsif (rising_edge(clk)) then
        if (cout = "111") then
            cout <= "000";
        else
            cout <= std_logic_vector(unsigned(cout) + 1);
        end if;
    end if;
end process; 
     PC_out <= cout;
end Behavioral;
