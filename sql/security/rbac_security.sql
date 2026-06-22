-- ==============================================================================
-- 1. ÍNDICES DE PERFORMANCE (Otimização baseada no DQL)
-- ==============================================================================
-- Otimiza a Consulta Q1 (Filtro composto por estado e status restritivo) [cite: 504, 507]
create index idx_fabrica_estado_status on fabrica (estado, status_operacional);

-- Otimiza a Consulta Q6 (Detecção de transportadoras por status de bloqueio logístico) [cite: 553, 565]
create index idx_carga_status_entrega on carga_envio (status_entrega);

-- Otimiza a Consulta Q5 (Rastreamento de linha interrompida/sob investigação) [cite: 548]
create index idx_linha_status_sanitario on linha_producao (status_sanitario);


-- ==============================================================================
-- 2. CRIPTOGRAFIA DE DADOS SENSÍVEIS
-- ==============================================================================
-- O atributo CNPJ é um dado de identificação sensível no domínio[cite: 189, 200].
create extension if not exists pgcrypto;

alter table transportadora add column cnpj_criptografado bytea;
alter table ponto_venda add column cnpj_criptografado bytea;

-- Aplicação do Hashing Simétrico
update transportadora set cnpj_criptografado = pgp_sym_encrypt(cnpj, 'ChaveSeguraYpe2026');
update ponto_venda set cnpj_criptografado = pgp_sym_encrypt(cnpj, 'ChaveSeguraYpe2026');

alter table transportadora drop column cnpj;
alter table transportadora rename column cnpj_criptografado to cnpj;

alter table ponto_venda drop column cnpj;
alter table ponto_venda rename column cnpj_criptografado to cnpj;


-- ==============================================================================
-- 3. VIEWS DE SEGURANÇA E MASCARAMENTO (Baseado na Tabela 1 do Relatório)
-- ==============================================================================

-- 3.1 View para o Auditor de Qualidade: 
-- Restrição: Sem permissão em capacidades nominais.
create or replace view vw_linha_producao_auditor as
select 
    id_linha, 
    id_fabrica, 
    codigo_linha, 
    status_sanitario
    -- Coluna 'capacidade_anual_toneladas' ocultada
from linha_producao;

-- 3.2 View para o Gerente de Logística: 
-- Restrição: Não acessa status de qualidade dos lotes.
create or replace view vw_lote_logistica as
select 
    id_lote, 
    id_linha, 
    id_produto, 
    numero_lote, 
    data_fabricacao, 
    data_validade
    -- Coluna 'status_qualidade' ocultada
from lote;

-- 3.3 View para ocultar o CNPJ criptografado em consultas operacionais
create or replace view vw_transportadora_publica as
select 
    id_transportadora, 
    razao_social, 
    nivel_servico
from transportadora;


-- ==============================================================================
-- 4. RBAC - PERFIS DE ACESSO OFICIAIS (Tabela 1)
-- ==============================================================================

-- 4.1 Criação das Roles 
create role supervisor_producao with login password 'senha_sup';
create role auditor_qualidade with login password 'senha_auditor';
create role gerente_logistica with login password 'senha_log';
create role fiscal_anvisa with login password 'senha_anvisa';

-- 4.2 Permissões: Fiscal Sanitário (Anvisa)
-- Função: Consulta de leitura em todo o sistema. Restrição: Read-Only.
grant select on all tables in schema public to fiscal_anvisa;

-- 4.3 Permissões: Supervisor de Produção
-- Função: Cadastro de linhas; inserção de dados de lotes; alteração de status operacional.
grant insert on linha_producao, lote to supervisor_producao;
grant update (status_operacional) on fabrica to supervisor_producao;
grant usage on all sequences in schema public to supervisor_producao;

-- 4.4 Permissões: Auditor de Qualidade
-- Função: Atualização de status microbiológico e suspensão/liberação sanitária.
grant update (status_qualidade) on lote to auditor_qualidade;
grant update (status_sanitario) on linha_producao to auditor_qualidade;
-- Acesso condicionado à View para ocultar as capacidades da linha 
grant select on vw_linha_producao_auditor to auditor_qualidade;

-- 4.5 Permissões: Gerente de Logística
-- Função: Alocação de transportadoras; registros de despacho.
grant insert, update on carga_envio to gerente_logistica;
grant update (nivel_servico) on transportadora to gerente_logistica;
-- Acesso condicionado à View para ocultar a qualidade do lote 
grant select on vw_lote_logistica to gerente_logistica;
grant select on vw_transportadora_publica to gerente_logistica;