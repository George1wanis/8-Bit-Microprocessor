----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 08/15/2025 02:00:03 AM
-- Design Name: 
-- Module Name: Processor - Behavioral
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

entity Processor is
    Port ( 
        CLK    : in  STD_LOGIC;
        Reset  : in  STD_LOGIC;
        Y      : out STD_LOGIC_VECTOR (0 to 7);
        status : out STD_LOGIC_VECTOR (0 to 3)
    );
end Processor;

architecture Behavioral of Processor is

    -- Component declarations
    component PC is
        Port ( 
            CLK     : in std_logic;
            reset   : in std_logic;
            PC_out  : out std_logic_vector (2 downto 0)
        );
    end component;

    component Instruction_Memory is
        Port ( 
            inst_addr : in std_logic_vector (2 downto 0);
            opcode    : out std_logic_vector (2 downto 0);
            A_addr    : out std_logic_vector (1 downto 0);
            B_addr    : out std_logic_vector (1 downto 0);
            C_addr    : out std_logic_vector (1 downto 0)
        );
    end component;

    component ALU is
        Port (
            A      : in  STD_LOGIC_VECTOR (7 downto 0);
            B      : in  STD_LOGIC_VECTOR (7 downto 0);
            S      : in  STD_LOGIC_VECTOR (2 downto 0); -- Operation select
            Y      : out STD_LOGIC_VECTOR (7 downto 0); -- Result
            status : out STD_LOGIC_VECTOR (3 downto 0)  -- Flags
        );
    end component;

    component Reg_File is
        Port ( 
            CLK    : in std_logic;
            A_addr : in std_logic_vector (1 downto 0);
            B_addr : in std_logic_vector (1 downto 0);
            C_addr : in std_logic_vector (1 downto 0);
            C      : in std_logic_vector (7 downto 0);  -- Data to write
            A      : out std_logic_vector (7 downto 0); -- Operand A
            B      : out std_logic_vector (7 downto 0)  -- Operand B
        );
    end component;

    -- Internal signals
    signal PC_out : std_logic_vector (2 downto 0);
    
    signal opcode : std_logic_vector (2 downto 0);
    signal A_addr : std_logic_vector (1 downto 0);
    signal B_addr : std_logic_vector (1 downto 0);
    signal C_addr : std_logic_vector (1 downto 0);
    
    signal A, B, C : std_logic_vector (7 downto 0);

begin

    -- Program Counter
    Pc_U : PC 
        port map (
            CLK     => CLK,
            reset   => Reset,
            PC_out  => PC_out
        ); 

    -- Instruction Memory
    instr_U : Instruction_Memory 
        port map (
            inst_addr => PC_out,
            opcode    => opcode,
            A_addr    => A_addr,
            B_addr    => B_addr, 
            C_addr    => C_addr 
        );

    -- Register File
    Reg_U: Reg_File 
        port map (
            CLK     => CLK,
            A_addr  => A_addr,
            B_addr  => B_addr, 
            C_addr  => C_addr,
            C       => C,   -- Write ALU result into register file
            A       => A,
            B       => B
        );

    -- ALU
    ALU_U : ALU 
        port map (
            A      => A,
            B      => B,
            S      => opcode,
            Y      => C,       -- ALU result goes to C
            status => status
        );

    -- Output from ALU
    Y <= C;

end Behavioral;
