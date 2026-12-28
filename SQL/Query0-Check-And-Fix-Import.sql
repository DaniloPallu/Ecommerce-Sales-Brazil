-- 00. Conferencia e correcao da importacao (rodar ANTES das demais)
-- Problema: o assistente de importacao pode ignorar o ponto decimal (58.90 vira 5890).
-- Todos os valores do CSV tem 2 casas decimais, por isso dividir por 100 e exato.
-- Maximos corretos no CSV: price 6735.00 | freight_value 409.68 | payment_value 13664.08

-- Passo 1: conferir
SELECT
    (SELECT MAX(price)         FROM dbo.olist_order_items_dataset)    AS Max_Price,
    (SELECT MAX(freight_value) FROM dbo.olist_order_items_dataset)    AS Max_Freight,
    (SELECT MAX(payment_value) FROM dbo.olist_order_payments_dataset) AS Max_Payment;
GO

-- Passo 2: garantir colunas com 2 casas decimais
ALTER TABLE dbo.olist_order_items_dataset    ALTER COLUMN price         DECIMAL(12,2);
ALTER TABLE dbo.olist_order_items_dataset    ALTER COLUMN freight_value DECIMAL(12,2);
ALTER TABLE dbo.olist_order_payments_dataset ALTER COLUMN payment_value DECIMAL(12,2);
GO

-- Passo 3: corrigir somente se a coluna estiver 100x maior (rodar de novo nao altera nada)
UPDATE dbo.olist_order_items_dataset
SET price = price / 100.0
WHERE (SELECT MAX(price) FROM dbo.olist_order_items_dataset) > 10000;

UPDATE dbo.olist_order_items_dataset
SET freight_value = freight_value / 100.0
WHERE (SELECT MAX(freight_value) FROM dbo.olist_order_items_dataset) > 1000;

UPDATE dbo.olist_order_payments_dataset
SET payment_value = payment_value / 100.0
WHERE (SELECT MAX(payment_value) FROM dbo.olist_order_payments_dataset) > 100000;
GO

-- Passo 4: rodar o Passo 1 de novo e comparar com os maximos do CSV
