#Include "topconn.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  QNCVLDNC    บAutor  Willian Wamser    บ Data ณ  11/04/22  	  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Ponto de Entrada para executar a็๕es e/ou validar a        บฑฑ
ฑฑบDesc.     ณ grava็ใo da FNC (Ficha de nใo-conformidades).              บฑฑ
ฑฑบDesc.     ณ Ponto de Chamada:na valida็ใo da grava็ใo da FNC           บฑฑ
ฑฑบDesc.     ณ (Ficha de nใo-conformidades).                              บฑฑ
ฑฑบFonte: QNCA040.PRW													  ฐฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function QNCVLDNC ()

    lRetorno:=.T.

    If(ALTERA)
        If(M->QI2_STATUS=='5' .or. M->QI2_STATUS=='4' .or. M->QI2_STATUS=='3') //Cancelada ou nใo procede ou procede.
        
            If(fFNCAptAbr(M->QI2_FNC))
                
                Aviso("FNC"," Nใo ้ possivel alterar a situa็ใo da ficha para 'Procede','Nใo Procede' ou 'Cancelada' quando existe um apontamento em andamento. Por favor, finalize o apontamento na tela 'Apontamento de FNC'.",{"Ok"})
                lRetorno:=.F.

            EndIf
        EndIf
    EndIf

Return lRetorno

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  fFNCAptAbr  บAutor  Willian Wamser    บ Data ณ  11/04/22  	  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo que retorna um valor l๓gico dizendo se a FNC tem    บฑฑ
ฑฑบDesc.     ณ apontamento iniciado na tabela Z50010.                     บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fFNCAptAbr(cFnc)
    
    Local cQuery:=""
    Local lRetorno:=.F.
    
    cQuery+=" SELECT "
    cQuery+="     R_E_C_N_O_ "
    cQuery+=" FROM "
    cQuery+="     "+RetSqlName("Z50")+" "
    cQuery+=" WHERE "
    cQuery+="     D_E_L_E_T_<>'*' "
    cQuery+="     AND "
    cQuery+="     Z50_FILIAL='"+xFilial("Z50")+"' "
    cQuery+="     AND "
    cQuery+="     Z50_CODFNC='"+cFnc+"' "
    cQuery+="     AND "
    cQuery+="     Z50_DTINI <>'' AND Z50_HRINI <>'' "
    cQuery+="     AND "
    cQuery+="     Z50_DTFIM ='' AND Z50_HRFIM ='' AND Z50_TEMPO='00:00:00' AND Z50_TEMPOD=0 AND Z50_VALOR=0 "

    If Select("QRYZ503") <> 0
		QRYZ503->(dbCloseArea())
	End

	cQuery := ChangeQuery(cQuery)
	TCQUERY cQuery NEW ALIAS "QRYZ503"

	lRetorno:=(QRYZ503->(!Eof()))
    
    

Return  lRetorno
