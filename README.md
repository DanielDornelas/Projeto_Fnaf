<div align="center">

# 🐻 PROJETO_FNAF
### *Sistema de Vigilância & Análise de Dados*

![Status](https://img.shields.io/badge/STATUS-OPERANDO-e8b923?style=for-the-badge&labelColor=0a0a0d)
![Noites](https://img.shields.io/badge/NOITES-7%2F7-b91d2b?style=for-the-badge&labelColor=0a0a0d)
![Power BI](https://img.shields.io/badge/POWER%20BI-DASHBOARD-e8b923?style=for-the-badge&logo=powerbi&logoColor=e8b923&labelColor=0a0a0d)
![SQL](https://img.shields.io/badge/SQL-QUERIES-b91d2b?style=for-the-badge&logo=postgresql&logoColor=b91d2b&labelColor=0a0a0d)
![HTML](https://img.shields.io/badge/SITE-HTML%2FCSS%2FJS-7c4fb5?style=for-the-badge&logo=html5&logoColor=7c4fb5&labelColor=0a0a0d)

```
▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒
   ÁREA RESTRITA — SOMENTE PESSOAL AUTORIZADO
▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒
```

</div>

<br>

> 📼 **CAM 1A** · Um projeto de análise de dados que transforma registros de movimentação dos animatronics em um painel interativo — com banco de dados estruturado, consultas SQL e um site totalmente tematizado para apresentar tudo isso.

<br>

## 🗺️ Índice

- [Sobre o projeto](#-sobre-o-projeto)
- [Estrutura do repositório](#-estrutura-do-repositório)
- [📊 DASHBOARD_FNAF](#-dashboard_fnaf)
- [🗃️ Banco de dados (SRC)](#️-banco-de-dados-src)
- [🌐 Site](#-site_hospedagem_dashboard)
- [Como usar](#-como-usar)
- [Tecnologias](#-tecnologias)
- [Aviso legal](#-aviso-legal)

<br>

---

## 📌 Sobre o projeto

O **Projeto_Fnaf** simula o sistema de vigilância noturna da pizzaria Freddy Fazbear como um estudo completo de dados: um banco relacional com animatronics, câmeras, movimentações e consumo de energia por noite, consultado via SQL e visualizado em um **dashboard Power BI**, apresentado por um **site tematizado** que replica a estética de câmeras de segurança do jogo.

Este é um projeto de fã, feito para fins de estudo e portfólio — sem vínculo oficial com Scott Games ou Steel Wool Studios.

<br>

---

## 📁 Estrutura do repositório

```
Projeto_Fnaf/
│
├── 📊 DASHBOARD_FNAF/
│   └── (imagem/print do painel Power BI)
│
├── 🗃️ Projeto_Fnaf/SRC/
│   │
│   ├── CONSULTAS_SELECT/
│   │   ├── Consulta_conferencia.sql
│   │   ├── Ranking.sql
│   │   └── Ranking2.sql
│   │
│   └── TABELAS_INSERTS/
│       ├── Animatronics.sql
│       ├── Cameras.sql
│       ├── Consumo_energia.sql
│       ├── Eventos.sql
│       ├── Movimentacoes.sql
│       ├── Noites.sql
│       └── partidas.sql
│
├── 🌐 SITE_HOSPEDAGEM_DASHBOARD/
│   ├── index.html
│   └── img/
│       ├── Fredy.gif
│       ├── bonnie.gif
│       ├── chica.gif
│       └── fox.gif
│
└── README.md
```

<br>

---

## 📊 DASHBOARD_FNAF

Contém o material visual do painel construído em **Power BI**: gráfico de energia por noite, movimentações por câmera e filtros dinâmicos por animatronic/câmera.

<div align="center">

*(adicione aqui o print do seu dashboard, ex: `DASHBOARD_FNAF/preview.png`)*

```markdown
![Preview do Dashboard](DASHBOARD_FNAF/preview.png)
```

</div>

<br>

---

## 🗃️ Banco de dados (SRC)

A pasta `SRC` guarda todo o SQL do projeto, dividido em dois blocos:

### 🧱 `TABELAS_INSERTS/`
Scripts de criação de tabelas e carga inicial de dados.

| Arquivo | Conteúdo |
|---|---|
| `Animatronics.sql` | Cadastro dos animatronics (Freddy, Bonnie, Chica, Foxy...) |
| `Cameras.sql` | Cadastro das câmeras de vigilância (CAM 1A, 1B, 2A...) |
| `Consumo_energia.sql` | Registros de consumo de energia por noite |
| `Eventos.sql` | Eventos registrados durante os turnos |
| `Movimentacoes.sql` | Movimentações de cada animatronic por câmera |
| `Noites.sql` | Dados das 7 noites (turnos) |
| `partidas.sql` | Registro das partidas/sessões simuladas |

### 🔎 `CONSULTAS_SELECT/`
Consultas de análise sobre os dados carregados.

| Arquivo | Conteúdo |
|---|---|
| `Consulta_conferencia.sql` | Consulta de conferência/validação dos dados |
| `Ranking.sql` | Ranking de atividade por animatronic ou câmera |
| `Ranking2.sql` | Variação/segunda versão do ranking |

<br>

---

## 🌐 SITE_HOSPEDAGEM_DASHBOARD

Site estático (HTML + CSS + JS puro) tematizado como um sistema de vigilância, com:

- 🎥 Cards do elenco com animação estilo câmera de segurança (boot-in, susto ao passar o mouse)
- 📈 Gráficos replicando os dados do Power BI (energia por noite, movimentações por câmera)
- 🖥️ Painel incorporado do Power BI com controles de **zoom** e **tela cheia**
- 🔋 HUD fixo no topo com contador de "noite" e barra de energia que reage ao scroll
- 📱 Totalmente responsivo para celular

**Publicado em:** `https://SEU-LINK-AQUI.netlify.app` *(atualize após o deploy)*

<br>

---

## ▶️ Como usar

```bash
# Clonar o repositório
git clone https://github.com/DanielDornelas/Projeto_Fnaf.git

# Rodar o banco de dados
# 1. Execute os scripts em SRC/TABELAS_INSERTS/ (nesta ordem: tabelas antes de inserts)
# 2. Depois rode as consultas em SRC/CONSULTAS_SELECT/

# Abrir o site localmente
cd SITE_HOSPEDAGEM_DASHBOARD
# basta abrir o index.html no navegador
```

<br>

---

## 🛠️ Tecnologias

<div align="center">

![SQL](https://img.shields.io/badge/SQL-b91d2b?style=flat-square&logo=postgresql&logoColor=white)
![Power BI](https://img.shields.io/badge/Power%20BI-e8b923?style=flat-square&logo=powerbi&logoColor=black)
![HTML5](https://img.shields.io/badge/HTML5-7c4fb5?style=flat-square&logo=html5&logoColor=white)
![CSS3](https://img.shields.io/badge/CSS3-3ddfd0?style=flat-square&logo=css3&logoColor=black)
![JavaScript](https://img.shields.io/badge/JavaScript-e8b923?style=flat-square&logo=javascript&logoColor=black)

</div>

<br>

---

## ⚠️ Aviso legal

Este é um **projeto de fã**, criado exclusivamente para fins de estudo e demonstração de habilidades em banco de dados, SQL, Power BI e desenvolvimento web. *Five Nights at Freddy's* e seus personagens são propriedade de **Scott Cawthon / Steel Wool Studios**. Nenhuma imagem oficial do jogo está incluída neste repositório.

<br>

<div align="center">

```
[●] REC        CAM 2A — F.A.Z. SECURITY SYSTEM        00:00:00
```

**Feito por Daniel Dornelas**

</div>
