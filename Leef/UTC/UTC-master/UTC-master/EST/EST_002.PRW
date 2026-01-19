#INCLUDE 'PROTHEUS.CH'
#INCLUDE 'TOPCONN.CH'
#Include "Protheus.ch"

//Constantes
#Define STR_PULA        Chr(13) + Chr(10)
User Function EST_002()

	Local aPergs   := {}

	Local cFilDe  := Space(TamSX3('B1_FILIAL')[01])
	Local cFilAt  := Space(TamSX3('B1_FILIAL')[01])
	Local cProdDe  := Space(TamSX3('B1_COD')[01])
	Local cProdAt  := Space(TamSX3('B1_COD')[01])
	Local cArmazDe  := Space(TamSX3('B1_LOCPAD')[01])
	Local cArmazAt  := Space(TamSX3('B1_LOCPAD')[01])
	Local dDataDe  := FirstDate(Date())
	Local dDataAt  := LastDate(Date())
	Local aButtons	:= {}
	Local lCentered	:= .T.
	Local nPosX		:= 0
	Local nPosY		:= 0
	Local oDlg			:= nil
	Local bOK			:= {|| .T.}
	Local cLoad		:= "EST_002.PRB"
	Local lCanSave	:= .T.
	Local lUserSave	:= .T.
	Local     aRet := {}
	aAdd(aPergs, {1, "Filial De",  cFilDe,  "", ".T.", "SB1", ".T.", 80,  .F.}) //MV_PAR01
	aAdd(aPergs, {1, "Filial Até", cFilAt,  "", ".T.", "SB1", ".T.", 80,  .T.}) //MV_PAR02
	aAdd(aPergs, {1, "Produto De",  cProdDe,  "", ".T.", "SB1", ".T.", 80,  .F.}) //MV_PAR03
	aAdd(aPergs, {1, "Produto Até", cProdAt,  "", ".T.", "SB1", ".T.", 80,  .T.}) //MV_PAR04
	aAdd(aPergs, {1, "Data De",  dDataDe,  "", ".T.", "", ".T.", 80,  .F.})//MV_PAR05
	aAdd(aPergs, {1, "Data Até", dDataAt,  "", ".T.", "", ".T.", 80,  .T.})//MV_PAR06
    aAdd(aPergs, {1, "Armazem De",  cArmazDe,  "", ".T.", "NNR", ".T.", 80,  .F.}) //MV_PAR07
	aAdd(aPergs, {1, "Armazem Até",  cArmazAt,  "", ".T.", "NNR", ".T.", 80,  .F.}) //MV_PAR08

	If ParamBox(aPergs ,"Parametros ",aRet,bOK, aButtons, lCentered, nPosX, nPosY, oDlg, cLoad, lCanSave, lUserSave )
	//Processa({|| SaldoAtu()}, "Filtrando...") 

	Else


	Endif


Return 

Static Function SaldoAtu ()

	Local cArqTrb, cIndice1, cIndice2, cIndice3
	Local i
	Local cFilDe  := MV_PAR01
	Local cFilAt  := MV_PAR02

	Local dDataDe:=MV_PAR05
	Local dDataDe:=MV_PAR06
	Local aArea    := GetArea()
	Local cQuery    := ""
	Private aRotina		:= MenuDef()
	Private cCadastro 	:= "TITULO DA JANELA"
	Private aCampos	:= {}, aSeek := {}, aDados := {}, aValores := {}, aFieFilter := {}
	Private oBrowse
	//Array contendo os campos da tabela temporária
	AAdd(aCampos,{"TR_ST"  	, "C" , 01 , 0})
	AAdd(aCampos,{"TR_COD" 	, "C" , 06 , 0})
	AAdd(aCampos,{"TR_DESC" , "C" , 50 , 0})
	AAdd(aCampos,{"TR_DATA", "C" , 20 , 0})
	//Antes de criar a tabela, verificar se a mesma já foi aberta
	If (Select("TRB") <> 0)
		dbSelectArea("TRB")
		TRB->(dbCloseArea ())
	Endif

	//Criar tabela temporária
	cArqTrb   := CriaTrab(aCampos,.T.)

	//Definir indices da tabela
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

	/*Criar indice*/
	IndRegua("TRB", cIndice1, "TR_COD"	,,, "Indice ID...") 
	IndRegua("TRB", cIndice2, "TR_DESC",,, "Indice Login...")
	IndRegua("TRB", cIndice3, "TR_DATA"	,,, "Indice Nome...")
	dbClearIndex()
	dbSetIndex(cIndice1+OrdBagExt())
	dbSetIndex(cIndice2+OrdBagExt())
	dbSetIndex(cIndice3+OrdBagExt())
	//Montando a Consulta... Tentem evitar o SELECT * pois isso pode travar o TOPCONN
	cQuery := " SELECT "                             + STR_PULA
	cQuery += "   B1_COD AS B1_COD, "                + STR_PULA
	cQuery += "   B1_DESC AS B1_DESC "               + STR_PULA
	cQuery += "   B1_LOCPAD AS B1_LOCPAD "          + STR_PULA
	cQuery += " FROM "                               + STR_PULA
	cQuery += "   "+RetSQLName("SB1")+" SB1 "        + STR_PULA
	cQuery += " WHERE "                              + STR_PULA
	cQuery += "   SB1.D_E_L_E_T_ = '' "              + STR_PULA
	cQuery += "   AND B1_MSBLQL != '1' "             + STR_PULA
	cQuery += "   AND B1_COD >="  + MV_PAR01         + STR_PULA
	cQuery += "   AND B1_COD <="  + MV_PAR02         + STR_PULA
	cQuery += "   AND B1_LOCPAD >="  + MV_PAR05      + STR_PULA
	cQuery += "   AND B1_LOCPAD <="  + MV_PAR06      + STR_PULA
	cQuery := ChangeQuery(cQuery)

	//Executando consulta
	TCQuery cQuery New Alias "QRY_SB1"
	//TCSetField('QRY_SB1', 'CAMPO_DATA', 'D')

	//Percorrendo os registros
	While ! QRY_SB1->(EoF())

		While dDataDe< dDataAt

			While cFilDe<cFilAt

				aSaldos:=CalcEst(QRY_SB1->B1_COD,QRY_SB1->B1_LOCPAD,dDataDe,_TRC->FILIAL )
				cFilDe = cFilDe + 1 
			EndDo	
			DaySum( dDataDe , 1) 

		EndDo	
		QRY_SB1->(DbSkip())	
	EndDo

	QRY_SB1->(DbCloseArea())
	RestArea(aArea)










	/*popular a tabela*/
	aadd(aValores,{"A","000001","ADMINISTRADOR DO SISTEMA","ADMIN","ADMINISTRADOR","INFORMÁTICA","admin@admin.com","000001"})
	aadd(aValores,{"C","000002","USUARIO CONTABILIDADE","USUARIO1","CONTADOR","CONTABILIDADE","user1@user.com","000001"})
	aadd(aValores,{"R","000004","USUARIO RECURSOS HUMANOS","USUARIO2","ANALISTA","RECURSOS HUMANOS","user2@user.com",""})

	For i:= 1 to len(aValores)
		If RecLock("TRB",.t.)
			TRB->TR_ST    := aValores[i,1]
			TRB->TR_COD 	  := aValores[i,2]
			TRB->TR_DESC  := aValores[i,3]
			TRB->TR_DATA := aValores[i,4]
			MsUnLock()
		Endif
	Next
	dbSelectArea("TRB")
	TRB->(DbGoTop())

	//Campos que irão compor o combo de pesquisa na tela principal
	Aadd(aSeek,{"CODIGO"   , {{"","C",06,0, "TR_COD"   ,"@!"}}, 1, .T. } )
	Aadd(aSeek,{"DESCRIÇÃO", {{"","C",20,0, "TR_DESC","@!"}}, 2, .T. } )
	Aadd(aSeek,{"DATA" , {{"","C",50,0, "TR_DATA" ,"@!"}}, 3, .T. } )

	//Campos que irão compor a tela de filtro
	Aadd(aFieFilter,{"TR_COD"	, "ID"   , "C", 06, 0,"@!"})
	Aadd(aFieFilter,{"TR_DESC"	, "Login", "C", 20, 0,"@!"})
	Aadd(aFieFilter,{"TR_DATA"	, "Nome" , "C", 50, 0,"@!"})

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

	//Legenda da grade, é obrigatório carregar antes de montar as colunas
	/*oBrowse:AddLegend("TR_ST=='A'","GREEN" 	,"Grupo Administradores")
	oBrowse:AddLegend("TR_ST=='C'","BLUE"  	,"Grupo Contábil")
	oBrowse:AddLegend("TR_ST=='R'","RED"  	,"Grupo RH")*/

	//Detalhes das colunas que serão exibidas
	oBrowse:SetColumns(MontaColunas("TR_COD"		,"CODIGO"		,01,"@!",0,010,0))
	oBrowse:SetColumns(MontaColunas("TR_DESC"	,"DESCRIÇÃO"		,02,"@!",1,080,0))
	oBrowse:SetColumns(MontaColunas("TR_DATA"	,"DATA"	,03,"@!",1,040,0))

	oBrowse:Activate()
	If !Empty(cArqTrb)
		Ferase(cArqTrb+GetDBExtension())
		Ferase(cArqTrb+OrdBagExt())
		cArqTrb := ""
		TRB->(DbCloseArea())
		delTabTmp('TRB')
		dbClearAll()
	Endif

return(Nil)

Static Function MontaColunas(cCampo,cTitulo,nArrData,cPicture,nAlign,nSize,nDecimal)
	Local aColumn
	Local bData 	:= {||}
	Default nAlign 	:= 1
	Default nSize 	:= 20
	Default nDecimal:= 0
	Default nArrData:= 0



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


Return( aRotina )