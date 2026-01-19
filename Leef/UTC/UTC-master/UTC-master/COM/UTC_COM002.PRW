#include "TbiConn.ch"
#include "TbiCode.ch"
#include "TopConn.ch"
#INCLUDE "TOTVS.CH"
#INCLUDE "FWMVCDEF.CH"

Static Function SX3Cache(cSX3Campo,cCampo)
	Local uValor //retorna o conteudo do X3_TAMANHO do campo da tabela A1_COD
	uValor := GetSx3Cache(cSX3Campo,cCampo)

Return uValor

Static function fCR_STATUS(cCR_STATUS)
	Local cRet :=""
	DO CASE
		CASE cCR_STATUS="1"
		cRet:="Aguardando Ninel anterior"
		CASE cCR_STATUS="2"
		cRet:="Pendenete"
		CASE cCR_STATUS="3"
		cRet:="Liberado"
		CASE cCR_STATUS="4"
		cRet:="Bloqueado"
		CASE cCR_STATUS="5"
		cRet:="Liberado por outro user"
		CASE cCR_STATUS="6"
		cRet:="Rejeitado"
		OTHERWISE
		cRet:="Não Cadastrado"
	ENDCASE
Return cRet
User function _COM002()
	Local cArqTrb, cIndice1, cIndice2, cIndice3
	Local cIdUser:=""
	Local cQuery:=""
	Private oBrowse
	Private bAprov1 := {|| fAprov1() }
	Private aRotina		:= MenuDef()

	Private cCadastro 	:= "TITULO DA JANELA"
	Private aCampos	:= {}, aSeek := {}, aDados := {}, aValores := {}, aFieFilter := {}




	//Array contendo os campos da tabela temporária
	aAdd(aCampos, {"CR_FILIAL", "C", TamSx3("CR_FILIAL")[1], 0} )
	aAdd(aCampos, {"CR_NUM", "C", TamSx3("CR_NUM")[1], 0} )
	aAdd(aCampos, {"CR_TIPO", "C", TamSx3("CR_TIPO")[1], 0} )
	aAdd(aCampos, {"CR_NOME", "C", 20, 2} )
	aAdd(aCampos, {"CR_STATUS", "C", TamSx3("CR_STATUS")[1], 0} )
	aAdd(aCampos, {"CR_EMISSAO", "C", TamSx3("CR_EMISSAO")[1], 0} )
	aAdd(aCampos, {"CR_TOTAL", "N", TamSx3("CR_TOTAL")[1], 0} )

	If (Select("TRB") <> 0)
		dbSelectArea("TRB")
		TRB->(dbCloseArea ())
	Endif

	//Criar tabela temporária
	cArqTrb   := CriaTrab(aCampos,.T.)
	cIndice1 := Alltrim(CriaTrab(,.F.))
	cIndice2 := cIndice1
	cIndice3 := cIndice1

	cIndice1 := Left(cIndice1,5)+Right(cIndice1,2)+"A"
	cIndice2 := Left(cIndice2,5)+Right(cIndice2,2)+"B"
	cIndice3 := Left(cIndice3,5)+Right(cIndice3,2)+"C"

	If File(cIndice1+OrdBagExt())
		FErase(cIndice1+OrdBagExt())
	EndIf

	If File(cIndice2+OrdBagExt())
		FErase(cIndice2+OrdBagExt())
	EndIf

	If File(cIndice3+OrdBagExt())
		FErase(cIndice3+OrdBagExt())
	EndIf

	//Criar e abrir a tabela
	dbUseArea(.T.,,cArqTrb,"TRB",Nil,.F.)

	cIdUser:= Retcodusr()  

	cQuery +=  "SELECT CR_NUM "
	cQuery +=  "	,CR_TIPO "
	cQuery +=  "	,( "
	cQuery +=  "		SELECT AK_NOME "
	cQuery +=  "		FROM SAK010 "
	cQuery +=  "		WHERE AK_USER = CR_USER "
	cQuery +=  "		)  AS CR_NOME"
	cQuery +=  "	,CR_STATUS "
	cQuery +=  "	,CR_EMISSAO "
	cQuery +=  "	,SUM(CR_TOTAL) AS CR_TOTAL,CR_FILIAL "
	cQuery +=  "FROM SCR010 "
	cQuery +=  "WHERE CR_USER=" + cIdUser + " AND CR_STATUS NOT IN('5','3') "
	cQuery +=  "GROUP BY CR_NUM "
	cQuery +=  "	,CR_USER "
	cQuery +=  "	,CR_TIPO "
	cQuery +=  "	,CR_FILIAL "
	cQuery +=  "	,CR_STATUS "
	cQuery +=  "	,CR_EMISSAO	 "

	TcQuery cQuery New Alias "QRY"

	dbSelectArea("QRY")
	While !QRY->(EOF()) //Enquando não for fim de arquivo

		If RecLock("TRB",.t.)
			TRB->CR_FILIAL    := QRY->CR_FILIAL 
			TRB->CR_NUM 	  := 	QRY->CR_NUM 
			TRB->CR_TIPO  := QRY->CR_TIPO
			TRB->CR_NOME := QRY->CR_NOME 
			TRB->CR_STATUS := fCR_STATUS(QRY->CR_STATUS)
			TRB->CR_EMISSAO := QRY->CR_EMISSAO
			TRB->CR_TOTAL := QRY->CR_TOTAL
			MsUnLock()
		Endif
		QRY->(dbSkip()) //Anda 1 registro pra frente

	EndDo

	QRY->(dbCloseArea()) //Fecha a área de trabalho

	oBrowse := FWmBrowse():New()
	oBrowse:SetAlias( "TRB" )
	oBrowse:SetDescription( cCadastro )
	oBrowse:SetSeek(.T.,aSeek)
	oBrowse:SetTemporary(.T.)
	oBrowse:SetLocate()
	oBrowse:SetUseFilter(.T.)
	oBrowse:SetDBFFilter(.T.)
	oBrowse:SetFilterDefault( "" ) //Exemplo de como inserir um filtro padrão >>> "TR_ST == 'A'"
	oBrowse:SetFieldFilter(aFieFilter)
	oBrowse:DisableDetails()


	//Detalhes das colunas que serão exibidas
	oBrowse:SetColumns(MontaColunas("CR_FILIAL"	,SX3Cache("CR_FILIAL","X3_TITULO"),01,SX3Cache("CR_FILIAL","X3_PICTURE"),0,SX3Cache("CR_FILIAL","X3_PICTURE"),0))
	oBrowse:SetColumns(MontaColunas("CR_NUM"	,SX3Cache("CR_NUM","X3_TITULO")	,02,SX3Cache("CR_NUM","X3_PICTURE"),1,SX3Cache("CR_FILIAL","X3_PICTURE"),0))
	oBrowse:SetColumns(MontaColunas("CR_TIPO"	,SX3Cache("CR_TIPO","X3_TITULO"),03,SX3Cache("CR_TIPO","X3_PICTURE"),1,SX3Cache("CR_FILIAL","X3_PICTURE"),0))
	oBrowse:SetColumns(MontaColunas("CR_NOME"	,"Aprovador",04,"@!",1,200,0))
	oBrowse:SetColumns(MontaColunas("CR_STATUS"	,SX3Cache("CR_STATUS","X3_TITULO")	,05,SX3Cache("CR_STATUS","X3_PICTURE"),1,SX3Cache("CR_FILIAL","X3_PICTURE"),0))
	oBrowse:SetColumns(MontaColunas("CR_EMISSAO",SX3Cache("CR_EMISSAO","X3_TITULO")	,06,SX3Cache("CR_EMISSAO","X3_PICTURE"),1,SX3Cache("CR_FILIAL","X3_PICTURE"),0))
	oBrowse:SetColumns(MontaColunas("CR_TOTAL"	,SX3Cache("CR_TOTAL","X3_TITULO")	,07,SX3Cache("CR_TOTAL","X3_PICTURE"),1,SX3Cache("CR_FILIAL","X3_PICTURE"),0))

	oBrowse:Activate()






	If !Empty(cArqTrb)
		Ferase(cArqTrb+GetDBExtension())
		Ferase(cArqTrb+OrdBagExt())
		cArqTrb := ""
		TRB->(DbCloseArea())
		delTabTmp('TRB')
		dbClearAll()
	Endif

Return nil	

Static Function MontaColunas(cCampo,cTitulo,nArrData,cPicture,nAlign,nSize,nDecimal)
	Local aColumn
	Local bData 	:= {||}
	Default nAlign 	:= 1
	Default nSize 	:= 20
	Default nDecimal:= 0
	Default nArrData:= 0
	If len(cValToChar(nSize))<3
		nSize:=   PADL(cValToChar(nSize),3,"0")
	EndIf





	If nArrData > 0
		bData := &("{||" + cCampo +"}") //&("{||oBrowse:DataArray[oBrowse:At(),"+STR(nArrData)+"]}")
	EndIf

	/* Array da coluna
	[n][01] Título da coluna
	[n][02] Code-Block de carga dos dados
	[n][03] Tipo de dados
	[n][04] Máscara
	[n][05] Alinhamento (0=Centralizado, 1=Esquerda ou 2=Direita)
	[n][06] Tamanho
	[n][07] Decimal
	[n][08] Indica se permite a edição
	[n][09] Code-Block de validação da coluna após a edição
	[n][10] Indica se exibe imagem
	[n][11] Code-Block de execução do duplo clique
	[n][12] Variável a ser utilizada na edição (ReadVar)
	[n][13] Code-Block de execução do clique no header
	[n][14] Indica se a coluna está deletada
	[n][15] Indica se a coluna será exibida nos detalhes do Browse
	[n][16] Opções de carga dos dados (Ex: 1=Sim, 2=Não)
	*/
	aColumn := {cTitulo,bData,,cPicture,nAlign,nSize,nDecimal,.F.,{||.T.},.F.,{||.T.},NIL,{||.T.},.F.,.F.,{}}
Return {aColumn}

Static Function MenuDef()
	Local aArea		:= GetArea()
	Local aRotina 	:= {}
	Local aRotina1 := {}



	AADD(aRotina, {"Pesquisar"			, "PesqBrw"			, 0, 1, 0, .T. })
	AADD(aRotina, {"Visualizar"			, "U_EXEM992I"		, 0, 2, 0, .F. })
	AADD(aRotina, {"Aprovar"			, "U_EXEM992I"		, 0, 3, 0, Nil })
	AADD(aRotina, {"Troca Aprovador"	, "Eval(bAprov1)"		, 0, 3, 0, Nil})



Return( aRotina )


Static function fAprov1()
	Local     aPergs := {}
	Local     aRet := {}
	Local     cBoxProd := SPACE(15)
	Local bOK			:= {|| .T.}
	Local aButtons	:= {}
	Local lCentered	:= .T.
	Local nPosX		:= 0
	Local nPosY		:= 0
	Local oDlg			:= nil
	Local cLoad		:= "IP002CP.PRB"
	Local lCanSave	:= .T.
	Local lUserSave	:= .T.
	Local aAprov := {}


	DBSelectArea("SAK")
	SAK->(DBSetOrder(1))


	While !SAK->(EOF()) .And.	SAK->AK_USER <> Retcodusr() 

		AADD(aAprov, {SAK->AK_USER + '-' +SAK->AK_NOME })


		SC1->(DbSkip())
	Enddo

	aAdd(aPergs,    {2,"Aprovador", "0",aAprov ,200, "",.T.})// MV_PAR01




	// 1 - MsGet [ParamBox]
	// [2] : Descrição
	// [3] : String contendo o inicializador do campo
	// [4] : String contendo a Picture do campo
	// [5] : String contendo a validação
	// [6] : Consulta F3
	// [7] : String contendo a validação When
	// [8] : Tamanho do MsGet
	// [9] : Flag .T./.F. Parâmetro Obrigatório ?*/

	/*	If ParamBox(aPergs ,"Parametros ",aRet,bOK, aButtons, lCentered, nPosX, nPosY, oDlg, cLoad, lCanSave, lUserSave )
	Processa({|| Exemp993()}, "Filtrando...") 
	else
	endif*/

return 



