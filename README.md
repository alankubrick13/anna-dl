```
    ___                    ____  __
   /   |  ____  ____  ____/ / / / /
  / /| | / __ \/ __ \/ __  / / / /
 / ___ |/ / / / / / / /_/ / /_/ /___
/_/  |_/_/ /_/_/ /_/\__,_/\____/_____/
```

> **anna-dl** — Busque e baixe livros do Anna's Archive diretamente do terminal.

[![Python](https://img.shields.io/badge/Python-3.9%2B-blue?style=flat-square&logo=python)](https://python.org)
[![License](https://img.shields.io/badge/License-GPL_v3-blue.svg?style=flat-square)](LICENSE)
[![Platform](https://img.shields.io/badge/Platform-Linux%20%7C%20macOS%20%7C%20Windows-lightgrey?style=flat-square)]()

---

## Sobre o Projeto

**anna-dl** é uma ferramenta CLI moderna para buscar, explorar e baixar livros e artigos acadêmicos hospedados no [Anna's Archive](https://annas-archive.gl) — o maior catálogo aberto de livros do mundo.

O projeto nasceu como uma evolução do [`zlib-dl`](https://github.com/Nquxii/zlib-dl), migrado para a plataforma Anna's Archive, e foi modernizado com uma interface visual interativa, resiliência automática a quedas de domínio e compatibilidade total com múltiplos sistemas operacionais.

---

## Funcionalidades

| Recurso | Descrição |
|---|---|
| 🔄 **Rotação de Domínios** | Testa automaticamente múltiplos espelhos do site e conecta ao que estiver ativo |
| 🎨 **Interface Rica** | Tabela estilizada com metadados (título, autor, ano, idioma, tamanho) |
| ⌨️ **Navegação por Setas** | Selecione o livro com as setas do teclado, sem digitar números |
| 🛡️ **Fallback Inteligente** | Quando o Libgen não está disponível, exibe todos os links de espelhos alternativos |
| 🌍 **Multiplataforma** | Funciona em Linux (incluindo Snap/Ubuntu), macOS e Windows |
| 🚀 **Modo Interativo** | Execute `annadl` sem argumentos e ele te guia com um prompt |
| 📁 **Pasta Customizável** | Defina o destino do download via argumento ou `config.json` |

---

## Pré-requisitos

- **Python** 3.9 ou superior
- **Google Chrome** ou **Chromium** instalado no sistema
- Conexão com a internet

---

## Instalação

### 1. Clone o repositório

```bash
git clone https://github.com/alankubrick13/anna-dl
cd anna-dl
```

### 2. Crie e ative um ambiente virtual

**Linux / macOS:**
```bash
python3 -m venv venv
source venv/bin/activate
```

**Windows:**
```bash
python -m venv venv
venv\Scripts\activate
```

### 3. Instale as dependências

```bash
pip install -r requirements.in
```

As dependências utilizadas são:

| Pacote | Função |
|---|---|
| `selenium` | Automação do navegador para scraping e download |
| `webdriver-manager` | Gerencia e instala o ChromeDriver automaticamente |
| `rich` | Renderiza a interface visual com tabelas e spinners |
| `questionary` | Menu interativo de seleção com setas do teclado |
| `requests` | Verificação rápida de disponibilidade dos domínios |

---

## Instalação Global (Linux / macOS)

Para usar o comando `annadl` de **qualquer diretório** do sistema, execute o instalador incluso:

```bash
chmod +x install.sh
./install.sh
```

Isso cria um script executável em `~/.local/bin/annadl` que invoca automaticamente o ambiente virtual correto. Certifique-se de que `~/.local/bin` está no seu `PATH`:

```bash
# Adicione ao final do seu ~/.bashrc ou ~/.zshrc se necessário:
export PATH="$HOME/.local/bin:$PATH"
```

---

## Configuração

O arquivo `config.json` na raiz do projeto permite definir um caminho padrão de download:

```json
{
    "download_path": "/home/seu-usuario/Downloads/livros"
}
```

Se `config.json` não for configurado, os arquivos são salvos na pasta `assets/` do projeto (ou no diretório atual, se instalado globalmente).

---

## Como Usar

### Modo Interativo (Recomendado)

Execute sem argumentos. O anna-dl exibe uma arte ASCII, solicita sua busca e guia o processo inteiro:

```bash
annadl
```

```
    ___                    ____  __
   /   |  ____  ____  ____/ / / / /
  / /| | / __ \/ __ \/ __  / / / /
 / ___ |/ / / / / / / /_/ / /_/ /___
/_/  |_/_/ /_/_/ /_/\__,_/\____/_____/

? O que você deseja buscar?  _
```

---

### Modo Direto (Via Linha de Comando)

```bash
annadl --s "Título do Livro"
```

**Exemplos:**

```bash
# Busca simples
annadl --s "O Senhor dos Anéis"

# Busca com número de resultados customizado
annadl --s "Clean Code" --n 5

# Busca com pasta de destino específica
annadl ~/Downloads/livros --s "The Pragmatic Programmer" --n 10
```

---

### Parâmetros Disponíveis

| Parâmetro | Descrição | Padrão |
|---|---|---|
| `--s` | Termo de busca (texto livre) | — |
| `--n` | Número máximo de resultados | `10` |
| `path` | Pasta de destino do download | Definida no `config.json` ou `./assets/` |

---

## Fluxo de Funcionamento

```
annadl
  │
  ├── Verifica qual domínio do Anna's Archive está ativo
  │   (annas-archive.gl → .gd → .pk → .se → .gs)
  │
  ├── Abre o Chromium em modo headless (invisível) e realiza a busca
  │
  ├── Extrai metadados dos resultados e exibe em tabela interativa
  │   (Título, Autor, Ano, Idioma, Tamanho, Formato)
  │
  ├── Aguarda seleção do livro via menu de setas
  │
  ├─── [Libgen disponível]
  │     └── Realiza download automático e silencioso
  │
  └─── [Libgen indisponível]
        └── Exibe tabela de links alternativos para download manual
            (Slow Partners, Z-Library, Torrents)
```

---

## Compatibilidade com Sistemas Operacionais

| Sistema | Status | Observação |
|---|---|---|
| **Ubuntu / Debian** (Chromium via Snap) | ✅ Suportado | Detectado automaticamente |
| **Linux** (Chrome/Chromium padrão) | ✅ Suportado | |
| **macOS** | ✅ Suportado | Requer Google Chrome instalado |
| **Windows** | ✅ Suportado | Use `python annadl` diretamente, ou crie um `.bat` para uso global |

O script detecta automaticamente se o Chromium está instalado via Snap (Ubuntu) e ajusta as permissões e o driver corretamente, sem necessidade de configuração manual.

---

## Créditos

- **[Nquxii](https://github.com/Nquxii)** — Autor do projeto original `anna-dl` e `zlib-dl`. Criador da estrutura de automação Selenium, lógica de scraping do Anna's Archive e ideia central da ferramenta.

- **Modernização (CLI Edition)** — Refatoração da interface com `Rich` e `Questionary`, sistema de rotação de domínios, compatibilidade multiplataforma, fallback visual interativo e instalador global.

---

## Aviso Legal

> Este software é disponibilizado exclusivamente para fins educacionais e de pesquisa acadêmica pessoal. O acesso ao Anna's Archive é de responsabilidade do usuário final. Respeite as leis de direitos autorais vigentes em seu país.
