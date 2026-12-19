# Resumo técnico

Fonte: Google Doc "Resumo Técnico - Projeto Contagem de Veículos" (pasta "Contagem de veículos" no Drive), versão de 19/12/2026.

## 1. Visão geral

Sistema autônomo de filmagem contínua para contagem de veículos em campo, sem DVR/NVR e sem internet contínua após a configuração inicial. Instalação a ~3 m de altura (primeiro terço) de um poste circular de concreto de 9 m (±1 m), com cintas metálicas e suporte impresso em 3D.

## 2. Câmera e armazenamento

- **Modelo:** Hikvision DS-2CV1023G2-LIDWF (bullet IP Wi-Fi 6), 2 MP (1080p).
- **Conectividade:** Wi-Fi 6 para configuração inicial via Hik-Connect (celular/hotspot); depois grava offline. RJ45 fica ocioso e vedado em campo.
- **Visão noturna:** IR + LED branco (até 30 m). Recomendação: só IR à noite, LED branco desligado, para poupar bateria.
- **Proteção:** IP66.
- **Alimentação:** 12 V DC, máx. 6,5 W (~0,55 A com IR).
- **Armazenamento:** microSD até 512 GB, linha *High Endurance*, gravação contínua 24 h com sobrescrita.

## 3. Alimentação e autonomia (12 V)

Baterias VRLA/AGM não devem passar de 70–80 % de descarga.

| Bateria | Dimensões | Peso | Autonomia (IR) | Observações |
|---|---|---|---|---|
| Elgin 12V 7Ah (82315, alarme) | ~151 × 65 × 100 mm | 1,55–1,8 kg | ~10–13 h | Placas leves, uso standby |
| Elgin 12V 7Ah (82293 / EG 12-7) | ~151 × 65 × 100 mm | 1,86–2,1 kg | ~10–13 h | Melhor para descarga contínua |
| Elgin 12V 9Ah VRLA | 151 × 65 × 100 mm | ~2,2–2,5 kg | Limite (~85 % em 14 h) | Referência de dimensões no modelo 3D |
| 12V 12Ah (Sec Power SP12-12 / Unipower UP12120 / Moura 12MVA-12) | ~151 × 98–99 × 100 mm | 3,4–3,6 kg | 14–16 h | Melhor equilíbrio para 14 h |
| 12V 18Ah (Moura 12MVA-18 / Getpower GP1218S) | Maior, terminais M5 | ~5,3 kg | 20–22+ h | Muita margem, muito pesada |
| LiFePO4 12V 12Ah | Compacta | ~1,4–1,6 kg | 14–18 h | Leve, mais cara, carregador próprio |

## 4. Chicote elétrico e umidade

Ver [hardware/eletrica](../hardware/eletrica/README.md).

## 5. Fixação no poste e suporte 3D

Ver [hardware/suporte-3d](../hardware/suporte-3d/README.md).

## 6. Próximos passos

1. Medir a circunferência real do poste e calcular o diâmetro (pole_d = circunferência / 3,14).
2. Atualizar o script OpenSCAD com a parede contínua entre o poste e as fitas BAP 4 (versão v8 descartada).
3. Testar em bancada (chicote P4, polaridade, microSD, configuração offline no Hik-Connect) antes de subir no poste.
