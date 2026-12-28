# E-commerce no Brasil: vendas, entregas e avaliações (Olist)

Análise em SQL Server (T-SQL) de 99.441 pedidos feitos entre setembro de 2016 e outubro de 2018 em marketplaces brasileiros.

**Pergunta central:** o que o atraso na entrega custa à satisfação do cliente?

## Principais resultados

- **Pedidos atrasados têm avaliação muito pior:** a nota média é 2,27, contra 4,29 nas entregas no prazo. As notas 1 e 2 vão de 9,2% para 62,3%.
- **O atraso é minoria, mas se concentra em alguns estados:** 6,8% das entregas atrasam no país. Em Alagoas são 21,4%; em São Paulo, 4,5%.
- **O prazo prometido tem folga:** a entrega leva em média 12,5 dias, e a estimativa é de 24,4 dias.
- **Novembro de 2017 foi o melhor mês:** R$ 1,19 milhão em pagamentos, 53,3% acima de outubro.
- **A receita é concentrada:** 17 das 74 categorias somam 79,6% do valor dos itens. A líder é beleza e saúde, com R$ 1,26 milhão.
- **Cartão de crédito responde por 78,3% do valor pago.** O boleto vem em seguida, com 17,9%.

Os dados mostram associação entre atraso e nota baixa, mas não provam sozinhos que o atraso é a única causa.

## Consultas

| Nº | Pergunta | Recursos de SQL |
|---|---|---|
| 0 | Os valores foram importados corretamente? | `ALTER TABLE`, `UPDATE` |
| 1 | Qual é o tamanho da base e o ticket médio por pedido? | CTE, subconsultas |
| 2 | Como os pedidos se dividem por status? | `GROUP BY`, subconsulta |
| 3 | Quanto cada categoria vendeu? | `LEFT JOIN`, `COALESCE` |
| 4 | Quais são os pedidos, a receita e o ticket médio por estado? | CTE, `JOIN` |
| 5 | Quantos dias a entrega leva em cada estado? | `DATEDIFF`, `AVG` |
| 6 | Quais vendedores com 10 ou mais pedidos avaliados têm nota abaixo de 3? | CTEs, `HAVING` |
| 7 | Quanto cada forma de pagamento representa? | Função de janela |
| 8 | Quantos pedidos e quanto foi pago por mês? | `YEAR`, `MONTH`, `JOIN` |
| 9 | Quanto pesa o frete nos 10 produtos de maior receita? | `TOP`, `NULLIF` |
| 10 | O atraso está ligado a avaliações piores? | CTEs, `CASE` |
| 11 | Como o prazo real se compara ao estimado em cada estado? | `DATEDIFF`, `CASE` |
| 12 | Quanto as vendas cresceram em relação ao mês anterior? | CTEs, `LAG` |
| 13 | Quantas categorias concentram a receita? | `ROW_NUMBER`, soma acumulada |

## Cuidados com os dados

- **Preços 100 vezes maiores:** a importação pode ignorar o ponto decimal, e 58,90 vira 5890. A consulta 0 confere os valores máximos e corrige.
- **Valores repetidos no `JOIN`:** um pedido pode ter vários itens e vários pagamentos. Juntar as duas tabelas diretamente infla o total pago em 28%, por isso a consulta 8 não usa a tabela de itens.
- **Receita e valor pago são diferentes:** as consultas 3, 4, 9 e 13 somam o preço dos itens, sem frete. As consultas 1, 7, 8 e 12 usam os pagamentos.
- **Todos os status entram nas vendas,** inclusive os cancelados (0,63% dos pedidos).
- **Estados com poucos pedidos pedem cautela:** Roraima, por exemplo, tem só 41 entregas.
- **Meses incompletos:** a consulta 12 usa apenas janeiro de 2017 a agosto de 2018.

## Como executar

1. No SQL Server, importe os arquivos da pasta `data/` com o nome de cada CSV como nome da tabela, no esquema `dbo`.
2. Execute `SQL/Query0-Check-And-Fix-Import.sql`.
3. Execute as demais consultas em qualquer ordem.

## Fonte

[Brazilian E-Commerce Public Dataset by Olist](https://www.kaggle.com/datasets/olistbr/brazilian-ecommerce), publicado no Kaggle sob a licença CC BY-NC-SA 4.0.
