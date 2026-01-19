#INCLUDE "PROTHEUS.CH"
#INCLUDE "RWMAKE.CH"
#INCLUDE "TOPCONN.CH"
#INCLUDE "COLORS.CH"
#INCLUDE "FONT.CH"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ANALISE   ºAutor  ³Paulo Soares       º Data ³  24/11/2021  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ |Pedidos em aberto x Produto                               º±±
±±º          ³  Pedidos em aberto x Produto                               º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ ¹±±
±±ºUso       ³ FBEST02                                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
///
User Function FBEST02()

	Local oColumn
	Local aCampos	:= {}
	Local aColumns	:= {}
	Local cQry:=" "
	Local cArqTrb
	Local cIndice1, cIndice2, cIndice3,cIndice4 := ""
	Local nX
	Local lMarcar  	:= .F.
	Local aSeek   := {}
	Local bKeyF12	:= {||  U_MCFG006M(),oBrowse:SetInvert(.F.),oBrowse:Refresh(),oBrowse:GoTop(.T.) } //Programar a tecla F12

	Static _acampos:={'D2_FILIAL','D2_COD','D2_LOTECTL','D2_DOC','D2_EMISSAO'}
	//Static _acampos:={'C6_OK','C6_NUM','C6_PRODUTO','C6_DESCRI','C6_QTDVEN','C6_QTDENT','C5_VEND1','C5_MNVEND','C5_LIBEROK','C5_NOTA','C5_BLQ','C5_X_CONF','C5_BLQ'}
	//Declarar variáveis privadas
	Private oBrowse 	:= Nil
	Private cCadastro 	:= "Pedidos X Itens"
	Private aRotina	 	:= Menudef() //Se for criar menus via MenuDef
	Private lLotes := {|| mntLotes() }
	Private lf4 := {|| fF4() }

	Private AjustaPV:= {|| AjustaPV() }

	If Pergunte( "FBEST02", .T. )
		If Empty(MV_PAR01).OR.Empty(MV_PAR02)
			FWAlertInfo("Os campos data devem ser preechidos", "ATENÇÃO")
			Return(.T.)
		EndIF
		SetKey(VK_F4, {|| fF4()})
		DbSelectArea("SX3")
		DbSetOrder(2)
		For nx =1 To Len(_acampos)
			DbSeek(_acampos[nx])
			//	AAdd(aCampos,{"TR_OK"  	,"C",002,0}) //Este campo será usado para marcar/desmarcar
			AAdd(aCampos,{Alltrim(SX3->X3_CAMPO) ,SX3->X3_TIPO,SX3->X3_TAMANHO,SX3->X3_DECIMAL}) //Este campo será usado para marcar/desmarcar
		Next nx
		//Criar a tabela temporária



		//Se o alias estiver aberto, fechar para evitar erros com alias aberto
		If (Select("TMP")> 0)
			dbSelectArea("TMP")
			TMP->(dbCloseArea ())
		Endif

		//A função CriaTrab() retorna o nome de um arquivo de trabalho que ainda não existe e dependendo dos parâmetros passados, pode criar um novo arquivo de trabalho.
		cArqTrb   := CriaTrab(aCampos,.T.)

		//Criar indices
		cIndice1 := Alltrim(CriaTrab(,.F.))
		cIndice2 := cIndice1


		cIndice1 := Left(cIndice1,5) + Right(cIndice1,2) + "A"
		cIndice2 := Left(cIndice2,5) + Right(cIndice2,2) + "B"


		//Se indice existir excluir
		If File(cIndice1+OrdBagExt())
			FErase(cIndice1+OrdBagExt())
		EndIf
		If File(cIndice2+OrdBagExt())
			FErase(cIndice2+OrdBagExt())
		EndIf


		//A função dbUseArea abre uma tabela de dados na área de trabalho atual ou na primeira área de trabalho disponível
		dbUseArea(.T.,,cArqTrb,"TMP",Nil,.F.)

		//A função IndRegua cria um índice temporário para o alias especificado, podendo ou não ter um filtro
		IndRegua("TMP", cIndice1, "D2_DOC"	,,, "Nota...")
		IndRegua("TMP", cIndice2, "D2_COD",,, "Produto...")


		//Fecha todos os índices da área de trabalho corrente.
		dbClearIndex()

		//Acrescenta uma ou mais ordens de determinado índice de ordens ativas da área de trabalho.
		dbSetIndex(cIndice1+OrdBagExt())
		dbSetIndex(cIndice2+OrdBagExt())
		//dbSetIndex(cIndice3+OrdBagExt())
		//dbSetIndex(cIndice4+OrdBagExt())


		cQry:=' '
		cQry:=" SELECT DISTINCT  D2_FILIAL ,D2_COD,D2_LOTECTL,D2_DOC,D2_EMISSAO "
		cQry+=" FROM SD2010 s WHERE "
		cQry+=" D2_EMISSAO >='"+ DTOS(MV_PAR01) + "' "
		cQry+=" AND D2_EMISSAO <='"+ DTOS(MV_PAR02) + "' "
		cQry+=" AND COALESCE((SELECT B8_LOTECTL FROM SB8010 s WHERE B8_FILIAL =D2_FILIAL AND B8_PRODUTO =D2_COD AND B8_LOCAL =D2_LOCAL AND D2_LOTECTL =B8_LOTECTL),' ') =' '"
		cQry+=" AND D2_LOTECTL<>' '"
		if SELECT("_SD2")>0
			dbselectarea("_SD2")
			_SD2->(DbCloseArea())
		endif
		TCQUERY cQry NEW ALIAS "_SD2"
		If _SD2->(!Eof())
			while _SD2->(! eof())
				If RecLock("TMP",.T.)
					For nx=1 to len(_acampos)
						If GetSx3Cache(AllTrim(_acampos[nx]),"X3_TIPO")=='D'
						&("TMP->"+ _acampos[nx])   :=	STOD(&("_SD2->"+ _acampos[nx]))
						Else

							&("TMP->"+ _acampos[nx])   :=	&("_SD2->"+ _acampos[nx])
						EndIf
					Next Nx
					TMP->(MsUnLock())
				Endif

				_SD2->(dbSkip())
			EndDo
		Endif
		//Popular tabela temporária, irei colocar apenas um unico registro


		TMP->(DbGoTop())

		If TMP->(!Eof())
			//Irei criar a pesquisa que será apresentada na tela
			aAdd(aSeek,{"NF"	,{{"","C",009,0,"Nf"	,"@!"}} } )
			aAdd(aSeek,{"Produto"	,{{"","C",015,0,"Pedido"	,"@!"}} } )
			//Agora iremos usar a classe FWMarkBrowse
			oBrowse:= FWMarkBrowse():New()
			oBrowse:SetDescription(cCadastro) //Titulo da Janela
			//	oBrowse:SetParam(bKeyF12) // Seta tecla F12
			oBrowse:SetAlias("TMP") //Indica o alias da tabela que será utilizada no Browse
			//oBrowse:SetFieldMark("C6_OK") //Indica o campo que deverá ser atualizado com a marca no registro
			oBrowse:oBrowse:SetDBFFilter(.T.)
			oBrowse:oBrowse:SetUseFilter(.T.) //Habilita a utilização do filtro no Browse
			oBrowse:oBrowse:SetFixedBrowse(.T.)
			oBrowse:SetWalkThru(.F.) //Habilita a utilização da funcionalidade Walk-Thru no Browse
			oBrowse:SetAmbiente(.T.) //Habilita a utilização da funcionalidade Ambiente no Browse
			oBrowse:SetTemporary() //Indica que o Browse utiliza tabela temporária
			oBrowse:oBrowse:SetSeek(.T.,aSeek) //Habilita a utilização da pesquisa de registros no Browse
			oBrowse:oBrowse:SetFilterDefault(" ") //Indica o filtro padrão do Browse

			/*oBrowse:AddLegend("Empty(C5_LIBEROK).And.Empty(C5_NOTA) .And. Empty(C5_BLQ)",'ENABLE','Pedido em Aberto')
			oBrowse:AddLegend("!Empty(C5_NOTA).Or.C5_LIBEROK=='E' .And. Empty(C5_BLQ)" ,'DISABLE','Pedido Encerrado')
			oBrowse:AddLegend("!Empty(C5_NOTA).Or.C5_LIBEROK=='S' .And. Empty(C5_BLQ)" ,'BR_AMARELO','Fat. Parcial.')
			oBrowse:AddLegend("C5_BLQ == '1'",'BR_AZUL','Pedido Bloquedo por regra')
			oBrowse:AddLegend("C5_BLQ == '2'",'BR_LARANJA','Pedido Bloquedo por verba')*/
			For nx=1 to len(aCampos)
				If "C6_OK"<>AllTrim(aCampos[nx][1])
					oBrowse:SetColumns(MCFG006TIT(AllTrim(aCampos[nx][1])	,GetSx3Cache(AllTrim(aCampos[nx][1]),"X3_TITULO")		,nx,GetSx3Cache(AllTrim(aCampos[nx][1]),"X3_PICTURE"),1,GetSx3Cache(AllTrim(aCampos[nx][1]),"X3_TAMANHO"),GetSx3Cache(AllTrim(aCampos[nx][1]),"X3_DECIMAL")))
				EndIf
			Next nx
			oBrowse:bAllMark := { || MCFG6Invert(oBrowse:Mark(),lMarcar := !lMarcar ), oBrowse:Refresh(.T.)  }
			//Método de ativação da classe
			oBrowse:Activate()

			oBrowse:oBrowse:Setfocus() //Seta o foco na grade
		Else
			FWAlertInfo("Não encontramos registro para o filtro aplicado", "FBEST02-AjustaPV")
		Return(.T.)
		EndIf

		//Limpar o arquivo temporário
		If !Empty(cArqTrb)
			Ferase(cArqTrb+GetDBExtension())
			Ferase(cArqTrb+OrdBagExt())
			cArqTrb := ""
			TMP->(DbCloseArea())

			SetKey(VK_F4,{||}) //Limpa a tecla para nao ser acionado fora da sua rotina
		Endif

	else


	Endif
Return(.T.)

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

//Função para marcar/desmarcar todos os registros do grid


Static Function MenuDef()
	Local aArea1		:= GetArea()
	Local aRotina 	:= {}
	//AADD(aRotina, {"Elim. Residuo"			, "Eval(AjustaPV)"	, 0, 2, 0, .F. })
	AADD(aRotina, {"Manut. Lotes"			, "Eval(lLotes)"	, 0, 2, 0, .F. })
	AADD(aRotina, {"[F4]-Saldo Produto"			, "Eval(lf4)"	, 0, 2, 0, .F. })
	RestArea(aArea1) //restauro a area anterior.
Return( aRotina )


Static Function fF4()
	Local aArea2 := GetArea() //Irei gravar a area atual
	DbSelectArea("SB1") //Abro a tabela SC5
	SB1->(dbSetOrder(1)) //Ordeno no índice 1
	SB1->(dbSeek(xFilial("SB1")+TMP->D2_COD)) //Localizo o meu pedido
	If SB1->(!EOF()) //Se o pedido existe irei continuar
		SB1->(DbGoTo(Recno())) //Me posiciono no pedido
		MaViewSB2(TMP->D2_COD)
	Endif
	SB1->(DbCloseArea()) //quando eu sair da tela de visualizar pedido, fecho o meu alias
	RestArea(aArea2) //restauro a area anterior.

Return nil
Static Function mntLotes()
	Local aArea2 := GetArea() //Irei gravar a area atual
	MATA390()
	RestArea(aArea2) //restauro a area anterior.
Return nil




