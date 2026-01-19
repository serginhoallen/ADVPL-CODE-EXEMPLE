#INCLUDE "PROTHEUS.CH"
#INCLUDE "TOPCONN.CH"

User Function SULW007()

	Local oDlg
	Local aHead1   := {}
	Local aObjects := {}
	Local aCols1   := {}
	Local cQuery   := ""
	Local cAlias   := ""
	Local nLin     := 0
	Local nOption  := 0
	Local aAlter   := {}
	Local cPerg    := "SULW007"
	Local aSize    := MsAdvSize()
	Local cCodServ := '001' // Código do serviço de conferência de separação
	Local cCodTare := '003' // Código da tarefa de conferência de separação
	Local cCodAtiv := '022' // Código da atividade de conferência de separação
	Local cSttExec := SuperGetMV('MV_RFSTEXE', .F., '1') //-- DB_STATUS indincando Atividade Executada
	Local cSttProb := SuperGetMV('MV_RFSTPRO', .F., '2') //-- DB_STATUS indincando Atividade com Problemas
	Local cSttInte := SuperGetMV('MV_RFSTINT', .F., '3') //-- DB_STATUS indincando Atividade Interrompida (Em Execução)
	Local cSttAExe := SuperGetMV('MV_RFSTAEX', .F., '4') //-- DB_STATUS indincando Atividade A Executar

	Private oBrw
/*
	If !Pergunte(cPerg,.T.)
		Return
	EndIf
*/
	AAdd( aObjects, { 100, 100, .t., .t. } )
	aInfo := { aSize[ 1 ], aSize[ 2 ], aSize[ 3 ], aSize[ 4 ], 3, 3 }
	aPosObj := MsObjSize( aInfo, aObjects )
	aHead1 := MontHead()

	cQuery := "SELECT C5_NUM, C5_CLIENTE, C5_LOJACLI, R_E_C_N_O_"
	cQuery += " FROM "+ RetSqlName('SC5') +" SC5"
	cQuery += " WHERE C5_FILIAL  = '"+ xFilial("SC5") +"'"
	cQuery += " AND ( SELECT COUNT (*) "
	cQuery += "        FROM "+ RetSqlName("SDB") +" SDBD "
	cQuery += "        WHERE SDBD.DB_FILIAL  = SC5.C5_FILIAL "
	cQuery += "          AND SDBD.DB_DOC     = SC5.C5_NUM "
	cQuery += "          AND ( SDBD.DB_STATUS = '"+ cSttProb +"' "
	cQuery += "             OR SDBD.DB_STATUS = '"+ cSttInte +"' "
	cQuery += "             OR SDBD.DB_STATUS = '"+ cSttAExe +"' ) "
	cQuery += "          AND SDBD.D_E_L_E_T_  = ' ' AND SDBD.DB_ESTORNO = ' ') = 0 "
	cQuery += " AND ( SELECT COUNT (*) "
	cQuery += "        FROM "+ RetSqlName("SDB") +" SDBD "
	cQuery += "        WHERE SDBD.DB_FILIAL  = SC5.C5_FILIAL "
	cQuery += "          AND SDBD.DB_DOC     = SC5.C5_NUM "
	cQuery += "          AND SDBD.DB_SERVIC  = '"+ cCodServ +"' "
	cQuery += "          AND SDBD.DB_TAREFA  = '"+ cCodTare +"' "
	cQuery += "          AND SDBD.DB_ATIVID  = '"+ cCodAtiv +"' "
	cQuery += "          AND SDBD.D_E_L_E_T_  = ' ' AND SDBD.DB_ESTORNO = ' ') > 0 "
	cQuery += " AND SC5.D_E_L_E_T_ = ' ' "
	cQuery += " AND C5_NUM     BETWEEN '"+ MV_PAR01 +"' AND '"+ MV_PAR02 +"' "
	cQuery += " AND C5_EMISSAO BETWEEN '"+ DTOS(MV_PAR03) +"' AND '"+ DTOS(MV_PAR04) +"' "
	cQuery += " AND C5_CLIENTE BETWEEN '"+ MV_PAR05 +"' AND '"+ MV_PAR06 +"' "
	cQuery += " AND C5_LOJA    BETWEEN '"+ MV_PAR07 +"' AND '"+ MV_PAR08 +"' "

	TCQuery cQuery New Alias ( cAlias := GetNextAlias() )

	While !(cAlias)->( Eof() )

		aAdd( aCols1, Array(10) )
		nLin := Len( aCols1 )

		aCols1[nLin][01] := (cAlias)->DB_DOC
		aCols1[nLin][02] := (cAlias)->DB_CLIFOR
		aCols1[nLin][03] := (cAlias)->DB_LOJA
		aCols1[nLin][04] := Posicione("SA1",1,xFilial("SA1")+(cAlias)->DB_CLIFOR+(cAlias)->DB_LOJA,"A1_NREDUZ")
		aCols1[nLin][05] := (cAlias)->R_E_C_N_O_
		aCols1[nLin][06] := .F.

		(cAlias)->( dbSkip() )
	End

	(cAlias)->( DbCloseArea() )

	DEFINE MSDIALOG oDlg TITLE "Geração de Nota Fiscal" From aSize[7],0 to aSize[6],aSize[5] of oMainWnd PIXEL
		oBrw := MsNewGetDados():New(aPosObj[1,1],aPosObj[1,2],aPosObj[1,3],aPosObj[1,4],3,'AllwaysTrue()','AllwaysTrue()','',aAlter,0,Len(aCols1),'AllwaysTrue()','','',oDlg,aHead1,aCols1 )
		oDlg:lMaximized := .T.
	ACTIVATE MSDIALOG oDlg On INIT CriaBut( oDlg, {||Iif(oBrw:TudoOK(),(nOption:=1,oDlg:End()),nOption:=0)}, {||nOption:=0,oDlg:End() } )

	If nOption == 1

		For nLin := 1 To Len(oBrw:aCols)
			If !Empty( oBrw:aCols[nLin,1] )

			EndIf
		Next

	EndIf

Return

Static Function MontHead()

	Local aHead := {}

	/*------------------------------------------*\
	| Estrutura do array com o cabeçalho da Grid |
	|--------------------------------------------|
	|   aHead[01] - X3_TITULO  | Título          |
	|   aHead[02] - X3_CAMPO   | Campo           |
	|   aHead[03] - X3_PICTURE | Picture         |
	|   aHead[04] - X3_TAMANHO | Tamanho         |
	|   aHead[05] - X3_DECIMAL | Decimal         |
	|   aHead[06] - X3_VALID   | Validação       |
	|   aHead[07] - X3_USADO   | Usado           |
	|   aHead[08] - X3_TIPO    | Tipo            |
	|   aHead[09] - X3_F3      | F3              |
	|   aHead[10] - X3_CONTEXT | Contexto (R,V)  |
	|   aHead[11] - X3_CBOX    | Combobox        |
	|   aHead[12] - X3_RELACAO | Inicial. Padrao |
	|   aHead[13] - X3_WHEN    | Habilita edicao |
	|   aHead[14] - X3_VISUAL  | Alteravel (A,V) |
	|   aHead[15] - X3_VLDUSER | Valid de User   |
	|   aHead[16] - X3_PICTVAR | Picture         |
	|   aHead[17] - X3_OBRIGAT | Obrigatorio     |
	\*------------------------------------------*/

	aAdd( aHead, {"Pedido" ,"DB_DOC"   ,"@!",06,0,"",,"C"})
	aAdd( aHead, {"Cliente","DB_CLIFOR","@!",06,0,"",,"C"})
	aAdd( aHead, {"Loja"   ,"DB_LOJA"  ,"@!",04,0,"",,"C"})
	aAdd( aHead, {"Nome"   ,"DB_NOME"  ,"@!",30,0,"",,"C"})

Return( aHead )

//---------------------------------------
// Cria opções no menu Ações Relacionadas
//---------------------------------------
Static Function CriaBut( oDlg, bOk, bCancel )

	Local aButtons := {}
	Local bOk1     := bOk
	Local bCancel1 := bCancel

	aAdd( aButtons, { "S4WB004N", { || VerC3Doc() } , "&Ver Docum." , "Ver Pedido"  } )

Return( EnchoiceBar( oDlg, bOk1, bCancel1,, aButtons ) )