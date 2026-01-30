# Chemical Safety Control Circuit (VHDL)

Bu proje, bir kimyasal işlem ünitesi için tasarlanmış güvenlik kontrol devresinin VHDL implementasyonudur. Devre, sıcaklık, basınç ve sıvı seviyesi sensörlerinden gelen verileri işleyerek Alarm ve Vana (Valve) çıkışlarını kontrol eder.

## 📌 Proje Özeti
Sistem 4 giriş ve 2 çıkıştan oluşmaktadır:
- **Girişler:** Sıcaklık (T), Basınç (P), Sıvı Seviyesi (L) ve Manuel Kontrol (M).
- **Çıkışlar:** Alarm (A) ve Vana (V).

## 🛠 Tasarım Yöntemleri
Proje iki farklı VHDL modelleme tekniği kullanılarak gerçekleştirilmiştir:
1. **Dataflow Modeling:** Boolean denklemleri (SOP) doğrudan kullanılarak tasarlandı.
2. **Structural Modeling:** Temel mantık kapıları (AND, OR, NOT) oluşturulup birbirine bağlanarak tasarlandı.

## 📂 Dosya İçeriği
- `ChemicalSafety_Dataflow.vhd`: Veri akışı (Dataflow) modeli.
- `ChemicalSafety_Structural.vhd`: Yapısal (Structural) model.
- `ChemicalSafety_Dataflow_tb.vhd`: Tasarımı doğrulamak için hazırlanan Testbench dosyası.
- `Gates/`: Temel kapı tasarımları (inv_gate, and2_gate, or2_gate).

## 🚀 Simülasyon
Tasarım, doğruluk tablosundaki tüm durumlar (0000 - 1111) için test edilmiş ve Manuel Override (M) durumunun önceliği doğrulanmıştır.
