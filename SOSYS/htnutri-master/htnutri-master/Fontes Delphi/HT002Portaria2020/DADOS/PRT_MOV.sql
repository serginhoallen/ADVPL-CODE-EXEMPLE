USE [HTTEC]
GO

/****** Object:  Table [dbo].[PRT_MOV]    Script Date: 10/06/2016 10:22:26 ******/
SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO

SET ANSI_PADDING ON
GO

CREATE TABLE [dbo].[PRT_MOV](
	[CODIGO] [int] IDENTITY(155224,1) NOT NULL,
	[TMOV] [char](3) NULL,
	[PLACA1] [char](7) NULL,
	[PLACA2] [char](7) NULL,
	[PLACA3] [char](7) NULL,
	[CPF_RG] [char](11) NULL,
	[NOME] [char](40) NULL,
	[NOMESAIDA] [char](40) NULL,
	[DATAENT] [datetime] NULL,
	[DATASAI] [datetime] NULL,
	[PORTENT] [char](10) NULL,
	[PORTSAI] [char](10) NULL,
	[EMPRESA] [char](3) NULL,
	[DESTINO] [char](20) NULL,
	[PRODUTO] [char](40) NULL,
	[EMPOPE] [char](50) NULL,
	[LIBERA] [int] NULL,
	[CARONA] [char](10) NULL,
	[ORDEM] [int] NULL,
	[PESO] [int] NULL,
	[DATANOTA] [datetime] NULL
) ON [PRIMARY]

GO

SET ANSI_PADDING OFF
GO

