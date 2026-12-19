# Suporte impresso em 3D

Suporte da bateria 12 V e da câmera para fixar em poste circular de concreto com cintas BAP 4. Modelado em OpenSCAD.

## Versões

| Arquivo | Status | O que muda |
|---|---|---|
| [`suporte-camera-v9.scad`](suporte-camera-v9.scad) | **Atual** | Parede do fundo **maciça e contínua** entre o poste e as fitas. As fitas passam pela frente: guias na prolongação da câmera e orelhas laterais (10 × 10 mm) na altura da bateria. Berço sem batente frontal. |
| [`suporte-camera-v8.scad`](suporte-camera-v8.scad) | Descartada | Rasgos das fitas na sela traseira + abas frontais de reforço e costelas na prolongação. Abandonada porque a fita ficava entre o poste e a peça. |
| [`suporte-camera-v7.scad`](suporte-camera-v7.scad) | Histórico | Primeira versão com prolongação de 200 mm, 3 rasgos BAP 4 na sela traseira, nicho RJ45 e telhado. |

No Drive (pasta "Contagem de veículos/SCAD") esses arquivos estão como `suporte camera v5/v6/v7.scad`. Aqui foram nomeados pela versão escrita no cabeçalho de cada código (v7, v8, v9).

## Medidas principais (mm)

| Parâmetro | Valor | Descrição |
|---|---|---|
| `pole_d` | 260 | Diâmetro do poste na altura de instalação. **Ajuste pelo poste real** (circunferência / 3,14). |
| `bat_w × bat_d × bat_h` | 151 × 65 × 100 | Bateria de referência Elgin 12V 9Ah |
| `wall` | 5 | Espessura estrutural |
| `back_thick` | 16 | Espessura da sela traseira |
| `base_h` | 116 | Altura da seção da bateria |
| `cam_ext_h` | 200 | Prolongação vertical para a câmera |
| `total_h` | 316 | Altura total |
| `strap_h` / `strap_t` | 32 / 4 | Folga para a fita BAP 4 (30 mm) |
| `skirt_h` | 33 | Berço cobre 1/3 da bateria; 2/3 ficam livres para ventilar |
| `strap_zs` | 12, 100, 226 | Alturas das 3 fitas (inferior, intermediária, superior) |

Outros elementos: furos de drenagem Ø10 no fundo do berço, nicho para o RJ45 ocioso acima da bateria e telhado de 55 mm inclinado ~10° sobre a câmera.

## Como gerar o STL

1. Abra o `.scad` no [OpenSCAD](https://openscad.org/).
2. Mude `show_dims = true;` para `false` (tira os textos de cota azul do modelo).
3. Renderize (F6) e exporte em STL (F7).
4. Salve o STL nesta pasta com o mesmo nome da versão.

## Impressão

- Filamento **PETG** ou **ASA** (não usar PLA: amolece no sol).
- 4–5 perímetros, 40–50 % de preenchimento (giroide ou grade), camada 0,24–0,28 mm.
- Altura de 316 mm: se o eixo Z da impressora for menor, divida a peça no fatiador em z = 116 mm e una com pinos ou parafusos M4.

## Pendências

- Medir o poste real e atualizar `pole_d`.
- Fixação da câmera na prolongação de 200 mm ainda não está modelada (furos/articulação).
