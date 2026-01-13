----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 08/15/2025 01:09:43 AM
-- Design Name: 
-- Module Name: Reg_File - Behavioral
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

entity Reg_File is
    Port ( 
      CLK : in std_logic ;
     A_addr : in std_logic_vector (1 downto 0);
     B_addr : in std_logic_vector (1 downto 0);
     C_addr : in std_logic_vector (1 downto 0);
     C : in std_logic_vector (7 downto 0);
     
     A : out std_logic_vector (7 downto 0);
     B : out std_logic_vector (7 downto 0)
    
    );
end Reg_File;
 
architecture Behavioral of Reg_File is
 type Reg_File is array (3 downto 0) of std_logic_vector (7 downto 0);
 
 signal reg : reg_File := (
         "10101010",
         "01010101",
         "00001111",
         "11110000" 
         );

begin

 process (CLK)
 begin
    if (rising_edge(clk)) then
      reg ( TO_INTEGER(unsigned(C_addr))) <= C ;
       
    end if;
  end process;   

 A <=  reg ( TO_INTEGER(unsigned(A_addr)));
 B <=  reg ( TO_INTEGER(unsigned(B_addr)));
 

end Behavioral;














