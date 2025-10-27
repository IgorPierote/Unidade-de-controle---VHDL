----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 22:57:16 10/20/2025 
-- Design Name: 
-- Module Name: vhd_unidade_controle_IAP - Behavioral 
-- Project Name: 
-- Target Devices: 
-- Tool versions: 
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
-- any Xilinx primitives in this code.
--library UNISIM;
--use UNISIM.VComponents.all;

entity vhd_unidade_controle_IAP is
    port (
        A       : in  STD_LOGIC;
        B       : in  STD_LOGIC;
        F0      : in  STD_LOGIC;
        F1      : in  STD_LOGIC;
        Vem_1   : in  STD_LOGIC;
        
        Saida   : out STD_LOGIC;
        Vai_1   : out STD_LOGIC
    );
end vhd_unidade_controle_IAP;

architecture Behavioral of vhd_unidade_controle_IAP is

    signal H0, H1, H2, H3 : STD_LOGIC;
    signal L0, L1, L2, L3 : STD_LOGIC;
    
    signal AxorB : STD_LOGIC;
    signal AB_signal : STD_LOGIC;
    signal S_Sum : STD_LOGIC;
    
    signal F_select : STD_LOGIC_VECTOR(1 downto 0);

begin

    F_select <= F1 & F0; 

    H0 <= (not F1) and (not F0); 
    H1 <= (not F1) and F0;
    H2 <= F1 and (not F0);
    H3 <= F1 and F0; 

    L0 <= A and B;
    L1 <= A or B;
    L2 <= not B;
    L3 <= A;

    AxorB <= A xor B;
    AB_signal <= A and B;
    
    S_Sum <= (AxorB xor Vem_1);

    with F_select select
        Saida <= 
            L0 when "00",
            L1 when "01",
            L2 when "10",
            S_Sum when others;

    Vai_1 <= ((A and B) or (AxorB and Vem_1)) when F_select = "11" else '0';

end Behavioral;