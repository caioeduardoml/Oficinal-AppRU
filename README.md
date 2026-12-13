# UTFPR Mobile Reverso & Ficha Virtual do RU

![Flutter](https://img.shields.io/badge/Flutter-3.x-02569B?style=for-the-badge&logo=flutter&logoColor=white)
![Dart](https://img.shields.io/badge/Dart-3.x-0175C2?style=for-the-badge&logo=dart&logoColor=white)
![Platform](https://img.shields.io/badge/Platform-Android-3DDC84?style=for-the-badge&logo=android&logoColor=black)
![Architecture](https://img.shields.io/badge/Architecture-Clean%20Feature--First-F4C744?style=for-the-badge&logoColor=black)

Reconstrução em **Flutter** do aplicativo oficial **UTFPR Mobile Alunos** (`coted.UTFPRMobileAlunos`), desenvolvida a partir de engenharia reversa de interface e arquitetura, com a adição de uma nova funcionalidade nativa: a **Ficha Virtual do Restaurante Universitário (RU)**.

---

## Sobre o Projeto

Atualmente, o acesso às refeições no Restaurante Universitário depende da compra presencial de fichas físicas de papel em um totem, que precisam ser apresentadas junto com o código de barras da carteirinha estudantil (RA) no guichê.

Este projeto propõe a modernização desse fluxo diretamente dentro do ecossistema visual já conhecido pelos estudantes:

- **Carteira Digital Integrada ao RA:** substitui as fichas de papel por créditos digitais vinculados à conta do aluno.
- **Recarga Simplificada:** seleção rápida de pacotes de refeições com atualização imediata do saldo.
- **Validação por QR Code:** apresentação de um código único no leitor do guichê com débito automático e trava de **1 refeição por turno** (almoço/jantar).
- **Segurança e Ética:** nenhuma requisição é enviada aos servidores de produção da UTFPR. O protótipo opera com dados simulados e arquitetura preparada para consumo de uma **Mock API local**.

---

## Engenharia Reversa e Design System

A partir da análise estática do APK oficial (`utfpr_base.apk` e `split_config.arm64_v8a.apk`) e da inspeção de UI/UX, foram mapeados:

- **Stack de Referência:** Flutter (Dart AOT em `libapp.so`), cliente HTTP `Dio` e persistência local com `Hive`.
- **Contratos de API Mapeados:** `/autentica`, `/aluno`, `/fotoCracha`, `/matriz`, `/historico`, `/horario` e consulta de boletim.
- **Identidade Visual (Dark Mode):**
  - Fundo escuro (`#1A1A1A` / `#222222`) com marca d'água vetorial de ícones educacionais (`CustomPainter`).
  - Cor de destaque Amarelo UTFPR (`#F4C744` / `#E5B63E`).
  - Barra superior com logotipo tipográfico centralizado e barra de navegação inferior com indicador ativo em formato de pílula amarela.

---

## Funcionalidades

| Módulo | Descrição |
| :--- | :--- |
| **Aluno** | Carteirinha digital com brasão, foto, nome, curso, período, RA, câmpus, código de barras vetorial e botão flutuante para ampliação em tela cheia. |
| **Horários** | Navegação semanal (`TabBar` de segunda a sábado) com cards amarelos exibindo disciplina, código da turma, horário, turno, local e docente. |
| **Boletim** | Cartões por disciplina com cabeçalho amarelo, status `Cursando` e indicadores de faltas, limite, frequência e nota parcial em pílulas. |
| **RU (Ficha Virtual)** | Card amarelo com saldo de fichas, modal de compra de créditos, cartão branco com **QR Code grande** para leitura no guichê e atualização dinâmica de token. |
| **Menu** | Hub de serviços organizado por categorias (`RESTAURANTE UNIVERSITÁRIO`, `ACADÊMICO` e `INSTITUCIONAL`), com acesso alternativo à Ficha Virtual. |

---

## Como Funciona a Arquitetura

```mermaid
flowchart LR
    A["App Flutter (Android)<br/>UI + Clean Feature-First"] <-->|HTTP / JSON| B["Mock API Local<br/>Rotas UTFPR + Rotas RU"]
    B <--> C[("SQLite Local<br/>Saldo e Histórico")]
    A -.->|QR Code na tela| D["Leitor / Guichê do RU<br/>Débito + 1 refeição/turno"]
    D <-->|Validação| B
```

### Estrutura de Diretórios

```text
lib/
├── core/
│   └── theme/
│       └── app_theme.dart                  # Paleta, ThemeData Dark, AppBar e PatternPainter
├── features/
│   ├── aluno/                              # Carteirinha digital e código de barras
│   ├── boletim/                            # Frequência, faltas e notas parciais
│   ├── horarios/                           # Grade semanal por dia da semana
│   ├── menu/                               # Hub categorizado de serviços
│   ├── ru/                                 # Ficha Virtual do RU, QR Code e recarga
│   └── shell/                              # Scaffold principal e BottomNavigationBar
├── main.dart                               # Ponto de entrada da aplicação
└── theme.dart                              # Barrel export do tema global
```

---

## Como Executar Localmente

### Pré-requisitos
- [Flutter SDK](https://docs.flutter.dev/get-started/install) (3.x ou superior)
- Android SDK com emulador configurado (AVD) ou dispositivo físico via USB

### Passo a passo

```bash
# 1. Clone o repositório
git clone https://github.com/caioeduardoml/Oficinal-AppRU.git
cd Oficinal-AppRU

# 2. Instale as dependências
flutter pub get

# 3. Liste e inicie um emulador Android (opcional se estiver usando dispositivo físico)
flutter emulators
flutter emulators --launch <id_do_emulador>

# 4. Execute o aplicativo
flutter run
```

### Validação e Testes

```bash
# Análise estática de código
flutter analyze

# Execução dos testes de widget
flutter test
```

---

## Autores

- **Caio Eduardo de Morais Lacerda**
- **Ives Yudy Omura Maruiti**
