# Contagem de veículos

Sistema autônomo para filmar o tráfego e contar veículos em campo. Uma câmera fica presa a um poste, alimentada por bateria, gravando no cartão microSD sem precisar de DVR/NVR nem de internet depois de configurada. Os vídeos são depois processados por um aplicativo de reconhecimento e contagem de veículos.

> Projeto desenvolvido com apoio do Claude e do Gemini.

## Componentes

| Parte | Resumo |
|---|---|
| Câmera | Hikvision DS-2CV1023G2-LIDWF (bullet IP Wi-Fi 6, 2 MP, IP66, 12 V DC / 6,5 W, microSD até 512 GB) |
| Alimentação | Bateria selada 12 V VRLA/AGM (9 Ah como referência do modelo 3D; 12 Ah recomendada para 14 h de gravação) |
| Fixação | 3 cintas BAP 4 de 1000 mm em poste circular de concreto (Ø de referência 260 mm, a ~3 m de altura) |
| Suporte | Peça impressa em 3D (OpenSCAD), em PETG ou ASA |
| Aplicativo | Reconhecimento e contagem de veículos nos vídeos (a definir) |

## Estrutura do repositório

```
docs/                 Resumo técnico e lista de compras
hardware/suporte-3d/  Arquivos OpenSCAD (.scad) e malhas (.stl) do suporte
hardware/eletrica/    Chicote, fusível e ligações da bateria à câmera
app/                  Código do aplicativo de contagem
```

## Vídeos

Os vídeos gravados **não** vão para o GitHub (são grandes demais). Eles ficam no Google Drive, na pasta "Contagem de veículos". O `.gitignore` já bloqueia os formatos de vídeo mais comuns.
