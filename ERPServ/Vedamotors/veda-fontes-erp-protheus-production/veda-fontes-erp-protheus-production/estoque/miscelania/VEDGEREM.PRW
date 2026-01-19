#include 'protheus.ch'
#include 'parmtype.ch'
#include 'TopConn.ch'

/*/{Protheus.doc} VEDB330
//Rotina para produção por inventário
@author Fabricio Cargnin
@since 02/10/2019
@version 1.0
@return ${return}, ${return_description}
@type functionadmin	
/*/ 
User Function VEDGEREM()
	***********************
	Local cTextoPad := "Este programa tem como objetivo gerar movimentações de requisições conforme a estrutura "+chr(13)+chr(10)+" de produto (materiais não requsitados) EM 2019-09" + Chr(10) + Chr(13)+ Chr(10) + Chr(13)
	oMainWnd:ReadClientCoords()
	oDlgInvent := MSDialog():New(050,100,300,630,OemToAnsi("Movimentação de Requisição EMBALAGEM 2019-09"),,,.F.,,,,,oMainWnd,.T.,,,.F.)

	oPnlTela := TPanel():New(1,1,cTextoPad,oDlgInvent,,.T.,.F.,,,1,1,,)
	oPnlTela:Align := CONTROL_ALIGN_ALLCLIENT

	oPnlBottom := TPanel():New(1,1,,oPnlTela,,.T.,.T.,,,20,20,,)
	oPnlBottom:Align := CONTROL_ALIGN_BOTTOM

	oPnlClient := TPanel():New(1,1,cTextoPad,oPnlTela,,.T.,.F.,,,1,1,,)
	oPnlClient:Align := CONTROL_ALIGN_ALLCLIENT

	TButton():New(07,115,"Processar Requisições"   ,oPnlBottom,{|| fProcReq()},80,12,,,,.T.)
	TButton():New(07,215,"Fechar"   ,oPnlBottom,{|| oDlgInvent:End()},30,12,,,,.T.)

	Activate MSDialog oDlgInvent Centered

return

Static Function fProcReq()
**************************
Local cPerg:="VEDGEREM"

fAjusSX1(cPerg)

If Pergunte(cPerg,.T.)
	MsgRun("Aguarde, processando baixa das requisições de EMBALAGEM EM 2020-01...",,{|| fProcessa()})
Endif	



Static Function fProcessa()
***************************

	Local lRet := .T.
	Local i
	Local cPerg   := "VEDGEREM"
	Local cQuery := ""
	Local cQueryA := ""
	Local cQueryB := ""
	Local cQueryG := ""
	Local cQueryO := ""
	Local nFator:=1000000
	Local cTMReq := "601"
	Local cLocReq:=""
	Local cLocProp:=GetMV("MV_LOCPROC")
	Local aPropor:={}


		cQuery += " SELECT D3_COD, D3_OP, D3_NUMSEQ, D3_QUANT, D3_EMISSAO, C2_QUANT , SD3010.R_E_C_N_O_  D3REG FROM SD3010 (NOLOCK), SB1010 (NOLOCK),  SC2010 (NOLOCK) "
		cQuery += " WHERE 		D3_FILIAL='01' AND D3_EMISSAO BETWEEN '20200101' AND '20200131' AND D3_ESTORNO<>'S' AND " 
		cQuery += " 		SD3010.D_E_L_E_T_<>'*'  AND	B1_FILIAL=' ' AND B1_COD=D3_COD AND SB1010.D_E_L_E_T_<>'*' AND 	D3_OP<>' ' AND D3_CF='PR0' AND "
		cQuery += " 		C2_FILIAL=D3_FILIAL AND C2_NUM=SUBSTRING(D3_OP,1,6) AND C2_ITEM=SUBSTRING(D3_OP,7,2) AND C2_SEQUEN=SUBSTRING(D3_OP,9,3) AND "  
		cQuery += " 		SC2010.D_E_L_E_T_<>'*' " 
///		cQuery += " 		AND D3_OP='43969001001' " 
		cQuery += " 		AND D3_CP0305<>1 " 
		cQuery += " 		ORDER BY D3_COD, D3_OP "

		if Select("QRY") <> 0
			QRY->(dbCloseArea())
		Endif

		TCQuery (cQuery) Alias "QRY" New

		TCSetField("QRY","D3_EMISSAO","D",08,00)
		
///		Begin Transaction 

		While QRY->(!Eof())
		
			cProduto:=QRY->D3_COD
			aReq:=fGetEstrut(cProduto, nFator)
///			aReq:=fExplode(cProduto, 1000)


				While QRY->(!Eof()) .and. cProduto==QRY->D3_COD
					
					If len(aReq)>0

						SC2->(DBSeek(xFilial("SC2")+QRY->D3_OP))
						
						dDatEnc:=SC2->C2_DATRF
						
						If !Empty(dDatEnc)
							RecLock("SC2",.F.)
							SC2->C2_DATRF := CTOD(" ")
							SC2->(MsUnLock())
						Endif
	
						For i:=1 to len(aReq)
							
							SB2->(DBSetOrder(1))
							If !SB2->(DBSeek(xFilial("SB2")+aReq[i][1]+cLocProp))
								CriaSB2(aReq[i][1],cLocProp)
							Endif
							
							aDados := {}
							aAdd(aDados, {"D3_FILIAL" , xFilial("SD3")      , Nil  })
							aAdd(aDados, {"D3_TM"     , cTMReq              , Nil  })
							aAdd(aDados, {"D3_OP"     , QRY->D3_OP          , Nil  })
							aAdd(aDados, {"D3_EMISSAO", QRY->D3_EMISSAO		, Nil  })
							aAdd(aDados, {"D3_COD"    , aReq[i][1]			, Nil  })
							aAdd(aDados, {"D3_LOCAL"  , cLocProp	      ,  ".T."  })
							aAdd(aDados, {"D3_QUANT"  , QRY->D3_QUANT*(aReq[i][2]/nFator)        , Nil  })
		
							lMsErroAuto := .F.
							lMostraErro := .T.
		
							// Efetuando a inclusão da requisicao
							msExecAuto({|x,y| Mata240(x,y)},aDados,3)
		
							If !lMsErroAuto
								RecLock("SD3",.F.)
								SD3->D3_NUMSEQ := QRY->D3_NUMSEQ
								SD3->(MsUnLock())
							Else
								DisarmTransaction()
								MostraErro()
								Alert("Erro na proporcionalização do produto "+QRY->D3_COD)
								Return
							Endif
						
						Next i
	
						
						If !Empty(dDatEnc)
							SC2->(DBSeek(xFilial("SC2")+QRY->D3_OP))
							RecLock("SC2",.F.)
							SC2->C2_DATRF := dDatEnc
							SC2->(MsUnLock())
						Endif
						
					Endif
					
					cQueryUPD:=" UPDATE SD3010 SET D3_CP0305=1 WHERE R_E_C_N_O_= "+STR(QRY->D3REG)
					
					nStatus := 	TCSQLExec(cQueryUPD)

					If (nStatus < 0)
						Aviso("Inconsistência","Erro ao processar  :" + TCSQLError(),{"Voltar"})
					    Return
					Endif
					
					QRY->(DBSkip())
					
				End
		
		End

///		End Transaction
	
		Alert("Requisições geradas com sucesso!!!!")
	
	Return lRet


Return

Static function fAjusSX1(cPerg)
*******************************
Local aArea := GetArea()

U_XPutSx1(cPerg,"01","Dt.Final do Processamento"		,"","","mv_ch1","D",08,0,1,"G","",""	,"","","mv_par01","","","","","","","","","","","","","","","","",{"Informe a Data final para processamento (Mesma data final do custo médio)"},{""},{""})
U_XPutSx1(cPerg,"02","Produto De     	"				,"","","mv_ch2","C",15,0,1,"G","","SB1"	,"","","mv_par02","","","","","","","","","","","","","","","","",{"Informe o centro de custo dos recursos Inicial"},{""},{""})
U_XPutSx1(cPerg,"03","Produto Ate    	"				,"","","mv_ch3","C",15,0,1,"G","","SB1"	,"","","mv_par03","","","","","","","","","","","","","","","","",{"Informe o centro de custo dos recursos Final"},{""},{""})

RestArea(aArea)

Return


/*
Static function fExplodeZ(cProduto, nQuant)
	**************************************
	Local i
	Local aEstrutura:= {}
	Local aArea 	:= GetArea()
	Local aAreaSB1 	:= SB1->(GetArea())
	Local cRevPai	:= ""
	Local cRevComp	:= ""
	Local aExplodiu :={}
	Private nEstru 	:= 0
	aEstrutura := Estrut(cProduto, nQuant)  /// aEstrutura[i][3]=Componente   , aEstrutura[i][4] Quantidade

	For i:=1 to len(aEstrutura)

		SB1->(dbSetOrder(1))
		SB1->(dbSeek(xFilial("SB1") + aEstrutura[i][2] ))
		cRevPai:=SB1->B1_REVATU

		SB1->(dbSeek(xFilial("SB1") + aEstrutura[i][3]))
		
		SG1->(dbSetOrder(2))
		SG1->(dbGoTo(aEstrutura[i][8]))
		cRevComp := SG1->G1_REVFIM
		
		if (cRevComp >= cRevPai)
			if ( SB1->B1_TIPO == "XE") .and.aEstrutura[i][4]>0
				aadd(aExplodiu,{aEstrutura[i][3], aEstrutura[i][4], SB1->B1_DESC})
			Endif
		Endif
	Next i

	RestArea(aAreaSB1)
	RestArea(aArea)

Return  aExplodiu

*/

Static Function fGetEstrut(cServico, nQuantidade)
	Local aEstrut := {}
	Local aEmb	:={}
	Private aExplodiu   := {}
	
	SB1->(dbSetOrder(1))
	if(SB1->(dbSeek(xFilial("SB1") + cServico)))
		SG1->(dbSetOrder(1))
		if SG1->(dbSeek(xFilial("SG1") + cServico))
			cProd := SG1->G1_COD
			fExplode(cProd, nQuantidade)
			aEstrut := aExplodiu
		endif
	Endif

	For i:=1 to len(aEstrut)

		SB1->(dbSetOrder(1))
		SB1->(dbSeek(xFilial("SB1") + aEstrut[i][1] ))
		
			if ( SB1->B1_TIPO == "XE").and. SB1->B1_EMPENHA="N" .and.aEstrut[i][2]>0 .and. SB1->B1_FANTASM<>'S'
				aadd(aEmb,{aEstrut[i][1], aEstrut[i][2], SB1->B1_DESC})
			Endif
	Next i
	


Return aEmb


Static function fExplode(cProduto, nQuant)
	**************************************
	Local i
	Local aEstrutura:= {}
	Local aArea 	:= GetArea()
	Local aAreaSB1 	:= SB1->(GetArea())
	Local cRevPai	:= ""
	Local cRevComp	:= ""
	Private nEstru 	:= 0
	aEstrutura := Estrut(cProduto, nQuant,.T.)  ///  aEstrutura[i][2]=Pai  , aEstrutura[i][3]=Componente   , aEstrutura[i][4] Quantidade , aEstrutura[i][8] = RECNO SG1

	SB1->(dbSetOrder(1))
	SB1->(dbSeek(xFilial("SB1") + cProduto))
	cRevPai:=SB1->B1_REVATU
		
	For i:=1 to len(aEstrutura)
		
		If aEstrutura[i][1]==1
			SB1->(dbSetOrder(1))
			SB1->(dbSeek(xFilial("SB1") + aEstrutura[i][3]))
			
			SG1->(dbSetOrder(2))
			SG1->(dbGoTo(aEstrutura[i][8]))
			cRevComp := SG1->G1_REVFIM
			
			if (cRevComp >= cRevPai)
				If ( SB1->B1_TIPO='XE'.AND. SB1->B1_FANTASM<>"S" ) .or.  aEstrutura[i][2]==Padr("MA009T",15)
					aadd(aExplodiu,{aEstrutura[i][3], aEstrutura[i][4], SB1->B1_DESC})
				Endif
				SG1->(dbSetOrder(1))
				if SB1->B1_FANTASM == 'S' .and. SG1->(dbSeek(xFilial("SG1") + aEstrutura[i][3]))
					fExplode(aEstrutura[i][3], aEstrutura[i][4])
				Endif
			Endif
		Endif
	Next i

	RestArea(aAreaSB1)
	RestArea(aArea)

Return 


User Function GEREMPEM()
	***********************
	Local cTextoPad := "Este programa tem como objetivo gerar os empenhos de embalagem conforme a estrutura "+chr(13)+chr(10)+" de produto (materiais não requsitados)" + Chr(10) + Chr(13)+ Chr(10) + Chr(13)
	oMainWnd:ReadClientCoords()
	oDlgInvent := MSDialog():New(050,100,300,630,OemToAnsi("Movimentação de Empenho de EMBALAGEM 2020 - JULHO-2020 "),,,.F.,,,,,oMainWnd,.T.,,,.F.)

	oPnlTela := TPanel():New(1,1,cTextoPad,oDlgInvent,,.T.,.F.,,,1,1,,)
	oPnlTela:Align := CONTROL_ALIGN_ALLCLIENT

	oPnlBottom := TPanel():New(1,1,,oPnlTela,,.T.,.T.,,,20,20,,)
	oPnlBottom:Align := CONTROL_ALIGN_BOTTOM

	oPnlClient := TPanel():New(1,1,cTextoPad,oPnlTela,,.T.,.F.,,,1,1,,)
	oPnlClient:Align := CONTROL_ALIGN_ALLCLIENT

	TButton():New(07,115,"Processar Empenhos"   ,oPnlBottom,{|| MsgRun("Aguarde, processando Empenhos de EMBALAGENS...",,{|| fProcEmp()})},80,12,,,,.T.)
	TButton():New(07,215,"Fechar"   ,oPnlBottom,{|| oDlgInvent:End()},30,12,,,,.T.)

	Activate MSDialog oDlgInvent Centered

return

Static Function fProcEmp()
**************************
	Local lRet := .T.
	Local i
	Local cQuery := ""
	Local cQueryA := ""
	Local cQueryB := ""
	Local cQueryG := ""
	Local cQueryO := ""
	Local nFator:=1000000
	Local cTMReq := "601"
	Local cLocReq:=""
	Local cLocProp:=GetMV("MV_LOCPROC")
	Local aPropor:={}
	Local cProduto:=""
	Local aEmp := {} 
	Local nOpc := 3 // inclusao 
	Local dData
		cQuery += " SELECT DISTINCT C2_NUM, C2_ITEM, C2_SEQUEN, C2_PRODUTO, C2_QUANT, C2_QUJE, C2_EMISSAO FROM SC2010 (NOLOCK) "
		cQuery += " WHERE 	 "
		cQuery += " 		C2_FILIAL='01' AND C2_EMISSAO>'20200101' AND ( C2_DATRF=' ' OR C2_DATRF>='20200700') AND "  
		cQuery += " 		SC2010.D_E_L_E_T_<>'*'    " 
///		cQuery += "         AND C2_NUM+C2_ITEM+C2_SEQUEN IN ('46469801001') "
///		cQuery += "         AND C2_NUM+C2_ITEM+C2_SEQUEN IN ('45253401001','45427801001','45484901001','45220601001','45219601001')
		cQuery += "		ORDER BY C2_PRODUTO "

		if Select("QRY") <> 0
			QRY->(dbCloseArea())
		Endif

		TCQuery (cQuery) Alias "QRY" New

		TCSetField("QRY","C2_EMISSAO","D",08,00)

///		Begin Transaction 

		While QRY->(!Eof())
			cProduto:=QRY->C2_PRODUTO
			Private aExplodiu   := {}
			fExplode(cProduto, 1000)
			
			While  cProduto==QRY->C2_PRODUTO
				If len(aExplodiu)>0

					For i:=1 to len(aExplodiu)
						
						Private lMsHelpAuto := .t. // se .t. direciona as mensagens de help para o arq. de log
						Private lMsErroAuto := .f. //necessario a criacao, pois sera //atualizado quando houver alguma incosistencia nos parametros

						SD4->(DBSetOrder(2))
						If !SD4->(DBSeek(xFilial("SD4")+Padr(QRY->(C2_NUM+C2_ITEM+C2_SEQUEN),14)+aExplodiu[i][1]))

							SC2->(DBSetOrder(1))
							SC2->(DBSeek(xFilial("SC2")+QRY->(C2_NUM+C2_ITEM+C2_SEQUEN)))
							dData:=SC2->C2_DATRF
							If !Empty(dData)
								Reclock('SC2',.F.)
								SC2->C2_DATRF:=CTOD(" ")
								SC2->(MSUnlock())
							Endif
							
							nQuant:=aExplodiu[i][2]/1000*QRY->C2_QUANT
							If nQuant>=0.0001  /// Quantidades abaixo desse valor não são empenhadas
								//inicia a transacao da rotina automatica
									SB1->(DBSetOrder(1))
									SB1->(DBSeek(xFilial("SB1")+aExplodiu[i][1]))
									aEmp := {{"D4_COD" ,aExplodiu[i][1] ,Nil},;
									{"D4_LOCAL" ,If(SB1->B1_APROPRI=="I","99",SB1->B1_LOCPAD),".T."},;
									{"D4_OP" ,QRY->(C2_NUM+C2_ITEM+C2_SEQUEN) ,Nil},; 
									{"D4_TRT" ,"ZER",Nil},; 
									{"D4_DATA" ,QRY->C2_EMISSAO ,Nil},;
									{"D4_QTDEORI" ,nQuant,Nil},; 
									{"D4_QUANT" ,nQuant,Nil}} 
							    	
									MSExecAuto({|x,y,z| mata380(x,y,z)},aEmp,nOpc) 
							
								If lMsErroAuto
									Mostraerro() 
								EndIf  
							Else	
								a:=1
							Endif

							If !Empty(dData)
								SC2->(DBSetOrder(1))
								SC2->(DBSeek(xFilial("SC2")+QRY->(C2_NUM+C2_ITEM+C2_SEQUEN)))
								Reclock('SC2',.F.)
								SC2->C2_DATRF:=dData
								SC2->(MSUnlock())
							Endif

						Endif
					/// empenha
					Next i
				Endif
				QRY->(DBSkip())
			End
		End
Return


User Function fAjuSX3()
Local a

///dbUseArea(.T.,,"sx3QTD","X3QTD")
dbUseArea(.T.,,"\cfglog\sx3x3101","X3QTD")

SX3->(DBSetOrder(2))

X3QTD->(DBGotop())

While X3QTD->(!EOF())
	If SX3->(DBSeek(X3QTD->X3_CAMPO))
		Reclock("X3QTD",.F.)
		X3QTD->X3_ORDEM:=SX3->X3_ORDEM
		X3QTD->X3_POSLGT:=SX3->X3_POSLGT
		X3QTD->X3_MODAL:=SX3->X3_MODAL
		X3QTD->PR_E_C_N_O:=SX3->(Recno())
		X3QTD->PM_0_E_M_P:="01"
		X3QTD->PF_L_A_G:="1"   /// Alteração de campo
		X3QTD->(MSUnlock())
	Else	
		Alert("Campo "+X3QTD->X3_CAMPO+" não localizado")
	Endif
	X3QTD->(DBSkip())
End

Return
