# Contagem de Veículos — Sistema Autônomo em Poste

Sistema autônomo de filmagem contínua (*full time*) para contagem de veículos em campo, sem DVR/NVR ou internet contínua após a configuração inicial. Projetado para instalação no primeiro terço (~3 m de altura) de poste circular de concreto (9 m, Ø médio ~260 mm). Os vídeos gravados são depois processados por um aplicativo de reconhecimento e contagem de veículos.

> Projeto desenvolvido com apoio do Claude e do Gemini.

## Especificações Principais
- **Câmera:** Hikvision DS-2CV1023G2-LIDWF (Bullet IP Wi-Fi 6, 2 MP, IP66, 12 V DC, ~6,5 W / 0,55 A com IR)
- **Armazenamento:** microSDXC *High Endurance* até 512 GB (gravação contínua 24h)
- **Bateria:** Referência 3D Elgin 12V 9Ah (151 × 65 × 100 mm); recomendada 12V 12Ah para 14h+ de autonomia
- **Fixação:** 3 cintas BAP 4 (1000 mm) com parede contínua entre o poste e as fitas na face frontal
- **Impressão 3D:** Filamento **PETG** ou **ASA** (não usar PLA)
- **Aplicativo:** reconhecimento e contagem de veículos nos vídeos (a definir)

## Estrutura do Repositório
- `hardware/suporte-3d/suporte-camera-v9.scad`: Modelo paramétrico atual do suporte 3D em OpenSCAD (versões anteriores e detalhes no [README do suporte](hardware/suporte-3d/README.md))
- `hardware/eletrica/`: Chicote, fusível e proteção contra umidade das ligações bateria → câmera
- `docs/resumo-tecnico.md`: Especificações técnicas, baterias e proteção contra umidade
- `docs/lista-de-compras.md`: Lista de materiais, conectores, porta-fusível e preços de referência
- `app/`: Código do aplicativo de contagem (ainda não iniciado)

## Como gerar o STL
1. Abra `hardware/suporte-3d/suporte-camera-v9.scad` no **OpenSCAD**.
2. Ajuste `pole_d` caso o diâmetro real do poste seja diferente de `260` mm (`diâmetro = circunferência / 3.14`).
3. Mude `show_dims` para `false` (remove os textos de cota do modelo).
4. Pressione **F5** para visualizar e **F6** para renderizar.
5. Exporte via **File → Export → Export as STL**.

## Vídeos
Os vídeos gravados **não** vão para o GitHub (são grandes demais). Eles ficam no Google Drive, na pasta "Contagem de veículos". O `.gitignore` já bloqueia os formatos de vídeo mais comuns.
