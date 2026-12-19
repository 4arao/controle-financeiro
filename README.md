# Controle Financeiro — Análise de Fluxo de Caixa e Resultados

Painel e consultas SQL desenvolvidos para acompanhar receitas, despesas, saldo líquido e pendências financeiras de uma empresa fictícia de serviços de tecnologia e contabilidade (**Nexus Tech & Contabilidade Ltda.**). O projeto organiza 200 lançamentos do 2º semestre de 2026 desde a extração e análise exploratória em banco de dados até a visualização executiva no Power BI.

## Estrutura do Repositório

* `lancamentos_financeiros.csv` — Base com 200 registros (data, descrição, categoria, valor e status).
* `financeiro.sql` — Consultas SQL respondendo às 5 perguntas de negócio (rodadas em SQLite via DBeaver).
* *(Em breve)* Painel no Power BI e imagem executiva do dashboard.

## Etapa 1: Análise Exploratória (SQL)

Principais resultados obtidos através das consultas em [`financeiro.sql`](./financeiro.sql):

* **Resultado Semestral:** Faturamento de **R$ 471.923,51**, despesas de **-R$ 208.697,92** e saldo líquido de **R$ 263.225,59**.
* **Sazonalidade Mensal:** O melhor mês em faturamento e saldo foi **outubro** (R$ 100.743,49 faturados e saldo de R$ 77.898,60), enquanto **setembro** teve o menor resultado (saldo de R$ 6.947,58).
* **Maior Centro de Custo:** *Folha e Encargos* concentrou **62,12%** de todas as despesas (-R$ 129.636,58), seguida por *Infraestrutura e Escritório* (11,76%) e *Impostos e Taxas* (11,07%).
* **Pendências em Aberto:** Existem **28 lançamentos pendentes** (R$ 110.919,50 a receber e -R$ 20.383,29 a pagar), totalizando um saldo líquido previsto de **R$ 90.536,21**.
* **Regime de Caixa (Realizado):** Considerando apenas lançamentos com status `Pago`, o saldo efetivamente em caixa é de **R$ 172.689,38** (R$ 361.004,01 recebidos e -R$ 188.314,63 pagos).

## Próximos Passos

* [x] Geração da base de dados (`lancamentos_financeiros.csv`)
* [x] Consultas e validação em SQL (`financeiro.sql`)
* [x] Construção do painel de 1 página no Power BI
* [x] Publicação do print do dashboard neste README


Print do Dashboard simples para visualização:
<img width="1280" height="723" alt="image" src="https://github.com/user-attachments/assets/8edb22cf-281b-416a-a14e-37627e5da7a0" />
