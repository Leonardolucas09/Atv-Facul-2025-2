CREATE TABLE fornecedor (
	idFornecedor INTEGER,
	nome VARCHAR(50) NOT NULL,
	telefone VARCHAR(20),
	CONSTRAINT pk_fornecedor PRIMARY KEY(idFornecedor)
);

CREATE TABLE unidadeFederativa (
	idUnidadeFederativa INTEGER,
	nome VARCHAR(50) NOT NULL,
	CONSTRAINT pk_unidadeFederativa PRIMARY KEY(idUnidadeFederativa)
);

CREATE TABLE municipio (
	idMunicipio INTEGER,
	nome VARCHAR(50) NOT NULL,
	idUnidadeFederativa INTEGER NOT NULL,
	CONSTRAINT pk_municipio PRIMARY KEY(idMunicipio),
	CONSTRAINT fk_municipio_unidadeFederativa FOREIGN KEY(idUnidadeFederativa)
		REFERENCES unidadeFederativa
);

CREATE TABLE cliente (
	idCliente INTEGER,
	nome VARCHAR(50) NOT NULL,
	logradouro VARCHAR(50) NOT NULL,
	numero VARCHAR(20) NOT NULL,
	bairro VARCHAR(50) NOT NULL,
	complemento VARCHAR(50),
	idMunicipio INTEGER NOT NULL,
	CONSTRAINT pk_cliente PRIMARY KEY(idCliente),
	CONSTRAINT fk_cliente_municipio FOREIGN KEY(idMunicipio)
		REFERENCES municipio
);

CREATE TABLE produto (
	idProduto INTEGER,
	nome VARCHAR(50) NOT NULL,
	precoUnitario NUMERIC(12, 2) NOT NULL,
	idFornecedor INTEGER NOT NULL,
	CONSTRAINT pk_produto PRIMARY KEY(idProduto),
	CONSTRAINT fk_produto_fornecedor FOREIGN KEY(idFornecedor)
		REFERENCES fornecedor
);

CREATE TABLE notaFiscal (
	numeroNota INTEGER,
	vlrNota NUMERIC(12, 2) NOT NULL,
	dtEmissao DATE NOT NULL,
	idCliente INTEGER NOT NULL,
	CONSTRAINT pk_notaFiscal PRIMARY KEY(numeroNota),
	CONSTRAINT fk_notaFiscal_cliente FOREIGN KEY(idCliente)
		REFERENCES cliente
);

CREATE TABLE itemNota (
	numeroNota INTEGER,
	idProduto INTEGER,
	qtdeItem NUMERIC(12, 4) NOT NULL,
	vlrItem NUMERIC(12, 2) NOT NULL,
	CONSTRAINT pk_itemNota PRIMARY KEY(numeroNota, idProduto),
	CONSTRAINT fk_itemNota_notaFiscal FOREIGN KEY(numeroNota)
		REFERENCES notaFiscal,
	CONSTRAINT fk_itemNota_produto FOREIGN KEY(idProduto)
		REFERENCES produto
);

