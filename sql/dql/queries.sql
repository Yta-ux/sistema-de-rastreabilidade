-- q1: seleção simples + where
-- objetivo: fábricas em sp com status operacional restritivo.
select nome, cidade, status_operacional 
from fabrica 
where estado = 'SP' and status_operacional != 'Ativa';


-- q2: inner join + group by + order by
-- objetivo: capacidade total de envase agregada por fábrica.
select f.nome as fabrica, sum(l.capacidade_anual_toneladas) as capacidade_total_toneladas
from fabrica f
inner join linha_producao l on f.id_fabrica = l.id_fabrica
group by f.nome
order by capacidade_total_toneladas desc;


-- q3: left join (tratamento de herança)
-- objetivo: catálogo de produtos com atributos opcionais de enzimas.
select p.nome_comercial, p.categoria, e.enzimas_ativas, e.poder_desengordurante
from produto p
left join produto_enzimas e on p.id_produto = e.id_produto;


-- q4: right join + filtro cruzado
-- objetivo: pontos de venda fora de sp e suas cargas associadas.
select pv.nome_fantasia, pv.end_cidade, pv.end_estado, c.id_carga, c.quantidade_caixas
from carga_envio c
right join ponto_venda pv on c.id_ponto_venda = pv.id_ponto_venda
where pv.end_estado != 'SP';


-- q5: subconsulta não-correlacionada (in aninhado)
-- objetivo: cargas de lotes originados em linhas com status instável.
select id_carga, data_envio, quantidade_caixas, status_entrega
from carga_envio
where id_lote in (
    select id_lote 
    from lote 
    where id_linha in (
        select id_linha 
        from linha_producao 
        where status_sanitario in ('Interrompida', 'Sob Investigacao')
    )
);


-- q6: subconsulta correlacionada (exists)
-- objetivo: transportadoras com ocorrências de bloqueio logístico.
select t.razao_social, t.cnpj
from transportadora t
where exists (
    select 1 
    from carga_envio c 
    where c.id_transportadora = t.id_transportadora 
      and c.status_entrega in ('Retido', 'Devolvido')
);


-- q7: group by + having
-- objetivo: destinos comerciais com mais de 2.000 caixas efetivamente entregues.
select pv.nome_fantasia, sum(c.quantidade_caixas) as total_caixas_entregues
from carga_envio c
inner join ponto_venda pv on c.id_ponto_venda = pv.id_ponto_venda
where c.status_entrega = 'Entregue'
group by pv.nome_fantasia
having sum(c.quantidade_caixas) > 2000;


-- q8: operador de conjunto (union all)
-- objetivo: mapa nacional unificado de localizações de fábricas ativas e pontos de venda.
select nome as identificacao, cidade, estado, 'Fabrica Ativa' as tipo
from fabrica
where status_operacional = 'Ativa'
union all
select nome_fantasia as identificacao, end_cidade as cidade, end_estado as estado, 'Ponto de Venda' as tipo
from ponto_venda;


-- q9: create view + consulta sobre view
-- objetivo: lotes sob recall compulsório determinado pela Anvisa (finais '1' fabricados até 31/03/2026 em Amparo).
create or replace view view_lotes_recall as
select l.id_lote, l.numero_lote, l.data_fabricacao, f.nome as fabrica_origem, l.status_qualidade
from lote l
inner join linha_producao lp on l.id_linha = lp.id_linha
inner join fabrica f on lp.id_fabrica = f.id_fabrica
where l.numero_lote like '%1' 
  and l.data_fabricacao <= '2026-03-31' 
  and f.cidade = 'Amparo';

-- execução da consulta sobre a view criada
select * from view_lotes_recall;


-- q10: join de 7 tabelas + subconsulta sobre view
-- objetivo: relatório analítico completo de auditoria reversa e impacto logístico para a Anvisa.
select 
    v.numero_lote,
    v.data_fabricacao,
    v.fabrica_origem,
    lp.codigo_linha,
    p.nome_comercial,
    t.razao_social as transportadora,
    pv.nome_fantasia as destino,
    c.quantidade_caixas,
    c.status_entrega
from view_lotes_recall v
inner join lote l on v.id_lote = l.id_lote
inner join linha_producao lp on l.id_linha = lp.id_linha
inner join produto p on l.id_produto = p.id_produto
inner join carga_envio c on l.id_lote = c.id_lote
inner join transportadora t on c.id_transportadora = t.id_transportadora
inner join ponto_venda pv on c.id_ponto_venda = pv.id_ponto_venda
where c.id_carga in (select id_carga from carga_envio);

