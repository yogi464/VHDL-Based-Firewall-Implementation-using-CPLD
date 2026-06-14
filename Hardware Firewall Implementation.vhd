-- Hardware Firewall Implementation 
-- Target Device: XC9572 CPLD 
-- Logic: Blocks incoming 8-bit data array if it matches the 8-bit Firewall Pattern 
 
 
library IEEE; use IEEE.STD_LOGIC_1164.ALL; 
 entity firewall is Port ( 
-- 8 Input Data Switches sw0 : in STD_LOGIC; sw1 : in STD_LOGIC; sw2 : in STD_LOGIC; sw3 : in STD_LOGIC; sw4 : in STD_LOGIC; sw5 : in STD_LOGIC; sw6 : in STD_LOGIC; sw7 : in STD_LOGIC; 
-- 8 Firewall Pattern Switches fsw0 : in STD_LOGIC; fsw1 : in STD_LOGIC; fsw2 : in STD_LOGIC; fsw3 : in STD_LOGIC; fsw4 : in STD_LOGIC; fsw5 : in STD_LOGIC; fsw6 : in STD_LOGIC; fsw7 : in STD_LOGIC; -- 8 LED Outputs led0 : out STD_LOGIC; led1 : out STD_LOGIC; led2 : out STD_LOGIC; led3 : out STD_LOGIC; led4 : out STD_LOGIC; led5 : out STD_LOGIC; led6 : out STD_LOGIC; led7 : out STD_LOGIC; 
 
 
 
-- Buzzer Output 
buzzer : out STD_LOGIC 
); 
end firewall; 
 architecture Behavioral of firewall is signal data_in : STD_LOGIC_VECTOR(7 downto 0); signal fw_pat : STD_LOGIC_VECTOR(7 downto 0); signal blocked : STD_LOGIC; 
begin 
-- Group individual pins into vectors data_in <= sw7 & sw6 & sw5 & sw4 & sw3 & sw2 & sw1 & sw0; fw_pat <= fsw7 & fsw6 & fsw5 & fsw4 & fsw3 & fsw2 & fsw1 & 
fsw0; 
 
-- Firewall: compare input with firewall pattern blocked <= '1' when (data_in = fw_pat) else '0'; 
 
-- If blocked: all LEDs OFF. Otherwise: LEDs show input data led0 <= '0' when blocked = '1' else sw0; led1 <= '0' when blocked = '1' else sw1; led2 <= '0' when blocked = '1' else sw2; led3 <= '0' when blocked = '1' else sw3; led4 <= '0' when blocked = '1' else sw4; led5 <= '0' when blocked = '1' else sw5; led6 <= '0' when blocked = '1' else sw6; led7 <= '0' when blocked = '1' else sw7; 
 
-- Buzzer output logic: ON when condition arises (blocked = 
1), OFF when false buzzer <= blocked; end Behavioral; 
 
 
