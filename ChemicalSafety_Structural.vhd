library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity ChemicalSafety_Structural is
    Port ( T : in  STD_LOGIC;
        P : in  STD_LOGIC;
        L : in  STD_LOGIC;
        M : in  STD_LOGIC;
        A : out STD_LOGIC;
        V : out STD_LOGIC);
end ChemicalSafety_Structural;

architecture Structural of ChemicalSafety_Structural is

    -- Kullanılacak kapıların tanımlanması
    component inv_gate is
        Port ( a : in STD_LOGIC; y : out STD_LOGIC);
    end component;

    component and2_gate is
        Port ( a : in STD_LOGIC; b : in STD_LOGIC; y : out STD_LOGIC);
    end component;

    component or2_gate is
        Port ( a : in STD_LOGIC; b : in STD_LOGIC; y : out STD_LOGIC);
    end component;

    -- Ara bağlantı kabloları (Signals)
    signal not_M     : STD_LOGIC; -- M'nin tersi
    signal T_and_P   : STD_LOGIC; -- T ve P çarpımı
    signal L_or_TP   : STD_LOGIC; -- L + TP toplamı
    
    signal T_and_L   : STD_LOGIC; -- T ve L çarpımı
    signal M_or_P    : STD_LOGIC; -- M ve P toplamı

begin
    -- --- ALARM DEVRESİ ---
    -- Denklem: A = M' . (L + T.P)
    
    G1: inv_gate port map (a => M, y => not_M);           -- M'yi tersle
    G2: and2_gate port map (a => T, b => P, y => T_and_P); -- T.P
    G3: or2_gate port map (a => L, b => T_and_P, y => L_or_TP); -- L + (T.P)
    G4: and2_gate port map (a => not_M, b => L_or_TP, y => A);  -- Sonuç A'ya

    -- --- VANA DEVRESİ ---
    -- Denklem: V = M + P + (T.L) -> (M + P) + (T.L) şeklinde grupladım.
    
    G5: and2_gate port map (a => T, b => L, y => T_and_L); -- T.L
    G6: or2_gate port map (a => M, b => P, y => M_or_P);   -- M + P
    G7: or2_gate port map (a => M_or_P, b => T_and_L, y => V); -- Sonuç V'ye

end Structural;