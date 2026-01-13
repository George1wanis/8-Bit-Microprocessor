----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 08/12/2025 01:37:35 PM
-- Design Name: 
-- Module Name: Greater_Than - Behavioral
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

entity Greater_Than is
    Port (
        A      : in  STD_LOGIC_VECTOR (7 downto 0);
        B      : in  STD_LOGIC_VECTOR (7 downto 0);
        Result : out STD_LOGIC_VECTOR (7 downto 0)
    );
end Greater_Than;

architecture Structural of Greater_Than is

    -- Subtractor component declaration
    component SUBTRACTOR_8bit is
        Port (
            A    : in  STD_LOGIC_VECTOR (7 downto 0);
            B    : in  STD_LOGIC_VECTOR (7 downto 0);
            Bin  : in  STD_LOGIC;
            Diff : out STD_LOGIC_VECTOR (7 downto 0);
            Bout : out STD_LOGIC
        );
    end component;

    -- Internal signals
    signal diff_sig : STD_LOGIC_VECTOR (7 downto 0);
    signal bout_sig : STD_LOGIC;

begin

    -- Instantiate the subtractor
    U1: SUBTRACTOR_8bit
        port map (
            A    => A,
            B    => B,
            Bin  => '0',       -- No borrow in
            Diff => diff_sig,
            Bout => bout_sig
        );

    -- Greater than condition: Borrow Out = 0
    Result <= (others => '1') when bout_sig = '0' else
              (others => '0');

end Structural;
