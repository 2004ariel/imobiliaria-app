<p align="center">
  <img src="docs/img/banner.svg" alt="Imobiliária Habitta" width="100%">
</p>

<p align="center">
  <b>Sistema web completo de imobiliária:</b> vitrine pública, área do cliente e painel do administrador.<br>
  Trabalho final de <b>Programação Web IV</b> · IFFar
</p>

<p align="center">
  <img src="https://img.shields.io/badge/Java-17-ED8B00?style=for-the-badge&logo=openjdk&logoColor=white" alt="Java 17">
  <img src="https://img.shields.io/badge/Spring_Boot-4.1-6DB33F?style=for-the-badge&logo=springboot&logoColor=white" alt="Spring Boot 4.1">
  <img src="https://img.shields.io/badge/Angular-22-DD0031?style=for-the-badge&logo=angular&logoColor=white" alt="Angular 22">
  <img src="https://img.shields.io/badge/MySQL-8-4479A1?style=for-the-badge&logo=mysql&logoColor=white" alt="MySQL 8">
  <img src="https://img.shields.io/badge/JWT-Auth-000000?style=for-the-badge&logo=jsonwebtokens&logoColor=white" alt="JWT">
</p>

<p align="center">
  <img src="https://img.shields.io/badge/Spring_Security-6DB33F?style=flat-square&logo=springsecurity&logoColor=white" alt="Spring Security">
  <img src="https://img.shields.io/badge/JPA_/_Hibernate-59666C?style=flat-square&logo=hibernate&logoColor=white" alt="Hibernate">
  <img src="https://img.shields.io/badge/Thymeleaf-005F0F?style=flat-square&logo=thymeleaf&logoColor=white" alt="Thymeleaf">
  <img src="https://img.shields.io/badge/TypeScript-3178C6?style=flat-square&logo=typescript&logoColor=white" alt="TypeScript">
  <img src="https://img.shields.io/badge/Chart.js-FF6384?style=flat-square&logo=chartdotjs&logoColor=white" alt="Chart.js">
  <img src="https://img.shields.io/badge/SCSS-CC6699?style=flat-square&logo=sass&logoColor=white" alt="SCSS">
  <img src="https://img.shields.io/badge/testes-163_casos-0fb5a8?style=flat-square" alt="163 casos de teste">
</p>

<p align="center">
  <a href="#-telas">Telas</a> ·
  <a href="#-funcionalidades">Funcionalidades</a> ·
  <a href="#%EF%B8%8F-arquitetura">Arquitetura</a> ·
  <a href="#-fluxo-de-negócio">Fluxo</a> ·
  <a href="#-como-rodar">Como rodar</a> ·
  <a href="#-testes">Testes</a> ·
  <a href="#-estrutura">Estrutura</a>
</p>

---

## 📸 Telas

<table>
  <tr>
    <td colspan="2" align="center"><b>Vitrine pública</b> com hero, filtros combináveis e cards</td>
  </tr>
  <tr>
    <td colspan="2"><img src="docs/img/telas/vitrine.jpg" alt="Vitrine"></td>
  </tr>
  <tr>
    <td width="50%" align="center"><b>Detalhe do imóvel</b>: galeria, oferta e contato</td>
    <td width="50%" align="center"><b>Painel do admin</b>: totais e gráficos</td>
  </tr>
  <tr>
    <td><img src="docs/img/telas/detalhe.jpg" alt="Detalhe do imóvel"></td>
    <td><img src="docs/img/telas/admin-painel.jpg" alt="Painel admin"></td>
  </tr>
  <tr>
    <td align="center"><b>Gestão de contratos</b>: PDF, aprovar, recusar</td>
    <td align="center"><b>Cadastro de imóveis</b></td>
  </tr>
  <tr>
    <td><img src="docs/img/telas/admin-contratos.jpg" alt="Gestão de contratos"></td>
    <td><img src="docs/img/telas/admin-imoveis.jpg" alt="Cadastro de imóveis"></td>
  </tr>
</table>

<details>
<summary><b>📱 Versão celular e outras telas</b></summary>
<br>
<p align="center">
  <img src="docs/img/telas/mobile-vitrine.jpg" alt="Vitrine no celular" width="260">
  &nbsp;&nbsp;
  <img src="docs/img/telas/mobile-detalhe.jpg" alt="Detalhe no celular" width="260">
</p>
<p align="center">
  <img src="docs/img/telas/vitrine-cards.jpg" alt="Cards da vitrine" width="49%">
  <img src="docs/img/telas/login.jpg" alt="Login" width="49%">
</p>
</details>

---

## ✨ Funcionalidades

<table>
  <tr>
    <th width="33%">🌐 Visitante</th>
    <th width="33%">👤 Cliente</th>
    <th width="33%">🛠️ Administrador</th>
  </tr>
  <tr valign="top">
    <td>
      • Vitrine em cards com foto, tipo, bairro e valor<br>
      • Filtros por bairro, finalidade, tipo, dormitórios e faixa de preço (combináveis)<br>
      • Ordenação por preço e paginação<br>
      • Detalhe com galeria de fotos<br>
      • Contato por e-mail com a mensagem já preenchida<br>
      • Cadastro e login com JWT
    </td>
    <td>
      • Fazer oferta de compra ou aluguel<br>
      • Minhas ofertas com a situação de cada uma<br>
      • Favoritos (adicionar, listar, remover)<br>
      • Ver, baixar e assinar contratos<br>
      • Aviso por e-mail quando o contrato é aprovado
    </td>
    <td>
      • Painel com totais e 3 gráficos<br>
      • CRUD de imóveis, fotos, bairros e tipos<br>
      • Usuários: busca, edição e troca de perfil<br>
      • Ofertas: filtrar, aceitar e recusar<br>
      • Contratos: anexar PDF, aprovar, recusar e cancelar<br>
      • Confirmação antes de toda exclusão
    </td>
  </tr>
</table>

**Qualidade:** rotas protegidas por guard, token `Bearer` em toda requisição autenticada (interceptor), menu conforme o perfil, validação de formulários, estados de *carregando / sem resultados / erro amigável* em todas as telas, tratamento de 401/403/404/409 e layout responsivo até 375 px.

---

## 🏗️ Arquitetura

```mermaid
flowchart LR
    U([👤 Navegador]) --> P

    subgraph F["Frontend · Angular 22 · :4200"]
        direction TB
        P[Páginas standalone<br/>+ signals] --> S[Services]
        S --> I[Interceptor JWT]
        G[Guards de rota] -.-> P
    end

    I -- "REST + Bearer" --> SEC

    subgraph B["Backend · Spring Boot 4 · :8080"]
        direction TB
        SEC[Spring Security<br/>filtro JWT] --> C[Controllers]
        C --> SV[Services<br/>regras de negócio]
        SV --> R[Repositories JPA]
        SV --> E[EmailService<br/>Thymeleaf]
    end

    R --> DB[(MySQL 8)]
    E --> SMTP[[SMTP<br/>Gmail / Mailgun]]
    SV --> UP[/uploads<br/>fotos e PDFs/]
```

**Modelo de dados:** `imoveis`, `fotos_imoveis`, `bairros`, `tipos_imoveis`, `usuarios`, `ofertas`, `contratos` e `favoritos`.

---

## 🔄 Fluxo de negócio

```mermaid
stateDiagram-v2
    direction LR
    [*] --> PENDENTE: cliente faz oferta
    PENDENTE --> ACEITA: admin aceita
    PENDENTE --> RECUSADA: admin recusa
    PENDENTE --> EM_ESPERA: outra oferta aceita
    EM_ESPERA --> PENDENTE: contrato cancelado
    ACEITA --> AGUARDANDO_ASSINATURA: admin anexa o PDF
    AGUARDANDO_ASSINATURA --> ASSINADO: cliente assina
    AGUARDANDO_ASSINATURA --> CANCELADO: admin cancela ou recusa
    ASSINADO --> [*]
    CANCELADO --> [*]
```

| Ação | Oferta | Imóvel | Outras ofertas do imóvel |
|---|---|---|---|
| Cliente faz oferta | `PENDENTE` | precisa estar `DISPONIVEL` | continuam (vários clientes podem ofertar) |
| Admin **aceita** | `ACEITA` | `RESERVADO` | `PENDENTE` → `EM_ESPERA` |
| Admin **aprova** o contrato | — | — | o cliente recebe e-mail |
| Cliente **assina** | — | `VENDIDO` ou `ALUGADO` | → `RECUSADA` |
| Admin **cancela/recusa** o contrato | `CANCELADA` | volta a `DISPONIVEL` | `EM_ESPERA` → `PENDENTE` |

> [!NOTE]
> Um cliente só pode ter **uma** oferta `PENDENTE` por imóvel, e só imóveis `DISPONIVEL` mostram o botão de oferta. "Recusar contrato" na tela do admin usa o cancelamento.

---

## 🚀 Como rodar

### Pré-requisitos

| Ferramenta | Versão |
|---|---|
| ☕ Java | 17 (o Maven vem junto: `./mvnw`) |
| 🐬 MySQL | 8+ em `localhost:3306` (usuário `root`, sem senha, em dev) |
| 🟢 Node.js + npm | recente |
| 🧪 Para os testes | `curl`, `jq`, `python3` e o cliente `mysql` |

### 1. Banco de dados

```bash
mysql -u root -e "CREATE DATABASE IF NOT EXISTS restaurante"
mysql -u root restaurante < backend/dump.sql
```

O `dump.sql` cria todas as tabelas e traz dados de exemplo: 4 bairros, 4 tipos e 15 imóveis disponíveis (sem usuários nem ofertas).

### 2. Configuração

Copie `backend/mail.properties.example` para `backend/mail.properties` (fica **fora do git**) e preencha. Também dá para usar variáveis de ambiente:

| Variável | Uso |
|---|---|
| `MAIL_HOST` / `MAIL_PORT` | servidor SMTP (padrão `smtp.mailgun.org:587`; Gmail: `smtp.gmail.com`) |
| `MAIL_USERNAME` | usuário SMTP (no Gmail, o próprio endereço, que vira o remetente) |
| `MAIL_PASSWORD` | senha SMTP (no Gmail, uma **senha de app**, não a senha da conta) |
| `JWT_SECRET` | chave do JWT (mín. 32 caracteres; sem ela usa uma chave só de dev) |
| `IMOBILIARIA_EMAIL_CONTATO` | destino do "Entrar em contato" do imóvel (propriedade `imobiliaria.email.contato`) |

> [!TIP]
> Prefira o SMTP do Gmail com senha de app. O sandbox do Mailgun só entrega para destinatários autorizados, e o Gmail recusa as mensagens dele por DMARC (`550 5.7.40`).

### 3. Backend e frontend

```bash
cd backend
./mvnw spring-boot:run        # http://localhost:8080
```

```bash
cd frontend
npm install
npx ng serve                  # http://localhost:4200
```

### 🔑 Usuários de teste

Com o backend rodando, `./testar-jwt.sh` cria:

| Perfil | E-mail | Senha |
|---|---|---|
| 🛠️ Administrador | `admin@t.com` | `1234` |
| 👤 Cliente | `user@t.com` | `1234` |

O cadastro público sempre cria **cliente**, mesmo que a requisição mande outro perfil. Por isso o script promove o `admin@t.com` direto no banco; depois, o admin troca perfis pela tela Usuários.

---

## 🧪 Testes

Scripts de integração em `backend/` que exercitam a API de ponta a ponta. Rode com o backend no ar, depois do `testar-jwt.sh`. Cada um cria os próprios dados e apaga tudo no final.

| Script | O que cobre | Casos |
|---|---|:---:|
| `./testar-jwt.sh` | autenticação, autorização e cadastro | 16 |
| `./testar-cruds.sh` | CRUDs do admin (bairros, tipos, imóveis, fotos, usuários) | 59 |
| `./testar-ofertas.sh` | regras de ofertas e favoritos | 44 |
| `./testar-fluxo.sh` | fluxo completo oferta → contrato → assinatura | 44 |

Todos aceitam outra URL como argumento, por exemplo `./testar-fluxo.sh http://localhost:8081`.

`./seed-teste.sh` (local, fora do git) popula a vitrine com imóveis e fotos; com o `dump.sql` ele não é necessário.

---

## 📁 Estrutura

```text
imobiliaria-app/
├── backend/                      Spring Boot (Controller → Service → Repository)
│   ├── src/main/java/com/example/demo/
│   │   ├── controllers/          endpoints REST
│   │   ├── services/             regras de negócio e e-mail
│   │   ├── repositories/         Spring Data JPA
│   │   ├── models/ · dtos/       entidades e objetos de transferência
│   │   ├── security/             filtro e serviço JWT
│   │   └── exceptions/           erros de negócio → JSON amigável
│   ├── src/main/resources/templates/email/   e-mails em Thymeleaf
│   ├── dump.sql                  estrutura + dados de exemplo
│   └── testar-*.sh               testes de integração
├── frontend/                     Angular 22 (standalone + signals)
│   └── src/app/
│       ├── pages/                vitrine, detalhe, cliente e admin
│       ├── components/           menu, card de imóvel
│       ├── services/ · models/   acesso à API e tipos
│       ├── guards/ · interceptors/   proteção de rotas e token JWT
│       └── utils/
└── docs/                         imagens deste README
```

---

## 📝 Créditos

- Fotos de exemplo dos imóveis: [Pexels](https://www.pexels.com/license/) (ficam em `backend/uploads/`, fora do git).
- Desenvolvido por [@2004ariel](https://github.com/2004ariel) para a disciplina de Programação Web IV do IFFar.

<p align="center">
  <img src="https://img.shields.io/badge/feito_com-☕_e_Spring-0fb5a8?style=flat-square" alt="feito com café e Spring">
</p>
