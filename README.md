# Projeto Lógico de Banco de Dados 2 — Oficina Mecânica

DEsafio :  **Construa um Projeto Lógico de Banco de Dados do Zero 2** do Curso **Formação SQL Database Specialist**. Implementação completa do projeto lógico e físico de um banco de dados relacional em **MySQL** para o gerenciamento operacional e financeiro de uma **Oficina Mecânica**, desenvolvido como desafio prático de modelagem e implementação SQL.

---

## Objetivo e Regras de Negócio

O sistema modela o fluxo completo de atendimento automotivo desde o cadastro do cliente até a quitação da Ordem de Serviço (OS):

- **Clientes e Veículos:** Suporte a clientes Pessoa Física (`PF`) e Pessoa Jurídica (`PJ`), permitindo que um mesmo cliente (como empresas de frota) cadastre múltiplos veículos.
- **Equipes e Mecânicos:** Mecânicos organizados por equipes especializadas (`Motor e Injeção`, `Suspensão e Freios`, `Elétrica e Ar-Condicionado`), cada qual responsável pela execução de suas Ordens de Serviço.
- **Ordem de Serviço (OS):** Controla ciclo de vida (`Em Avaliacao`, `Aguardando Autorizacao`, `Em Execucao`, `Concluida`, `Cancelada`), registro de autorização explícita do cliente, valores adicionais e composição de custos.
- **Composição de Custos:** O valor final de uma OS é composto pela soma da mão de obra (`os_servicos`), das peças substituídas (`os_pecas`) e de eventuais custos adicionais registrados na ordem.
- **Pagamentos:** Permite o registro de uma ou mais formas de pagamento por OS (`PIX`, `Cartao Credito`, `Cartao Debito`, `Dinheiro`, `Boleto`), suportando pagamentos divididos.

---

## Mapeamento ER → Modelo Relacional

A conversão do esquema conceitual para o modelo relacional seguiu as regras formais de mapeamento:

- **Relacionamentos `1:N`:** Mapeados por propagação de chave estrangeira (`clientes` → `veiculos`, `equipes` → `mecanicos`, `veiculos` → `ordens_servico`, `equipes` → `ordens_servico` e `ordens_servico` → `pagamentos_os`).
- **Relacionamentos `N:M`:** Transformados em tabelas associativas com chave primária composta e atributos próprios do relacionamento:
  - `os_servicos` (`id_os`, `id_servico`), armazenando `quantidade_horas` e `valor_unitario_cobrado`.
  - `os_pecas` (`id_os`, `id_peca`), armazenando `quantidade_peca` e `preco_unitario_cobrado`.
- **Integridade de Dados:** Aplicação de restrições `UNIQUE` (documentos, placas, matrículas e números de OS), `CHECK` (valores não negativos, estoque, ano de fabricação e coerência entre datas) e políticas referenciais `ON UPDATE CASCADE` / `ON DELETE RESTRICT` ou `CASCADE`.

---

## Diagrama Entidade-Relacionamento (Modelo Lógico)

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
```

---

## 🤝 Conecte-se Comigo

<p align="center">
  <img src="https://github.com/HigorCamposGit.png" width="100px" style="border-radius: 50%;" alt="Foto de Higor de Campos" /><br />
  <b>Projeto atualizado por:</b> <a href="https://github.com/HigorCamposGit">Higor de Campos</a>
</p>

---
