# dotfiles

Fish + Starship + Ghostty no Fedora KDE. Tema de fogo.

## Stack

- **Shell:** fish
- **Prompt:** Starship (cores quentes, duas linhas, hora à direita)
- **Terminal:** Ghostty
- **Cursor:** barra com efeito de fogo (`cursor_blaze.glsl`)
- **Fonte:** JetBrainsMono Nerd Font
- **Plugins (Fisher):** fzf.fish, autopair.fish, done, bass

## Estrutura

```
dotfiles/
├── fish/
│   ├── config.fish
│   ├── fish_plugins
│   ├── conf.d/        aliases, abbr, env
│   └── functions/     mkcd, extract, reload, dotsync
├── ghostty/
│   ├── config
│   └── shaders/       cursor_blaze.glsl
├── starship/
│   └── starship.toml
└── install.sh
```

## Instalação

```bash
git clone https://github.com/caioxdev/dotfiles ~/dotfiles
~/dotfiles/install.sh
```

Depois, faça logout e login.

O script é idempotente. Pode rodar várias vezes. Ele:

1. Instala pacotes via dnf.
2. Instala Starship e Ghostty via COPR.
3. Baixa a Nerd Font, se faltar.
4. Cria os symlinks em `~/.config`. Pastas existentes viram `.bak`.
5. Instala os plugins do Fisher.
6. Define o fish como shell padrão.

## Funções

| Comando | O que faz |
|---|---|
| `mkcd pasta` | Cria a pasta e entra nela |
| `extract arquivo` | Extrai tar.gz, tar.xz, tar.bz2, tar e zip |
| `reload` | Reinicia o fish |
| `dotsync "msg"` | Commit e push dos dotfiles |

## Abbr

Expandem ao apertar espaço.

| Abbr | Comando |
|---|---|
| `gs` | `git status` |
| `ga` | `git add` |
| `gc` | `git commit -m` |
| `gp` / `gpl` | `git push` / `git pull` |
| `gl` | `git log --oneline` |
| `gd` | `git diff` |
| `dni` | `sudo dnf install` |
| `dnr` | `sudo dnf remove` |
| `dnu` | `sudo dnf upgrade` |
| `dns` | `dnf search` |

## Aliases

- `ls`, `ll`, `la` → `eza` com ícones
- `cat` → `bat`

## Atalhos (fzf.fish)

| Atalho | Ação |
|---|---|
| `Ctrl+R` | Histórico |
| `Ctrl+Alt+F` | Arquivos |
| `Ctrl+Alt+L` | Git log |
| `Ctrl+Alt+S` | Git status |
| `Ctrl+V` | Variáveis |

## Ghostty

- Fundo preto `#000000`.
- Paleta de 16 cores quentes, ajustada para ler bem `git diff` e `bat`.
- `custom-shader-animation = always` evita o efeito congelar sem foco.
- `shell-integration-features = no-cursor` mantém o cursor definido no config.

Para trocar de shader, edite a linha `custom-shader` em `ghostty/config`.
Recarregue com `Ctrl+Shift+,`.

## Fish não suporta heredoc

Fish não tem `<<EOF`. Para scripts com heredoc, use `bash`.
Para rodar comandos bash dentro do fish, use o plugin `bass`:

```fish
bass export FOO=bar
```

## Créditos

- `cursor_blaze.glsl`: [hackr-sh/ghostty-shaders](https://github.com/hackr-sh/ghostty-shaders)
- Plugins: [fzf.fish](https://github.com/PatrickF1/fzf.fish), [autopair.fish](https://github.com/jorgebucaran/autopair.fish), [done](https://github.com/franciscolourenco/done), [bass](https://github.com/edc/bass), [Fisher](https://github.com/jorgebucaran/fisher)
