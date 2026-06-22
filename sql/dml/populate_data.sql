-- 1. POPULAÇÃO DA TABELA: FABRICA
insert into fabrica (nome, cidade, estado, status_operacional) values
('Planta Central Amparo', 'Amparo', 'SP', 'Parcialmente Parada'),
('Unidade Nordeste', 'Simões Filho', 'BA', 'Ativa'),
('Complexo Industrial Sul', 'Salto', 'SP', 'Ativa'),
('Planta Sudeste II', 'Anápolis', 'GO', 'Ativa'),
('Unidade Rio', 'Resende', 'RJ', 'Ativa'),
('Distrito Logístico Sul', 'Pinhais', 'PR', 'Ativa');

-- 2. POPULAÇÃO DA TABELA: FABRICA_TELEFONE
insert into fabrica_telefone (id_fabrica, telefone) values
(1, '(19) 3808-1000'),
(1, '(19) 3808-2000'),
(2, '(71) 3201-4400'),
(3, '(11) 4028-9000'),
(4, '(62) 3310-8800'),
(5, '(24) 3354-1100');

-- 3. POPULAÇÃO DA TABELA: LINHA_PRODUCAO
insert into linha_producao (id_fabrica, codigo_linha, capacidade_anual_toneladas, status_sanitario) values
(1, 'LP-DET-01', 12000.00, 'Interrompida'),
(1, 'LP-LAV-02', 25000.00, 'Liberada'),
(2, 'LP-AMA-01', 18000.00, 'Liberada'),
(3, 'LP-DET-02', 15000.00, 'Sob Investigacao'),
(4, 'LP-DES-01', 9000.00,  'Liberada'),
(5, 'LP-LAV-03', 30000.00, 'Liberada');

-- 4. POPULAÇÃO DA TABELA: PRODUTO
insert into produto (nome_comercial, categoria, fragrancia, volume_ml, formula_vegetal) values
('Detergente Ypê Clear', 'Detergente', 'Neutro', 500, true),
('Detergente Ypê Platinum', 'Detergente', 'Alta Performance', 500, false),
('Lava-Roupas Tixan Primavera', 'Lava-roupas', 'Primavera', 1000, false),
('Amaciante Ypê Intense Alquimia', 'Amaciante', 'Alquimia', 2000, true),
('Desinfetante Pinho Ypê', 'Desinfetante', 'Pinho', 1000, false),
('Lava-Roupas Líquido Ypê Pro', 'Lava-roupas', 'Original', 5000, false);

-- 5. POPULAÇÃO DA TABELA: PRODUTO_ENZIMAS (Subclasse)
insert into produto_enzimas (id_produto, enzimas_ativas, poder_desengordurante) values
(2, 'Amilase, Protease e Lipase', 'Ultra Desengordurante com Oxigênio Ativo');

-- 6. POPULAÇÃO DA TABELA: TRANSPORTADORA
insert into transportadora (razao_social, cnpj, nivel_servico) values
('Logística Rápida Brasil Ltda', '11222333000100', 'A'),
('TransAmparo Cargas Pesadas',   '22333444000111', 'B'),
('Expresso Nordeste S.A.',       '33444555000122', 'A'),
('TransCerrado Distribuição',    '44555666000133', 'C'),
('Sul Transportes Rodoviários',  '55666777000144', 'B'),
('Veloce Distribuidora RJ',      '66777888000155', 'C');

-- 7. POPULAÇÃO DA TABELA: PONTO_VENDA
insert into ponto_venda (nome_fantasia, cnpj, end_rua, end_num, end_bairro, end_cidade, end_estado) values
('Supermercado Pão de Açúcar SP', '99888777000199', 'Av. Paulista', '1000', 'Bela Vista', 'São Paulo', 'SP'),
('Hiper Bompreço Salvador',       '88777666000188', 'Av. ACM', '250', 'Itaigara', 'Salvador', 'BA'),
('Supermercados Guanabara RJ',    '77666555000177', 'Rua Uruguai', '400', 'Tijuca', 'Rio de Janeiro', 'RJ'),
('Muffato Max Curitiba',          '66555444000166', 'Av. das Torres', '1500', 'Jardim das Américas', 'Curitiba', 'PR'),
('Supermercado Bretas Goiânia',   '55444333000155', 'Av. T-9', '88', 'Setor Bueno', 'Goiânia', 'GO'),
('Mercadinho Vila Nova Amparo',   '44333222000144', 'Rua Quinze', '45', 'Centro', 'Amparo', 'SP');

-- 8. POPULAÇÃO DA TABELA: LOTE
insert into lote (id_linha, id_produto, numero_lote, data_fabricacao, data_validade, status_qualidade) values
(1, 1, 'LOTE-20260315-1', '2026-03-15', '2027-03-15', 'Suspenso'),
(1, 2, 'LOTE-20260320-1', '2026-03-20', '2027-03-20', 'Suspenso'),
(1, 1, 'LOTE-20260405-2', '2026-04-05', '2027-04-05', 'Aprovado'),
(2, 3, 'LOTE-20260325-4', '2026-03-25', '2027-03-25', 'Aprovado'),
(3, 4, 'LOTE-20260310-1', '2026-03-10', '2027-03-10', 'Aprovado'),
(4, 1, 'LOTE-20260410-9', '2026-04-10', '2027-04-10', 'Em Analise'),
(5, 5, 'LOTE-20260318-7', '2026-03-18', '2027-03-18', 'Aprovado'),
(6, 6, 'LOTE-20260322-3', '2026-03-22', '2027-03-22', 'Reprovado');

-- 9. POPULAÇÃO DA TABELA: CARGA_ENVIO (Associativa Ternária)
insert into carga_envio (id_transportadora, id_lote, id_ponto_venda, data_envio, quantidade_caixas, status_entrega) values
(1, 1, 1, '2026-03-18', 1200, 'Retido'),
(2, 2, 2, '2026-03-22', 950,  'Devolvido'),
(1, 3, 1, '2026-04-06', 2500, 'Entregue'),
(3, 3, 2, '2026-04-07', 2200, 'Entregue'),
(2, 4, 3, '2026-03-26', 1500, 'Entregue'),
(3, 5, 2, '2026-03-12', 800,  'Entregue'),
(4, 6, 5, '2026-04-12', 400,  'Em Transito'),
(5, 7, 4, '2026-03-20', 1100, 'Entregue'),
(1, 2, 3, '2026-03-21', 150,  'Retido'),
(3, 4, 4, '2026-03-27', 3000, 'Entregue'),
(5, 5, 6, '2026-03-15', 600,  'Entregue'),
(6, 1, 1, '2026-03-19', 500,  'Retido'),
(2, 3, 6, '2026-04-08', 750,  'Em Transito'),
(1, 4, 3, '2026-03-28', 1800, 'Em Transito');

select 'Dados inseridos com sucesso!' as status_populacao;