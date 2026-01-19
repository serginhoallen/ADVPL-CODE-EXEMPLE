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
User Function VEDB330()
	***********************
	Local cTextoPad := "Este programa tem como objetivo gerar movimentações de requisições conforme a estrutura "+chr(13)+chr(10)+" de produto (materiais não requsitados)" + Chr(10) + Chr(13)+ Chr(10) + Chr(13)
	oMainWnd:ReadClientCoords()
	oDlgInvent := MSDialog():New(050,100,300,630,OemToAnsi("Movimentação de Requisição (Processo)"),,,.F.,,,,,oMainWnd,.T.,,,.F.)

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
	Local cPerg:="VEDB330"

	fAjusSX1(cPerg)

	If Pergunte(cPerg,.T.)
		If mv_par04==2  /// Estorno
			If Aviso("Confirmar","Confirma o estorno dos movimentos de baixa de processo?",{"Sim","Não"})==1
				MsgRun("Aguarde, estornando movimentos de  baixa das requisições de processo...",,{|| fEstorna()})
			Endif
		Else
			MsgRun("Aguarde, processando baixa das requisições de processo...",,{|| fProcessa()})
		Endif
	Endif	

Return 

Static Function fEstorna()
	**************************

	Local cPerg   := "VEDB330"
	Local cQuery := ""

	Local dDiaInv	:=mv_par01


	cQuery := " SELECT DISTINCT SD3.R_E_C_N_O_ RECSD3 FROM "+RetSqlTab("ZZP")+", "+RetSqlTab("SD3")
	cQuery += " WHERE "
	cQuery += " 	ZZP_FILIAL='"+xFilial("ZZP")+"' AND ZZP_DATA='"+DTOS(mv_par01)+"' AND  "
	cQuery += " 	D3_COD=ZZP_COD AND  "
	cQuery += " 	D3_COD BETWEEN '"+mv_par02+"' AND '"+mv_par03+"' AND " 
	cQuery += " 	D3_FILIAL=ZZP_FILIAL AND D3_EMISSAO BETWEEN '"+DTOS(Firstday(mv_par01))+"' AND '"+DTOS(mv_par01)+"' AND " 
	cQuery += " 	D3_DOCVEDA=ZZP_DOCVED AND  "
	cQuery += " 	D3_DOCVEDA<>' ' AND "
	cQuery += " 	ZZP_DOCVED<>' '  "
	cQuery += "  ORDER BY SD3.R_E_C_N_O_ DESC "


	if Select("QRY") <> 0
		QRY->(dbCloseArea())
	Endif

	TCQuery (cQuery) Alias "QRY" New


	Begin Transaction 

		While QRY->(!Eof())


			dbSelectArea("SD3")

			SD3->(dbSetOrder(19)) //D3_FILIAL+D3_DOC+D3_NUMSEQ
			SD3->(dbGoTo(QRY->RECSD3))
			
			SC2->(DBSetOrder(1))
			SC2->(DBSeek(xFilial("SC2")+SD3->D3_OP))
	
			dDatEnc:=SC2->C2_DATRF
	
			If !Empty(dDatEnc)
				RecLock("SC2",.F.)
				SC2->C2_DATRF := CTOD(" ")
				SC2->(MsUnLock())
			Endif

			aDados := {}
			
			///D3_FILIAL+D3_DOCVEDA+D3_OP+D3_COD+D3_NUMSEQ                                                                                                                     

			aAdd(aDados,{"D3_FILIAL" 	, SD3->D3_Filial  , Nil})
			aAdd(aDados,{"D3_DOCVEDA"	, SD3->D3_DocVeda , Nil})
			aAdd(aDados,{"D3_OP"    	, SD3->D3_OP     , Nil})
			aAdd(aDados,{"D3_COD"    	, SD3->D3_Cod     , Nil})
			aAdd(aDados,{"D3_NUMSEQ" 	, SD3->D3_NumSeq  , Nil})
			aAdd(aDados,{"INDEX"     	, 19      		   , Nil})

/*
			aadd(aDados,{"AUTRECNO",	QRY->RECSD3 , Nil})
			aAdd(aDados,{"D3_CHAVE"  	, SD3->D3_Chave   , Nil})
			aAdd(aDados,{"D3_LOCAL"  	, SD3->D3_Local  , Nil})
			aAdd(aDados,{"D3_QUANT"  	, SD3->D3_Quant  , Nil})
*/			

			Private lMsErroAuto    := .F.
			Private lMsHelpAuto    := .F.

			msExecAuto({|x,y| Mata240(x,y)},aDados,5)

			If lMsErroAuto
				DisarmTransaction()
				MostraErro()
				Alert("Erro no estorno da proporcionalização do produto "+SD3->D3_Cod )
				Return .F.
			End

			If !Empty(dDatEnc)

				SD3->(dbGoTo(QRY->RECSD3))

				U_fZeraEmp(SD3->D3_OP,.F.)

				SC2->(DBSetOrder(1))
				SC2->(DBSeek(xFilial("SC2")+SD3->D3_OP))
				RecLock("SC2",.F.)
				SC2->C2_DATRF := dDatEnc
				SC2->(MsUnLock())
			
			Endif

			QRY->(DBSkip())
		End

		Pergunte(cPerg,.F.)

		cQuerUpd:=" UPDATE "+RetSqlName("ZZP")
		cQuerUpd+=" SET ZZP_DOCVED=' ' "
		cQuerUpd+=" WHERE "
		cQuerUpd+=" 	ZZP_FILIAL='"+xFilial("ZZP")+"' AND ZZP_DATA ='"+DTOS(dDiaInv)+"' AND " 
		cQuerUpd+=" 	ZZP_COD BETWEEN '"+mv_par02+"' AND  '"+mv_par03+"'  AND D_E_L_E_T_<>'*'  " 

		TCSQLEXEC(cQuerUpd) 	

	End Transaction 

	Alert("Requisições estornadas  com sucesso!!!!")


Return

Static function fAjusSX1(cPerg)
	*******************************
	Local aArea := GetArea()

	U_XPutSx1(cPerg,"01","Dt.Final do Processamento"		,"","","mv_ch1","D",08,0,1,"G","",""	,"","","mv_par01","","","","","","","","","","","","","","","","",{"Informe a Data final para processamento (Mesma data final do custo médio)"},{""},{""})
	U_XPutSx1(cPerg,"02","Produto De     	"				,"","","mv_ch2","C",15,0,1,"G","","SB1"	,"","","mv_par02","","","","","","","","","","","","","","","","",{"Informe o centro de custo dos recursos Inicial"},{""},{""})
	U_XPutSx1(cPerg,"03","Produto Ate    	"				,"","","mv_ch3","C",15,0,1,"G","","SB1"	,"","","mv_par03","","","","","","","","","","","","","","","","",{"Informe o centro de custo dos recursos Final"},{""},{""})
	U_XPutSx1(cPerg,"04","Processo  		"				,"","","mv_ch4","N",01,0,1,"C","",""	,"","","mv_par07","Geração","","","","Estorno","","","","","","","","","","","",{"Define se gera cadastro de rateios ou excel para conferencia"},{""},{""})

	RestArea(aArea)

Return

Static Function fCalSaldo(cProduto,cLocProc,dDtFech)
	****************************************************
	Local nSaldo:=0
	Local cQuery

	cQuery:=" SELECT B2_COD, "
	cQuery+="  ISNULL((SELECT  B9_QINI  "
	cQuery+="  		FROM "+RetSQLTab("SB9")+" WHERE  "
	cQuery+="  		B9_FILIAL=B2_FILIAL AND B9_COD=B2_COD AND  B9_LOCAL=B2_LOCAL AND B9_DATA='"+DTOS(dDtFech)+"' AND SB9.D_E_L_E_T_<>'*'),0) B9_QINI, "
	cQuery+="  ISNULL((SELECT SUM( CASE WHEN D3_CF='RE3' THEN D3_QUANT WHEN D3_CF='DE3' THEN D3_QUANT*-1 END )  "
	cQuery+="  		FROM "+RetSQLTab("SD3")+" WHERE D3_FILIAL=B2_FILIAL AND D3_COD=B2_COD AND D3_CF IN ('RE3','DE3') AND D3_ESTORNO<>'S' AND  "
	cQuery+="  		D3_EMISSAO BETWEEN '"+DTOS(dDtFech)+"' AND '"+DTOS(mv_par01)+"' AND SD3.D_E_L_E_T_<>'*' ),0) QTD_IND, "
	cQuery+="  ISNULL((SELECT SUM( CASE WHEN D3_CF LIKE 'RE%' THEN D3_QUANT WHEN D3_CF LIKE 'DE%' THEN D3_QUANT*-1 END )  "
	cQuery+="   FROM "+RetSQLTab("SD3")+" WHERE D3_FILIAL=B2_FILIAL AND D3_COD=B2_COD AND D3_LOCAL=B2_LOCAL AND D3_ESTORNO<>'S' AND  "
	cQuery+="  		D3_EMISSAO BETWEEN '"+DTOS(dDtFech)+"' AND '"+DTOS(mv_par01)+"' AND SD3.D_E_L_E_T_<>'*' ),0) QTD_99 "
	cQuery+="  FROM "+RetSQLTab("SB2")
	cQuery+="  WHERE "
	cQuery+="    B2_FILIAL='"+xFilial("SB2")+"' AND B2_COD='"+cProduto+"' AND SB2.D_E_L_E_T_<>'*' AND B2_LOCAL='"+cLocProc+"'  "

	if Select("QRYSB2") <> 0
		QRYSB2->(dbCloseArea())
	Endif

	TCQuery (cQuery) Alias "QRYSB2" New

	If QRYSB2->(!Eof())
		nSaldo:=QRYSB2->(B9_QINI+QTD_IND-QTD_99)
	Endif


Return nSaldo


Static Function fProcessa()
	***************************

	Local lRet := .T.
	Local cPerg   := "VEDB330"
	Local cQuery := ""
	Local cQueryA := ""
	Local cQueryB := ""
	Local cQueryG := ""
	Local cQueryO := ""

	Local cTMReq := "601"
	Local cTMDev := "150"
	Local cLocProp:=GetMV("MV_LOCPROC")
	Local aPropor:={}
	Local dDataFech	:=GETMV("MV_ULMES") 
	Local dDiaInv	:=mv_par01
	Local lGerMov:=.F.
	Local nQuantMov:=0
	Local nQtdMov:=0

	DbSelectArea("ZZP")  /// Chamada para criação da tabela customizada caso não exista na base ainda

	//Etapa 0: Seleciona os proutos que não são requisitados indiretamente contra OP e que estão empenhados 

	cQueryA += " SELECT C2_QUANT, D3_QUANT, D4_QTDEORI, D3_NUMSEQ, " 
	cQueryA += " B1_EMPENHA, D4_COD, B1_COD, D3_COD, D4_OP, D3_OP, C2_NUM, D3_CF , D3_EMISSAO, SC2.R_E_C_N_O_ RECSC2 " 

	cQueryB += " SELECT D4_COD, SUM(D4_QTDEORI/C2_QUANT*D3_QUANT) D3_QUANT " 

	cQuery += " FROM "+RetSqlTab("SD4")+", "+RetSqlTab("SB1")+", "+RetSqlTab("SD3")+", "+RetSqlTab("SC2")+" "
	cQuery += " WHERE "
	cQuery += " D4_FILIAL='"+xFilial("SD4")+"' AND D4_OP = D3_OP AND B1_COD BETWEEN '"+mv_par02+"' AND '"+mv_par03+"' AND " 
	cQuery += " B1_FILIAL='"+xFilial("SB1")+"' AND B1_COD=D4_COD AND B1_APROPRI='I' AND D4_OP=D3_OP AND " 
	cQuery += " D3_FILIAL=D4_FILIAL AND D3_EMISSAO BETWEEN '"+DTOS(GetMV("MV_ULMES")+1)+"' AND '"+DTOS(mv_par01)+"' AND D3_CF='PR0' AND D3_ESTORNO<>'S' AND " 
	cQuery += " C2_FILIAL=D3_FILIAL AND C2_NUM=SUBSTRING(D3_OP,1,6) AND C2_ITEM=SUBSTRING(D3_OP,7,2) AND C2_SEQUEN=SUBSTRING(D3_OP,9,3) AND " 
	cQuery += " SD4.D_E_L_E_T_<>'*' AND " 
	cQuery += " SD3.D_E_L_E_T_<>'*' AND "
	cQuery += " SB1.D_E_L_E_T_<>'*' AND " 
	cQuery += " SC2.D_E_L_E_T_<>'*'  "

	cQueryO += "  ORDER BY D4_COD "

	cQueryG += "  GROUP BY D4_COD "

	if Select("QRY") <> 0
		QRY->(dbCloseArea())
	Endif

	TCQuery (cQueryB+cQuery+cQueryG) Alias "QRY" New

	///		MsgRun("Gerando movimentos OP :"+QRY->D3_OP+", identificador :"+QRY->D3_IDENT)


	While QRY->(!Eof())

		SB2->(DBSetOrder(1))
		SB2->(DBSeek(xFilial('SB2')+QRY->D4_COD+cLocProp))

		///SaldoSB2(lNecessidade,lEmpenho,dDataFim,lConsTerc,lConsNPT,cAliasSB2,nQtdEmp,nQtdPrj,lSaldoSemR,dDtRefSld,lConsEmpSA)
		///nSaldoB2a:=SaldoSB2(,.F.,,,,,,,,mv_par01+1)
		///nSaldoB2:=fCalSaldo(SB2->B2_COD,cLocProp,dDataFech)  --- Temporário aguardando resposta chamado TOTVS (01/04/2020)

		nSaldoB2:=CalcEst(SB2->B2_COD,SB2->B2_LOCAL,mv_par01+1)[1]

		cQueryZP:= " SELECT ZZP_COD, SUM(ZZP_QUANT) ZZP_QUANT " 
		cQueryZP += " FROM "+RetSqlTab("ZZP")
		cQueryZP += " WHERE "
		////			cQueryZP += " ZZP_FILIAL='"+xFilial("ZZP")+"' AND ZZP_DATA BETWEEN '"+DTOS(GetMV("MV_ULMES")+1)+"' AND '"+DTOS(mv_par01)+"' AND " 
		cQueryZP += " ZZP_FILIAL='"+xFilial("ZZP")+"' AND ZZP_DATA ='"+DTOS(mv_par01)+"' AND " 
		cQueryZP += " ZZP_COD='"+QRY->D4_COD+"'  AND D_E_L_E_T_<>'*'  " 
		cQueryZP += "  GROUP BY ZZP_COD "

		if Select("QRYZP") <> 0
			QRYZP->(dbCloseArea())
		Endif

		TCQuery (cQueryZP) Alias "QRYZP" New

		nInvent:=0

		If QRYZP->(!Eof())
			nInvent:=QRYZP->ZZP_QUANT
		Endif

		aadd(aPropor,{QRY->D4_COD, QRY->D3_QUANT, (nSaldoB2-nInvent) })

		QRY->(DBSkip())

	End

	if Select("QRY") <> 0
		QRY->(dbCloseArea())
	Endif

	TCQuery (cQueryA+cQuery+cQueryO) Alias "QRY" New

	TCSetField("QRY","D3_EMISSAO","D")

	cDocVeda:=U_MaxVdDoc()

	While QRY->(!Eof())

		cProduto:=QRY->D4_COD

		nPos := aScan(aPropor,{|x| x[1] == QRY->D4_COD })									
		If nPos<>0
			nPropor:=aPropor[nPos][3]/aPropor[nPos][2]
			lGerMov:=.F.
			nQuantMov:=0 

			Begin Transaction 

				If aPropor[nPos][3]>0   // 	Realiza uma devolução no primeiro dia do mês afim de compensar saldos diários negativos
					lGerMov:=.T.
					nQuantMov:=aPropor[nPos][3] 
					aDados := {}
					aAdd(aDados, {"D3_FILIAL" , xFilial("SD3")      , Nil  })
					aAdd(aDados, {"D3_TM"     , cTMDev              , Nil  })
					aAdd(aDados, {"D3_EMISSAO", dDataFech+1	, Nil  })
					aAdd(aDados, {"D3_COD"    , cProduto			, Nil  })
					aAdd(aDados, {"D3_LOCAL"  , cLocProp	      	,  ".T."  })
					aAdd(aDados, {"D3_QUANT"  , nQuantMov    , Nil  })

					aAdd(aDados, {"D3_DOCVEDA"  , cDocVeda    , Nil  })

					lMsErroAuto := .F.
					lMostraErro := .T.

					// Efetuando a inclusão da requisicao
					msExecAuto({|x,y| Mata240(x,y)},aDados,3)

					If !lMsErroAuto
						RecLock("SD3",.F.)
						SD3->D3_NUMSEQ := "000000"
						SD3->(MsUnLock())
					Else
						DisarmTransaction()
						MostraErro()
						Alert("Erro na DEVOLUÇÃO de saldo inicial do produto "+QRY->D4_COD)
						Return
					Endif

				Endif
				nQtdMov:=0
				While QRY->(!Eof()) .and. cProduto==QRY->D4_COD

					If nPropor<>1

						nMov:=Round((nPropor*QRY->D3_QUANT/QRY->C2_QUANT*QRY->D4_QTDEORI),6)

						If Abs(nMov)>0

							If lGerMov.and.(Round(Abs(nMov),6)+nQtdMov)>nQuantMov
								nMov:=nQuantMov-(Round(Abs(nMov),6)+nQtdMov)
							Endif

							SC2->(DBSeek(xFilial("SC2")+QRY->D4_OP))

							dDatEnc:=SC2->C2_DATRF

							If !Empty(dDatEnc)
								RecLock("SC2",.F.)
								SC2->C2_DATRF := CTOD(" ")
								SC2->(MsUnLock())
							Endif


							aDados := {}
							aAdd(aDados, {"D3_FILIAL" , xFilial("SD3")      , Nil  })
							aAdd(aDados, {"D3_TM"     , If(nMov<0,cTMDev,cTMReq)              , Nil  })
							aAdd(aDados, {"D3_OP"     , QRY->D4_OP          , Nil  })
							aAdd(aDados, {"D3_EMISSAO", QRY->D3_EMISSAO		, Nil  })
							aAdd(aDados, {"D3_COD"    , QRY->D4_COD			, Nil  })
							aAdd(aDados, {"D3_LOCAL"  , cLocProp	      ,  ".T."  })
							aAdd(aDados, {"D3_QUANT"  , Round(Abs(nMov),6)        , Nil  })

							aAdd(aDados, {"D3_DOCVEDA"  , cDocVeda    , Nil  })

							lMsErroAuto := .F.
							lMostraErro := .T.

							// Efetuando a inclusão da requisicao
							msExecAuto({|x,y| Mata240(x,y)},aDados,3)

							If !lMsErroAuto
								RecLock("SD3",.F.)
								SD3->D3_NUMSEQ := QRY->D3_NUMSEQ
								SD3->(MsUnLock())
								nQtdMov+=Round(Abs(nMov),6)
							Else
								DisarmTransaction()
								MostraErro()
								Alert("Erro na proporcionalização do produto "+QRY->D4_COD)
								Return
							Endif

							If !Empty(dDatEnc)
								
								SC2->(dbGoTo(QRY->RECSC2))
								
								U_fZeraEmp(SC2->(C2_NUM+C2_ITEM+C2_SEQUEN) ,.F.)

								SC2->(dbGoTo(QRY->RECSC2))

								RecLock("SC2",.F.)
								SC2->C2_DATRF := dDatEnc
								SC2->(MsUnLock())
							Endif


						Endif

					Endif

					QRY->(DBSkip())
				End

				If lGerMov  // 	Realiza uma devolução no primeiro dia do mês afim de compensar saldos diários negativos

					SB2->(DBSetOrder(1))
					SB2->(DBSeek(xFilial('SB2')+cProduto+cLocProp))

					aDados := {}
					aAdd(aDados, {"D3_FILIAL" , xFilial("SD3")      , Nil  })
					aAdd(aDados, {"D3_TM"     , cTMReq              , Nil  })
					aAdd(aDados, {"D3_EMISSAO", dDiaInv				, Nil  })
					aAdd(aDados, {"D3_COD"    , cProduto			, Nil  })
					aAdd(aDados, {"D3_LOCAL"  , cLocProp	      	,".T."  })
					aAdd(aDados, {"D3_QUANT"  , nQuantMov  			, Nil  })

					aAdd(aDados, {"D3_DOCVEDA"  , cDocVeda    , Nil  })

					lMsErroAuto := .F.
					lMostraErro := .T.

					// Efetuando a inclusão da requisicao
					msExecAuto({|x,y| Mata240(x,y)},aDados,3)

					If lMsErroAuto
						DisarmTransaction()
						MostraErro()
						Alert("Erro na REQUISICÃO de saldo inicial do produto "+cProduto)
						Return
					Endif

				Endif

				Pergunte(cPerg,.f.)

				cQuerUpd:=" UPDATE "+RetSqlName("ZZP")
				cQuerUpd+=" SET ZZP_DOCVED='"+cDocVeda+"' "
				cQuerUpd+=" WHERE "
				cQuerUpd+=" 	ZZP_FILIAL='"+xFilial("ZZP")+"' AND ZZP_DATA ='"+DTOS(dDiaInv)+"' AND " 
				cQuerUpd+=" 	ZZP_COD='"+cProduto+"'  AND D_E_L_E_T_<>'*'  " 

				TCSQLEXEC(cQuerUpd) 	

			End Transaction

		Else
			DisarmTransaction()
			Alert("Erro na proporcionalização do produto "+QRY->D4_COD)

			Return 

		Endif

	End


	Alert("Requisições geradas com sucesso!!!!")

	Return lRet


Return
