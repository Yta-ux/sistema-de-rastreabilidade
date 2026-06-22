create table fabrica (
    id_fabrica serial primary key,
    nome varchar(100) not null,
    cidade varchar(100) not null,
    estado char(2) not null,
    status_operacional varchar(30) not null,
    -- Validação de domínio: Restringe os status permitidos para a planta
    constraint chk_status_operacional check (status_operacional in ('Ativa', 'Interditada', 'Parcialmente Parada'))
);

create table fabrica_telefone (
    id_telefone serial primary key,
    id_fabrica int not null,
    telefone varchar(20) not null,
    -- 1FN: Isolamento do atributo multivalorado para eliminar redundâncias
    constraint fk_telefone_fabrica foreign key (id_fabrica) references fabrica (id_fabrica) on delete cascade
);

create table linha_producao (
    id_linha serial primary key,
    id_fabrica int not null,
    codigo_linha varchar(20) not null unique,
    capacidade_anual_toneladas numeric(10, 2) not null,
    status_sanitario varchar(30) not null,
    constraint chk_capacidade_linha check (capacidade_anual_toneladas > 0),
    -- Validação de domínio: Status de controle sanitário da linha
    constraint chk_status_sanitario check (status_sanitario in ('Liberada', 'Interrompida', 'Sob Investigacao')),
    constraint fk_linha_fabrica foreign key (id_fabrica) references fabrica (id_fabrica) on delete restrict
);

create table produto (
    id_produto serial primary key,
    nome_comercial varchar(100) not null,
    categoria varchar(50) not null,
    fragrancia varchar(50),
    volume_ml int not null,
    formula_vegetal boolean not null default false,
    constraint chk_volume_produto check (volume_ml > 0),
    -- Validação de domínio: Tipificação dos saneantes da Amparo
    constraint chk_categoria_produto check (categoria in ('Detergente', 'Lava-roupas', 'Amaciante', 'Desinfetante'))
);

-- Subclasse: Mapeamento de especialização exaustiva para evitar NULLs em massa
create table produto_enzimas (
    id_produto int primary key,
    enzimas_ativas varchar(200) not null,
    poder_desengordurante varchar(50) not null,
    -- Herança: PK da subclasse é também FK para a superclasse PRODUTO
    constraint fk_enzimas_produto foreign key (id_produto) references produto (id_produto) on delete cascade
);

create table transportadora (
    id_transportadora serial primary key,
    razao_social varchar(150) not null,
    cnpj char(14) not null unique,
    nivel_servico char(1) not null,
    -- Validação do PET: Classificação de performance logística
    constraint chk_nivel_servico check (nivel_servico in ('A', 'B', 'C'))
);

create table ponto_venda (
    id_ponto_venda serial primary key,
    nome_fantasia varchar(150) not null,
    cnpj char(14) not null unique,
    -- 1FN: Desmembramento do endereço composto em colunas atômicas
    end_rua varchar(150) not null,
    end_num varchar(20) not null,
    end_bairro varchar(100) not null,
    end_cidade varchar(100) not null,
    end_estado char(2) not null,
    constraint chk_pv_estado check (length(end_estado) = 2)
);

create table lote (
    id_lote serial primary key,
    id_linha int not null,
    id_produto int not null,
    numero_lote varchar(30) not null unique,
    data_fabricacao date not null,
    data_validade date not null,
    status_qualidade varchar(30) not null,
    -- RN02 (Coerência Temporal): Validade deve ser estritamente posterior à fabricação
    constraint chk_coerencia_temporal check (data_validade > data_fabricacao),
    -- Validação de domínio: Estados do controle microbiológico/recall
    constraint chk_status_qualidade check (status_qualidade in ('Aprovado', 'Reprovado', 'Suspenso', 'Em Analise')),
    constraint fk_lote_linha foreign key (id_linha) references linha_producao (id_linha) on delete restrict,
    constraint fk_lote_produto foreign key (id_produto) references produto (id_produto) on delete restrict
);

-- Entidade Associativa Ternária: Agrega a relação M:N:N entre Lote, Transportadora e Ponto_Venda
create table carga_envio (
    id_carga serial primary key,
    id_transportadora int not null,
    id_lote int not null,
    id_ponto_venda int not null,
    data_envio date not null,
    quantidade_caixas int not null,
    status_entrega varchar(30) not null,
    constraint chk_quantidade_caixas check (quantidade_caixas > 0),
    -- Validação de domínio: Rastreamento do fluxo logístico [cite: 94]
    constraint chk_status_entrega check (status_entrega in ('Em Transito', 'Entregue', 'Devolvido', 'Retido')),
    -- ON DELETE RESTRICT: Preserva o histórico físico de auditoria exigido pela Anvisa [cite: 146]
    constraint fk_carga_transportadora foreign key (id_transportadora) references transportadora (id_transportadora) on delete restrict,
    constraint fk_carga_lote foreign key (id_lote) references lote (id_lote) on delete restrict,
    constraint fk_carga_pontovenda foreign key (id_ponto_venda) references ponto_venda (id_ponto_venda) on delete restrict
);

create index idx_lote_status_qualidade on lote (status_qualidade);

create index idx_carga_lote_pontovenda on carga_envio (id_lote, id_ponto_venda);

select 'Estrutura física do banco criada com sucesso!' as status_instalacao;