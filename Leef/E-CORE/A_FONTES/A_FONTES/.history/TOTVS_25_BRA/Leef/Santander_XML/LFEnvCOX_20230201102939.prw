#INCLUDE "COLORS.CH"
#INCLUDE "RPTDEF.CH"
#include "rwmake.ch"
#INCLUDE "FWPrintSetup.ch"
#INCLUDE "protheus.ch"

User Function LFmarkT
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

	Private cPerg := PADR(("LFBOL33"+ cFilAnt),10," ")

	ValidPerg()
	if 	!Pergunte(cPerg, .T.)
		Return
	endif
	DbSelectArea("SA6")
	DbSetOrder(1)
	If !DbSeek(xFilial("SA6")+mv_par05 + mv_par06 + mv_par07,.t.)
		MsgBox("Banco / Agencia / Conta nao cadastrados" + chr(13) + mv_par05 + ' / ' + mv_par06 + ' / ' + mv_par07 ,"ATENCAO!!!","STOP")
		Return
	Endif
	SEE->(DbSetOrder(1))
	If !(SEE->(DbSeek('0101' + mv_par05 + mv_par06 + mv_par07 + mv_par08)))
		MsgBox("Nao Econtrado Dados Param. Bancos.", "ATENCAO!!!","STOP")
		DbSelectArea("SE1")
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
		DEFINE MSDIALOG _oDlg FROM 0,0 TO oMainWnd:nClientHeight - 70, oMainWnd:nClientWidth - 10 OF oMainWnd PIXEL TITLE "Santander - Cobrança Online XML"
		// Coordenadas MsSelect
		// [1] = Coordenada vertical inicial
		// [2] = Coordenada horizontal inicial
		// [3] = Altura do objeto MsSelect
		// [4] = Largura do objeto MsSelect

		// Cria a MsSelect - Ordens de Produ??o

		oMark := MsSelect():New("MTRB","OK","",aCpos,@lInverte,@cMark,{10,5,_oDlg:nClientHeight / 2 - 45, _oDlg:nClientWidth / 2 - 20},,,,,aCores)
		oMark:bMark := {|| _MarkTRB() }
		@ (_oDlg:nClientHeight / 2 - 35), 090  BUTTON "Gerar Registros "   SIZE 60, 14 ACTION Processa({|| Reg033() }) OBJECT oBtnConf
		@ (_oDlg:nClientHeight / 2 - 35), 170  BUTTON "(Des)Marca"   SIZE 60, 14 ACTION Processa({|| _Markall() }) OBJECT oBtnConf
		@ (_oDlg:nClientHeight / 2 - 35), 250  BUTTON "Sair"       SIZE 60, 14 ACTION _Sair () OBJECT oBtnSair
		ACTIVATE DIALOG _oDlg CENTERED
		//Elimina arquivo de trabalho
		dbSelectArea("MTRB")
		MTRB->(dbCloseArea())
		SET FILTER TO
	endif
Return cReturn

static function REG033
	Local aRet :={}
	Local lRet :=.F.
	Local cGlbAMB  := "VG_MSGAMB"
	PutGlbValue("VG_MSGAMB","0")
	MTRB->(dbGoTop())
	While MTRB->(!EoF())
		If MTRB->OK == cMark
			alet:=.F.
			SE1->(Dbsetorder(1))
			SE1->(DBseek(MTRB->FILIAL+MTRB->PREFIXO+MTRB->TITULO+MTRB->PARCELA+MTRB->TIPO ))
			if U_INCOX()
				MsgBox("Titulo já Registrado na Cobraça Online XML Santander" ,"ATENCAO!!!","ALERT")
			else
				aRet:={}
				MsgRun( OemToAnsi("Enviando "+MTRB->PREFIXO+" - "+MTRB->TITULO+"/"+MTRB->PARCELA+" - "+MTRB->TIPO+CRLF+"Santander, Registro Online ..."),"Processando",{ || aRet:= u_SntXML(.T.,iif(MV_PAR13=1,.T.,.F.))  })
				lRet:=aRet[1]
				ClearGlbValue(cGlbAMB)
				PutGlbValue("VG_MSGAMB","1")
				if lRet
					RecLock("MTRB",.F.)
					MTRB->LINHAD     := SE1->E1_LINHAD
					MTRB->PORTADOR   := SE1->E1_PORTADO
					MTRB->OK := ""
					MSUnlock()
				endif
			endif

		endif
		MTRB->(DbSkip())
	enddo
	ClearGlbValue(cGlbAMB)
	MTRB->(dbGoTop())
	oMark:oBrowse:Refresh()
return

Static Function ValidPerg()
	local _aArea  := GetArea ()
	local _aRegs  := {}

	_aRegs = {}
//           GRUPO  ORDEM PERGUNT                           PERSPA PERENG VARIAVL       TIPO TAM DEC PRESEL GSC  VALID         VAR01       DEF01              DEFSPA1             DEFENG1             CNT01 VAR02 DEF02             DEFSPA2             DEFENG2            CNT02 VAR03 DEF03   DEFSPA3  DEFENG3  CNT03 VAR04 DEF04  DEFSPA4  DEFENG4  CNT04 VAR05 DEF05   DEFSPA5   DEFENG5  CNT05  F3   PYME   GRPSXG   HELP   PICTURE
/*
	AADD(_aRegs,{cPerg, "01", "Prefixo de:                   ", "",    "",    "mv_ch1", "C", 03, 0,  0,     "G", "",           "mv_par01", "",                "",                 "",                 "",   "",   "",                "",                "",                "",   "",   "",     "",      "",      "",   "",   "",    "",      "",      "",   "",   "",      "",      "",      "",   "",   "S",   "",	   "",    ""            })
	AADD(_aRegs,{cPerg, "02", "Prefixo até:                  ", "",    "",    "mv_ch2", "C", 03, 0,  0,     "G", "",           "mv_par02", "",                "",                 "",                 "",   "",   "",                "",                "",                "",   "",   "",     "",      "",      "",   "",   "",    "",      "",      "",   "",   "",      "",      "",      "",   "",   "S",   "",	   "",    ""            })
	AADD(_aRegs,{cPerg, "03", "Título de:                    ", "",    "",    "mv_ch3", "C", 09, 0,  0,     "G", "",           "mv_par03", "",                "",                 "",                 "",   "",   "",                "",                "",                "",   "",   "",     "",      "",      "",   "",   "",    "",      "",      "",   "",   "",      "",      "",      "",   "",   "S",   "",	   "",    ""            })
	AADD(_aRegs,{cPerg, "04", "Título até:                   ", "",    "",    "mv_ch4", "C", 09, 0,  0,     "G", "",           "mv_par04", "",                "",                 "",                 "",   "",   "",                "",                "",                "",   "",   "",     "",      "",      "",   "",   "",    "",      "",      "",   "",   "",      "",      "",      "",   "",   "S",   "",	   "",    ""            })
	AADD(_aRegs,{cPerg, "05", "Banco p/ Emissão:             ", "",    "",    "mv_ch5", "C", 03, 0,  0,     "G", "",           "mv_par05", "",				  "",                 "",                 "",   "",   "",          		 "",                "",                "",   "",   "",     "",      "",      "",   "",   "",    "",      "",      "",   "",   "",      "",      "",      "",   "SEE","S",   "",	   "",    ""            })
	AADD(_aRegs,{cPerg, "06", "Agência:                      ", "",    "",    "mv_ch6", "C", 05, 0,  0,     "G", "",           "mv_par06", "",                "",                 "",                 "",   "",   "",             	 "",                "",                "",   "",   "",     "",      "",      "",   "",   "",    "",      "",      "",   "",   "",      "",      "",      "",   "",   "S",   "",	   "",    ""            })
	AADD(_aRegs,{cPerg, "07", "Conta:                        ", "",    "",    "mv_ch7", "C", 10, 0,  0,     "G", "",           "mv_par07", "",           	  "",                 "",                 "",   "",   "",    			 "",                "",                "",   "",   "",	   "",      "",      "",   "",   "",    "",      "",      "",   "",   "",      "",      "",      "",   "",   "S",   "",	   "",    ""            })
	AADD(_aRegs,{cPerg, "08", "Sub-Conta:                    ", "",    "",    "mv_ch8", "C", 03, 0,  0,     "G", "",           "mv_par08", "",                "",                 "",                 "",   "",   "",         	     "",                "",                "",   "",   "",     "",      "",      "",   "",   "",    "",      "",      "",   "",   "",      "",      "",      "",   "",   "S",   "",	   "",    ""            })
	AADD(_aRegs,{cPerg, "09", "Emissão de:                   ", "",    "",    "mv_ch9", "D", 08, 0,  0,     "G", "",           "mv_par09", "",                "",                 "",                 "",   "",   "",                "",                "",                "",   "",   "",     "",      "",      "",   "",   "",    "",      "",      "",   "",   "",      "",      "",      "",   "",   "S",   "",	   "",    ""            })
	AADD(_aRegs,{cPerg, "10", "Emissão até:                  ", "",    "",    "mv_cha", "D", 08, 0,  0,     "G", "",           "mv_par10", "",                "",                 "",                 "",   "",   "",                "",                "",                "",   "",   "",     "",      "",      "",   "",   "",    "",      "",      "",   "",   "",      "",      "",      "",   "",   "S",   "",	   "",    ""            })
	AADD(_aRegs,{cPerg, "11", "Mensagem Extra:               ", "",    "",    "mv_chb", "C", 60, 0,  0,     "G", "",           "mv_par11", "",                "",                 "",                 "",   "",   "",   	         "",                "",                "",   "",   "",     "",      "",      "",   "",   "",    "",      "",      "",   "",   "",      "",      "",      "",   "",   "S",   "",	   "",    ""            })
	AADD(_aRegs,{cPerg, "12", "Saldo 0 			             ", "",    "",    "mv_chc", "N", 1, 0,  0,      "C", "",           "mv_par12", "Sim",             "",                 "",                 "",   "",   "Nao",   			 "",                "",                "",   "",   "",     "",      "",      "",   "",   "",    "",      "",      "",   "",   "",      "",      "",      "",   "",   "S",   "",	   "",    ""            })
*/
//               ORDEM PERGUNT                       PERSPA PERENG     VARIAVL   TIPO TAM DEC PRESEL GSC  VALID             VAR01  DEF01        DEFSPA1             DEFENG1             CNT01      VAR02 DEF02             DEFSPA2             DEFENG2            CNT02 VAR03 DEF03   DEFSPA3  DEFENG3  CNT03 VAR04 DEF04  DEFSPA4  DEFENG4  CNT04 VAR05 DEF05   DEFSPA5   DEFENG5  CNT05  F3   PYME   GRPSXG   HELP   PICTURE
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
	AADD(_aRegs,{"13", "Abrir Boleto (PDF) ?          ", "",    "",    "mv_chd", "C", 08, 0,  0,     "C", "",           "mv_par13", "1=Sim",           "",                 "",                 "",   "",  "2=Não",                "",                "",                "",   "",   "",     "",      "",      "",   "",   "",    "",      "",      "",   "",   "",      "",      "",      "",   "",   "S",   "",	   "",    ""            })

	u_LFPerg(_aRegs,cPerg)
	Restarea(_aArea)
Return

Static Function _criaArqT()

	Local aCampos		:= {}

	AADD(aCampos,{"OK", "C", 02, 0}) // CAMPO DE SELE??O

	AADD(aCampos,{"STATUS", "C", 01, 0})

	aTam:=TamSX3 ("E1_FILIAL")
	AADD(aCampos,{"FILIAL",         aTam[3],aTam[1],aTam[2]})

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

	AADD(aCpos,{"Filial"	,"", GetSx3Cache("E1_FILIAL","X3_TITULO")	, GetSx3Cache("E1_FILIAL","X3_PICTURE")})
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
	cQuery := " SELECT E1_FILIAL,E1_NOMCLI,E1_PREFIXO,E1_NUM,E1_PARCELA, E1_VALOR, E1_VENCREA, E1_TIPO, E1_PORTADO,E1_LINHAD,E1_CLIENTE,E1_LOJA,E1_MOEDA,E1_FILORIG "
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
	cQuery += " E1_LINHAD = '' AND "
	cQuery += " (E1_PORTADO = '" + mv_par05 + "' OR E1_PORTADO = '' ) "
	cQuery += " ORDER BY E1_NUM,E1_PARCELA,E1_PREFIXO"

	cQuery := ChangeQuery(cQuery)

	dbUseArea( .T., "TOPCONN", TcGenQry( ,,cQuery ), cAliasTmp, .F., .T. )

	dbSelectArea("MTRB")

	Do While !(cAliasTmp)->(EoF())
		SA1->(dbSetOrder(1))
		SA1->(DbSeek(xFilial("SA1")+(cAliasTmp)->E1_CLIENTE+(cAliasTmp)->E1_LOJA))
		cUf:=iif(len(AllTrim(SA1->A1_ESTC ))>0,AllTrim(SA1->A1_ESTC),AllTrim(SA1->A1_EST))
		if cUf <> 'EX'
			nTotAbat := SomaAbat((cAliasTmp)->E1_PREFIXO, (cAliasTmp)->E1_NUM, (cAliasTmp)->E1_PARCELA, "R", (cAliasTmp)->E1_MOEDA, dDataBase, (cAliasTmp)->E1_CLIENTE, (cAliasTmp)->E1_LOJA, (cAliasTmp)->E1_FILIAL, dDataBase, (cAliasTmp)->E1_TIPO)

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
			MTRB->FILIAL	 := (cAliasTmp)->E1_FILIAL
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

User Function LFPerg(aPerg, cPerg)
	Local aArea     := GetArea()
	Local nX        := 0
	Local nY        := 0
	Local aCpoPerg  := {}
	aadd( aCpoPerg, 'X1_ORDEM'   ) // 01
	aadd( aCpoPerg, 'X1_PERGUNT' ) // 02
	aadd( aCpoPerg, 'X1_PERSPA'  ) // 03
	aadd( aCpoPerg, 'X1_PERENG'  ) // 04
	aadd( aCpoPerg, 'X1_VARIAVL' ) // 05
	aadd( aCpoPerg, 'X1_TIPO'    ) // 06
	aadd( aCpoPerg, 'X1_TAMANHO' ) // 07
	aadd( aCpoPerg, 'X1_DECIMAL' ) // 08
	aadd( aCpoPerg, 'X1_PRESEL'  ) // 09
	aadd( aCpoPerg, 'X1_GSC'     ) // 10
	aadd( aCpoPerg, 'X1_VALID'   ) // 11
	aadd( aCpoPerg, 'X1_VAR01'   ) // 12
	aadd( aCpoPerg, 'X1_DEF01'   ) // 13
	aadd( aCpoPerg, 'X1_DEFSPA1' ) // 14
	aadd( aCpoPerg, 'X1_DEFENG1' ) // 15
	aadd( aCpoPerg, 'X1_CNT01'   ) // 16
	aadd( aCpoPerg, 'X1_VAR02'   ) // 12
	aadd( aCpoPerg, 'X1_DEF02'   ) // 17
	aadd( aCpoPerg, 'X1_DEFSPA2' ) // 18
	aadd( aCpoPerg, 'X1_DEFENG2' ) // 19
	aadd( aCpoPerg, 'X1_CNT02'   ) // 16
	aadd( aCpoPerg, 'X1_VAR03'   ) // 12
	aadd( aCpoPerg, 'X1_DEF03'   ) // 20
	aadd( aCpoPerg, 'X1_DEFSPA3' ) // 21
	aadd( aCpoPerg, 'X1_DEFENG3' ) // 22
	aadd( aCpoPerg, 'X1_CNT03'   ) // 16
	aadd( aCpoPerg, 'X1_VAR04'   ) // 12
	aadd( aCpoPerg, 'X1_DEF04'   ) // 23
	aadd( aCpoPerg, 'X1_DEFSPA4' ) // 24
	aadd( aCpoPerg, 'X1_DEFENG4' ) // 25
	aadd( aCpoPerg, 'X1_CNT04'   ) // 16
	aadd( aCpoPerg, 'X1_VAR05'   ) // 12
	aadd( aCpoPerg, 'X1_DEF05'   ) // 23
	aadd( aCpoPerg, 'X1_DEFSPA5' ) // 24
	aadd( aCpoPerg, 'X1_DEFENG5' ) // 25
	aadd( aCpoPerg, 'X1_CNT05'   ) // 16
	aadd( aCpoPerg, 'X1_F3'      ) // 26
	aadd( aCpoPerg, 'X1_PYME'    ) // 27
	aadd( aCpoPerg, 'X1_GRPSXG'  ) // 28
	aadd( aCpoPerg, 'X1_HELP'    ) // 29
	aadd( aCpoPerg, 'X1_PICTURE' ) // 30
	dbSelectArea("SX1")
	dbSetOrder(1)
	For nX := 1 To Len(aPerg)
		If !dbSeek(PADR(cPerg, 10) + aPerg[nX][1])
			RecLock("SX1", .T.)
			For nY := 1 To Len(aPerg[nX])
				If aPerg[nX][nY] <> NIL .And. !Empty(aPerg[nX][nY])
					SX1->(&(aCpoPerg[nY])) := aPerg[nX][nY]
				EndIf
			Next nY
			SX1->X1_GRUPO := PADR(cPerg, 10)
			MsUnlock()
		EndIf
	Next nX
	RestArea( aArea )
Return


