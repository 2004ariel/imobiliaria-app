# Imobiliária Habitta — Trabalho Final (Programação Web IV, IFFar)

Sistema da Imobiliária Habitta (Panambi/RS): vitrine pública de imóveis, área do cliente (ofertas, favoritos, contratos) e área do administrador (cadastros, ofertas, contratos e painel).

- **backend/**: Spring Boot 4.1 (Java 17), MySQL, JPA, Spring Security + JWT (java-jwt), e-mail por SMTP (Gmail com senha de app ou Mailgun) + Thymeleaf. Porta 8080.
- **frontend/**: Angular 22 (componentes standalone). Porta 4200.

## Pré-requisitos

- Java 17 (o Maven vem junto: `./mvnw`)
- MySQL 8+ rodando em `localhost:3306` (usuário `root`, sem senha, em dev)
- Node.js e npm
- Para os scripts de teste: `curl`, `jq`, `python3` e o cliente `mysql`

## Banco de dados

```bash
mysql -u root -e "CREATE DATABASE IF NOT EXISTS restaurante"
mysql -u root restaurante < backend/dump.sql
```

O `dump.sql` cria todas as tabelas (bairros, tipos_imoveis, imoveis, fotos_imoveis, usuarios, ofertas, contratos, favoritos) e traz só dados de exemplo: 4 bairros, 4 tipos e 15 imóveis disponíveis. Não traz usuários nem ofertas. A conexão fica em `backend/src/main/resources/application.properties`.

## Configuração

Copie `backend/mail.properties.example` para `backend/mail.properties` (fica fora do git) e preencha. Também dá para usar variáveis de ambiente:

| Variável | Uso |
|---|---|
| `MAIL_HOST` / `MAIL_PORT` | servidor SMTP (padrão `smtp.mailgun.org`, `587`; para Gmail, `smtp.gmail.com`) |
| `MAIL_USERNAME` | usuário SMTP (no Gmail, o próprio endereço; ele vira o remetente) |
| `MAIL_PASSWORD` | senha SMTP (no Gmail, uma senha de app, não a senha da conta) |
| `JWT_SECRET` | chave do JWT (mín. 32 caracteres; sem ela usa uma chave só de dev) |
| `imobiliaria.email.contato` | para onde vai o contato "Entrar em contato" do imóvel (padrão `ariihyou12@gmail.com`; variável `IMOBILIARIA_EMAIL_CONTATO`) |

## Rodar

```bash
cd backend
./mvnw spring-boot:run        # http://localhost:8080
```

```bash
cd frontend
npm install
npx ng serve                  # http://localhost:4200
```

## Usuários de teste e scripts

Com o backend rodando, `./testar-jwt.sh` cria os usuários de teste (senha `1234`):

- `admin@t.com` / `1234`: administrador
- `user@t.com` / `1234`: cliente

O cadastro público (tela "Cadastrar" ou `POST /public/register`) sempre cria cliente, mesmo que o corpo mande um perfil. Por isso o `testar-jwt.sh` promove o `admin@t.com` direto no banco. Depois disso, o admin pode trocar o perfil de outros usuários na tela Usuários.

Scripts em `backend/`, sempre com o backend rodando e depois do `testar-jwt.sh`. Cada um cria os próprios dados e apaga tudo no final:

```bash
cd backend
./testar-jwt.sh       # autenticação e autorização
./testar-cruds.sh     # CRUDs do admin (bairros, tipos, imóveis, fotos, usuários)
./testar-ofertas.sh   # regras de ofertas e favoritos
./testar-fluxo.sh     # fluxo completo oferta -> contrato
```

`./seed-teste.sh` popula a vitrine com imóveis e fotos (login com `admin@t.com` / `1234`; roda só uma vez, use `FORCAR=1` para repetir). É um script local, não versionado (está no `.gitignore`). Com o `dump.sql` ele não é necessário.

## Perfis

- **Visitante**: vitrine com filtros (bairro, finalidade, faixa de preço), ordenação por preço, paginação, detalhe e contato por e-mail.
- **Cliente** (`USER`): faz ofertas, acompanha "Minhas ofertas", favoritos, vê e assina contratos.
- **Admin** (`ADMIN`): CRUD de imóveis, fotos, bairros, tipos e usuários; gestão de ofertas e contratos; painel com totais e gráficos.

## Fluxo principal e regras

1. **Oferta**: o cliente faz a oferta no detalhe do imóvel. Só imóvel `DISPONIVEL` recebe oferta. O cliente pode ter só uma oferta `PENDENTE` por imóvel, e o imóvel aceita ofertas de vários clientes.
2. **Aceitar** (admin): a oferta fica `ACEITA`, o imóvel fica `RESERVADO` e as outras ofertas pendentes do imóvel ficam `EM_ESPERA`. Se o admin recusar, a oferta fica `RECUSADA`.
3. **Contrato** (admin): anexa o PDF a uma oferta aceita. O contrato nasce `AGUARDANDO_ASSINATURA`.
4. **Aprovar** (admin): o contrato passa a aparecer para o cliente, que recebe um e-mail avisando.
5. **Assinar** (cliente): o contrato fica `ASSINADO` e o imóvel fica `ALUGADO` ou `VENDIDO`, conforme o tipo da oferta. As demais ofertas do imóvel ficam `RECUSADA`.
6. **Cancelar** (admin, antes da assinatura): o contrato fica `CANCELADO`, a oferta fica `CANCELADA`, o imóvel volta a `DISPONIVEL` e as ofertas em espera voltam a `PENDENTE`.

## Observações

- "Recusar contrato" na tela do admin usa o cancelamento: o status fica `CANCELADO` e o imóvel volta a `DISPONIVEL`.
- Fotos de exemplo dos imóveis: [Pexels](https://www.pexels.com/license/) (ficam em `backend/uploads/`, fora do git).
- O contato do imóvel vai para `imobiliaria.email.contato`, com Reply-To do visitante.
- Recomendado enviar pelo SMTP do Gmail (senha de app). O sandbox do Mailgun só entrega para destinatários autorizados e o Gmail recusa as mensagens dele por DMARC (`550 5.7.40`): o Mailgun aceita, mas o e-mail não chega.
- Se o envio de e-mail falhar, a API devolve uma mensagem amigável. Na aprovação do contrato, a aprovação vale mesmo assim.
