#INCLUDE "PROTHEUS.CH"
#INCLUDE "RWMAKE.CH"
#INCLUDE "TOPCONN.CH"
#INCLUDE "COLORS.CH"
#INCLUDE "FONT.CH"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ANALISE   ºAutor  ³Paulo Soares       º Data ³  24/11/2011  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ |Pedidos em aberto x Produto                               º±±
±±º          ³  Pedidos em aberto x Produto                               º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ ¹±±
±±ºUso       ³ FBEST01                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
///
User Function FBEST01(lVendedor)

	Local oColumn
	Local aCampos	:= {}
	Local aColumns	:= {}
	Local cQry := " "
	Local cArqTrb
	Local cIndice1, cIndice2, cIndice3,cIndice4 := ""
	Local nX
	Local lMarcar  	:= .F.
	Local aSeek   := {}
	Local bKeyF12 := {|| U_MCFG006M() , oBrowse:SetInvert(.F.) , oBrowse:Refresh(), oBrowse:GoTop(.T.)} //Programar a tecla F12

	Static _acampos := { 'C6_OK' , 'C6_NUM' , 'C6_ITEM' , 'C6_PRODUTO' , 'C6_DESCRI' , 'C6_QTDVEN' , 'C6_QTDENT' , 'C6_LOCAL' , 'C5_VEND1' , 'C5_MNVEND' , 'C5_LIBEROK' , 'C5_NOTA' , 'C5_BLQ','C9_BLWMS' }
	//Static _acampos:={'C6_OK','C6_NUM','C6_PRODUTO','C6_DESCRI','C6_QTDVEN','C6_QTDENT','C5_VEND1','C5_MNVEND','C5_LIBEROK','C5_NOTA','C5_BLQ','C5_X_CONF','C5_BLQ'}
	//Declarar variáveis privadas
	Private oBrowse 	:= Nil
	Private cCadastro 	:= "Pedidos X Itens"
	Private aRotina	 	:= Menudef() //Se for criar menus via MenuDef
	Private lAprova := {|| AcessaPV() }
	Private lf4 := {|| fF4() }
	Private AjustaPV := {|| AjustaPV() }
	if Type("lVendedor") =="U"
		lVendedor:=.F.
	EndIf

	If Pergunte( "FBEST01", .T. )

		If !Empty(MV_PAR01)
			DbSelectArea("SB2")
			SB2->(DbSetOrder(1))
			//B2_FILIAL + B2_COD + B2_LOCAL ZERAR VALORES NEGATIVOS DAS RESERVAS
			IF SB2->(MsSeek(xFilial("SB2") + MV_PAR01+'01'))
				RecLock("SB2",.F.)
				If SB2-> B2_RESERVA<0
					SB2->B2_RESERVA := 0
					SB2->B2_RESERV2:=0
				Endif
				If SB2-> B2_NAOCLAS<0
					SB2->B2_NAOCLAS := 0
				Endif
				If SB2-> B2_QEMP<0
					SB2->B2_QEMP := 0
					SB2->B2_QEMP2:=0
				Endif
				MsUnLock()
			Endif
		Endif
		SetKey(VK_F4, {|| fF4()})
		DbSelectArea("SX3")
		DbSetOrder(2)
		For nx =1 To Len(_acampos)
			DbSeek(_acampos[nx])
			//	AAdd(aCampos,{"TR_OK"  	,"C",002,0}) //Este campo será usado para marcar/desmarcar
			aadd(aCampos, {Alltrim(SX3->X3_CAMPO) , SX3->X3_TIPO , SX3->X3_TAMANHO , SX3->X3_DECIMAL}) //Este campo será usado para marcar/desmarcar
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
		IndRegua("TMP", cIndice1, "C6_NUM"	,,, "Pedido...")
		IndRegua("TMP", cIndice2, "C6_PRODUTO",,, "Produto...")


		//Fecha todos os índices da área de trabalho corrente.
		dbClearIndex()

		//Acrescenta uma ou mais ordens de determinado índice de ordens ativas da área de trabalho.
		dbSetIndex(cIndice1+OrdBagExt())
		dbSetIndex(cIndice2+OrdBagExt())
		//dbSetIndex(cIndice3+OrdBagExt())
		//dbSetIndex(cIndice4+OrdBagExt())

		cQry := "SELECT  "

		cQry += " CASE WHEN (SELECT"
		cQry += " COUNT(*)"
		cQry += " FROM "
		cQry +=  RETSQLNAME("SC9") + " AS SC9"
		cQry += " WHERE"
		cQry += " SC9.D_E_L_E_T_ <> '*'"
		cQry += " AND SC9.C9_NFISCAL = ' '"
		cQry += " AND SC9.C9_BLCRED = ' '"
		cQry += " AND SC9.C9_BLWMS = ' '"
		cQry += " AND SC9.C9_PEDIDO = SC5.C5_NUM"
		cQry += " AND SC9.C9_FILIAL = SC5.C5_FILIAL"
		cQry += " AND SC9.C9_ITEM = SC6.C6_ITEM "
		cQry += " ) >0 THEN '01' ELSE ' ' END AS C9_BLWMS, * "
		cQry += " FROM "+RETSQLNAME("SC6") + " AS SC6 ," +RETSQLNAME("SC5") + " AS SC5"
		cQry += " ," +RETSQLNAME("SA1") + " AS SA1"
		cQry += " WHERE C6_RESERVA= ' ' AND C6_BLQ<> 'R' AND C6_QTDVEN > C6_QTDENT"
		cQry += " AND C6_FILIAL= '"+ xFilial( "SC6" )  +"' "
		cQry += " AND C5_FILIAL= '"+ xFilial( "SC5" )  +"' "
		cQry += " AND SC6.D_E_L_E_T_= ' ' "
		cQry += " AND SC5.D_E_L_E_T_= ' ' "
		cQry += " AND SA1.D_E_L_E_T_= ' ' "
		cQry += " AND SC5.C5_NUM=SC6.C6_NUM"
		//	cQry+=" AND C5_LIBEROK<>'E'"
		cQry += " AND SC5.C5_FILIAL=SC6.C6_FILIAL"
		cQry += " AND SA1.A1_FILIAL='" + xFilial( "SA1" ) +"'"
		cQry += " AND SC5.C5_CLIENTE= SA1.A1_COD"
		cQry += " AND SC5.C5_LOJACLI= SA1.A1_LOJA"

		If !Empty(MV_PAR01)
			cQry += " AND C6_PRODUTO> ='"+ MV_PAR01 +"' "
		EndIf
		If !Empty(MV_PAR02)
			cQry += " AND C6_PRODUTO<= '"+ MV_PAR02 +"' "
		EndIf

		If !Empty(MV_PAR03)
			cQry += " AND C5_EMISSAO>= '"+ 	DTOS(MV_PAR03)+"' "
		EndIf
		If !Empty(MV_PAR03)
			cQry += " AND C5_EMISSAO<= '"+ 	DTOS(MV_PAR04) +"' "
		EndIf

		If !Empty(MV_PAR05)
			cQry += " AND C5_CLIENTE>= '"+ MV_PAR05 +"' "
		EndIf

		If !Empty(MV_PAR06)
			cQry += " AND C5_CLIENTE<= '"+ MV_PAR06 +"' "
		EndIf

		If MV_PAR07==2
			cQry += " AND SC5.C5_MDCONTR= ' ' "
		ElseIf MV_PAR07==1
			cQry += " AND SC5.C5_MDCONTR<>' ' "
		EndIf
		iF lVendedor
			cQry += " AND SA1.A1_VEND='" + __cUserID + "'"
		EndIf
		if SELECT("_SC6")>0
			dbselectarea("_SC6")
			_SC6->(DbCloseArea())
		endif
		TCQUERY cQry NEW ALIAS "_SC6"
		If _SC6->(!Eof())
			while _SC6->(! eof())

				If RecLock("TMP",.T.)
					For nx=1 to len(_acampos)
						If Alltrim(_acampos[nx])== 'C6_OK'
							&("TMP->"+ _acampos[nx]) := ' '
						Else
							&("TMP->"+ _acampos[nx])   :=	&("_SC6->"+ _acampos[nx])
						EndIf
					Next Nx
					TMP->(MsUnLock())

				Endif
				_SC6->(dbSkip())
			EndDo
		Endif
		//Popular tabela temporária, irei colocar apenas um unico registro


		TMP->(DbGoTop())

		If TMP->(!Eof())
			//Irei criar a pesquisa que será apresentada na tela
			aadd(aSeek , {"Pedido" , {{"","C",006,0,"Pedido" ,"@!"}}})
			aadd(aSeek , {"Produto" , {{"","C",015,0,"Pedido" ,"@!"}}})
			//Agora iremos usar a classe FWMarkBrowse
			oBrowse := FWMarkBrowse():New()
			oBrowse:SetDescription(cCadastro) //Titulo da Janela
			//	oBrowse:SetParam(bKeyF12) // Seta tecla F12
			oBrowse:SetAlias("TMP") //Indica o alias da tabela que será utilizada no Browse
			oBrowse:SetFieldMark("C6_OK") //Indica o campo que deverá ser atualizado com a marca no registro
			oBrowse:oBrowse:SetDBFFilter(.T.)
			oBrowse:oBrowse:SetUseFilter(.T.) //Habilita a utilização do filtro no Browse
			oBrowse:oBrowse:SetFixedBrowse(.T.)
			oBrowse:SetWalkThru(.F.) //Habilita a utilização da funcionalidade Walk-Thru no Browse
			oBrowse:SetAmbiente(.T.) //Habilita a utilização da funcionalidade Ambiente no Browse
			oBrowse:SetTemporary() //Indica que o Browse utiliza tabela temporária
			oBrowse:oBrowse:SetSeek(.T.,aSeek) //Habilita a utilização da pesquisa de registros no Browse
			oBrowse:oBrowse:SetFilterDefault(" ") //Indica o filtro padrão do Browse

			oBrowse:AddLegend("Empty(C5_LIBEROK).And.Empty(C5_NOTA) .And. Empty(C5_BLQ).AND.C9_BLWMS=' '", 'ENABLE' , 'Pedido em Aberto' )
			oBrowse:AddLegend("!Empty(C5_NOTA).Or.C5_LIBEROK== 'E' .And. Empty(C5_BLQ).AND.C9_BLWMS=' '" , 'DISABLE' , 'Pedido Encerrado' )
			oBrowse:AddLegend("!Empty(C5_NOTA).Or.C5_LIBEROK== 'S' .And. Empty(C5_BLQ).AND.C9_BLWMS=' '" , 'BR_AMARELO' , 'Fat. Parcial.' )
			oBrowse:AddLegend("C5_BLQ == '1' .AND.C9_BLWMS=' '", 'BR_AZUL' , 'Pedido Bloquedo por regra' )
			oBrowse:AddLegend("C5_BLQ == '2' .AND.C9_BLWMS=' '", 'BR_LARANJA' , 'Pedido Bloquedo por verba' )
			oBrowse:AddLegend("C9_BLWMS<>' '", 'BR_VIOLETA' , 'Pedido Bloquedo por WMS' )
			For nx=1 to len(aCampos)
				If "C6_OK"<>AllTrim(aCampos[nx][1])
					oBrowse:SetColumns(MCFG006TIT(AllTrim(aCampos[nx][1])	,GetSx3Cache(AllTrim(aCampos[nx][1]),"X3_TITULO")		,nx,GetSx3Cache(AllTrim(aCampos[nx][1]),"X3_PICTURE"),1,GetSx3Cache(AllTrim(aCampos[nx][1]),"X3_TAMANHO"),GetSx3Cache(AllTrim(aCampos[nx][1]),"X3_DECIMAL")))
				EndIf
			Next nx
			oBrowse:bAllMark := {|| MCFG6Invert(oBrowse:Mark(),lMarcar := !lMarcar ), oBrowse:Refresh(.T.)}
			//Método de ativação da classe
			oBrowse:Activate()

			oBrowse:oBrowse:Setfocus() //Seta o foco na grade
		Else
			FWAlertInfo("Não encontramos registro para o filtro aplicado", "FBEST01-AjustaPV")
			Return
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
	Default nDecimal := 0
	Default nArrData := 0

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
	aColumn := {cTitulo , bData , , cPicture , nAlign , nSize , nDecimal , .F. , {||.T.} , .F. , {||.T.} , NIL , {||.T.} , .F., .F., {}}
Return {aColumn}

//Função para marcar/desmarcar todos os registros do grid
Static Function MCFG6Invert(cMarca,lMarcar)
	Local cAliasTMP := 'TMP'
	Local aAreaTMP      := (cAliasTMP)->( GetArea() )
	dbSelectArea(cAliasTMP)
	(cAliasTMP)->( dbGoTop() )
	While !(cAliasTMP)->( Eof() )
		RecLock( (cAliasTMP), .F. )
		(cAliasTMP)->C6_OK := IIf( lMarcar, cMarca, '  ' )
		MsUnlock()
		(cAliasTMP)->( dbSkip() )
	EndDo
	RestArea( aAreaTMP )
Return .T.
Static Function AcessaPV()
	Local aArea2 := GetArea() //Irei gravar a area atual
	Local cPedido := TMP->C6_NUM
	Local aBkp := {} //obrigatoriamente preciso definir a variavel aRotina como private
	Private Inclui    := .F. //defino que a inclusão é falsa
	Private Altera    := .T. //defino que a alteração é verdadeira
	Private nOpca     := 1   //obrigatoriamente passo a variavel nOpca com o conteudo 1
	Private cCadastro := "Pedido de Vendas" //obrigatoriamente preciso definir com private a variável cCadastro
	aBkp := aRotina
	aRotina := {}
	DbSelectArea("SC5") //Abro a tabela SC5
	SC5->(dbSetOrder(1)) //Ordeno no índice 1
	SC5->(dbSeek(xFilial("SC5")+cPedido)) //Localizo o meu pedido
	If SC5->(!EOF()) //Se o pedido existe irei continuar
		SC5->(DbGoTo(Recno())) //Me posiciono no pedido
		MatA410(Nil, Nil, Nil, Nil, "A410Visual") //executo a função padrão MatA410
	Endif
	SC5->(DbCloseArea()) //quando eu sair da tela de visualizar pedido, fecho o meu alias
	RestArea(aArea2) //restauro a area anterior.
	aRotina := aBkp
Return

Static Function MenuDef()
	Local aArea1		:= GetArea()
	Local aRotina 	:= {}
	aadd(aRotina, {"Elim. Residuo" , "Eval(AjustaPV)" , 0 , 2 , 0 , .F.})
	aadd(aRotina, {"Ped. Venda" , "Eval(lAprova)" , 0 , 2 , 0 , .F.})
	aadd(aRotina, {"[F4]-Saldo Produto" , "Eval(lf4)" , 0 , 2 , 0 , .F.})
	RestArea(aArea1) //restauro a area anterior.
Return( aRotina )


Static Function fF4()
	Local aArea2 := GetArea() //Irei gravar a area atual
	DbSelectArea("SB1") //Abro a tabela SC5
	SB1->(dbSetOrder(1)) //Ordeno no índice 1
	SB1->(dbSeek(xFilial("SB1")+TMP->C6_PRODUTO)) //Localizo o meu pedido
	If SB1->(!EOF()) //Se o pedido existe irei continuar
		SB1->(DbGoTo(Recno())) //Me posiciono no pedido

		MaViewSB2(TMP->C6_PRODUTO)

	Endif
	SB1->(DbCloseArea()) //quando eu sair da tela de visualizar pedido, fecho o meu alias
	RestArea(aArea2) //restauro a area anterior.

Return nil


Static Function AjustaPV()
	Local  cPedido
	Local  cItem
	Local cProduto
	Local nTotElim := 0
	Local cAliasTMP := 'TMP'
	Local aAreaTMP      := (cAliasTMP)->( GetArea() )
	Local aDados := {}
	Local lRet := .T.
	Local lFaturado
	Local lLiberado
	Local lPodeExcluir
	If FWAlertNoYes("Aceita eliminhar residuos?", "FBEST01-AjustaPV")
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Eliminacao de residuo                                ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		dbSelectArea(cAliasTMP)
		(cAliasTMP)->( dbGoTop() )
		While !(cAliasTMP)->( Eof() )

			cPedido := (cAliasTMP)->C6_NUM
			cItem := (cAliasTMP)->C6_ITEM
			cProduto := (cAliasTMP)->C6_PRODUTO
			If (cAliasTMP)->C6_OK != ' '
				If (cAliasTMP)->C9_BLWMS<>' '
					FWAlertInfo("Pedido de vendas "+ cPedido + "| ITEM não permite eliminar residuo, pedido em execução ", "FBEST01-AjustaPV")
						(cAliasTMP)->( dbSkip() )
					LOOP
				EndIf
				DbSelectArea("SC5") //Abro a tabela SC5
				SC5->(dbSetOrder(1)) //Ordeno no índice 1
				If 	SC5->(dbSeek(xFilial("SC5")+cPedido)) //Localizo o meu pedido
					dbSelectArea("SC6") //Abro a tabela SC6
					SC6->(dbSetOrder(1)) //C6_FILIAL + C6_NUM + C6_ITEM + C6_PRODUTO
					If SC6->(MsSeek( xFilial("SC6") + cPedido+cItem+cProduto)) //Localizo o meu pedido + PRODUTO
						DbSelectArea("SB2")
						DbSetOrder(1)
						Begin Transaction
							While SC6->( !Eof() .And. SC6->C6_FILIAL == xFilial("SC6") .And. SC6->C6_NUM == cPedido.And. SC6->C6_ITEM == cItem.And. SC6->C6_PRODUTO == cProduto)
								aDados := {}
								MaAvalSC6("SC6",4,"SC5",Nil,Nil,Nil,Nil,Nil,Nil)
								lFaturado := (SC6->C6_QTDENT > 0)
								lLiberado := (SC6->C6_QTDEMP > 0)
								// se há liberação ou faturamento, o pedido não pode ser excluido!
								if lLiberado .OR. lFaturado
									lPodeExcluir := .F.
								endif
								if !lPodeExcluir .AND. !lLiberado
									If SC6->C6_QTDEMP<>0
										RecLock("SC6",.F.)
										SC6->C6_QTDEMP := 0
										MsUnLock()
									EndIf
									If Empty(SC6->C6_RESERVA) .And. (SC6->C6_QTDVEN - SC6->C6_QTDENT) > 0
										Pergunte("MTA500",.F.)
										lRet := MaResDoFat(,.T.,.F.,,MV_PAR12 == 1,MV_PAR13 == 1)
										Pergunte("MTA410",.F.)
										aadd(aDados , {SC5->C5_NUM , SC6->C6_ITEM , SC6->C6_PRODUTO , SC5->C5_CONTRA , SC5->C5_MDCONTRA, "" , "" , "" , SC6->C6_QTDVEN, "Eliminado por residuo", CUSERNAME , dDatabase, time()})
										if Len(aDados) > 0 .AND. ExistBlock( "FB212FAT" )
											u_FB212FAT(aDados)
										endif
									EndIf
									nTotElim := (SC6->C6_QTDEMP + SC6->C6_QTDENT)
									SC6->(MaLiberOk({cPedido},.T.))
								else
									FWAlertInfo("Pedido de vendas "+ cPedido + "  não permite eliminar residuo, remova as liberações do pedido de vendas ", "FBEST01-AjustaPV")
								endif
								If lRet
									DbSelectArea("SB2")
									SB2->(DbSetOrder(1))
									//B2_FILIAL + B2_COD + B2_LOCAL
									IF SB2->(MsSeek(xFilial("SB2") + cProduto+SC6->C6_LOCAL))
										If SB2-> B2_QPEDVEN<0
											RecLock("SB2",.F.)
											If SB2->B2_RESERVA- Abs(SB2-> B2_QPEDVEN)<0
												SB2->B2_RESERVA := 0
											Else
												SB2->B2_RESERVA := SB2->B2_RESERVA- Abs(SB2-> B2_QPEDVEN)
											EndIf
											SB2-> B2_QPEDVEN := 0
											MsUnLock()
										Endif


									Endif

								Else
									FWAlertInfo("Erro ao processar os dados, entre em contato com o setor de TI", "FBEST01-AjustaPV")
								Endif
								SC6->(dbSkip())
							EndDo
							fReservas(cProduto,SC6->C6_LOCAL)
							SC6->(DbCloseArea())

						End Transaction
					Endif
				EndIf
				RecLock(cAliasTMP,.F.)
				DbDelete()
				MsUnLock()
				(cAliasTMP)->( dbGoTop() )
			EndIf
			(cAliasTMP)->( dbSkip() )
		EndDo
		FWAlertSuccess("Rotina executada com sucesso", "FBEST01-AjustaPV")
	EndIf
	RestArea( aAreaTMP )
Return nil




STATIC Function fReservas(cProduto,cLocal) //
	Local AREASC0   := SC0->(GetArea())   //funcao para armazenar area
	Local nPos := 0
	Local nTot := 0
	LOcal nTot2:=0
	Local nx := 0
	Local cNum
	Local aCampos := {}
	DEFAULT cProduto :=' '
	DEFAULT cLocal := ' '
	aCampos:={}
	cProduto :=cProduto
	cLocal := cLocal
	cProduto:=Padr(cProduto,TamSX3("B1_COD")[1])
	if SELECT("_SC0")>0
		dbselectarea("_SC0")
		_SC0->(DbCloseArea())
	endif
	cQuery := " SELECT * FROM SC0010 SC0"
	cQuery += " WHERE C0_PRODUTO = '"+ cProduto + "' "
	cQuery += " AND C0_FILIAL ='" + xFilial("SC0") + "' "
	cQuery += " AND C0_LOCAL = '" + cLocal + "' "
	cQuery += " AND C0_VALIDA>='" + dToS(date()) +"'"
	cQuery += " AND ((C0_QUANT=C0_QTDORIG) OR(C0_QUANT>0 AND C0_QUANT=C0_QTDORIG))"
	cQuery += " AND SC0.D_E_L_E_T_ = ' ' "

	if SELECT("_SC0")>0
		dbselectarea("_SC0")
		_SC0->(DbCloseArea())
	endif
	TCQUERY cQuery NEW ALIAS "_SC0"
	If _SC0->(!Eof())
		aadd(aCampos, {' ' ,0})
		while _SC0->(! eof())
			nPos := ASCAN(aCampos, AllTrim(_SC0->C0_LOTECTL))
			If nPos>0
				aCampos[nPos][2]=+ _SC0->C0_QUANT
			else
				aadd(aCampos, {Alltrim(_SC0->C0_LOTECTL) , _SC0->C0_QUANT})
			EndIf
			_SC0->(dbSkip())
		EndDo
	EndIf
	cQuery := "SELECT SUM(C9_QTDLIB) AS C9_QTDLIB ,C9_LOTECTL FROM SC9010 SC9 WHERE "
	cQuery += " C9_PRODUTO = '"+ cProduto + "' "
	cQuery += " AND C9_LOCAL = '" + cLocal + "' "
	cQuery += " AND C9_NFISCAL = ' ' ""
	cQuery += " AND C9_BLEST= ' ' "
	cQuery += " AND C9_RESERVA = ' ' "
	cQuery += " AND SC9.D_E_L_E_T_ = ' ' "
	cQuery += " AND C9_FILIAL= '" + xFilial("SC9") + "' "
	cQuery += " GROUP BY C9_LOTECTL"
	if SELECT("_SC9")>0
		dbselectarea("_SC9")
		_SC9->(DbCloseArea())
	endif
	TCQUERY cQuery NEW ALIAS "_SC9"
	If _SC9->(!Eof())
		aadd(aCampos, {' ' ,0})
		while _SC9->(! eof())
			nPos := ASCAN(aCampos, AllTrim(_SC9->C9_LOTECTL))
			If nPos>0
				aCampos[nPos][2]=+ _SC9->C9_QTDLIB
			else
				aadd(aCampos, {Alltrim(_SC9->C9_LOTECTL) , _SC9->C9_QTDLIB})
			EndIf
			_SC9->(dbSkip())
		EndDo
	EndIf
	nTot:=0
	nTot2:=0
	For nx := 1 to Len(aCampos)
		nTot:=nTot + aCampos[nx][2]
	Next Nx
	nTot2:= ConvUM(cProduto,nTot,0,2) // 2UM
	DbSelectArea("SB2")
	SB2->(DbSetOrder(1)) //B2_FILIAL+B2_COD+B2_LOCAL
	IF SB2->(DbSeek(xFilial("SB2") + cProduto+cLocal))
		//If SB2->B2_RESERVA<nTot
		RecLock("SB2",.F.)
		SB2->B2_RESERV2:=nTot2
		SB2->B2_RESERVA:=nTot
		SB2->(MsUnLock())
		//EndIf
	EndIf

	Restarea(AREASC0)
Return nil



