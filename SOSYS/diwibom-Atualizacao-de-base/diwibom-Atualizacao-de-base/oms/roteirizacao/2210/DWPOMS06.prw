#INCLUDE 'Protheus.ch'
#INCLUDE 'FWMVCDef.ch'
#INCLUDE "RWMAKE.CH"
#INCLUDE "TOPCONN.CH"
#INCLUDE "SHELL.CH"
#INCLUDE "fileio.ch"

//Variáveis Estáticas
#DEFINE ENTER	  Chr(13)+Chr(10)
Static cTitulo := "Pedidos Way"
/*/{Protheus.doc} DWPOMS06
Programa que exibe os pedidos disponíveis para envio Way
@author DWT
@since 20/11/2018
@version 1.0Z
@return Nil, Função não tem retorno
@example
u_DWPOMS06()
@obs Não se pode executar função MVC dentro do fórmulas
/*/

User Function DWPOMS06()
	Local aArea		:= GetArea()
	Local lMarca	:= .F.
	Private cArqPED
	Private aCampos	:= {}	
	Private oBrowse
	Private cPerg	:= "DWPOMS06"
	Private cIndice1:= ""
	
	//ValidPerg()
	If !Pergunte(cPerg,.T.)
		Return
	EndIf

	//Criar a tabela temporária
	AAdd(aCampos,{"PED_OK"  		,"C",002,0}) //Este campo será usado para marcar/desmarcar
	AAdd(aCampos,{"PED_NUM" 		,"C",006,0})
	AAdd(aCampos,{"PED_CLIENT" 		,"C",006,0})
	AAdd(aCampos,{"PED_NOMCLI" 		,"C",060,0})
	AAdd(aCampos,{"PED_VEND" 		,"C",006,0})
	AAdd(aCampos,{"PED_MUN" 		,"C",050,0})
	AAdd(aCampos,{"PED_TPROTA" 		,"C",010,0})

	Processa({|| BuscaDados()})

	If PED->(!Eof())
		oBrowse:= FWMarkBrowse():New()
		oBrowse:SetAlias("PED")
		oBrowse:SetDescription(cTitulo)

		oBrowse:SetFieldMark("PED_OK") //Indica o campo que deverá ser atualizado com a marca no registro
		//oBrowse:SetFilterDefault('Empty(C5_NOTA) .AND. C5_LIBEROK == "S" .AND. Empty(C5_BLOQFIN)')
		oBrowse:AddButton("Marca Todos"	,	{ || MarcaBrw(oBrowse:Mark(),lMarca := !lMarca ), oBrowse:Refresh(.T.)}) //{ || oBrowse:AllMark()},,,, .F., 2 )
		oBrowse:AddButton("Envia Way"	,	{ || EnviaWay()},,,, .F., 2 )
		oBrowse:AddButton("Legenda"		,	{ || Legenda()},,,, .F., 2 )
		oBrowse:AddButton("Filtro"		,	{ || Filtro() },,,, .F., 2 )
		oBrowse:AddButton("Busca Cargas WAY",{ || U_BuscaCarga() },,,, .F., 2 )
		oBrowse:AddButton("Atu. NFs WAY",{ || AtuNFWAY() },,,, .F., 2 )
		
		//Permite adicionar legendas no Browse
		oBrowse:AddLegend("Empty(Posicione('SC5',1,xFilial('SC5')+PED->PED_NUM,'C5_WAYCARG'))  ","GREEN" 	,"Liberado para Envio")
		oBrowse:AddLegend("Posicione('SC5',1,xFilial('SC5')+PED->PED_NUM,'C5_WAYSITU') == 'R'  ","RED" 		,"Roteirizado WAY")
        oBrowse:AddLegend("!Empty(Posicione('SC5',1,xFilial('SC5')+PED->PED_NUM,'C5_WAYCARG')) ","ORANGE" 	,"Enviado para WAY")
        //oBrowse:AddLegend("TR_ST=='S'","RED"   	,"Usuários Bloqueados")

		//Adiciona uma coluna no Browse em tempo de execução
		oBrowse:SetColumns(AjustArray("PED_NUM", "Pedido"		,06,"@!",0,006,0))
		oBrowse:SetColumns(AjustArray("PED_CLIENT","Cód.Cliente",06,"@!",0,006,0))
		oBrowse:SetColumns(AjustArray("PED_NOMCLI","Nome"		,60,"@!",1,060,0))
		oBrowse:SetColumns(AjustArray("PED_VEND","Rota"			,06,"@!",0,006,0))
		oBrowse:SetColumns(AjustArray("PED_MUN","Cidade"		,60,"@!",1,050,0))
		oBrowse:SetColumns(AjustArray("PED_TPROTA","Tipo Rota"	,10,""  ,0,010,0))
		
		oBrowse:bAllMark := { || MarcaBrw(oBrowse:Mark(),lMarca := !lMarca ), oBrowse:Refresh(.T.)  }

		//Ativa a Browse
		//oBrowse:SetMenuDef('DWPOMS06')
		oBrowse:Activate()
		RestArea(aArea)
	Else
		PED->(DbCloseArea())
	EndIf
Return Nil

Static Function BuscaDados()

	Local cQuery	:= ""
	Local cAliasTMP := GetNextAlias()
	Local aIndice := {}
	//Se o alias estiver aberto, fechar para evitar erros com alias aberto
	If (Select("PED") <> 0)
		dbSelectArea("PED")
		PED->(DbCloseArea())
	Endif

	//A função CriaTrab() retorna o nome de um arquivo de trabalho que ainda não existe e dependendo dos parâmetros passados, pode criar um novo arquivo de trabalho.
	//cArqPED   := CriaTrab(aCampos,.T.)
	//Criar indices
	//cIndice1 := Alltrim(CriaTrab(,.F.))
	//cIndice1 := Left(cIndice1,5) + Right(cIndice1,2) + "A"
	//Se indice existir excluir
	//If File(cIndice1+OrdBagExt())
	//	FErase(cIndice1+OrdBagExt())
	//EndIf
	//A função dbUseArea abre uma tabela de dados na área de trabalho atual ou na primeira área de trabalho disponível
	//dbUseArea(.T.,,cArqPED,"PED",Nil,.F.)

	//A função IndRegua cria um índice temporário para o alias especificado, podendo ou não ter um filtro
	//IndRegua("PED", cIndice1, "PED_NUM"	,,, "Número pedido...")
	aAdd(aIndice,"PED_NUM")
	aTmpTable := U_USCriaTMP(aCampos,aIndice,"PED")
	oTmpTable := aTmpTable[1]
	//Fecha todos os índices da área de trabalho corrente.
	dbClearIndex()

	//Acrescenta uma ou mais ordens de determinado índice de ordens ativas da área de trabalho.
	dbSetIndex(cIndice1+OrdBagExt()) 	

	cQuery := " SELECT C5_NUM, C5_CLIENTE, C5_NOMCLI, A1_VEND, CC2_MUN, " + ENTER
	cQuery += " CASE CC2_TPROTA WHEN '1' THEN 'Diária' WHEN '2' THEN 'Semanal' WHEN '3' THEN 'Bissemanal' END CC2_TPROTA " + ENTER
	//20220127 - Marchi - Substituição da qry abaixo pela seguinte para melhoria de performance
//	cQuery += " FROM " + RetSQLTab("SC5") + " LEFT JOIN " + RetSQLTab("SA1") + "ON A1_COD = C5_CLIENTE AND A1_LOJA = C5_LOJACLI " + ENTER
//	cQuery += "                               LEFT JOIN " + RetSQLTab("CC2") + "ON CC2_EST = A1_EST AND CC2_CODMUN = A1_COD_MUN " + ENTER
//	cQuery += " WHERE SC5.D_E_L_E_T_ = '' AND SA1.D_E_L_E_T_ = '' AND CC2.D_E_L_E_T_ = '' " + ENTER	
	cQuery += " FROM " + RetSQLTab("SC5") + " LEFT JOIN " + RetSQLTab("SA1") + "ON A1_COD = C5_CLIENTE AND A1_LOJA = C5_LOJACLI AND SA1.D_E_L_E_T_ = '' " + ENTER
	cQuery += "                               LEFT JOIN " + RetSQLTab("CC2") + "ON CC2_EST = A1_EST AND CC2_CODMUN = A1_COD_MUN AND CC2.D_E_L_E_T_ = ''" + ENTER
	cQuery += " WHERE SC5.D_E_L_E_T_ = '' " + ENTER


	//cQuery += "   AND C5_NOTA = '' AND C5_LIBEROK = 'S' AND C5_BLOQFIN ='' AND C5_WAYSITU <> 'R' " + ENTER
	cQuery += "   AND C5_LIBEROK = 'S' AND C5_BLOQFIN =''" + ENTER
	//20190718 - Ajuste para poder exibir pedidos já roteirizados, com objetivo de atualizar a roteirização com o número da NFe
	
	// 20190729 - Retirado filtro WAYSITU pois somente a condição da C%_nota é suficiente para o filtro mv_par06	
	If mv_par06 == 1
		cQuery += "   AND C5_WAYSITU = 'R' AND C5_NOTA <> '' "
	ElseIf mv_par06 == 2
		cQuery += "   AND C5_WAYSITU <> 'R' AND C5_NOTA = '' "
	EndIf
	
	cQuery += "   AND C5_EMISSAO > '20181022' " + ENTER
	If !Empty(mv_par01) .OR. !Empty(mv_par02) 
		cQuery += "   AND C5_EMISSAO BETWEEN '" + DToS(mv_par01) + "' AND '" + DToS(mv_par02) + "' " + ENTER	
	EndIf
	If mv_par03 <> 4
		cQuery += "   AND CC2_TPROTA = '" + CValToChar(mv_par03) + "' " + ENTER
	EndIf
	If !Empty(mv_par04)
		cQuery += "   AND A1_VEND IN " + FORMATIN(mv_par04, ";") + " " + ENTER 
	EndIf	  	
	cQuery += " ORDER BY C5_NUM " 

	If (Select((cAliasTMP)) <> 0)
		dbSelectArea((cAliasTMP))
		(cAliasTMP)->(DbCloseArea())
	Endif

	//DbUseArea( .T., "TOPCONN", TcGenQry( ,,cQuery ), cAliasTMP, .F., .T. )
	TCQuery cQuery New Alias (cAliasTMP)
	Count to nTotal
	ProcRegua(nTotal)
	(cAliasTMP)->(DbGoTop())
	While !(cAliasTMP)->(Eof())
		Incproc("Processando pedido " + (cAliasTMP)->C5_NUM)
		//Popular tabela temporária, irei colocar apenas um unico registro
		If RecLock("PED",.t.)
			PED->PED_OK		:= "  "
			PED->PED_NUM	:= (cAliasTMP)->C5_NUM
			PED->PED_CLIENT	:= (cAliasTMP)->C5_CLIENTE
			PED->PED_NOMCLI	:= (cAliasTMP)->C5_NOMCLI
			PED->PED_VEND	:= (cAliasTMP)->A1_VEND
			PED->PED_MUN	:= (cAliasTMP)->CC2_MUN
			PED->PED_TPROTA := (cAliasTMP)->CC2_TPROTA
			MsUnLock()
		Endif    
		(cAliasTMP)->(DbSkip())
	End
	(cAliasTMP)->(DbCloseArea())  

Return

Static Function AjustArray(cCampo,cTitulo,nArrData,cPicture,nAlign,nSize,nDecimal)
	Local aColumn
	Local bData 	:= {||}
	Default nAlign 	:= 1
	Default nSize 	:= 20
	Default nDecimal:= 0
	Default nArrData:= 0  

	If nArrData > 0
		bData := &("{||" + cCampo +"}") 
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

Static Function EnviaWay()

	Local aPedidos	:= {}
	Local lOk		:= .F.
	Local dDtIni	:= Date()+1
	Local dDtFim	:= Date()+1
	Local nOPC		:= 0 //20190716
	Local nCont     := 0
 	
	If mv_par03 == 1
		dDtFim := dDtFim+1
	ElseIf mv_par03 == 2
		dDtFim := dDtFim+7
	ElseIf mv_par03 == 3
		dDtFim := dDtFim+3
	EndIf
	
	PED->( DbSetOrder(1) )
	PED->( DbGoTop() )
	While !PED->(Eof())
		If !Empty(PED->PED_OK) //Se diferente de vazio, é porque foi marcado
			aadd(aPedidos,PED->PED_NUM)
			nCont += 1
		Endif
		PED->((dbSkip()))
	EndDo
	
	If !MsgYesNo("Confirmar envio de " + cvaltochar(nCont) +  " pedidos?")
	
		oBrowse:Refresh(.T.)
		Return
	EndIf


	If Len(aPedidos) > 0
		If mv_par05 == 1
			DEFINE MSDIALOG oDlg TITLE "Intervalo de Datas" FROM 178,181 TO 273,424 PIXEL
			
				@ 002,011 Say "Define início e fim da roteirização" Size 094,009 COLOR CLR_BLACK PIXEL OF oDlg
				@ 012,047 MsGet oGet1 Var dDtIni Size 060,009 COLOR CLR_BLACK Picture "@!" PIXEL OF oDlg
				@ 012,011 Say "Data Inicio:" Size 030,008 COLOR CLR_BLACK PIXEL OF oDlg
				@ 026,047 MsGet oGet2 Var dDtFim Size 060,009 COLOR CLR_BLACK Picture "@!" PIXEL OF oDlg
				@ 026,011 Say "Data Fim: " Size 029,008 COLOR CLR_BLACK PIXEL OF oDlg
				@ 038,057 Button "Cancelar" Size 020,008 PIXEL OF oDlg ACTION(nOPc := 2, oDlg:End())
				@ 038,087 Button "Ok" Size 020,008 PIXEL OF oDlg ACTION(nOPc := 1, oDlg:End())
			
			ACTIVATE MSDIALOG oDlg CENTERED
			//If nOPc == U_EnvPedWayEnvPedWay(aPedidos)
			If nOPc == 1
				lOk := U_EnvPedWay(aPedidos,dDtIni,dDtFim)
			ElseIf nOPC == 2
				MsgInfo("Envio cancelado","Aviso")
			EndIf
		EndIf	
	Else
		MsgAlert("Nenhum pedido selecionado para envio", "Aviso")
		Return
	EndIf
	
	If lOK 
		MsgAlert("Os pedidos selecionados foram enviados para Way!", "Aviso")
		PED->( DbGoTop() )
		While !PED->(Eof())
			If Reclock("PED", .F.) //Se diferente de vazio, é porque foi marcado
				PED->PED_OK := " "
				MsUnlock()
			EndIf
			PED->((dbSkip()))
		EndDo		
	EndIf
	
	oBrowse:Refresh(.T.)

Return

Static Function AtuNFWAY()

	Local aPedidos	:= {}
	
	PED->( DbSetOrder(1) )
	PED->( DbGoTop() )
	While !PED->(Eof())
		If !Empty(PED->PED_OK) //Se diferente de vazio, é porque foi marcado
			aadd(aPedidos,PED->PED_NUM)
		Endif
		PED->((dbSkip()))
	EndDo

	If Len(aPedidos) > 0
		lOk := U_AtuCargaWAY(aPedidos)	
	Else
		MsgAlert("Nenhum pedido selecionado para envio", "Aviso")
		Return
	EndIf
	
	If lOK 
		MsgAlert("Os pedidos selecionados foram atualizados com a NFe na Way!", "Aviso")
		PED->( DbGoTop() )
		While !PED->(Eof())
			If Reclock("PED", .F.) //Se diferente de vazio, é porque foi marcado
				PED->PED_OK := " "
				MsUnlock()
			EndIf
			PED->((dbSkip()))
		EndDo		
	EndIf
	
	oBrowse:Refresh(.T.)

Return

Static Function MarcaBrw(cMarca,lMarcar)

	Local cAliasPED	:= 'PED'
	Local aAreaPED	:= (cAliasPED)->( GetArea() )
 
    dbSelectArea(cAliasPED)
    (cAliasPED)->( dbGoTop() )
    While !(cAliasPED)->( Eof() )
        RecLock( (cAliasPED), .F. )
        (cAliasPED)->PED_OK := IIf( lMarcar, cMarca, '  ' )
        MsUnlock()
        (cAliasPED)->(DbSkip())
    EndDo

    RestArea(aAreaPED)
    
Return .T.

Static Function Filtro()

	If Pergunte(cPerg,.T.)
		Processa({|| BuscaDados()})
		oBrowse:Refresh(.T.)
	EndIf

Return

Static Function Legenda()
	Local aLegenda	:= {}
	
	aAdd( aLegenda, { "BR_GREEN"	,      "Liberado para Envio" })
	aAdd( aLegenda, { "BR_ORANGE"	,      "Enviado para WAY" })
	aAdd( aLegenda, { "BR_RED"		,      "Roteirizado WAY" })
		
	BrwLegenda( "Pedidos Way", "Legenda", aLegenda )
	
Return

/*Static Function ValidPerg()
	local _aArea  := GetArea ()
	local _aRegs  := {}
	local _aHelps := {}
	local _i      := 0
	local _j      := 0

	_aRegs = {}
	//           GRUPO  ORDEM PERGUNT                           PERSPA PERENG VARIAVL   TIPO TAM DEC PRESEL GSC  VALID         VAR01       DEF01              DEFSPA1             DEFENG1             CNT01 VAR02 DEF02             DEFSPA2             DEFENG2            CNT02 VAR03 DEF03   DEFSPA3  DEFENG3  CNT03 VAR04 DEF04  DEFSPA4  DEFENG4  CNT04 VAR05 DEF05   DEFSPA5   DEFENG5  CNT05  F3   PYME   GRPSXG   HELP   PICTURE
	AADD(_aRegs,{cPerg, "01", "Data de:					", "",    "",    "mv_ch1", "D", 08, 0,  0,     "G", "",           "mv_par01", "",                "",                 "",                 "",   "",   "",                "",                	"",                "",   "",   "",     "",      "",      "",   "",   "",    "",      "",      "",   "",   "",      "",      "",      "",   ""   ,   "S",   "",	   "",    ""            })
	AADD(_aRegs,{cPerg, "02", "Data até:				", "",    "",    "mv_ch2", "D", 08, 0,  0,     "G", "",           "mv_par02", "",                "",                 "",                 "",   "",   "",                "",                	"",                "",   "",   "",     "",      "",      "",   "",   "",    "",      "",      "",   "",   "",      "",      "",      "",   ""   ,   "S",   "",	   "",    ""            })		
	AADD(_aRegs,{cPerg, "03", "Tipo Rota:				", "",    "",    "mv_ch3", "C", 15, 0,  0,     "C", "",           "mv_par03", "Diária",			 "Diária",         	 "Diária", 	     	 "",   "",   "Semanal",			"Semanal",			"Semanal",	       "",   "",   "Bissemanal",    "Bissemanal",  "Bissemanal",  		 "",      "",   "Todos",      "Todos", 	"Todos",      "",   "",   "",      "",      "",      "",   "",	"",   "",	   "",    ""            })
	AADD(_aRegs,{cPerg, "04", "Rotas:					", "",    "",    "mv_ch4", "C", 50, 0,  0,     "G", "",           "mv_par04", "",                "",                 "",                 "",   "",   "",                "",                	"",                "",   "",   "",     "",      "",      "",   "",   "",    "",      "",      "",   "",   "",      "",      "",      "",   "",      "S",   "",	   "",    ""            })
	AADD(_aRegs,{cPerg, "05", "Define Datas:			", "",    "",    "mv_ch5", "C", 03, 0,  0,     "C", "",           "mv_par05", "Sim",             "Sim",              "Sim",              "",   "",   "Não",             "Não",             	"Não",             "",   "",   "",     "",      "",      "",   "",   "",    "",      "",      "",   "",   "",      "",      "",      "",   "",      "S",   "",	   "",    ""            })
	AADD(_aRegs,{cPerg, "06", "Exibe ja faturados?		", "",    "",    "mv_ch6", "C", 03, 0,  0,     "C", "",           "mv_par06", "Sim",             "Sim",              "Sim",              "",   "",   "Não",             "Não",             	"Não",             "",   "",   "",     "",      "",      "",   "",   "",    "",      "",      "",   "",   "",      "",      "",      "",   "",      "S",   "",	   "",    ""            })

	// Definicao de textos de help (versao 7.10 em diante): uma array para cada linha.
	_aHelps = {}
	//              Ordem   1234567890123456789012345678901234567890    1234567890123456789012345678901234567890    1234567890123456789012345678901234567890
	//AADD (_aHelps, {"01", {"                                        ", "                                        ", "                                        "}})

	DbSelectArea ("SX1")
	DbSetOrder (1)
	For _i := 1 to Len (_aRegs)
		If ! DbSeek (cPerg + _aRegs [_i, 2])
			RecLock("SX1", .T.)
		Else
			RecLock("SX1", .F.)
		Endif
		For _j := 1 to FCount ()
			// Campos CNT nao sao gravados para preservar conteudo anterior.
			If _j <= Len (_aRegs [_i]) .and. left (fieldname (_j), 6) != "X1_CNT" .and. fieldname (_j) != "X1_PRESEL"
				FieldPut(_j, _aRegs [_i, _j])
			Endif
		Next
		MsUnlock()
	Next

	// Deleta do SX1 as perguntas que nao constam em _aRegs
	DbSeek (cPerg, .T.)
	do while ! eof () .and. x1_grupo == cPerg
		if ascan (_aRegs, {|_aVal| _aVal [2] == sx1 -> x1_ordem}) == 0
			reclock("SX1", .F.)
			dbdelete()
			msunlock()
		endif
		dbskip()
	enddo

	// Gera helps das perguntas
	For _i := 1 to Len (_aHelps)
		PutSX1Help ("P." + AllTrim(cPerg) + _aHelps [_i, 1] + ".", _aHelps [_i, 2], {}, {})
	Next

	Restarea(_aArea)

Return
*/