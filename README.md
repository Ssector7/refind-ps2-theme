# rEFInd PS2 Theme

Tema para o [rEFInd](https://www.rodsbooks.com/refind/) inspirado no menu Browser do
PlayStation 2: fundo escuro com névoa azul-cobalto/roxa, discos de CD/DVD como ícones
e brilho ciano de seleção. Resolução alvo: 1920x1080.

## Estrutura

```
theme.conf          configuração do tema
background.png      fundo 1920x1080
icons/
  os_ubuntu.png     disco Ubuntu (256x256)
  os_win.png        disco Windows (256x256)
  os_unknown.png    disco genérico (256x256)
  selection_big.png brilho de seleção (280x280)
  selection_small.png seletor transparente da linha de funções (64x64)
  func_shutdown.png / func_reset.png  ícones de função (64x64)
```

## Instalação

Requer rEFInd já instalado e a ESP montada (padrão `/boot/efi`).

```bash
sudo ./install.sh
# ESP em outro ponto de montagem:
sudo ESP=/boot ./install.sh
```

O script copia o tema para `EFI/refind/themes/ps2/` e acrescenta
`include themes/ps2/theme.conf` ao `refind.conf` (com backup), sem duplicar.

Instalação manual: copie `theme.conf`, `background.png` e `icons/` para
`EFI/refind/themes/ps2/` e adicione `include themes/ps2/theme.conf` ao fim do `refind.conf`.

## Personalização

- **Resolução:** altere `resolution` em `theme.conf`; o fundo usa `banner_scale fillscreen`.
- **Tamanho dos discos:** `big_icon_size` (256) e `small_icon_size` (64). Se mudar
  `big_icon_size`, ajuste o `selection_big.png` (cerca de 1,1x o tamanho do disco).
- **Tempo de espera:** `timeout` em `theme.conf` (segundos; `-1` espera indefinidamente).
- **Interface:** `hideui` controla o que fica oculto (ex.: acrescente `label` para
  esconder o nome do sistema).
- **Logos nos discos:** os discos de Ubuntu e Windows já trazem o logo (branco, ~48 px,
  centrado em (128, 44), na faixa acima do furo). Para trocar, desenhe o novo logo
  (fundo transparente) nessa posição em `icons/os_ubuntu.png` e `icons/os_win.png`.
- **Outros sistemas:** o rEFInd usa `os_unknown.png` quando não há ícone próprio.
  Para um novo sistema, adicione `os_<nome>.png` (256x256) em `icons/`.
- **Texto do fundo:** "Browser" e as dicas `Enter` / `Esc` fazem parte do
  `background.png`; edite a imagem para trocá-los.
