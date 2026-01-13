----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 08/15/2025 01:09:43 AM
-- Design Name: 
-- Module Name: Instruction_Memory - Behavioral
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

entity Instruction_Memory is
    Port ( inst_addr : in std_logic_vector (2 downto 0);
           opcode: out std_logic_vector (2 downto 0);
           A_addr  : out std_logic_vector (1 downto 0);
           B_addr : out std_logic_vector (1 downto 0);
           C_addr : out std_logic_vector (1 downto 0)
    );
end Instruction_Memory;
  
architecture Behavioral of Instruction_Memory is

type Instruction_set is array (7 downto 0) of std_logic_vector (8 downto 0);

signal instruction : Instruction_set := (
         "000000111",                
         "001010010",   --    001    |   01   |   00    |   10 
         "010101100",   --     op    | A_addr | b_addr  | c_addr
         "011110010",
         "100000111",        
         "101101100",
         "110000110",
         "000011011" );

begin

opcode <=  instruction ( TO_INTEGER(unsigned(inst_addr )))(8 downto 6);
 
A_addr <=  instruction ( TO_INTEGER(unsigned(inst_addr )))(5 downto 4);

B_addr <=  instruction (TO_INTEGER(unsigned(inst_addr )))(3 downto 2);

C_addr <=  instruction ( TO_INTEGER(unsigned(inst_addr )))(1 downto 0);

end Behavioral;
