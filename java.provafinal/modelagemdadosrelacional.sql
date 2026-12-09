//Modelo físico//
CREATE TABLE Proprietario (
  ID_Proprietario INT PRIMARY KEY,
  Nome VARCHAR(100),
  CPF VARCHAR(14),
  Telefone VARCHAR(20),
  Endereco VARCHAR(150)
  FOREIGN KEY (ID_Corretor) REFERENCES Corretor(ID_Corretor)
);CREATE TABLE Corretor (
  ID_Corretor INT PRIMARY KEY,
  Nome VARCHAR(100),
  CRECI VARCHAR(20),
  Telefone VARCHAR(20)
  FOREIGN KEY (ID_Corretor) REFERENCES Corretor(ID_Corretor)
);CREATE TABLE Imovel (
  ID_Imovel INT PRIMARY KEY,
  Endereco VARCHAR(150),
  Tipo VARCHAR(50),
  Valor_Aluguel DECIMAL(10,2),
  ID_Proprietario INT,
  FOREIGN KEY (ID_Proprietario) REFERENCES Proprietario(ID_Proprietario)
  FOREIGN KEY (ID_Corretor) REFERENCES Corretor(ID_Corretor)
);CREATE TABLE Inquilino (
  ID_Inquilino INT PRIMARY KEY,
  Nome VARCHAR(100),
  CPF VARCHAR(14),
  Telefone VARCHAR(20),
  ID_Imovel INT,
  FOREIGN KEY (ID_Imovel) REFERENCES Imovel(ID_Imovel)
   FOREIGN KEY (ID_Corretor) REFERENCES Corretor(ID_Corretor)
);CREATE TABLE Contacta (
  ID_Proprietario INT,
  ID_Corretor INT,
  Data_Contato DATE,
  PRIMARY KEY (ID_Proprietario, ID_Corretor),
  FOREIGN KEY (ID_Proprietario) REFERENCES Proprietario(ID_Proprietario),
   FOREIGN KEY (ID_Corretor) REFERENCES Corretor(ID_Corretor)
);CREATE TABLE Atende (
  ID_Corretor INT,
  ID_Inquilino INT,
  Data_Atendimento DATE,
  PRIMARY KEY (ID_Corretor, ID_Inquilino),
  FOREIGN KEY (ID_Corretor) REFERENCES Corretor(ID_Corretor),
  FOREIGN KEY (ID_Inquilino) REFERENCES Inquilino(ID_Inquilino) );