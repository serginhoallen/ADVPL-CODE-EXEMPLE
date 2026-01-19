#INCLUDE "PROTHEUS.CH"                                

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma ณSO_FATURA บAutor  ณPietro Lopes - Zenvia  บ Data ณ  12/11/2019  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณInsere NF saida automatico                                        บฑฑ
ฑฑบ          ณ                                                                  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                               บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function SO_FATURA()

Local aPvlNfs		:= {}
Local cSerie		:= "RPS"
Local cAliasT		:= GetNextAlias()
Local cNumeroNFS	:= Space(06)
Local lReturn		:= .T.
Local lContTTS		:= .F.	// Controle de finalizacao de TTS

Local lMsErroAuto 	:= .F.  // indicar se MsExecAuto nao teve erros (.F.) ou deu erro (.T.)
Local lMsHelpAuto 	:= .F.  // Se .T. direciona msgs de erro para o arq de log.; .F. mostra msg na tela
Local cNumPed 		:= ''

cQuery := " SELECT C5.C5_NUM FROM SC5010 C5 "
cQuery += " INNER JOIN SC9010 C9 ON C5.C5_NUM = C9.C9_PEDIDO AND C5.C5_FILIAL=C9.C9_FILIAL "
cQuery += " WHERE C5.C5_LIBEROK='S' "
cQuery += " AND C5.D_E_L_E_T_<>'*' "
cQuery += " AND C9.D_E_L_E_T_<>'*' "
cQuery += " AND C5.C5_NOTA='' "
cQuery += " AND C5.C5_FILIAL='"+xFilial("SC5")+"' "
cQuery += " AND C5.C5_EMISSAO>='"+DTOS(date()-4)+"' "
cQuery += " GROUP BY C5.C5_NUM "
cQuery := ChangeQuery( cQuery )
dbUseArea( .T.,"TOPCONN",TcGenQry(,,cQuery),cAliasT,.F.,.T. )

While ( cAliasT )->(!EOF())
	aPvlNfs		:= {}
	cNumPed		:= (cAliasT)->C5_NUM
	DBSelectArea("SC9")
	dbSetOrder(1)  //C9_FILIAL+C9_PEDIDO+C9_ITEM+C9_SEQUEN+C9_PRODUTO
	IF dbSeek(xFilial("SC9")+cNumPed) //DOC
		While SC9->C9_PEDIDO == cNumPed 
			DBSelectArea("SC5")
			SC5->(DBSetOrder(1)) //C5_FILIAL+C5_NUM
			SC5->(DBSeek(xFilial("SC5")+cNumPed))
		
			DBSelectArea("SC6")
			SC6->(DBSetOrder(1)) //C6_FILIAL+C6_NUM+C6_ITEM+C6_PRODUTO
			SC6->(DBSeek(xFilial("SC6")+SC9->C9_PEDIDO+SC9->C9_ITEM+SC9->C9_PRODUTO))
		    	
			DBSelectArea("SE4")
			SE4->( dbSetOrder(1) ) //E4_FILIAL+E4_CODIGO
			SE4->( dbSeek(xFilial("SE4")+SC5->C5_CONDPAG) )
		
			DBSelectArea("SB1")
			SB1->( dbSetOrder(1) ) //B1_FILIAL+B1_COD
			SB1->( dbSeek(xFilial("SB1")+SC9->C9_PRODUTO) )
				    	
			DBSelectArea("SB2")
			SB2->( dbSetOrder(1) ) //B2_FILIAL+B2_COD+B2_LOCAL
			SB2->( dbSeek(xFilial("SB2")+SC9->C9_PRODUTO) )
				    
			DBSelectArea("SF4")
			SF4->( dbSetOrder(1) ) //F4_FILIAL+F4_CODIGO
			SF4->( dbSeek(xFilial("SF4")+SC6->C6_TES) )
				        
			Aadd(aPvlNfs,{; 
				SC9->C9_PEDIDO	,;
				SC9->C9_ITEM 	,;
				SC9->C9_SEQUEN 	,;
				SC9->C9_QTDLIB 	,;
				SC6->C6_VALOR  	,;
				SC9->C9_PRODUTO	,;
				.f.            	,;
				SC9->(RecNo()) 	,;
				SC5->(RecNo()) 	,;
				SC6->(RecNo()) 	,;
				SE4->(RecNo()) 	,;
				SB1->(RecNo()) 	,;
				SB2->(RecNo()) 	,;
				SF4->(RecNo()) 	})
				            
			dbSelectArea("SC9")
			SC9->(DBSkip())
		EndDo
	ENDIF
 	
 	// VERIFICA NOVAMENTE O VETOR aPvlNfs
	/*IF LEN(aPvlNfs)==0
		ApMsgInfo(Substr(cUsuario,7,7)+CHR(10)+CHR(13)+"Houve falha em liberar o Pedido de Venda "+cNumPed+" para gera็ใo da NF de Saํda.."+CHR(10)+CHR(13)+"Favor entrar em contato com a T.I.","Informa็ใo")
		Return .F.
	ENDIF
	*/
	
	If LEN(aPvlNfs)>0
		cNumeroNFS	:= Tabela("01","RPS")//VERIFICAR
		MSGRUN(oemtoansi("    Gerando NF de Saํda "+cNumeroNFS+" para pedido "+Alltrim(cNumPed)+"..."),"",{|| inkey(1)})
		
		MaPvlNfs( aPvlNfs, cSerie , .F.     , .F.     , .F.      , .F.     , .F.    , 0      , 0          , .T.   , .F., ""    ,       )
	EndIf
	
	( cAliasT )->( dbSkip() )
EndDo	
	( cAliasT )->( dbCloseArea() )
	
Return(lReturn)