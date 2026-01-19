#INCLUDE "PROTHEUS.CH"
#INCLUDE "RWMAKE.CH"
#INCLUDE "TOPCONN.CH"
#INCLUDE "COLORS.CH"
#INCLUDE "FONT.CH"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ANALISE   ºAutor  ³Paulo Soares       º Data ³  24/11/2011 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ |conciliação             º±±
±±º          ³  Conciliação tabela spark                                º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ SC9                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

User Function ESTZ001()

	//Declarar variáveis locais
	Local oColumn
	Local aCampos	:= {}
	Local aColumns	:= {}
	Local cArqTrb
	Local cIndice1, cIndice2, cIndice3,cIndice4 := ""
	Local nX
	Local lMarcar  	:= .F.
	Local aSeek   := {}
	Local ncont:=0
	Local aRotbkp
	Local cQuery:=" "
	Local cQuery2:=" "
	Private oBrowse 	:= Nil
	Private cCadastro 	:= "Divergencia do KEEP X PROTEUS"
	Private aRotina
	Private basekeep:=""
    If Upper(alltrim(GetEnvServer())) $ GETMV("MV_SPKENV")
       basekeep := "KEEP_MEDLIVE.[dbo]."
    else
       basekeep := "KEEP_MEDLIVE_TESTES.[dbo]."
    endif     

	aRotbkp:=aRotina
	aRotina:={}
	aRotina:= Menudef() //Se for criar menus via MenuDef
	If Pergunte( "ESTZ001", .T. )
		If 	 MV_PAR03!=1
			MsAguarde({|| fExecSql()}, "Aguarde...", "Processando Registros...")
		EndIf
		AAdd(aCampos,{"TR_OK"  	,"C",002,0}) //Este campo será usado para marcar/desmarcar
		AAdd(aCampos,{"TR_ST"  	,"C",001,0})
		AAdd(aCampos,{"TR_FILIAL" 	,"C",006,0})
		AAdd(aCampos,{"TR_ID" 	,"C",012,0})
		AAdd(aCampos,{"TR_PED" ,"C",006,0})
		AAdd(aCampos,{"TR_PROD","C",015,0})
		AAdd(aCampos,{"TR_NFISCAL","C",015,0})
		AAdd(aCampos,{"TR_QTCOL","N",12,0})
		AAdd(aCampos,{"TR_QTSD2","N",12,0})
		//Se o alias estiver aberto, fechar para evitar erros com alias aberto
		If (Select("TRB") > 0)
			dbSelectArea("TRB")
			TRB->(dbCloseArea ())
		Endif

		//A função CriaTrab() retorna o nome de um arquivo de trabalho que ainda não existe e dependendo dos parâmetros passados, pode criar um novo arquivo de trabalho.
		cArqTrb   := CriaTrab(aCampos,.T.)

		//Criar indices
		cIndice1 := Alltrim(CriaTrab(,.F.))
		// cIndice2 := cIndice1
		//cIndice3 := cIndice1
		//cIndice4 := cIndice1

		cIndice1 := Left(cIndice1,5) + Right(cIndice1,2) + "A"
		// cIndice2 := Left(cIndice2,5) + Right(cIndice2,2) + "B"
		//cIndice3 := Left(cIndice3,5) + Right(cIndice3,2) + "C"
		//cIndice4 := Left(cIndice4,5) + Right(cIndice4,2) + "D"

		//Se indice existir excluir
		If File(cIndice1+OrdBagExt())
			FErase(cIndice1+OrdBagExt())
		EndIf
		//  If File(cIndice2+OrdBagExt())
		//      FErase(cIndice2+OrdBagExt())
		// EndIf
		//If File(cIndice3+OrdBagExt())
		//   FErase(cIndice3+OrdBagExt())
		//EndIf
		//If File(cIndice4+OrdBagExt())
		//   FErase(cIndice4+OrdBagExt())
		// EndIf

		//A função dbUseArea abre uma tabela de dados na área de trabalho atual ou na primeira área de trabalho disponível
		dbUseArea(.T.,,cArqTrb,"TRB",Nil,.F.)

		//A função IndRegua cria um índice temporário para o alias especificado, podendo ou não ter um filtro
		IndRegua("TRB", cIndice1, "TR_ID"	,,, "Indice id...")
		//IndRegua("TRB", cIndice2, "TR_LOGIN",,, "Indice Login...")
		//IndRegua("TRB", cIndice3, "TR_EMAIL",,, "Indice E-mail...")
		//IndRegua("TRB", cIndice4, "TR_ID"	,,, "Indice ID...")

		//Fecha todos os índices da área de trabalho corrente.
		dbClearIndex()

		//Acrescenta uma ou mais ordens de determinado índice de ordens ativas da área de trabalho.
		dbSetIndex(cIndice1+OrdBagExt())
		/// dbSetIndex(cIndice2+OrdBagExt())
		//dbSetIndex(cIndice3+OrdBagExt())
		//dbSetIndex(cIndice4+OrdBagExt())

		//Popular tabela temporária, irei colocar apenas um unico registro

		if SELECT("_SPK")>0
			dbselectarea("_SPK")
			_SPK->(DbCloseArea())
		endif
		cQuery:= " SELECT TOP 100 COALESCE( StConciliacao ,'P') AS  StConciliacao , COALESCE( lote ,' ')  AS LOTE,* "
		cQuery+= " FROM "+basekeep+"[integracao_spark_retornos] AS  Spark  "
		cQuery+= " WHERE  Spark.notafiscal <>'' "
		cQuery+= " AND Spark.ret_protheus >='"+ SUBSTR(DTOS(MV_PAR01),1,4)+ "-" + SUBSTR(DTOS(MV_PAR01),5,2) + "-" + SUBSTR(DTOS(MV_PAR01),7,2) + " 00:00:00'"
		cQuery+= " AND Spark.ret_protheus <='"+ SUBSTR(DTOS(MV_PAR02),1,4)+ "-" + SUBSTR(DTOS(MV_PAR02),5,2) + "-" + SUBSTR(DTOS(MV_PAR02),7,2) + " 23:59:59'"
		cQuery+= " AND chavenf IS NOT NULL"
		cQuery+=  " AND ( StConciliacao IS NULL OR   StConciliacao NOT IN('C'))"
		TCQUERY cQuery NEW ALIAS "_SPK"
		If _SPK->(!Eof())
			while _SPK->(! eof())
				If RecLock("TRB",.t.)
					TRB->TR_OK    := "  "
					TRB->TR_ST    :=_SPK->StConciliacao
					TRB->TR_FILIAL    := _SPK->FILIAL
					TRB->TR_ID    := cValtochar(_SPK->id)
					TRB->TR_PED    := _SPK->PEDIDO
					TRB->TR_PROD    := _SPK->PRODUTO
					TRB->TR_NFISCAL    := _SPK->NOTAFISCAL
					TRB->TR_QTCOL    :=_SPK-> QTD_COLETADA

					cQuery2:="SELECT SUM (D2_QUANT) AS D2_QUANT FROM SD2010 WHERE
					cQuery2+=" D2_FILIAL='"+ _SPK->FILIAL + "'"
					cQuery2+=" AND D2_DOC='" + _SPK->NOTAFISCAL + "'"
					cQuery2+=" AND D2_PEDIDO='"+ _SPK->PEDIDO + "'
					cQuery2+=" AND D2_COD='" +  _SPK->PRODUTO + "'"
					cQuery2+=" AND D2_LOTECTL='" + _SPK->LOTE + "'"
					//		Query2+=" AND D2_SERIE='" + cValtochar(_SPK->serie) + "'"
					if SELECT("SD2")>0
						dbselectarea("SD2")
						SD2->(DbCloseArea())
					endif
					TCQUERY cQuery2 NEW ALIAS "SD2"
					If SD2->(!Eof())
						TRB->TR_QTSD2    :=SD2->D2_QUANT
					else
						TRB->TR_QTSD2    :=0
					EndIf
					MsUnLock()
				Endif
				_SPK->(dbSkip())
			EndDo
		Else
			Return(.T.)
		EndIf
		//Popular tabela temporária, irei colocar apenas um unico registro
		TRB->(DbGoTop())
		If TRB->(!Eof())
			//Irei criar a pesquisa que será apresentada na tela
			aAdd(aSeek,{"Id"	,{{"","C",050,0,"Id"	,"@!"}} } )
			//aAdd(aSeek,{"Login"	,{{"","C",006,0,"Login"	,"@!"}} } )
			//aAdd(aSeek,{"E-mail",{{"","C",100,0,"E-mail",""}} } )
			//aAdd(aSeek,{"ID"	,{{"","C",006,0,"ID"	,"@!"}} } )
			//Agora iremos usar a classe FWMarkBrowse
			oBrowse:= FWMarkBrowse():New()
			oBrowse:SetDescription(cCadastro) //Titulo da Janela
			//oBrowse:SetParam(bKeyF12) // Seta tecla F12
			oBrowse:SetAlias("TRB") //Indica o alias da tabela que será utilizada no Browse
			oBrowse:SetFieldMark("TR_OK") //Indica o campo que deverá ser atualizado com a marca no registro
			oBrowse:oBrowse:SetDBFFilter(.T.)
			oBrowse:oBrowse:SetUseFilter(.T.) //Habilita a utilização do filtro no Browse
			oBrowse:oBrowse:SetFixedBrowse(.T.)
			oBrowse:SetIgnoreARotina(.T.)
			oBrowse:SetMenuDef("ESTZ001")
			oBrowse:SetWalkThru(.F.) //Habilita a utilização da funcionalidade Walk-Thru no Browse
			oBrowse:SetAmbiente(.T.) //Habilita a utilização da funcionalidade Ambiente no Browse
			oBrowse:SetTemporary() //Indica que o Browse utiliza tabela temporária
			oBrowse:oBrowse:SetSeek(.T.,aSeek) //Habilita a utilização da pesquisa de registros no Browse
			oBrowse:oBrowse:SetFilterDefault("") //Indica o filtro padrão do Browse

			//Permite adicionar legendas no Browse
			oBrowse:AddLegend("TR_ST=='C'","GREEN" 	,"Sem Divergencia")
			oBrowse:AddLegend("TR_ST=='P'","RED"   	,"Com divergencia")
			oBrowse:AddLegend("TR_ST=='I'","YELLOW"   	,"Divergencia Quantidade")
			oBrowse:SetColumns(MCFG006TIT("TR_FILIAL"	,"Filial"		,03,"@!",1,006,0))
			oBrowse:SetColumns(MCFG006TIT("TR_ID"	,"ID"		,04,"@!",2,011,0))
			oBrowse:SetColumns(MCFG006TIT("TR_PED","Pedido"	,05,"@!",1,006,0))
			oBrowse:SetColumns(MCFG006TIT("TR_PROD","Produto"	,05,"@!",1,015,0))
			oBrowse:SetColumns(MCFG006TIT("TR_NFISCAL","Nota Fiscal"	,06,"@!",1,015,0))
			oBrowse:SetColumns(MCFG006TIT("TR_QTCOL","Qt Spark"	,07,"",1,12,0))
			oBrowse:SetColumns(MCFG006TIT("TR_QTSD2","Qt SD2"	,07,"",1,12,0))

			//Adiciona botoes na janela
			//oBrowse:AddButton("Enviar Mensagem"	, { || U_MCFG006M()},,,, .F., 2 )
			//oBrowse:AddButton("Detalhes"		, { || MsgRun('Coletando dados de usuário(s)','Relatório',{|| U_RCFG0005() }) },,,, .F., 2 )
			oBrowse:AddButton("Conc. Manual"			, { || fGrava()},,,, .F., 2 )
			oBrowse:AddButton("Legenda"			, { || FMEDLEG()},,,, .F., 2 )
			//Indica o Code-Block executado no clique do header da coluna de marca/desmarca
			oBrowse:bAllMark := { || MCFG6Invert(oBrowse:Mark(),lMarcar := !lMarcar ), oBrowse:Refresh(.T.)  }

			//Método de ativação da classe
			oBrowse:Activate()

			oBrowse:oBrowse:Setfocus() //Seta o foco na grade
		Else
			Return
		EndIf

		//Limpar o arquivo temporário
		If !Empty(cArqTrb)
			Ferase(cArqTrb+GetDBExtension())
			Ferase(cArqTrb+OrdBagExt())
			cArqTrb := ""
			TRB->(DbCloseArea())
		Endif

	EndIf
	aRotina:=aRotbkp
Return(.T.)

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

	// ADD OPTION aRot TITLE "Enviar Mensagem" ACTION "U_MCFG006M()"  OPERATION 6 ACCESS 0
	//ADD OPTION aRot TITLE "Detalhes"     	ACTION "MsgRun('Coletando dados de usuário(s)','Relatório',{|| U_RCFG0005() })"  OPERATION 6 ACCESS 0
	//ADD OPTION aRot TITLE "Legenda"     	ACTION ""  OPERATION 6 ACCESS 0

Return(Aclone(aRot))


//Função para criar as colunas do grid
Static Function MCFG006TIT(cCampo,cTitulo,nArrData,cPicture,nAlign,nSize,nDecimal)
	Local aColumn
	Local bData 	:= {||}
	Default nAlign 	:= 1
	Default nSize 	:= 20
	Default nDecimal:= 0
	Default nArrData:= 0

	If nArrData > 0
		bData := &("{||" + cCampo +"}") //&amp;("{||oBrowse:DataArray[oBrowse:At(),"+STR(nArrData)+"]}")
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

Static Function fExecSql()

	Local cQuery:=' '
	Local cQuery2:=' '
	Local cqry :=' '
	Local aArea  := GetArea()
	Local nAtual := 0
	Local nTotal := 0

	if SELECT("_SPK")>0
		dbselectarea("_SPK")
		_SPK->(DbCloseArea())
	endif
	cQuery:= " SELECT *"
	cQuery+= " FROM "+basekeep+"[integracao_spark_retornos] AS  Spark  "
	cQuery+= " WHERE  Spark.notafiscal <>'' "
	cQuery+= " AND Spark.ret_protheus >='2021-09-01 00:00:00'"
	cQuery+= " AND Spark.ret_protheus <='2021-12-25 23:59:59'"
	cQuery+=  " AND (StConciliacao is  null OR StConciliacao='P')  and chavenf is not null"
	TCQUERY cQuery NEW ALIAS "_SPK"
	Count To nTotal
	_SPK->(DbGoTop())
	while _SPK->(! eof())
		nAtual++
		MsProcTxt("Analisando registro " + cValToChar(nAtual) + " de " + cValToChar(nTotal) + "...")
		if SELECT("TMP")>0
			dbselectarea("TMP")
			TMP->(DbCloseArea())
		endif
		cQuery2:="SELECT * FROM SD2010"
		cQuery2+=" WHERE D2_FILIAL='" + _SPK->filial + "'"
		cQuery2+=" AND D2_DOC='"+ _SPK-> notafiscal +"'"
		cQuery2+=" AND D2_COD ='"+ _SPK->produto + "'"
		cQuery2+=" AND D2_PEDIDO='" + _SPK->pedido + "'"
		cQuery2+=" AND D2_LOTECTL='" + _SPK->LOTE + "'"

		cQuery2+=" AND D_E_L_E_T_ =' '"
		TCQUERY cQuery2 NEW ALIAS "TMP"
		while TMP->(! eof())
			If  _SPK->qtd_coletada= TMP->D2_QUANT
				cqry:=" UPDATE "+basekeep+"[integracao_spark_retornos]  set "
				cqry+=" StConciliacao='C'"
				cqry+=" WHERE id =" + CValToChar(_SPK->id)
			Else
				cqry:=" UPDATE "+basekeep+"[integracao_spark_retornos]  set "
				cqry+=" StConciliacao='I'"
				cqry+=" WHERE id =" + CValToChar(_SPK->id)
			EndIf
			TCSQLExec(cQry)
			TMP->(dbSkip())
		endDo
		Sleep(1)
		_SPK->(dbSkip())

	endDo

	RestArea(aArea)
Return nil
Static Function FMEDLEG()
	Local oLegenda := FWLegend():New()
	oLegenda:Add( "", "BR_VERDE"   , "Sem Divergencia" )
	oLegenda:Add( "", "BR_VERMELHO", "Com  Divergencia")
	oLegenda:Add( "", "BR_AMARELO", "Divergencia item")

	oLegenda:Activate()
	oLegenda:View()
	oLegenda:DeActivate()
Return Nil
Static Function fGrava()
	Local cqry:=""
	TRB->(DbGoTop())
	If TRB->(!Eof())
		While !(TRB)->( Eof() )
			cqry:=" UPDATE "+basekeep+"[integracao_spark_retornos]  set "
			cqry+=" StConciliacao='C'"
			cqry+=" WHERE id =" + TRB->TR_ID
			//TCSQLExec(cQry)
			(TRB)->( dbSkip() )
		EndDo
		FWAlertSuccess("Mensagem de sucesso", "Sucesso")
	Else
		FWAlertInfo("Marque um registro ou mais", "ATENÇÃO")
	EndIf

	MsgAlert("cText", "cTitle")

Return Nil

