library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity ChemicalSafety_Dataflow is
    Port ( T : in  STD_LOGIC; -- Temperature
        P : in  STD_LOGIC; -- Pressure
        L : in  STD_LOGIC; -- Liquid Level
        M : in  STD_LOGIC; -- Manual Override
        A : out STD_LOGIC; -- Alarm
        V : out STD_LOGIC  -- Valve
    );
end ChemicalSafety_Dataflow;

architecture Dataflow of ChemicalSafety_Dataflow is
begin
    -- Alarm Sistemi: M (Manual) aktifse alarm her zaman kapalı (0).
    -- Değilse; Sıvı seviyesi (L) yüksekse VEYA (Sıcaklık ve Basınç) yüksekse alarm çalar.
    A <= (not M) and (L or (T and P));
    
    -- Vana Sistemi: M (Manual) aktifse vana her zaman açık (1).
    -- Değilse; Basınç (P) yüksekse VEYA (Sıcaklık ve Sıvı Seviyesi) yüksekse vana açılır.
    V <= M or P or (T and L);

end Dataflow;