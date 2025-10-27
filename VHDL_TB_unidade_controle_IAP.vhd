LIBRARY ieee;
USE ieee.std_logic_1164.ALL;

ENTITY VHDL_TB_unidade_controle_IAP IS
END VHDL_TB_unidade_controle_IAP;

ARCHITECTURE behavior OF VHDL_TB_unidade_controle_IAP IS 

    COMPONENT vhd_unidade_controle_IAP
    PORT(
          A     : IN  std_logic;
          B     : IN  std_logic;
          F0    : IN  std_logic;
          F1    : IN  std_logic;
          Vem_1 : IN  std_logic;
          Saida : OUT std_logic;
          Vai_1 : OUT std_logic
        );
    END COMPONENT;
    

    signal A     : std_logic := '0';
    signal B     : std_logic := '0';
    signal F0    : std_logic := '0';
    signal F1    : std_logic := '0';
    signal Vem_1 : std_logic := '0';

    signal Saida : std_logic;
    signal Vai_1 : std_logic;
    
    signal CLK : std_logic := '0';
    constant CLK_period : time := 20 ns;

BEGIN

    uut: vhd_unidade_controle_IAP PORT MAP (
          A => A,
          B => B,
          F0 => F0,
          F1 => F1,
          Vem_1 => Vem_1,
          Saida => Saida,
          Vai_1 => Vai_1
        );

    CLK_process :process
    begin
		CLK <= '0';
		wait for CLK_period/2;
		CLK <= '1';
		wait for CLK_period/2;
    end process;

    stim_proc: process
    begin		
        -- Inicialização
        A <= '0'; B <= '0'; F1 <= '0'; F0 <= '0'; Vem_1 <= '0';
        wait for CLK_period;
        
        -- 1. Teste AND (F1F0 = "00"). Caso: 1 AND 0 = 0
        F1 <= '0'; F0 <= '0';
        A <= '1'; 
        B <= '0';
        wait for 2 * CLK_period;
        
        -- 2. Teste OR (F1F0 = "01"). Caso: 1 OR 0 = 1
        F1 <= '0'; F0 <= '1';
        A <= '1'; 
        B <= '0';
        wait for 2 * CLK_period;
        
        -- 3. Teste NOT B (F1F0 = "10"). Caso: NOT 1 = 0
        F1 <= '1'; F0 <= '0';
        A <= '1';
        B <= '1';
        wait for 2 * CLK_period;

        -- 4. Teste SOMA (F1F0 = "11"). Caso: 1 + 1 + 1 = 1 com Vai_1 = 1
        F1 <= '1'; F0 <= '1';
        A <= '1'; 
        B <= '1';
        Vem_1 <= '1';
        wait for 2 * CLK_period;

        -- Teste de transição rápida (SOMA 0 + 1 + 0 = 1)
        A <= '0';
        B <= '1';
        Vem_1 <= '0';
        wait for 2 * CLK_period;
        
        wait;
    end process;

END;