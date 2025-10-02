# 💰 Controle Financeiro (POC em Flutter)

Este é um projeto **POC (Prova de Conceito)** desenvolvido em **Flutter/Dart**, com o objetivo de criar um aplicativo de **controle financeiro pessoal**.
A ideia é substituir o uso manual de planilhas (ex: Google Sheets), automatizando o registro de gastos, entradas e acompanhamento de investimentos em um único app.

---

## 🎯 Objetivos do Projeto

- Criar um **aplicativo mobile multiplataforma** (Android/iOS/Web) para controle financeiro.
- Permitir **registro automático e manual** de despesas e receitas.
- Integração futura com **APIs de bancos** para sincronização de transações.
- Acompanhamento do **saldo, categorias de gastos e evolução dos investimentos**.
- Fornecer uma visão clara com **dashboards e relatórios**.

---

## 🛠️ Tecnologias e Ferramentas

- **[Flutter](https://flutter.dev/)** – Framework para desenvolvimento multiplataforma.
- **Dart** – Linguagem de programação principal.
- **Git/GitHub** – Controle de versão e colaboração.
- **Figma / Inspirações do Dribbble/Behance** – Design e wireframes.
- *(Futuro)* **API própria (NestJS/Express/Fastify)** ou integração direta com **APIs bancárias**.

---

## 📂 Estrutura inicial do projeto

```
├── controle_financeiro
├──── lib/ # Código-fonte principal (Dart/Flutter)
├──── android/ # Configurações Android
├──── ios/ # Configurações iOS
├──── web/ # Versão web do app
├──── test/ # Testes unitários
├──── README.md # Documentação do projeto
└──── pubspec.yaml # Dependências e metadados do Flutter
```


---

## 🚀 Como rodar o projeto

Pré-requisitos:
- Flutter SDK instalado ([Guia oficial](https://docs.flutter.dev/get-started/install)).
- Android Studio ou VS Code configurados com suporte ao Flutter.
- Emulador Android/iOS ou dispositivo físico conectado.

Passos:
```bash
# Clonar o repositório
git clone https://github.com/seu-usuario/controle-financeiro.git
cd controle-financeiro

# Instalar dependências
flutter pub get

# Rodar o app
flutter run
```

## 🔮 Roadmap

- [ ] Criar tela inicial com listagem de gastos.
- [ ] Adicionar categorias de despesas/receitas.
- [ ] Implementar persistência local (SQLite / Hive).
- [ ] Criar gráficos e relatórios.
- [ ] Explorar integração com APIs bancárias.
- [ ] Adicionar acompanhamento de investimentos.

## 📜 Licença

MIT License. Livre para uso, estudo e modificação.
