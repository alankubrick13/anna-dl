#!/bin/bash

# Obter o diretório atual do anna-dl
DIR="$( cd "$( dirname "${BASH_SOURCE[0]}" )" && pwd )"

# Garantir que o diretório ~/.local/bin existe
mkdir -p ~/.local/bin

# Criar o script wrapper
WRAPPER="$HOME/.local/bin/annadl"
echo "#!/bin/bash" > "$WRAPPER"
echo "PYTHONUNBUFFERED=1 $DIR/venv/bin/python $DIR/annadl \"\$@\"" >> "$WRAPPER"

chmod +x "$WRAPPER"

echo -e "\033[1;32mInstalação concluída com sucesso!\033[0m"
echo -e "O comando \033[1;36mannadl\033[0m foi adicionado ao seu ~/.local/bin."
echo "Certifique-se de que ~/.local/bin está no seu PATH."
echo "Agora você pode baixar livros de qualquer lugar digitando: annadl --s \"Livro\""
