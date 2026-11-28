# Projeto Lógico de Banco de Dados 2 — Oficina Mecânica

Implementação do projeto lógico e físico de um banco de dados relacional em **MySQL** para o cenário de uma **Oficina Mecânica**, a partir do mapeamento de entidades, relacionamentos e regras de negócio (clientes PF/PJ, veículos, equipes, mecânicos, ordens de serviço, catálogo de serviços, peças e pagamentos).

## Estrutura do Projeto

- `schema.sql`: criação do banco de dados `oficina_mecanica`, tabelas, chaves primárias (`PK`), chaves estrangeiras (`FK`) e restrições (`UNIQUE`, `CHECK`, `ENUM`).
- `insert.sql`: população inicial com dados de teste cobrindo clientes PF e PJ, múltiplos veículos, equipes e mecânicos, serviços, peças, ordens de serviço em diferentes status e pagamentos (incluindo pagamento dividido).
- `queries.sql`: consultas SQL com perguntas de negócio, filtros (`WHERE`), atributos derivados, ordenação (`ORDER BY`), agrupamentos com filtro (`GROUP BY` + `HAVING`) e junções (`JOIN`).
- `README.md`: documentação do modelo lógico e guia de execução.

## Mapeamento ER → Relacional

- **Clientes e Veículos (`1:N`)**: um cliente (`PF` ou `PJ`) pode possuir um ou mais veículos; cada veículo pertence a um único cliente (`veiculos.id_cliente` → `clientes.id_cliente`).
- **Equipes e Mecânicos (`1:N`)**: cada mecânico é alocado a uma equipe (`mecanicos.id_equipe` → `equipes.id_equipe`).
- **Veículos, Equipes e Ordens de Serviço (`1:N`)**: cada ordem de serviço (`ordens_servico`) é aberta para um veículo e atribuída a uma equipe responsável.
- **Ordens de Serviço ↔ Serviços (`N:M`)**: resolvida pela tabela associativa `os_servicos`, registrando horas aplicadas e valor unitário cobrado.
- **Ordens de Serviço ↔ Peças (`N:M`)**: resolvida pela tabela associativa `os_pecas`, registrando quantidade utilizada e preço unitário cobrado.
- **Ordens de Serviço e Pagamentos (`1:N`)**: permite registrar um ou mais lançamentos/formas de pagamento por ordem de serviço em `pagamentos_os`.

## Diagrama Lógico (Mermaid)

```mermaid
erDiagram
    CLIENTES ||--o{ VEICULOS : possui
    VEICULOS ||--o{ ORDENS_SERVICO : gera
    EQUIPES ||--o{ MECANICOS : compoe
    EQUIPES ||--o{ ORDENS_SERVICO : executa
    ORDENS_SERVICO ||--o{ OS_SERVICOS : inclui
    SERVICOS ||--o{ OS_SERVICOS : referencia
    ORDENS_SERVICO ||--o{ OS_PECAS : utiliza
    PECAS ||--o{ OS_PECAS : referencia
    ORDENS_SERVICO ||--o{ PAGAMENTOS_OS : recebe
