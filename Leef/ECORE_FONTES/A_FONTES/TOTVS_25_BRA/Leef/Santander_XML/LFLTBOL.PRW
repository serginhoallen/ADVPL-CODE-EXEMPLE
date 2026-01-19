#INCLUDE "COLORS.CH"
#INCLUDE "RPTDEF.CH"
#include "rwmake.ch"
#INCLUDE "FWPrintSetup.ch"
#INCLUDE "protheus.ch"

User Function LFBOLT()
local aAreaLF  := GetArea()
	Local aCpos  	:= {}
	Local aCores 	:= {}
	Local cReturn	:= ""
	Local lInverte 	:= .F.

	Local oBtnConf  := NIL
	Local oBtnSair  := NIL
	Local lOk		:= .T.


	Private nOpc 	:= 0
	Private oOK 	:= LoadBitmap(GetResources(),'LBOK')
	Private oNO 	:= LoadBitmap(GetResources(),'LBNO')

	Private oGreen := LoadBitmap(GetResources(),'BR_VERDE')
	Private oRed   := LoadBitmap(GetResources(),'BR_VERMELHO')

	Private _oDlg  := NIL

	Private oMark  := NIL
	Private cMark  := GetMark()

	Private cPerg := PADR(("LFBLT33"+ cFilAnt),10," ")

	ValidPerg(cPerg)
	if 	!Pergunte(cPerg, .T.)
		Return
	endif
	SA6->(DbSetOrder(1))
	If !(SA6->(DbSeek(xFilial("SA6")+mv_par05 + mv_par06 + mv_par07,.t.)))
		MsgBox("Banco / Agencia / Conta nao cadastrados" + chr(13) + mv_par05 + ' / ' + mv_par06 + ' / ' + mv_par07 ,"ATENCAO!!!","STOP")
		Return
	Endif
	SEE->(DbSetOrder(1))
	cXFILIA:=iif('0104'$xFilial("SEE"),'0101',xFilial("SEE"))

	If !(SEE->(DbSeek(cXFILIA + mv_par05 + mv_par06 + mv_par07 + mv_par08)))
		MsgBox("Nao Econtrado Dados Param. Bancos.", "ATENCAO!!!","STOP")
		return
	Endif
	lOk := .T.
	if  lOk
		// Crio TRB utilizado no MsSelect
		_criaArqT()
		// Define as cores dos itens de legenda.
		aCores := {}
		// Define quais colunas (campos da MTRB) serao exibidas na MsSelect
		_criaSelect(@aCpos)
		// Carrega os dados dos titulos
		_CarregaTrb()
		DEFINE MSDIALOG _oDlg FROM 0,0 TO oMainWnd:nClientHeight - 70, oMainWnd:nClientWidth - 10 OF oMainWnd PIXEL TITLE "Santander - Impressão de Boletos"
		// Coordenadas MsSelect
		// [1] = Coordenada vertical inicial
		// [2] = Coordenada horizontal inicial
		// [3] = Altura do objeto MsSelect
		// [4] = Largura do objeto MsSelect

		// Cria a MsSelect - Ordens de Produ??o

		oMark := MsSelect():New("MTRB","OK","",aCpos,@lInverte,@cMark,{10,5,_oDlg:nClientHeight / 2 - 45, _oDlg:nClientWidth / 2 - 20},,,,,aCores)
		oMark:bMark := {|| _MarkTRB() }
		@ (_oDlg:nClientHeight / 2 - 35), 090  BUTTON "Imprimir Registros "   SIZE 60, 14 ACTION Processa({|| IBL033() }) OBJECT oBtnConf
		@ (_oDlg:nClientHeight / 2 - 35), 170  BUTTON "(Des)Marca"   SIZE 60, 14 ACTION Processa({|| _Markall() }) OBJECT oBtnConf
		@ (_oDlg:nClientHeight / 2 - 35), 250  BUTTON "Sair"       SIZE 60, 14 ACTION _Sair () OBJECT oBtnSair
		ACTIVATE DIALOG _oDlg CENTERED
		//Elimina arquivo de trabalho
		dbSelectArea("MTRB")
		MTRB->(dbCloseArea())
		SET FILTER TO
	endif
	Restarea(aAreaLF)
Return cReturn

static function IBL033
	MTRB->(dbGoTop())
	While MTRB->(!EoF())
		If MTRB->OK == cMark
			alet:=.F.
			SE1->(Dbsetorder(1))
			SE1->(DBseek(xFilial("SE1")+MTRB->PREFIXO+MTRB->TITULO+MTRB->PARCELA+MTRB->TIPO ))
            U_PrntB33(.t.)
		endif
		MTRB->(DbSkip())
	enddo
	MTRB->(dbGoTop())
	oMark:oBrowse:Refresh()
return

Static Function ValidPerg(cPerg)
	local _aArea  := GetArea ()
	local _aRegs  := {}
	_aRegs = {}
	AADD(_aRegs,{"01", "Prefixo de:                   ", "",    "",    "mv_ch1", "C", 03, 0,  0,     "G", "",           "mv_par01", "",                "",                 "",                 "",   "",   "",                "",                "",                "",   "",   "",     "",      "",      "",   "",   "",    "",      "",      "",   "",   "",      "",      "",      "",   "",   "S",   "",	   "",    ""            })
	AADD(_aRegs,{"02", "Prefixo até:                  ", "",    "",    "mv_ch2", "C", 03, 0,  0,     "G", "",           "mv_par02", "",                "",                 "",                 "",   "",   "",                "",                "",                "",   "",   "",     "",      "",      "",   "",   "",    "",      "",      "",   "",   "",      "",      "",      "",   "",   "S",   "",	   "",    ""            })
	AADD(_aRegs,{"03", "Título de:                    ", "",    "",    "mv_ch3", "C", 09, 0,  0,     "G", "",           "mv_par03", "",                "",                 "",                 "",   "",   "",                "",                "",                "",   "",   "",     "",      "",      "",   "",   "",    "",      "",      "",   "",   "",      "",      "",      "",   "",   "S",   "",	   "",    ""            })
	AADD(_aRegs,{"04", "Título até:                   ", "",    "",    "mv_ch4", "C", 09, 0,  0,     "G", "",           "mv_par04", "",                "",                 "",                 "",   "",   "",                "",                "",                "",   "",   "",     "",      "",      "",   "",   "",    "",      "",      "",   "",   "",      "",      "",      "",   "",   "S",   "",	   "",    ""            })
	AADD(_aRegs,{"05", "Banco p/ Emissão:             ", "",    "",    "mv_ch5", "C", 03, 0,  0,     "G", "",           "mv_par05", "",				  "",                 "",                 "",   "",   "",          		 "",                "",                "",   "",   "",     "",      "",      "",   "",   "",    "",      "",      "",   "",   "",      "",      "",      "",   "SEECOX","S",   "",	   "",    ""            })
	AADD(_aRegs,{"06", "Agência:                      ", "",    "",    "mv_ch6", "C", 05, 0,  0,     "G", "",           "mv_par06", "",                "",                 "",                 "",   "",   "",             	 "",                "",                "",   "",   "",     "",      "",      "",   "",   "",    "",      "",      "",   "",   "",      "",      "",      "",   "",   "S",   "",	   "",    ""            })
	AADD(_aRegs,{"07", "Conta:                        ", "",    "",    "mv_ch7", "C", 10, 0,  0,     "G", "",           "mv_par07", "",           	  "",                 "",                 "",   "",   "",    			 "",                "",                "",   "",   "",	   "",      "",      "",   "",   "",    "",      "",      "",   "",   "",      "",      "",      "",   "",   "S",   "",	   "",    ""            })
	AADD(_aRegs,{"08", "Sub-Conta:                    ", "",    "",    "mv_ch8", "C", 03, 0,  0,     "G", "",           "mv_par08", "",                "",                 "",                 "",   "",   "",         	     "",                "",                "",   "",   "",     "",      "",      "",   "",   "",    "",      "",      "",   "",   "",      "",      "",      "",   "",   "S",   "",	   "",    ""            })
	AADD(_aRegs,{"09", "Emissão de:                   ", "",    "",    "mv_ch9", "D", 08, 0,  0,     "G", "",           "mv_par09", "",                "",                 "",                 "",   "",   "",                "",                "",                "",   "",   "",     "",      "",      "",   "",   "",    "",      "",      "",   "",   "",      "",      "",      "",   "",   "S",   "",	   "",    ""            })
	AADD(_aRegs,{"10", "Emissão até:                  ", "",    "",    "mv_chA", "D", 08, 0,  0,     "G", "",           "mv_par10", "",                "",                 "",                 "",   "",   "",                "",                "",                "",   "",   "",     "",      "",      "",   "",   "",    "",      "",      "",   "",   "",      "",      "",      "",   "",   "S",   "",	   "",    ""            })
	AADD(_aRegs,{"11", "Vencimento de:                ", "",    "",    "mv_chb", "D", 08, 0,  0,     "G", "",           "mv_par11", "",                "",                 "",                 "",   "",   "",                "",                "",                "",   "",   "",     "",      "",      "",   "",   "",    "",      "",      "",   "",   "",      "",      "",      "",   "",   "S",   "",	   "",    ""            })
	AADD(_aRegs,{"12", "Vencimento até:               ", "",    "",    "mv_chc", "D", 08, 0,  0,     "G", "",           "mv_par12", "",                "",                 "",                 "",   "",   "",                "",                "",                "",   "",   "",     "",      "",      "",   "",   "",    "",      "",      "",   "",   "",      "",      "",      "",   "",   "S",   "",	   "",    ""            })
	AADD(_aRegs,{"13", "Abrir Boleto (PDF) ?          ", "",    "",    "mv_chd", "C", 08, 0,  0,     "C", "",           "mv_par13", "1=Sim",           "",                 "",                 "","2=Não", "",                "",                "",                "",   "",   "",     "",      "",      "",   "",   "",    "",      "",      "",   "",   "",      "",      "",      "",   "",   "S",   "",	   "",    ""            })
	u_LFPerg(_aRegs,cPerg)   // esta no LFEnvCox.prw
	Restarea(_aArea)
Return

Static Function _criaArqT()

	Local aCampos		:= {}

	AADD(aCampos,{"OK", "C", 02, 0}) // CAMPO DE SELE??O

	AADD(aCampos,{"STATUS", "C", 01, 0})

	aTam:=TamSX3 ("E1_NOMCLI")
	AADD(aCampos,{"Cliente",         aTam[3],aTam[1],aTam[2]})

	aTam:=TamSX3 ("E1_PREFIXO")
	AADD(aCampos,{"Prefixo",    aTam[3],aTam[1],aTam[2]})

	aTam:=TamSX3 ("E1_NUM")
	AADD(aCampos,{"Titulo",      aTam[3],aTam[1],aTam[2]})

	aTam:=TamSX3 ("E1_PARCELA")
	AADD(aCampos,{"Parcela",         aTam[3],aTam[1],aTam[2]})

	aTam:=TamSX3 ("E1_VALOR")
	AADD(aCampos,{"Valor",      aTam[3],aTam[1],aTam[2]})

	aTam:=TamSX3 ("E1_VALOR")
	AADD(aCampos,{"liquido",      aTam[3],aTam[1],aTam[2]})

	aTam:=TamSX3 ("E1_VENCREA") // E1_VENCREA
	AADD(aCampos,{"Vencimento",   aTam[3],aTam[1],aTam[2]})

	aTam:=TamSX3 ("E1_TIPO")
	AADD(aCampos,{"Tipo",   aTam[3],aTam[1],aTam[2]})

	aTam:=TamSX3 ("E1_PORTADOO")
	AADD(aCampos,{"Portador",   aTam[3],aTam[1],aTam[2]})

	aTam:=TamSX3 ("E1_LINHAD")
	AADD(aCampos,{"LINHAD",   aTam[3],aTam[1],aTam[2]})

	If Select("MTRB") <> 0
		DbSelectArea("MTRB")
		MTRB->(DbCloseArea())
	EndIf

	//--------------------------
	//Cria o arquivo temporario
	//--------------------------
	oTable := FWTemporaryTable():New("MTRB")

	//--------------------------
	//Monta os campos da tabela
	//--------------------------
	oTable:SetFields( aCampos )

	//------------------
	//Cria??o da tabela
	//------------------
	oTable:Create()

Return

Static Function _criaSelect(aCpos)

	AADD(aCpos,{"OK",""," "})

	AADD(aCpos,{"STATUS", "", "Status", "@!"})

	AADD(aCpos,{"Cliente"	,"", GetSx3Cache("E1_NOMCLI","X3_TITULO")	, GetSx3Cache("E1_NOMCLI","X3_PICTURE")})
	AADD(aCpos,{"Prefixo"	,"", GetSx3Cache("E1_PREFIXO","X3_TITULO")	, GetSx3Cache("E1_PREFIXO","X3_PICTURE")})
	AADD(aCpos,{"Titulo" 	,"", GetSx3Cache("E1_NUM","X3_TITULO")		, GetSx3Cache("E1_NUM","X3_PICTURE")})
	AADD(aCpos,{"Parcela"	,"", GetSx3Cache("E1_PARCELA","X3_TITULO")	, GetSx3Cache("E1_PARCELA","X3_PICTURE")})
	AADD(aCpos,{"Valor"	 	,"", GetSx3Cache("E1_VALOR","X3_TITULO")	, GetSx3Cache("E1_VALOR","X3_PICTURE")})
	AADD(aCpos,{"liquido"	,"", "Vlr. Liquido"	, GetSx3Cache("E1_VALOR","X3_PICTURE")})
	AADD(aCpos,{"Vencimento","", GetSx3Cache("E1_VENCREA","X3_TITULO")	, GetSx3Cache("E1_VENCREA","X3_PICTURE")}) //E1_VENCREA
	AADD(aCpos,{"Tipo"		,"", GetSx3Cache("E1_TIPO","X3_TITULO")		, GetSx3Cache("E1_TIPO","X3_PICTURE")})
	AADD(aCpos,{"Portador"	,"", GetSx3Cache("E1_PORTADO","X3_TITULO")	, GetSx3Cache("E1_PORTADO","X3_PICTURE")})

Return

Static Function _CarregaTrb()

	cAliasTmp := GetNextAlias()
	cQuery := " SELECT E1_NOMCLI,E1_PREFIXO,E1_NUM,E1_PARCELA, E1_VALOR, E1_VENCREA, E1_TIPO, E1_PORTADO,E1_LINHAD,E1_CLIENTE,E1_LOJA,E1_MOEDA,E1_FILORIG "
	cQuery += " FROM "+RetSqlName("SE1")+" SE1 "
	cQuery += " WHERE " + RetSqlCond("SE1") + " AND "
	cQuery += " E1_PREFIXO >= '" + mv_par01 + "' AND "
	cQuery += " E1_PREFIXO <= '" + mv_par02 + "' AND "
	cQuery += " E1_NUM >= '" + mv_par03 + "' AND "
	cQuery += " E1_NUM <= '" + mv_par04 + "' AND "
	cQuery += " E1_EMISSAO >= '" + dtos(MV_PAR09) + "' AND "
	cQuery += " E1_EMISSAO <= '" + dtos(MV_PAR10) + "' AND "
	cQuery += " E1_VENCREA >= '" + dtos(MV_PAR11) + "' AND "
	cQuery += " E1_VENCREA <= '" + dtos(MV_PAR12) + "' AND "
	//cQuery += " E1_TIPO <> 'DP' AND "
	cQuery += " E1_SALDO > 0 AND "
	cQuery += " E1_TIPO = 'NF ' AND "
	cQuery += " E1_LINHAD <> '' AND "
	cQuery += " (E1_PORTADO = '" + mv_par05 + "' ) "
	cQuery += " ORDER BY E1_NUM,E1_PARCELA,E1_PREFIXO"

	cQuery := ChangeQuery(cQuery)
	MemoWrite("C:\temp\query_imp33.txt",cQuery)

	dbUseArea( .T., "TOPCONN", TcGenQry( ,,cQuery ), cAliasTmp, .F., .T. )

	dbSelectArea("MTRB")

	Do While !(cAliasTmp)->(EoF())
		SA1->(dbSetOrder(1))
		SA1->(DbSeek(xFilial("SA1")+(cAliasTmp)->E1_CLIENTE+(cAliasTmp)->E1_LOJA))
		cUf:=iif(len(AllTrim(SA1->A1_ESTC ))>0,AllTrim(SA1->A1_ESTC),AllTrim(SA1->A1_EST))
		if cUf <> 'EX'
			nTotAbat := SomaAbat((cAliasTmp)->E1_PREFIXO, (cAliasTmp)->E1_NUM, (cAliasTmp)->E1_PARCELA, "R", (cAliasTmp)->E1_MOEDA, dDataBase, (cAliasTmp)->E1_CLIENTE, (cAliasTmp)->E1_LOJA, xFilial("SE1", (cAliasTmp)->E1_FILORIG), dDataBase, (cAliasTmp)->E1_TIPO)

			RecLock("MTRB",.T.)
			MTRB->OK         := cMark
			MTRB->STATUS     := " "
			MTRB->CLIENTE    := (cAliasTmp)->E1_NOMCLI
			MTRB->PREFIXO    := (cAliasTmp)->E1_PREFIXO
			MTRB->TITULO     := (cAliasTmp)->E1_NUM
			MTRB->PARCELA    := (cAliasTmp)->E1_PARCELA
			MTRB->VALOR	     := (cAliasTmp)->E1_VALOR
			MTRB->VENCIMENTO := Stod((cAliasTmp)->E1_VENCREA)
			MTRB->LIQUIDO    := ((cAliasTmp)->E1_VALOR-nTotAbat)
			MTRB->TIPO       := (cAliasTmp)->E1_Tipo
			MTRB->PORTADOR   := (cAliasTmp)->E1_PORTADO
			MTRB->LINHAD	 := (cAliasTmp)->E1_LINHAD
			MsUnLock()
		endiF
		(cAliasTmp)->(dbSkip())

	EndDo
	(cAliasTmp)->(dbCloseArea())
	dbSelectArea("MTRB")
	MTRB->(dbGotop())

Return

Static Function _Sair()

	_oDlg:End()

Return


Static Function _MarkTRB()

	RecLock("MTRB",.F.)
	If Marked("OK") .and. Empty(MTRB->LINHAD)
		MTRB->OK := cMark
	Else
		MTRB->OK := ""
	Endif
	MsUnLock()

	oMark:oBrowse:Refresh()

Return()

Static Function _MarkAll()
	MTRB->(dbGoTop())
	While MTRB->(!EoF())

		RecLock("MTRB",.F.)
		If !Marked("OK") .and. Empty(MTRB->LINHAD)
			MTRB->OK := cMark
		Else
			MTRB->OK := ""
		Endif
		MsUnLock()
		MTRB->(dbSkip())
	Enddo
	MTRB->(dbGoTop())
	oMark:oBrowse:Refresh()
Return()
