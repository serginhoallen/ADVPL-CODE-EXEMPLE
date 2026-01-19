//Bibliotecas
#Include "Protheus.ch"

User Function LFZCJ()
	Processa( {|lEnd| fRunProc(@lEnd)}, "Aguarde...","Atualizando tabelas...", .T. )
Return

Static Function fRunProc(lEnd)
	DbSelectArea("SX2")
	
	//Setando a régua
	ProcRegua(2) 
	
	//Chamando a criação da tabela customizada
	IncProc("Atualizando ZCJ - Controle Orçamento/Aut. de Faturamento Jomhedica")
	fAtualZCJ()

	
	MSGInfo('Atualizações concluídas.','Atenção')
Return

Static Function fAtualZCJ()
	Local aSX2 := {}
	Local aSX3 := {}
	Local aSIX := {}
	
	//Tabela
	//			01			02								03		04			05
	//			Chave		Descrição						Modo	Modo Un.	Modo Emp.
	aadd(aSX2,{	'ZCJ',		'Status Orcamento/AF',				'E',	'E',		'E'})
	
	//Campos
	//				01				02			03					04			05		06					07							08			09		10			11		12										13			14			15			16		17			18					19			20			21
	//				Campo			Filial?	Tamanho			Decimais	Tipo	Titulo				Descrição					Máscara	Nível	Vld.Usr	Usado	Ini.Padr.								Cons.F3	Visual		Contexto	Browse	Obrigat	Lista.Op			Mod.Edi	Ini.Brow	Pasta
	aAdd(aSX3,{	'ZCJ_FILIAL' ,	.T.,	FWSizeFilial(),	    0,	     	'C',	"Filial",	 "Filial do Sistema",		"",		1,		"",			.F.,	"", 	"",			"",			"",			"N",	.T.,		"",					"",			"",			""})
	aAdd(aSX3,{	'ZCJ_NUM'    ,	.F.,	6,					0,			'C',	"Número",	 "Numero Orcamento",      "@!",		1,		"",			.T.,	"",		"",			"A",		"R",		"S",	.T.,		"",					"",			"",			""})
	aAdd(aSX3,{	'ZCJ_CLIENT',	.F.,	6,					0,			'C',	"Cliente",	 "Código do Cliente",		"",		1,		"",			.T.,	"",		"",			"A",		"R",		"S",	.T.,		"",					"",			"",			""})
	aAdd(aSX3,{	'ZCJ_LOJA'   ,	.F.,	2,					0,			'C',	"Loja",		 "Loja",					"",		1,		"",			.T.,	"",		"",			"A",		"R",		"S",	.T.,		"",					"",			"",			""})
	aAdd(aSX3,{	'ZCJ_STATUS' ,	.F.,	1,					0,			'C',	"Status",	 "Status",					"",		1,		"",			.T.,	"",		"",			"A",		"R",		"S",	.T.,		"",					"",			"",			""})

	aAdd(aSIX,{	"ZCJ",		"1",		"ZCJ_FILIAL+ZCJ_NUM",				"Numero",		"U",			"",			"S"})
	aAdd(aSIX,{	"ZCJ",		"2",		"ZCJ_FILIAL+ZCJ_CLIENT+ZCJ_LOJA",	"Cliente+Loja",	"U",			"",			"S"})
	u_zCriaTab(aSX2, aSX3, aSIX  )  

  
 	aSX2 := {}
	aSX3 := {}
	aSIX := {}
	// ZCK
	aadd(aSX2,{	'ZCK',		'Itens Status Orcamento/AF',		'E',	'E',		'E'})

	aAdd(aSX3,{	'ZCK_FILIAL' ,	.T.		,FWSizeFilial(),	    0,	     	'C' ,"Filial",	 "Filial do Sistema",		"",		1,		"",			.F.,	"", 	"",			"",			"",			"N",	.T.,		"",					"",			"",			""})
	aAdd(aSX3,{	'ZCK_NUM'    ,	.F.		,6				,		0,			'C' ,"Número",	 "Numero Orcamento",      "@!",		1,		"",			.T.,	"",		"",			"A",		"R",		"S",	.T.,		"",					"",			"",			""})
	aAdd(aSX3,{ 'ZCK_PRODUT',  .F.  	,15				,		0,			'C' ,"Produto",	 "",					"",		1,		"",			.T.,	"",		"",			"A",		"R",		"S",	.T.,		"",					"",			"",			""})
	aAdd(aSX3,{ 'ZCK_ITEM'   ,  .F.  	,2 				,		0,			'C' ,"Item",	 "",					"",		1,		"",			.T.,	"",		"",			"A",		"R",		"S",	.T.,		"",					"",			"",			""})
	aAdd(aSX3,{ 'ZCK_QTDVEN' ,  .F.  	,9 				,		2,			'N' ,"Quant.",	 "",					"",		1,		"",			.T.,	"",		"",			"A",		"R",		"S",	.T.,		"",					"",			"",			""})
	aAdd(aSX3,{ 'ZCK_PRCVEN' ,  .F.  	,11				,		2,			'N' ,"Unitario",	 "",					"",		1,		"",			.T.,	"",		"",			"A",		"R",		"S",	.T.,		"",					"",			"",			""})
	aAdd(aSX3,{ 'ZCK_VALOR'  ,  .F.  	,12				,		2,			'N' ,"Total",	 "",					"",		1,		"",			.T.,	"",		"",			"A",		"R",		"S",	.T.,		"",					"",			"",			""})
	aAdd(aSX3,{ 'ZCK_TES'    ,  .F.  	,3 				,		0,			'C' ,"Tipo E/S",	 "",					"",		1,		"",			.T.,	"",		"",			"A",		"R",		"S",	.T.,		"",					"",			"",			""})
	aAdd(aSX3,{	'ZCK_STATUS' ,	.F.  	,1 				,		0,			'C' ,"Status",	  "",					"",		1,		"",			.T.,	"",		"",			"A",		"R",		"S",	.T.,		"",					"",			"",			""})
	aAdd(aSX3,{	'ZCK_MOTCAN' ,	.F.  	,200 			,		0,			'C' ,"Motivo Canc.",	  "",					"",		1,		"",			.T.,	"",		"",			"A",		"R",		"S",	.T.,		"",					"",			"",			""})

	//Índices
	//	     	01			02			03									04				05				06			07
	//	    	Índice		Ordem		Chave								Descrição		Propriedade	NickName	Mostr.Pesq
	aAdd(aSIX,{	"ZCK",		"1",		"ZCK_FILIAL+ZCK_NUM",				"Numero",		"U",			"",			"S"})
		
	//Criando os dados
	u_zCriaTab(aSX2, aSX3,aSIX )
Return 

