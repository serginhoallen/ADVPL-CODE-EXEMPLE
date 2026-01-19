#include "rwmake.ch"
#include "Totvs.ch"
#include "Protheus.ch"
#include "topconn.ch"
#INCLUDE "MATA410.CH"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED418    บAutor  ณWillian Wamser Rosa    บ Data ณ  15/06/21 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณFonte criado para excluํr os resํduos dos itens dos pedidos บฑฑ
ฑฑบ          ณencontrados no sistema.                                     บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function VED418()
	***********************
	Local cPerg:="VED418"
    Local nQtdReg:=0

	Aviso("Elimina็ใo de resํduos","ATENวรO: Essa rotina tem como objetivo EXCLUIR os resํduos encontrados nos pedidos do sistema conforme os parโmetros filtrados.",{"Ok"})

	fAjusteSx1(cPerg)

	If Pergunte(cPerg,.T.)
		If(Aviso("Elimina็ใo de resํduos","Deseja realmente excluํr os resํduos dos pedidos selecionados nos parโmetros?",{"Sim","Nao"})=1) 
			MsgRun("Aguarde, excluํndo os resํduos dos pedidos selecionados..",,{||nQtdReg:=fProcessa()})
			Aviso("Elimina็ใo de resํduos","Foram excluํdos os resํduos de "+cValToChar(nQtdReg)+" pedidos.",{"Ok"})
		Else
			Aviso("Elimina็ใo de resํduos","Opera็ใo abortada.",{"Ok"})
		EndIf

	EndIF

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED418    บAutor  ณWillian Wamser Rosa    บ Data ณ  15/06/21 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณFonte criado para obter os itens de pedidos que tem resํduosบฑฑ
ฑฑบ          ณ e chama a fun็ใo que excluํ os residuos.                   บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fProcessa()

	Local cQuery:=""
    Local lContinua:=.T.
    Local i:=0
	
    Private ALTERA:=.T.

	cQuery+=" SELECT "
	cQuery+=" 	C6.C6_NUM, "
	cQuery+=" 	C5.R_E_C_N_O_ RECNO "
	cQuery+=" FROM "
	cQuery+=" 	"+RetSqlName("SC6")+" C6 "
	cQuery+=" 		INNER JOIN "+RetSqlName("SB1")+" B1 ON "
	cQuery+=" 			B1.B1_COD=C6.C6_PRODUTO AND B1.B1_FILIAL='"+xFilial("SB1")+"' AND B1.D_E_L_E_T_<>'*' "
	cQuery+=" 		INNER JOIN "+RetSqlName("SC5")+" C5 ON "
	cQuery+=" 			C5.C5_NUM=C6.C6_NUM AND C5.C5_FILIAL='"+xFilial("SC5")+"' AND C5.D_E_L_E_T_<>'*' "
	cQuery+=" WHERE "
	cQuery+=" 	C6.C6_FILIAL = '"+xFilial("SC6")+"' "
	cQuery+=" 	AND C6.C6_NUM >= '"+MV_PAR01+"' "
	cQuery+=" 	AND C6.C6_NUM <= '"+MV_PAR02+"' "
	cQuery+=" 	AND C6.C6_PRODUTO >= '"+MV_PAR03+"' "
	cQuery+=" 	AND C6.C6_PRODUTO <= '"+MV_PAR04+"' "
	cQuery+=" 	AND C6.C6_ENTREG BETWEEN '"+DTOS(MV_PAR05)+"' AND '"+DTOS(MV_PAR06)+"' "
	cQuery+=" 	AND C6.C6_BLQ <> 'R ' "
	cQuery+=" 	AND C6.C6_BLQ <> 'S ' "
	cQuery+=" 	AND (C6.C6_QTDVEN - C6.C6_QTDENT) > 0 "
	cQuery+=" 	AND C6.C6_RESERVA = '      ' "
	cQuery+=" 	AND 1 = 1 "
	cQuery+=" 	AND C6.C6_NUM<>'C' "
	cQuery+=" 	AND C6.D_E_L_E_T_<>'*' "

	cQuery+="	AND "+U_MTA500QRY()

    cQuery+=" GROUP BY  "
    cQuery+="   C6.C6_NUM,  "
    cQuery+="   C5.R_E_C_N_O_  "
	cQuery+=" ORDER BY  "
	cQuery+="   CAST(C6.C6_NUM AS INTEGER) "

	If Select("QRY") > 0
		dbSelectARea("QRY")
		dbCloseArea()
	Endif

	cQuery := ChangeQuery(cQuery)
	TCQUERY cQuery NEW ALIAS "QRY"

    if(QRY->(!Eof()))
        While QRY->(!Eof() .and. lContinua)

            DBSelectArea("SC5")
            DbSeek(xFilial("SC5")+QRY->C6_NUM)
            lContinua:=fExcResidu("SC5",QRY->RECNO,2)

            QRY->(dbSkip())
            i+=1

        EndDo
    Else
        Aviso("Elimina็ใo de resํduos","Nใo foram encontrado itens de pedidos com resํduos. Por favor, verifique.",{"Ok"})
    EndIf

Return i

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED418    บAutor  ณWillian Wamser Rosa    บ Data ณ  15/06/21 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณFonte criado com base na fun็ใo Ma410Resid do fonte MATN410 บฑฑ
ฑฑบ          ณpara excluํr os resํduos dos itens dos pedidos repassados   บฑฑ
ฑฑบ          ณvia parโmetro.                                              บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fExcResidu(cAlias,nReg,nOpc)

	Local aArea    := GetArea()
	Local lValido  := .F.
	Local lContinua:= .T.
	Local lMt410Ace := Existblock("MT410ACE")
	Local lIntTMK  := .T.
	Local nTotElim := 0 //Indica se ้ eliminacao total do Pedido

	If SoftLock(cAlias)

		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณ Ponto de entrada para validar acesso do usuario na funcao ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		If lMt410Ace
			lContinua := Execblock("MT410ACE",.F.,.F.,{nOpc})
		Endif

		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//| Se o Pedido foi originado no SIGALOJA E-COMMERCE Nao elimina resํduo    |
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		If lContinua .AND. !Empty(SC5->C5_PEDECOM) .AND. (Type("l410Auto") == "U" .OR. !l410Auto)

			MsgAlert("Este Pedido foi gerado atrav้s do m๓dulo de Controle de Lojas  - e-commerce, e  nใo poderแ ter elimina็ใo de resํduo.")//STR0320"Este Pedido foi gerado atrav้s do m๓dulo de Controle de Lojas  - e-commerce, e  nใo poderแ ter elimina็ใo de resํduo."
			lContinua := .F.
		EndIf
        
        //if(a410Visual(cAlias,nReg,nOpc)==1
		If ExistBlock("M410VRES")
			lContinua := ExecBlock("M410VRES",.F.,.F.)
		EndIf
		If lContinua
			Begin Transaction
				//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
				//ณ Eliminacao de residuo                                ณ
				//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
				dbSelectArea("SC6")
				SC6->(dbSetOrder(1))
				SC6->(MsSeek(xFilial("SC6")+SC5->C5_NUM))

				While ( !Eof() .And. SC6->C6_FILIAL == xFilial("SC6") .And. SC6->C6_NUM	== SC5->C5_NUM )
					lValido  := .T.
					If lValido .And. !Empty(SC5->C5_PEDEXP) .And. SuperGetMv("MV_EECFAT") // Integracao SIGAEEC
						lValido := EECZeraSaldo(,SC5->C5_PEDEXP,,.T.,SC5->C5_NUM)
					EndIf
					If lValido .And. (SC6->C6_QTDVEN - SC6->C6_QTDENT) > 0
						Pergunte("MTA500",.F.)
						MaResDoFat(,.T.,.F.,,MV_PAR12 == 1,MV_PAR13 == 1)
						Pergunte("VED418",.F.)
					EndIf

					nTotElim += (SC6->C6_QTDEMP + SC6->C6_QTDENT)

					//Verifica se o pedido foi gerado pelo Televendas.
					lIntTMK := IIF(lIntTMK,!Empty(SC6->C6_PEDCLI) .And. "TMK" $ upper(SC6->C6_PEDCLI),lIntTMK)
					dbSelectArea("SC6")
					dbSkip()
				EndDo
				SC6->(MaLiberOk({SC5->C5_NUM},.T.))
				//Se o pedido for eliminado por completo, serแ feito o cancelamento do atendimento do Televendas.
				If lIntTMK .AND. SC5->C5_LIBEROK == "S" .And. "X" $ SC5->C5_NOTA
					TkAtuTlv(SC5->C5_NUM,4)
				EndIf

				//Verifica se o pedido faz parte de integracao
				//e nao possui nenhum faturamento e manda o evento
				//de exclusao.
				If FindFunction('GETROTINTEG') .And. FWHasEAI("MATA410",.T.,,.T.) .AND. nTotElim == 0
					FwIntegDef( 'MATA410' )
				EndIf

			End Transaction
		EndIf
	EndIf

	RestArea(aArea)

Return lContinua

Static Function fAjusteSx1(cPerg)
	**********************************

	U_XPutSx1(cPerg,"01","Pedido Inicial"	 	,"","","mv_ch1","C",6,0,1,"G","","SC5","","","mv_par01","","","","","","","","","","","","","","","","",{"Pedido Inicial"},{""},{""})
	U_XPutSx1(cPerg,"02","Pedido Final"  		,"","","mv_ch2","C",6,0,1,"G","","SC5","","","mv_par02","","","","","","","","","","","","","","","","",{"Pedido Final"},{""},{""})
	U_XPutSx1(cPerg,"03","Produto Inicial"	 	,"","","mv_ch3","C",15,0,1,"G","","SB1","","","mv_par03","","","","","","","","","","","","","","","","",{"Produto Inicial"},{""},{""})
	U_XPutSx1(cPerg,"04","Produto Final"  		,"","","mv_ch4","C",15,0,1,"G","","SB1","","","mv_par04","","","","","","","","","","","","","","","","",{"Produto Final"},{""},{""})
	U_XPutSx1(cPerg,"05","Dt. Entrega Inicial"	 	,"","","mv_ch5","D",8,0,1,"G","","","","","mv_par05","","","","","","","","","","","","","","","","",{"Dt. Entrega Inicial"},{""},{""})
	U_XPutSx1(cPerg,"06","Dt. Entrega Final"  	,"","","mv_ch6","D",8,0,1,"G","","","","","mv_par06","","","","","","","","","","","","","","","","",{"Dt. Entrega Final"},{""},{""})

Return
