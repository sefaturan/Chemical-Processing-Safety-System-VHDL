library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity ChemicalSafety_Dataflow_tb is
-- Testbench entity'si boştur, port barındırmaz.
end ChemicalSafety_Dataflow_tb;

architecture Behavior of ChemicalSafety_Dataflow_tb is

    -- Test edilecek modülün (UUT) bileşen tanımı
    -- Buradaki isim ve portlar ChemicalSafety_Dataflow.vhd ile AYNI olmalıdır.
    component ChemicalSafety_Dataflow
    Port(
        T : in  STD_LOGIC;
        P : in  STD_LOGIC;
        L : in  STD_LOGIC;
        M : in  STD_LOGIC;
        A : out STD_LOGIC;
        V : out STD_LOGIC
    );
end component;

    -- Giriş sinyalleri (Başlangıç değerleri '0' verildi)
signal T : std_logic := '0';
signal P : std_logic := '0';
signal L : std_logic := '0';
signal M : std_logic := '0';

    -- Çıkış sinyalleri
signal A : std_logic;
signal V : std_logic;

begin
    -- Modülü bağlama işlemi (Port Map)
    uut: ChemicalSafety_Dataflow PORT MAP (
        T => T,
        P => P,
        L => L,
        M => M,
        A => A,
        V => V
    );

    -- Test Senaryosu (Stimulus Process)
    stim_proc: process
    begin
        -- 1. DURUM: Her şey normal (0000)
        M <= '0'; T <= '0'; P <= '0'; L <= '0';
        wait for 10 ns;

        -- 2. DURUM: Sadece Sıvı Seviyesi Yüksek (Alarm çalmalı)
        L <= '1';
        wait for 10 ns;

        -- 3. DURUM: Sadece Basınç Yüksek (Vana açılmalı)
        L <= '0'; P <= '1';
        wait for 10 ns;

        -- 4. DURUM: T ve P Yüksek (Alarm çalmalı)
        P <= '1'; T <= '1';
        wait for 10 ns;

        -- 5. DURUM: Manual Override Testi (M=1)
        -- Alarm SUSMALI, Vana AÇILMALI
        M <= '1'; T <= '1'; P <= '1'; L <= '1';
        wait for 10 ns;
        
        -- M kapandığında sistem normale dönmeli
        M <= '0';
        wait for 10 ns;

        wait; -- Simülasyonu burada durdur
    end process;

end Behavior;