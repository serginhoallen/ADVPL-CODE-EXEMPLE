#include "PROTHEUS.CH" 
#include "topconn.ch"

/*
* Funcao		: AMBTMS01
* Autor			: DANIEL TORNISIELO - EXXEMPLO TI
* Data			: 19/06/2015
* Descrição		: Rotina que faz a leitura do NOTFIS
*
* Parametros	: n/a
*
* Observacoes	: n/a
*/  
USER FUNCTION AMBTMS01()
	Processa( { || CursorWait() , fRoda() , CursorArrow() } )
RETURN()

***************************************************************
//+-------------------------------------------
//|Função: fRoda 
//+------------------------------------------- 
STATIC FUNCTION fRoda() 
	Local	cPasta		:= 'C:\tmsedi\Recebimento\'
	Local 	aFiles 		:= {}
	Local 	cNomeArq 	:= ''
	Local 	cArquivo 	:= ''
	Local 	nHandle		:= 0
	Local 	cLinha		:= ''
	Local 	nX 			:= 0
	Local 	lRet		:= 0
	
	Private a501		:= {} 
	Private a503		:= {}
	
	If !lIsDir(cPasta + "PROCESSADO")
		MontaDir(cPasta + "PROCESSADO")
	Endif  
	
	If !lIsDir(cPasta + "ERRO")
		MontaDir(cPasta + "ERRO")
	Endif  
	
	aFiles := Directory(cPasta+"*.TXT")
	
	ProcRegua(Len(aFiles))
		
	For nX := 1 to  Len(aFiles)                                                     
		cNomeArq := AllTrim(aFiles[nX,1])
		
		IncProc('Lendo arquivo: ' + AllTrim(cNomeArq))
		
		cArquivo := cPasta+cNomeArq
		
		nHandle := fopen(cArquivo,0)
		FSEEK(nHandle,0,0) 
		
		FT_FUSE(cArquivo)
		FT_FGOTOP()
		While (!FT_FEof())
	 		cLinha		:= FT_FREADLN() 
			
			If SubStr(cLinha,1,3) == '501' //-- Dados da Embarcadora
				aAdd(a501 , { 	AllTrim(SubStr(cLinha,004,050)),; //Nome da Empresa Embarcadora (Razão Social)
								AllTrim(SubStr(cLinha,054,014)),; //CNPJ
								AllTrim(SubStr(cLinha,068,015)),; //Inscrição Estadual Embarcadora
								AllTrim(SubStr(cLinha,083,015)),; //Inscrição Estadual do Substituto Tributário
								AllTrim(SubStr(cLinha,098,015)),; //Inscrição Municipal
								AllTrim(SubStr(cLinha,113,050)),; //Endereço (Logradouro)
								AllTrim(SubStr(cLinha,163,035)),; //Bairro
								AllTrim(SubStr(cLinha,198,035)),; //Cidade (Municipio)
								AllTrim(SubStr(cLinha,233,009)),; //Código Postal
								AllTrim(SubStr(cLinha,242,009)),; //Código de Município
								AllTrim(SubStr(cLinha,251,009)),; //Sigla do Estado (UF) Subentidade de Pais
								AllTrim(SubStr(cLinha,260,008)),; //Data do Embarque das Mercadorias
								AllTrim(SubStr(cLinha,268,004)),; //Área de Frete
								AllTrim(SubStr(cLinha,272,025))}) //Contato para Emergências
			EndIf
			
			If SubStr(cLinha,1,3) == '503' //-- Destinatário da Nota
				aAdd(a503 , { 	AllTrim(SubStr(cLinha,004,050)),; //Razão Social ou Nome do Destinatário
								AllTrim(SubStr(cLinha,054,014)),; //CNPJ
								AllTrim(SubStr(cLinha,068,015)),; //Inscrição Estadual
								AllTrim(SubStr(cLinha,083,015)),; //Inscrição Suframa
								AllTrim(SubStr(cLinha,098,050)),; //Endereço (Logradouro)
								AllTrim(SubStr(cLinha,148,035)),; //Bairro
								AllTrim(SubStr(cLinha,183,035)),; //Cidade (Municipio)
								AllTrim(SubStr(cLinha,218,009)),; //Código Postal
								AllTrim(SubStr(cLinha,227,009)),; //Código de Município
								AllTrim(SubStr(cLinha,236,009)),; //Sigla do Estado (UF) Subentidade de Pais
								AllTrim(SubStr(cLinha,245,035)),; //Número de Comunicação
								AllTrim(SubStr(cLinha,280,004)),; //Código do País
								AllTrim(SubStr(cLinha,284,004)),; //Área de frete
								AllTrim(SubStr(cLinha,288,001)),; //Tipo de Identificação do Destinatário    
								AllTrim(SubStr(cLinha,289,001)),; //Tipo do Estabelecimento Destino da Mercadoria
								{} ,; //Array do Registro 504
								{} }) //Array do Registro 505
			EndIf
			
			If SubStr(cLinha,1,3) == '504' //-- Dados do Local da Entrega
				aAdd(a503[Len(a503),16] , { 	AllTrim(SubStr(cLinha,004,050)),; //Nome da Empresa/Local de Entrega (Razão Social) 
												AllTrim(SubStr(cLinha,054,014)),; //CNPJ
												AllTrim(SubStr(cLinha,068,015)),; //Inscrição Estadual
												AllTrim(SubStr(cLinha,083,050)),; //Endereço (Logradouro)
												AllTrim(SubStr(cLinha,133,035)),; //Bairro
												AllTrim(SubStr(cLinha,168,035)),; //Cidade (Municipio)
												AllTrim(SubStr(cLinha,203,009)),; //Código Postal
												AllTrim(SubStr(cLinha,212,009)),; //Código de Município
												AllTrim(SubStr(cLinha,221,009)),; //Sigla do Estado (UF) Subentidade de Pais
												AllTrim(SubStr(cLinha,230,035)),; //Número de Comunicação
												AllTrim(SubStr(cLinha,265,004)),; //Código do País
												AllTrim(SubStr(cLinha,269,004)),; //Área de frete
												AllTrim(SubStr(cLinha,273,001)),; //Tipo de Identificação do Destinatário    
												AllTrim(SubStr(cLinha,274,001))}) //Tipo do Estabelecimento Destino da Mercadoria
			EndIf
			
			If SubStr(cLinha,1,3) == '505' //-- Dados da Nota Fiscal
				aAdd(a503[Len(a503),17] , { 	AllTrim(SubStr(cLinha,004,003)),; //Série da Nota Fiscal 
												AllTrim(SubStr(cLinha,007,009)),; //Número da Nota Fiscal
												AllTrim(SubStr(cLinha,016,008)),; //Data de Emissão 
												AllTrim(SubStr(cLinha,024,015)),; //Natureza (tipo) da Mercadoria 
												AllTrim(SubStr(cLinha,039,015)),; //Espécie de Acondicionamento
												AllTrim(SubStr(cLinha,054,007)),; //Código da Rota 
												AllTrim(SubStr(cLinha,061,001)),; //Meio de Transporte 
												AllTrim(SubStr(cLinha,062,001)),; //Tipo do Transporte da Carga 
												AllTrim(SubStr(cLinha,063,001)),; //Tipo de Carga 
												AllTrim(SubStr(cLinha,064,001)),; //Condição de Frete 
												AllTrim(SubStr(cLinha,065,008)),; //Data do Embarque das Mercadorias
												AllTrim(SubStr(cLinha,073,010)),; //Desdobro
												AllTrim(SubStr(cLinha,083,001)),; //Plano de Carga (S/N)
												AllTrim(SubStr(cLinha,084,001)),; //Tipo do Documento Fiscal
												AllTrim(SubStr(cLinha,085,001)),; //Indicação de Bonificação (S/N)  
												AllTrim(SubStr(cLinha,086,004)),; //Código Fiscal de Operação (CFOP)
												AllTrim(SubStr(cLinha,090,002)),; //Sigla do Estado (UF) do Fato Gerador
												AllTrim(SubStr(cLinha,092,001)),; //Calculo de Frete Diferenciado (S/N)
												AllTrim(SubStr(cLinha,093,010)),; //Tabela de Frete
												AllTrim(SubStr(cLinha,103,002)),; //Modalidade do Frete
												AllTrim(SubStr(cLinha,105,020)),; //Identificação do Pedido do Cliente
												AllTrim(SubStr(cLinha,125,020)),; //Numero Romaneio
												AllTrim(SubStr(cLinha,145,020)),; //Numero SAP
												AllTrim(SubStr(cLinha,165,020)),; //Outro Numero SAP
												AllTrim(SubStr(cLinha,185,020)),; //Outro Numero SAP
												AllTrim(SubStr(cLinha,205,001)),; //Tipo de Período de Entrega
												AllTrim(SubStr(cLinha,206,008)),; //Data Inicial de Entrega
												AllTrim(SubStr(cLinha,214,004)),; //Data Inicial de Entrega
												AllTrim(SubStr(cLinha,218,008)),; //Data Final de Entrega
												AllTrim(SubStr(cLinha,226,004)),; //Data Final de Entrega
												AllTrim(SubStr(cLinha,230,009)),; //Código numérico chave de Acesso NF-e
												AllTrim(SubStr(cLinha,239,045)),; //Chave de acesso da NF-e com D/V
												AllTrim(SubStr(cLinha,284,015)),; //Número do Protocolo da NF-e
												AllTrim(SubStr(cLinha,299,001)),; //Ação do Documento
												{} ,; //Array com os Valores da Nota Fiscal
												{} ,; //Array com o Calculo do Frete
												{} }) //Array com os Itens da Nota Fiscal
			EndIf
			
			If SubStr(cLinha,1,3) == '506' //-- Valores da Nota Fiscal
				aAdd(a503[Len(a503),17,Len(a503[Len(a503),17]),35] , { 	(Val(SubStr(cLinha,004,008))/100),; 	//Quantidade Total de Volumes/Embalagens 
																		(Val(SubStr(cLinha,012,009))/1000),; 	//Peso Bruto da Mercadoria/Nota
																		(Val(SubStr(cLinha,021,009))/1000),; 	//Peso Liquido Total da Mercadoria/Nota 
																		(Val(SubStr(cLinha,030,010))/10000),; 	//Peso Dencidade/Cubagem 
																		(Val(SubStr(cLinha,040,010))/10000),; 	//Peso Cubado (Volume/Densidade)
																		AllTrim(SubStr(cLinha,050,001)),; 		//Incidencia de ICMS (S/N) 
																		AllTrim(SubStr(cLinha,051,001)),; 		//Seguro já Efetuado (S/N) 
																		(Val(SubStr(cLinha,052,015))/100),; 	//Valor a Ser cobrado do Cliente  
																		(Val(SubStr(cLinha,067,015))/100),; 	//Valor Total da Nota 
																		(Val(SubStr(cLinha,082,015))/100),; 	//Valor Total do Seguro 
																		(Val(SubStr(cLinha,097,015))/100),; 	//Valor Total do Desconto
																		(Val(SubStr(cLinha,112,015))/100),; 	//Valor Total outras Despesas Acessórias
																		(Val(SubStr(cLinha,127,015))/100),; 	//Base de Cálculo
																		(Val(SubStr(cLinha,142,015))/100),; 	//Valor Total do ICMS
																		(Val(SubStr(cLinha,157,015))/100),; 	//Base de Calculo do ICMS Substituição Tributária
																		(Val(SubStr(cLinha,172,015))/100),; 	//Valor Total do ICMS Substituição Tributária
																		(Val(SubStr(cLinha,187,015))/100),; 	//Valor do ICMS Retido
																		(Val(SubStr(cLinha,202,015))/100),; 	//Valor Total do Imposto de Importação
																		(Val(SubStr(cLinha,217,015))/100),; 	//Valor Total do IPI
																		(Val(SubStr(cLinha,232,015))/100),; 	//Valor Total do PIS
																		(Val(SubStr(cLinha,247,015))/100),; 	//Valor Total do COFINS
																		(Val(SubStr(cLinha,262,015))/100),; 	//Valor Calculado do Frete
																		(Val(SubStr(cLinha,277,013))/100),; 	//Valor Total do ICMS do Frete
																		(Val(SubStr(cLinha,290,013))/100),; 	//Valor Total ICMS Substituição Tributária do Frete
																		(Val(SubStr(cLinha,303,013))/100)}) 	//Valor Total do ISS do Frete
			EndIf
			
			If SubStr(cLinha,1,3) == '507' //-- Calculo do Frete
				aAdd(a503[Len(a503),17,Len(a503[Len(a503),17]),36] , { 	(Val(SubStr(cLinha,004,008))/100),; //02-Quantidade Total de Volumes/Embalagens 
																		(Val(SubStr(cLinha,012,008))/100),; //03-Peso Total Transportado (Peso Bruto)
																		(Val(SubStr(cLinha,021,008))/10000),; //04-Peso Total Cubado (Volume x Densidade) 
																		(Val(SubStr(cLinha,031,008))/10000),; //05-Peso Dencidade/Cubagem 
																		(Val(SubStr(cLinha,041,015))/100),; //06-Valor Total do Frete 
																		(Val(SubStr(cLinha,056,015))/100),; //07-Valor do frete por peso/volume  
																		(Val(SubStr(cLinha,071,015))/100),; //08-Frete valor 
																		(Val(SubStr(cLinha,086,015))/100),; //09-Frete Ad Valorem 
																		(Val(SubStr(cLinha,101,015))/100),; //10-Valor SEC - CAT
																		(Val(SubStr(cLinha,116,015))/100),; //11-Valor ITR/GRIS
																		(Val(SubStr(cLinha,131,015))/100),; //12-Valor do Despacho
																		(Val(SubStr(cLinha,146,015))/100),; //13-Valor do Pedágio
																		(Val(SubStr(cLinha,161,015))/100),; //14-Valor Ademe/GRIS
																		(Val(SubStr(cLinha,176,015))/100),; //15-Valor Total de Despesas Extras/Adicionais
																		(Val(SubStr(cLinha,191,015))/100),; //16-Base de Cálculo para apuração ICMS do Frete 
																		(Val(SubStr(cLinha,206,005))/100),; //17-% de taxa do ICMS - Substituição Tributária
																		(Val(SubStr(cLinha,211,015))/100),; //18-Valor do ICMS do Frete
																		AllTrim(SubStr(cLinha,226,001)),; //19-Substituição Tributária
																		(Val(SubStr(cLinha,227,015))/100),; //20-Base de Cálculo ICMS - Substituição Tributária
																		(Val(SubStr(cLinha,242,005))/100),; //21-% de taxa do ICMS - Substituição Tributária 
																		(Val(SubStr(cLinha,247,015))/100),; //22-Valor Total do ICMS - Substituição Tributária
																		(Val(SubStr(cLinha,262,015))/100),; //23-Base de calculo do ISS
																		(Val(SubStr(cLinha,277,005))/100),; //24-% de taxa do ISS
																		(Val(SubStr(cLinha,282,015))/100),; //25-Valor Total do ISS
																		(Val(SubStr(cLinha,297,015))/100),; //26-Valor Total do IR
																		AllTrim(SubStr(cLinha,312,003)),; //27-Direito Fiscal
																		AllTrim(SubStr(cLinha,315,004)),; //28-Tipo de Imposto
																		AllTrim(SubStr(cLinha,319,002))}) //29-Sigla do Estado (UF) do Fato Gerador ICMS Frete
			EndIf
			
			If SubStr(cLinha,1,3) == '511' //-- Itens da Nota Fiscal
				aAdd(a503[Len(a503),17,Len(a503[Len(a503),17]),37] , { 	(Val(SubStr(cLinha,004,008))/100),; //02-Quantidade de Volumes 
																		AllTrim(SubStr(cLinha,012,015)),; 	//03-Espécie de Acondicionamento do Item
																		AllTrim(SubStr(cLinha,027,020)),; 	//04-Código do item da Nota Fiscal
																		AllTrim(SubStr(cLinha,047,050)),; 	//05-Descrição do Item da Nota Fiscal
																		AllTrim(SubStr(cLinha,097,004)),; 	//06-CFOP do Item
																		AllTrim(SubStr(cLinha,101,020)),; 	//07-Lote do Item
																		AllTrim(SubStr(cLinha,121,008)),; 	//08-Data da Validade do Item
																		AllTrim(SubStr(cLinha,129,050)),; 	//09-Marca dos Volumes Transportados
																		AllTrim(SubStr(cLinha,179,050)),; 	//10-Numeração dos Volumes Transportados
																		AllTrim(SubStr(cLinha,229,050)),; 	//11-Número dos Lacres
																		AllTrim(SubStr(cLinha,279,020))}) 	//12-Identificação do Pedido do Cliente
			EndIf
			
			FT_FSKIP()
		EndDo
		FT_FUSE()
		fCLOSE(nHandle)
		
		//Cadastro do Cliente
		lRet := fVerSA1()
		
		If lRet
			//Verifica amarração com os Produtos da NF
			lRet := fVerDE7()
		EndIf
		
		//Verificar a Sequencia de Endereço (DUL)
		//Caso exista o Registro 504
		
		//Registra a NF
		If lRet
			lRet := fImpDE5()	
		EndIf
		
		If lRet
			Aviso("Importação","Importação dos registros do arquivo " + cNomeArq + " realizada com sucesso!",{"OK"},1)
			__CopyFile(cArquivo,cPasta + "PROCESSADO\" + cNomeArq) 		
        Else
        	Alert("Erro na importação do arquivo " + cNomeArq)
			__CopyFile(cArquivo,cPasta + "ERRO\" + cNomeArq) 
		EndIf	
		FERASE(cArquivo)	
		
	Next nX
RETURN()

***************************************************************
//+-------------------------------------------
//|Função: fVerSA1 - Verifica Cadastro do Cliente, caso o cliente já exista, atualiza, senão Cadastra
//+------------------------------------------- 
STATIC FUNCTION fVerSA1() 
	Local lRet 		:= .T.
	Local nI 		:= 0
	Local aVetor 	:= {}
 
	PRIVATE lMsErroAuto := .F.
	
	For nI = 1 To Len(a503)
		SA1->(dbSetOrder(3))
		If !(SA1->(dbSeek(xFilial('SA1') + PadR(If(Len(AllTrim(a503[nI,02]))>11,StrZero(val(AllTrim(a503[nI,02])),14),StrZero(Val(AllTrim(a503[nI,02])),11)),TamSX3('A1_CGC')[1]) )))
			aVetor := {}  
		   	lMsErroAuto := .F.
		  
			aVetor:={	{"A1_COD"      	,SubStr(AllTrim(a503[nI,02]),1,8) 				,Nil},;
						{"A1_LOJA"      ,SubStr(AllTrim(a503[nI,02]),9,4)       		,Nil},;			 
						{"A1_NOME"      ,NoAcento(AnsiToOem(AllTrim(a503[nI,01]))) 		,Nil},; 			 
						{"A1_NREDUZ"    ,NoAcento(AnsiToOem(AllTrim(a503[nI,01])))		,Nil},; 				 
						{"A1_TIPO"      ,"F"											,Nil},; 			   	 
						{"A1_END"       ,NoAcento(AnsiToOem(AllTrim(a503[nI,05])))		,Nil},; 				 		 
						{"A1_EST"       ,a503[nI,10]									,Nil},;
						{"A1_COD_MUN"	,Substr(a503[nI,09],3,5)						,Nil},;
						{"A1_MUN"		,NoAcento(AnsiToOem(AllTrim(a503[nI,07])))		,Nil},;
						{"A1_BAIRRO"	,If(!Empty(AllTrim(a503[nI,06])),NoAcento(AnsiToOem(AllTrim(a503[nI,06]))),'SEM BAIRRO')	,Nil},;
						{"A1_CEP"      	,StrZero(Val(a503[nI,08]),8)					,Nil},;
						{"A1_PAIS"      ,AllTrim(a503[nI,12])							,Nil},;
						{"A1_PESSOA"    ,'J'											,Nil},;
						{"A1_CGC"       ,StrZero(Val(AllTrim(a503[nI,02])),14)			,Nil},;
						{"A1_INSCR"     ,AllTrim(a503[nI,03])							,Nil},;
						{"A1_TPESSOA"   ,If(a503[nI,15] $ 'CI','CI','  ')				,Nil},;
						{"A1_SATIV1"   	,"000069"										,Nil},;
						{"A1_EMAIL"   	,"padrao@grupoambipar.com.br"					,Nil},;
						{"A1_SUFRAMA"   ,AllTrim(a503[nI,04])							,Nil}}
						
						MSExecAuto({|x,y| Mata030(x,y)},aVetor,3) //3- Inclusão, 4- Alteração, 5- Exclusão 
						
			If lMsErroAuto
				mostraerro()
			 	lRet := .F.
			EndIf
		Else
			Reclock("SA1",.F.)		
				SA1->A1_END 	:= NoAcento(AnsiToOem(AllTrim(a503[nI,05]))) 				 		 
				SA1->A1_EST 	:= a503[nI,10]								
				SA1->A1_COD_MUN := Substr(a503[nI,09],3,5)					
				SA1->A1_MUN		:= NoAcento(AnsiToOem(AllTrim(a503[nI,07])))	
				SA1->A1_BAIRRO 	:= If(!Empty(AllTrim(a503[nI,06])),NoAcento(AnsiToOem(AllTrim(a503[nI,06]))),'SEM BAIRRO')	
				SA1->A1_CEP		:= StrZero(Val(a503[nI,08]),8)					
			MsUnLock("SA1")
		EndIf
	Next nI 
RETURN(lRet) 

***************************************************************
//+-------------------------------------------
//|Função: fVerDE7 - Verifica a Amarração entre o Produto do Embarcador com o Produto da Transportadora
//+------------------------------------------- 
STATIC FUNCTION fVerDE7() 
	Local lRet 		:= .T.
	Local nI 		:= 0
	Local nY 		:= 0
	Local nK 		:= 0
    Local cCodEmb   := SubStr(a501[01,02],1,8)
    Local cLojEmb	:= SubStr(a501[01,02],9,4)
    	 
	For nI = 1 To Len(a503)
		For nY = 1 To Len(a503[nI,17])
			For nK = 1 To Len(a503[nI,17,nY,37])	
				
				DE7->(dbSetOrder(2))
				If !(DE7->(dbSeek(xFilial('DE7') + cCodEmb + cLojEmb + PadR(AllTrim(a503[nI,17,nY,37,nK,03]),TamSX3("DE7_PRDEMB")[1]) )))
			    	Alert("Código do produto do Embarcador Código: " + cCodEmb + " Loja: " + cLojEmb + " não vinculado a nenhum produto da transportadora. Produto: " + AllTrim(a503[nI,17,nY,37,nK,03]) + " - " + AllTrim(a503[nI,17,nY,37,nK,04]) )
					lRet := .F.
				EndIf
				
			Next nK
		Next nY
	Next nI	 
RETURN(lRet)

***************************************************************
//+-------------------------------------------
//|Função: fImpDE5 - Importa os dados da NF
//+------------------------------------------- 
STATIC FUNCTION fImpDE5()
	Local nI 		:= 0
	Local nY 		:= 0
	Local lRet 		:= .T.
	Local cProd		:= ""
	Local cCodEmb  := SubStr(a501[01,02],1,8)
 	Local cLojEmb	:= SubStr(a501[01,02],9,4)
    	 
	For nI := 1 To Len(a503)
		For nY := 1 To Len(a503[nI,17])
	      
	      DE7->(dbSetOrder(2))
			If DE7->(dbSeek(xFilial('DE7') + cCodEmb + cLojEmb + PadR(AllTrim(a503[nI,17,nY,37,01,03]),TamSX3("DE7_PRDEMB")[1]) ))
	      	cProd := DE7->DE7_CODPRO	
	      EndIf
	      
	      DE5->(dbSetOrder(1))
			If !(DE5->(dbSeek(xFilial('DE5') + PadR(AllTrim(a501[01,02]),TamSX3("DE5_CGCREM")[1]) + StrZero(Val(a503[nI,17,nY,02]),TamSX3("DE5_DOC")[1] ) + PadR(a503[nI,17,nY,01],TamSX3("DE5_SERIE")[1]) )))  
	 		
	 			If !Empty(a503[nI,17,nY,36,01,06]) .Or. !Empty(a503[nI,17,nY,36,01,08]) .Or. !Empty(a503[nI,17,nY,36,01,12]) .Or. !Empty(a503[nI,17,nY,36,01,14])
	 				cLoteEDI := GETSXENUM("DE5","DE5_LOTEDI")
				EndIf   
			
				Reclock("DE5",.T.)
					DE5->DE5_FILIAL 	:= xFilial("DE5") 
					DE5->DE5_CGCREM 	:= a501[01,02]                                                                                  
					DE5->DE5_DTAEMB 	:= StoD(SubStr(a503[nI,17,nY,03],5,4) + SubStr(a503[nI,17,nY,03],3,2) + SubStr(a503[nI,17,nY,03],1,2))  
					DE5->DE5_CGCDES 	:= a503[nI,02]
					DE5->DE5_TIPTRA 	:= a503[nI,17,nY,07]
					DE5->DE5_TIPFRE 	:= iif(a503[nI,17,nY,10]=="C","1","2")
					DE5->DE5_DOC		:= StrZero(Val(a503[nI,17,nY,02]),TamSX3("DE5_DOC")[1] )
					DE5->DE5_SERIE		:= a503[nI,17,nY,01]
					DE5->DE5_EMINFC	:= DE5->DE5_DTAEMB
					DE5->DE5_CODPRO	:= cProd
					DE5->DE5_CODEMB	:= "TQ"
					DE5->DE5_QTDVOL	:= iif(a503[nI,17,nY,37,01,01]==0,1,a503[nI,17,nY,37,01,01])
					DE5->DE5_VALOR		:= a503[nI,17,nY,35,01,09]
					DE5->DE5_PESO		:= a503[nI,17,nY,35,01,02]
					DE5->DE5_PESOM3 	:= a503[nI,17,nY,35,01,05]
					DE5->DE5_VALSEG	:= a503[nI,17,nY,35,01,10]
					DE5->DE5_BASEIC	:= a503[nI,17,nY,35,01,13]
					DE5->DE5_VALICM	:= a503[nI,17,nY,35,01,14]
					DE5->DE5_BASIST	:= a503[nI,17,nY,35,01,15]
					DE5->DE5_VALIST	:= a503[nI,17,nY,35,01,16]
					DE5->DE5_CFOPNF 	:= a503[nI,17,nY,16]
					DE5->DE5_NFEID		:= a503[nI,17,nY,32]
					DE5->DE5_SERVIC 	:= "152" //iif(!Empty(a503[nI,17,nY,36,01,17]),"152",iif(!Empty(a503[nI,17,nY,36,01,24]),"153",""))
					DE5->DE5_SERTMS	:= "3"
					DE5->DE5_SELORI 	:= "2"
					DE5->DE5_LOTEDI 	:= cLoteEDI
				MsUnLock("DE5")
				
				ConfirmSX8()                                         
				
				If !Empty(cLoteEDI)
					fImpDET(cLoteEDI,a503[nI,17,nY,36,01,06],a503[nI,17,nY,36,01,08],0,a503[nI,17,nY,36,01,12],a503[nI,17,nY,36,01,14])
				EndIf
			Else
				Alert("Nota " + StrZero(Val(a503[nI,17,nY,02]),TamSX3("DE5_DOC")[1] ) + " Série " + AllTrim(a503[nI,17,nY,01]) + " já importada anteriormente.")
				lRet := .F.
			EndIf	
		Next nY
	Next nI
		
RETURN(lRet) 

***************************************************************
//+-------------------------------------------
//|Função: fImpDET - Importa os Componentes do Frete
//+------------------------------------------- 
STATIC FUNCTION fImpDET(cLoteEDI,nFretPes,nAdvalor,nTaxaUni,nPedagio,nOutros)
    Local aDET	:= {}
    Local nI 	:= 0
    
    //53 - Frete Peso
	If !Empty(nFretPes)
		aAdd(aDET , { "53" , nFretPes })
	EndIf
	
	//54 - Ad valorem
	If !Empty(nAdvalor)
		aAdd(aDET , { "54" , nAdvalor })
	EndIf
	
	//55 - Taxa Única
	If !Empty(nTaxaUni)
		aAdd(aDET , { "55" , nTaxaUni })
	EndIf
	
	//56 - Pedágio
	If !Empty(nPedagio)
		aAdd(aDET , { "56" , nPedagio })
	EndIf
	
	//57 - Outros
	If !Empty(nOutros)
		aAdd(aDET , { "57" , nOutros })
	EndIf    
    
	For nI := 1 To Len(aDET)
		Reclock("DET",.T.)
			DET->DET_FILIAL := xFilial("DET")
			DET->DET_LOTEDI := cLoteEDI
			DET->DET_ITEM   := StrZero(nI,02)
			DET->DET_CODPAS := aDET[nI,01]
			DET->DET_VALOR  := aDET[nI,02]
			DET->DET_TIPVAL := "1"	
		MsUnLock("DET")
	Next nI
RETURN()