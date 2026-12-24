# Created by newuser for 5.9.1


[[ -f ~/.cache/wallust/colors.zsh ]] && source ~/.cache/wallust/colors.zsh

autoload -U colors && colors
autoload -U compinit promptinit
compinit
promptinit

# Esto establecerá el prompt por defecto al tema walters
#prompt walters -> usado antes, ahora personalizado:

#Version 1
#PROMPT="%{$fg_bold[red]%}%n: "
#RPROMPT="->%{$fg_bold[red]%}%D"

PROMPT="%B%F{${COLOR8:-244}}%n  %f%F{${COLOR4:-255}}%~%f%b 
%F{${COLOR6:-250}}⏾%f "

# KEYBINDINGS
  # abrir Tor
  TorShow() {BUFFER="tor-browser &"; zle accept-line}
  zle -N TorShow
  bindkey "^T" TorShow
 
  PowerOff() {BUFFER="systemctl poweroff" ; zle accept-line}
  zle -N PowerOff
  bindkey "^X^P" PowerOff

  # Hacer fastfetch
  fastfetchshow() {BUFFER="fastfetch"; zle accept-line}
  zle -N fastfetchshow
  bindkey "^F" fastfetchshow

  # Hacer Htop  
  htopShow() {BUFFER="htop"; zle accept-line; redisplay}
  zle -N htopShow
  bindkey "^H" htopShow
 
  # fondo de pantalla
  wpchange() {BUFFER="cd ~/dotfiles/scripts && ./wallpaper.sh "; zle end-of-line}
  zle -N wpchange
  bindkey "^W^P" wpchange

# Ignorar lineas duplicadas 
setopt HIST_IGNORE_DUPS

# AÑADIMOS PLUGIN SYNTAX HIGHLIGHTING
source /usr/share/zsh/plugins/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh

ZSH_HIGHLIGHT_HIGHLIGHTERS+=(brackets pattern cursor)

# Configuracion de corchetes (Gradiente de profundidad adaptado a regla 60 30 10)
ZSH_HIGHLIGHT_STYLES[bracket-level-1]="fg=${COLOR12:-255},bold"  # 10% Acento brillante
ZSH_HIGHLIGHT_STYLES[bracket-level-2]="fg=${COLOR4:-250},bold"   # 30% Secundario: Color primario
ZSH_HIGHLIGHT_STYLES[bracket-level-3]="fg=${COLOR6:-246},bold"   # 30% Secundario: Color secundario
ZSH_HIGHLIGHT_STYLES[bracket-level-4]="fg=${COLOR7:-242},bold"   # 60% Base: Texto normal
ZSH_HIGHLIGHT_STYLES[bracket-level-5]="fg=${COLOR8:-238},bold"   # 60% Base: Gris sutil

# Cursor (10% Acento: bloque con el color de acento)
ZSH_HIGHLIGHT_STYLES[cursor]="bg=${COLOR4:-255}"

# Separadores de comandos (; && |) (60% Base: sutil)
ZSH_HIGHLIGHT_STYLES[commandseparator]="fg=${COLOR8:-240},bold"

# Token desconocido o error de sintaxis (10% Acento negativo: COLOR1 suele ser rojo/alerta)
ZSH_HIGHLIGHT_STYLES[unknown-token]="fg=${COLOR1:-255},underline"

# Comandos internos de Zsh (cd, echo, export) (10% Acento)
ZSH_HIGHLIGHT_STYLES[builtin]="fg=${COLOR4:-255},bold"

# Comandos ejecutables externos (ls, git, nvim) (30% Secundario)
ZSH_HIGHLIGHT_STYLES[command]="fg=${COLOR6:-252},bold"

# Ejecución como root (Inversión de contraste usando el fondo y alerta)
ZSH_HIGHLIGHT_STYLES[root]="bg=${COLOR1:-255},fg=${WALLUST_BG:-16},bold"

# Precomandos (sudo, time, nohup) (10% Acento: subrayado)
ZSH_HIGHLIGHT_STYLES[precommand]="fg=${COLOR3:-255},bold,underline"

fastfetch
export PATH="$HOME/.local/bin:$PATH"

# bun completions
[ -s "/home/tcasco/.bun/_bun" ] && source "/home/tcasco/.bun/_bun"

# bun
export BUN_INSTALL="$HOME/.bun"
export PATH="$BUN_INSTALL/bin:$PATH"
