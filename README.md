# Sistema de Rastreabilidade e Auditoria de Cadeia de Suprimentos

Projeto acadêmico da disciplina de Banco de Dados, com foco em rastreabilidade de lotes, auditoria sanitária, logística e controle de acesso por papéis.

## Visão geral

O sistema modela uma cadeia de suprimentos com:

- fábricas e linhas de produção;
- produtos e subclasse de produtos enzimáticos;
- lotes, cargas e pontos de venda;
- regras de negócio para recall, retenção e bloqueio sanitário;
- desempenho com índices;
- segurança com criptografia, views e RBAC.

Os modelos e justificativas completos estão nos relatórios em `docs/reports/`.

## Estrutura do projeto

```text
.
├── docs/
│   ├── diagrams/
│   │   ├── er.png
│   │   └── modelo_logico.png
│   └── reports/
│       ├── relatorio-principal.pdf
│       └── seguranca-rbac-desempenho.pdf
└── sql/
    ├── ddl/
    │   └── create_schema.sql
    ├── dml/
    │   └── populate_data.sql
    ├── dql/
    │   └── queries.sql
    └── security/
        └── rbac_security.sql
```

## Tecnologias

- PostgreSQL
- `pgcrypto` para criptografia de dados sensíveis
- SQL padrão para DDL, DML, DQL e DCL

## Como executar

1. Crie o banco de dados no PostgreSQL.
2. Execute os scripts na ordem:
   1. `sql/ddl/create_schema.sql`
   2. `sql/dml/populate_data.sql`
   3. `sql/security/rbac_security.sql`
   4. `sql/dql/queries.sql` (opcional, para consulta e validação)
3. Consulte os diagramas em `docs/diagrams/`.

## Conteúdo dos scripts

| Arquivo | Finalidade |
| --- | --- |
| `sql/ddl/create_schema.sql` | Criação das tabelas, chaves, restrições e índices base. |
| `sql/dml/populate_data.sql` | Inserção dos dados de teste usados no cenário acadêmico. |
| `sql/dql/queries.sql` | Consultas demonstrativas para análise e auditoria. |
| `sql/security/rbac_security.sql` | Índices adicionais, criptografia, views e permissões por papel. |

## Observações

- O projeto foi escrito para fins acadêmicos e reproduz o cenário descrito nos relatórios.
- O script de segurança inclui credenciais de demonstração para homologação; ajuste antes de qualquer uso fora do contexto didático.
- A estrutura foi organizada para facilitar publicação no GitHub e leitura por terceiros.

## Autores

- Ítalo Gustavo de Melo Rodrigues
- Hellem Cristina dos Santos Lima

