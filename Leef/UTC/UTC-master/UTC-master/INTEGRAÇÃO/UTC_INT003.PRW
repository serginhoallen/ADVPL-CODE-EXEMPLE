//Irei incluir algumas bibliotecas
#INCLUDE "PROTHEUS.CH"
#INCLUDE "FWMVCDEF.CH"
#INCLUDE 'TOPCONN.CH'

User Function UTC_INT003()
	//Declarar variáveis locais
	Local oColumn
	Local aCampos  := {}
	Local aColumns  := {}
	Local cArqTrb
	Local cIndice1, cIndice2, cIndice3,cIndice4 := ""
	Local nX
	Local nCont:=0

	Local lMarcar    := .F.
	Local aSeek   := {}
	Local aFieFilter:={}
	Local cQuery:=""
	Local bKeyF12  := {||  f_TRB(),oBrowse:SetInvert(.F.),oBrowse:Refresh(),oBrowse:GoTop(.T.) } //Programar a tecla F12
	//Declarar variáveis privadas
	Private oBrowse   := Nil
	Private cCadastro   := "Documentos de Entrada Ult. Imp. as  "+fRetDH()
	Private aRotina     := Menudef() //Se for criar menus via MenuDef

	//Criar a tabela temporária
	AAdd(aCampos,{"TR_OK"    ,"C",002,0}) //Este campo será usado para marcar/desmarcar
	AAdd(aCampos,{"TR_ST"    ,"C",001,0})
	AAdd(aCampos,{"TR_FILIAL"    ,"C",004,0})
	AAdd(aCampos,{"TR_DOC"   ,"C",009,0})
	AAdd(aCampos,{"TR_SERIE" ,"C",003,0})
	AAdd(aCampos,{"TR_FORNECE","C",006,0})
	AAdd(aCampos,{"TR_LOJA","C",050,0})
	AAdd(aCampos,{"TR_EMISSAO","C",010,0})
	AAdd(aCampos,{"TR_DT","C",020,0})
	AAdd(aCampos,{"TR_POS"  ,"N",012,0})

	//Se o alias estiver aberto, fechar para evitar erros com alias aberto
	If (Select("TRB") <> 0)
		dbSelectArea("TRB")
		TRB->(dbCloseArea ())
	Endif
	//A função CriaTrab() retorna o nome de um arquivo de trabalho que ainda não existe e dependendo dos parâmetros passados, pode criar um novo arquivo de trabalho.
	cArqTrb   := CriaTrab(aCampos,.T.)

	//Criar indices
	//	cIndice1 := Alltrim(CriaTrab(,.F.))
	/*cIndice2 := cIndice1
	cIndice3 := cIndice1
	cIndice4 := cIndice1


	cIndice2 := Left(cIndice2,5) + Right(cIndice2,2) + "B"
	cIndice3 := Left(cIndice3,5) + Right(cIndice3,2) + "C"
	cIndice4 := Left(cIndice4,5) + Right(cIndice4,2) + "D"*/
	//	cIndice1 := Left(cIndice1,5) + Right(cIndice1,2) + "A"
	//Se indice existir excluir
	//If File(cIndice1+OrdBagExt())
	//FErase(cIndice1+OrdBagExt())
	//	EndIf
	/*

	If File(cIndice2+OrdBagExt())
	FErase(cIndice2+OrdBagExt())
	EndIf
	If File(cIndice3+OrdBagExt())
	FErase(cIndice3+OrdBagExt())
	EndIf
	If File(cIndice4+OrdBagExt())
	FErase(cIndice4+OrdBagExt())
	EndIf*/

	//A função dbUseArea abre uma tabela de dados na área de trabalho atual ou na primeira área de trabalho disponível
	dbUseArea(.T.,,cArqTrb,"TRB",Nil,.F.)
	//A função IndRegua cria um índice temporário para o alias especificado, podendo ou não ter um filtro
	//IndRegua("TRB", cIndice1, "TR_OK"  ,,, "Indice Nome...")
	/*	IndRegua("TRB", cIndice2, "TR_FILIAL",,, "Indice Login...")
	IndRegua("TRB", cIndice3, "TR_DOC",,, "Indice E-mail...")
	IndRegua("TRB", cIndice4, "TR_SERIE"  ,,, "Indice ID...")
	IndRegua("TRB", cIndice3, "TR_FORNECE",,, "Indice E-mail...")
	IndRegua("TRB", cIndice4, "TR_LOJA"  ,,, "Indice ID...")
	IndRegua("TRB", cIndice4, "TR_EMISSAO"  ,,, "Indice ID...")*/
	//Fecha todos os índices da área de trabalho corrente.
	//dbClearIndex()
	//dbSetIndex(cIndice1+OrdBagExt())
	/* dbClearIndex()
	//Acrescenta uma ou mais ordens de determinado índice de ordens ativas da área de trabalho.

	dbSetIndex(cIndice2+OrdBagExt())
	dbSetIndex(cIndice3+OrdBagExt())
	dbSetIndex(cIndice4+OrdBagExt())*/


	If GetMV("MV_BASEINT") == "P"
		_cServInt := "IntegracaoServer.dbo."
	Else
		_cServInt := "IntegracaoServer_Prototipo.dbo."
	EndIf
	cQuery := "SELECT * FROM [SERVER4]." + _cServInt + "NOTACABEC SF1  WHERE SF1.IMPORT <>'S' ORDER BY SF1.F1_EMISSAO DESC"
	TcQuery cQuery New Alias "QRY"

	dbSelectArea("QRY")
	While !QRY->(EOF()) //Enquando não for fim de arquivo
		If RecLock("TRB",.t.)
			TRB->TR_OK    :=  ' '

			TRB->TR_ST    :=  QRY->IMPORT
			TRB->TR_FILIAL    := QRY->F1_FILIAL //situação
			TRB->TR_DOC     := QRY->F1_DOC
			TRB->TR_SERIE  := QRY->F1_SERIE
			TRB->TR_FORNECE := QRY->F1_FORNECE
			TRB->TR_LOJA := QRY->F1_LOJA
			TRB->TR_EMISSAO := SUBSTR(QRY->F1_EMISSAO,7,2) + '/' + SUBSTR(QRY->F1_EMISSAO,5,2) + '/' + SUBSTR(QRY->F1_EMISSAO,1,4)
			TRB->TR_DT := QRY->IMPDATA + '  ' + QRY->IMPHORA
			TRB->TR_POS   := nCont++
			MsUnLock()
		Endif
		QRY->(dbSkip()) //Anda 1 registro pra frente
	EndDo
	QRY->(dbCloseArea()) //Fecha a área de trabalho
	//Popular tabela temporária, irei colocar apenas um unico registro
	TRB->(DbGoTop())
	If TRB->(!Eof())
		//Irei criar a pesquisa que será apresentada na tela
		/*	aAdd(aSeek,{"Filial"  ,{{"","C",004,0,"Filial"  ,"@!"}} } )
		aAdd(aSeek,{"Numero"  ,{{"","C",009,0,"Numero"  ,"@!"}} } )
		aAdd(aSeek,{"Serie",{{"","C",003,0,"Serie",""}} } )
		aAdd(aSeek,{"Fornecedor"  ,{{"","C",006,0,"Fornecedor"  ,"@!"}} } )
		aAdd(aSeek,{"Loja"  ,{{"","C",002,0,"Loja"  ,"@!"}} } )
		aAdd(aSeek,{"Emissão"  ,{{"","C",008,0,"Emissão"  ,"@!"}} } )
		//Campos que irão compor a tela de filtro
		Aadd(aFieFilter,{"TR_FILIAL"  , "Filial"         , "C",004, 0,"@!"})
		Aadd(aFieFilter,{"TR_DOC"  , "Numero"      , "C",009, 0,"@!"})
		Aadd(aFieFilter,{"TR_SERIE"  , "Serie"       , "C",003, 0,"@!"})
		Aadd(aFieFilter,{"TR_FORNECE"  , "Fornecedor"     , "C",006, 0,""})
		Aadd(aFieFilter,{"TR_LOJA"  , "Loja"     , "C",002, 0,"@!"})
		Aadd(aFieFilter,{"TR_EMISSAO"  , "Emissão"     , "C",008, 0,"@!"})*/
		//Agora iremos usar a classe FWMarkBrowse
		oBrowse:= FWMarkBrowse():New()
		oBrowse:SetDescription(cCadastro) //Titulo da Janela
		oBrowse:SetParam(bKeyF12) // Seta tecla F12
		oBrowse:SetAlias("TRB") //Indica o alias da tabela que será utilizada no Browse
		oBrowse:SetFieldMark("TR_OK") //Indica o campo que deverá ser atualizado com a marca no registro
		//oBrowse:oBrowse:SetDBFFilter(.T.)
		//oBrowse:oBrowse:SetUseFilter(.T.) //Habilita a utilização doSQLSQL filtro no Browse
		//oBrowse:oBrowse:SetFixedBrowse(.T.)
		oBrowse:SetWalkThru(.F.) //Habilita a utilização da funcionalidade Walk-Thru no Browse
		oBrowse:SetAmbiente(.T.) //Habilita a utilização da funcionalidade Ambiente no Browse
		oBrowse:SetTemporary() //Indica que o Browse utiliza tabela temporária
		//oBrowse:oBrowse:SetSeek(.T.,aSeek) //Habilita a utilização da pesquisa de registros no Browse
		//oBrowse:oBrowse:SetFilterDefault("") //Indica o filtro padrão do Browse
		//oBrowse:oBrowse:SetFieldFilter(aFieFilter)
		oBrowse:DisableDetails()
		//Permite adicionar legendas no Browse
		oBrowse:AddLegend("TR_ST=='N'","GREEN"   ,"Aguardando importação")
		oBrowse:AddLegend("TR_ST=='E'","RED"     ,"Erro na importação")
		oBrowse:AddLegend("TR_ST=='P'","YELLOW"     ,"Aguardando Geração Pré Nota")
		//Adiciona uma coluna no Browse em tempo de execução
		oBrowse:SetColumns(MCFG006TIT("TR_FILIAL"  ,"Filial"    ,03,"@!",0,004,0))
		oBrowse:SetColumns(MCFG006TIT("TR_DOC"  ,"Numero"    ,04,"@!",1,009,0))
		oBrowse:SetColumns(MCFG006TIT("TR_SERIE","Serie"  ,05,"@!",1,003,0))
		oBrowse:SetColumns(MCFG006TIT("TR_FORNECE","Forncedor"  ,06,"@!",1,006,0))
		oBrowse:SetColumns(MCFG006TIT("TR_LOJA","Loja"  ,07,"@!",1,002,0))
		oBrowse:SetColumns(MCFG006TIT("TR_EMISSAO","Emissão"  ,10,"",1,010,0))
		oBrowse:SetColumns(MCFG006TIT("TR_DT","Data Imporação"  ,20,"",1,020,0))

		//Adiciona botoes na janela
		oBrowse:AddButton("Reenviar Documento"  , { || UTC_INT03M("N")},,,, .F., 2 ) //1111111
		oBrowse:AddButton("Ajuste Manual Doc."  , { || UTC_INT03M("S"),oBrowse:Refresh(.T.)},,,, .F., 2 ) //1111111
		//oBrowse:AddButton('Ult. Int. '+fRetDH()    ,,,,, .F., 2 )
		//oBrowse:AddButton("Legenda"      , { || MCFG006LEG()},,,, .F., 2 )

		//Indica o Code-Block executado no clique do header da coluna de marca/desmarca
		oBrowse:bAllMark := { || MCFG6Invert(oBrowse:Mark(),lMarcar := !lMarcar ), oBrowse:Refresh(.T.)  }
		//Método de ativação da classe
		oBrowse:Activate()

		oBrowse:oBrowse:Setfocus() //Seta o foco na grade
	Else
		MsgInfo("Não existem notas pendentes na integração."," SUCESSO ")
		Return
	EndIf

	//Limpar o arquivo temporário
	If !Empty(cArqTrb)
		Ferase(cArqTrb+GetDBExtension())
		Ferase(cArqTrb+OrdBagExt())
		cArqTrb := ""
		TRB->(DbCloseArea())
	Endif
Return(.T.)

Static Function f_TRB()

Return





//Função para marcar/desmarcar todos os registros do grid
Static Function MCFG6Invert(cMarca,lMarcar)
	Local cAliasSD1 := 'TRB'
	Local aAreaSD1  := (cAliasSD1)->( GetArea() )
	dbSelectArea(cAliasSD1)
	(cAliasSD1)->( dbGoTop() )
	While !(cAliasSD1)->( Eof() )
		RecLock( (cAliasSD1), .F. )
		(cAliasSD1)->TR_OK := IIf( lMarcar, cMarca, '  ' )
		MsUnlock()
		(cAliasSD1)->( dbSkip() )
	EndDo
	RestArea( aAreaSD1 )
Return .T.


//Caso crie os botões por função, abaixo seque um exemplo
Static Function MenuDef()
	Local aRot := {}


	//ADD OPTION aRot TITLE "Enviar Mensagem" ACTION "U_MCFG006M()"  OPERATION 6 ACCESS 0
	//ADD OPTION aRot TITLE "Reenviar Integração" ACTION "UTC_INT003R()"  OPERATION 6 ACCESS 0



	//ADD OPTION aRot TITLE "Detalhes"       ACTION "MsgRun('Coletando dados de usuário(s)','Relatório',{|| U_RCFG0005() })"  OPERATION 6 ACCESS 0
	//ADD OPTION aRot TITLE "Legenda"       ACTION ""  OPERATION 6 ACCESS 0
Return(Aclone(aRot))


//Função para criar as colunas do grid
Static Function MCFG006TIT(cCampo,cTitulo,nArrData,cPicture,nAlign,nSize,nDecimal)
	Local aColumn
	Local bData   := {||}
	Default nAlign   := 1
	Default nSize   := 20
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

//Função para criar a tela de legenda
Static Function MCFG006LEG()
	Local oLegenda  :=  FWLegend():New()
	oLegenda:Add( '', 'BR_VERDE'   , "Aguardando Importação" )
	oLegenda:Add( '', 'BR_VERMELHO', "Erro na Importação")
	oLegenda:Add( '', 'BR_AMARELO', "Aguardando Geração Pré Nota")
	oLegenda:Activate()
	oLegenda:View()
	oLegenda:DeActivate()
Return Nil






Static Function UTC_INT03M(cIMPORT)
	Local _cServInt:=""
	Local bRet := .F.


	If GetMV("MV_BASEINT") == "P"
		_cServInt := "IntegracaoServer.dbo."
	Else
		_cServInt := "IntegracaoServer_Prototipo.dbo."
	EndIf
	//TRB->( DbSetOrder(1) )
	TRB->( DbGoTop() )
	nCont:=0
	While !TRB->(Eof())
		If !Empty(TRB->TR_OK) //Se diferente de vazio, é porque foi marcado

			cQuery:= "UPDATE [SERVER4]." + _cServInt + "NOTAITENS SET IMPORT = '"+ cIMPORT + "' WHERE D1_FILIAL = '"+TRB->TR_FILIAL+"' AND "+;
			"D1_DOC = '"+TRB->TR_DOC+"' AND D1_SERIE = '"+TRB->TR_SERIE+"' AND  D1_FORNECE = '"+TRB->TR_FORNECE+"' AND "+;
			"D1_LOJA = '"+TRB->TR_LOJA+"' "
			Processa({||  U_fUTC_UPD(cQuery,bRet)}, "Aguarde  atualizando documento " + TRB->TR_DOC  )

			cQuery:= "UPDATE  [SERVER4]." + _cServInt  + "NOTACABEC SET IMPORT = '" + cIMPORT + " ' WHERE F1_FILIAL = '"+TRB->TR_FILIAL+"' AND "+;
			"F1_DOC = '"+TRB->TR_DOC+"' AND F1_SERIE = '"+TRB->TR_SERIE+"' AND  F1_FORNECE = '"+TRB->TR_FORNECE+"' AND "+;
			"F1_LOJA = '"+TRB->TR_LOJA+"'"
			Processa({||  U_fUTC_UPD(cQuery,bRet)}, "Aguarde atualizando documento " + TRB->TR_DOC  )
			nCont++
		Endif
		TRB->( dbSkip() )
	EndDo


	If nCont == 0
		Alert("Selecione pelo menos um documento!")
		return

	Else

		MsgInfo("Os itens selecionados foram ajutados com sucesso, a tela sera fechada."," SUCESSO ")

		CloseBrowse()

	U_UTC_INT003()

	Endif


Return Nil

Static Function fRetDH()
	Local strData:=""

	If GetMV("MV_BASEINT") == "P"
		_cServInt := "IntegracaoServer.dbo."
	Else
		_cServInt := "IntegracaoServer_Prototipo.dbo."
	EndIf
	//cQuery := "SELECT * FROM [SERVER4]." + _cServInt + "NOTACABEC SF1  WHERE SF1.IMPORT <>'S'"
	cQuery := "SELECT max(substring(D.IMPDATA, 7, 4) + substring(D.IMPDATA, 4, 2) + substring(D.IMPDATA, 1, 2)) AS DT,
	cQuery += " (SELECT max(H.IMPHORA) FROM [SERVER4]." + _cServInt + "NOTACABEC AS H WHERE "
	cQuery += "  max(substring(D.IMPDATA, 7, 4) + substring(D.IMPDATA, 4, 2) + substring(D.IMPDATA, 1, 2)) = substring(H.IMPDATA, 7, 4) + substring(H.IMPDATA, 4, 2) + substring(H.IMPDATA, 1, 2) ) AS HR FROM  [SERVER4]." + _cServInt + "NOTACABEC  as D"

	TcQuery cQuery New Alias "QRY"

	dbSelectArea("QRY")
	While !QRY->(EOF()) //Enquando não for fim de arquivo

		strData:=SUBSTR(QRY->DT,7,2) + '/' + SUBSTR(QRY->DT,5,2) + '/' + SUBSTR(QRY->DT,1,4) +  ' ' + QRY->HR

		QRY->(dbSkip()) //Anda 1 registro pra frente
	EndDo

	QRY->(dbCloseArea()) //Fecha a área de trabalho

Return strData




