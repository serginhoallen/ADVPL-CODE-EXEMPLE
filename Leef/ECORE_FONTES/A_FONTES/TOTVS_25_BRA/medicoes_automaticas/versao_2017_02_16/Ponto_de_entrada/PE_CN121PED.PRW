#INCLUDE "TOTVS.CH"
#include "PROTHEUS.CH"
#INCLUDE "FWMVCDEF.CH"
#INCLUDE "RWMAKE.CH"
#INCLUDE "TBICONN.CH"

User Function CN121PED()
	Local aCab      := PARAMIXB[1]
	Local aItens    := PARAMIXB[2]
	local aAreaAnt  := getarea()
	//Local cAreaAnt := alias()
	Local aResult   := Array(2)
	Local oModel    := Nil
	Local lVenda    := .F.
//	Local aUmItem   := {}
	Local nIndex    := 0
	Local nX        := 0
//	Local aTemp     := {}
	Local nL		:= 0
	Local nll		:= 0
	//Local POSCONTRA	:=aScan(aCab,{|x| x[1] == "C5_MDCONTR" })
	Local POSMEDICA	:=aScan(aCab,{|x| x[1] == "C5_MDNUMED" })
	Local POSPLANIL	:=aScan(aCab,{|x| x[1] == "C5_MDPLANI" })
	Local POSCLIENT	:=aScan(aCab,{|x| x[1] == "C5_CLIENTE" })
	Local POSLOJA	:=aScan(aCab,{|x| x[1] == "C5_LOJACLI" })
	Local POSC5MEDI	:=  aScan(aCab,{|x| x[1] =="C5_MEDICAO"})
	Local POSC5ECCO	:=  aScan(aCab,{|x| x[1] =="C5_ECCONTR"})
	Local POSC5ECRE	:=  aScan(aCab,{|x| x[1] =="C5_ECREVCO"})
	Local POSC5EC09	:=  aScan(aCab,{|x| x[1] =="C5_EC09"})
	Local POSC5MOED	:=  aScan(aCab,{|x| x[1] =="C5_MOEDA"})
	Local POSC5NATU	:=  aScan(aCab,{|x| x[1] =="C5_NATUREZ"})
	Local POSC5MENN	:=  aScan(aCab,{|x| x[1] =="C5_MENNOTA"})
	If !(Empty(aCab) .Or. Empty(aItens))
		oModel := FwModelActive()
		lVenda := Cn121RetSt( "VENDA",0, /*cPlan*/, /*cContra*/, .T., oModel )
		If lVenda
			Private aCampos:={}
			aAdd(aCampos,{"C6CCUSTO","C6_CLVL"  ,"C6_ITEMCC" ,"C6_EC05CR" ,"C6_EC06CR" ,"C6_EC07CR" ,"C6_EC08CR" ,"C6_EC09CR" ,"C6_CLORCC" ,"C6_OPERC" } )
			aAdd(aCampos,{"CNB_CC"	,"CNB_CLVL"  ,"CNB_ITEMCT","CNB_EC05CR","CNB_EC06CR","CNB_EC07CR","CNB_EC08CR","CNB_EC09CR","CNB_CLORCC","CNB_OPERC"} )
			aAdd(aCampos,{"Z3_CC" 	,"Z3_CLVL"   ,"Z3_ITEMCT" ,"Z3_EC05DB" ,"Z3_EC06DB" ,"Z3_EC07DB" ,"Z3_EC08DB" ,"Z3_EC09DB" ,"Z3_CLORCC" ,"Z3_OPERC" } )
			aAdd(aCampos,{"B1_CC" 	,"B1_CLORCAM","B1_ITEMCC" ,"B1_EC05CR" ,"B1_EC06CR" ,"B1_EC07CR" ,"B1_EC08CR" ,"B1_EC09CR" ,"B1_CLORCC" ,"B1_OPERC" } )
			aAdd(aCampos,{"" 	    ,"  "        ," "         ,"  "        ,"   "       ,"   "       ,"   "       ,"   "       ,"  "        ," " } )
			aAdd(aCampos,{"" 	    ,"  "        ," "         ,"  "        ,"   "       ,"   "       ,"   "       ,"   "       ,"  "        ," " } )
			//cabec da medicao
			CND->(dbSetOrder(4))
			CND->(dbSeek(xFilial("CND")+aCab[POSMEDICA,2]))
			if CND->(Reclock("CND",.F.))
				CND->CND_CLIENT := aCab[POSCLIENT,2]
				CND->CND_LOJACL := aCab[POSLOJA,2]
				CND->(MSUNLOCK())
			endif
			//contratos
			CN9->(dbSetOrder(1))
			CN9->(dbSeek(xFilial("CN9")+CND->CND_CONTRA+CND->CND_REVISA))
			cAcnID		:=CN9->CN9_ACNID
			cCondPgto  	:= CN9->CN9_CONDPG
			nMoeda     	:= CN9->CN9_MOEDA
			cContrCN9	 :=  CND->CND_CONTRA
			cRevisCN9	:= CND->CND_REVISA
			SZ3->(dbSetOrder(1))
			SZ3->(dbSeek( xFilial("SZ3") + CN9->CN9_ACNID ) )
			cEC09:=SZ3->Z3_EC09DB
			//planilha do contrato
			CNB->(dbSetOrder(1))
			CNB->(dbSeek(xFilial("CNB")+CND->CND_CONTRA+CND->CND_REVISA+aCab[POSPLANIL,2]+CNE->CNE_ITEM))

			//PRODUTO DA MEDICAO
			SB1->(dbSetOrder(1))
			SB1->(dbSeek( xFilial("SB1") + CNB->CNB_PRODUT ) )

			//CLIENTE
			SA1->(dbSetOrder(1))
			SA1->(dbSeek( xFilial("SA1") + aCab[POSCLIENT,2]+aCab[POSLOJA,2] ) )

			fQueEnt() //CND->CND_CONTRA, CND->CND_REVISA, CN9->CN9_ACNID,CNB->CNB_PRODUT, aCab[1,POSCLIENT] )

			cMsg:="Account ID:"+CN9->CN9_ACNID+Posicione("SZ3",1,xFilial("SZ3")+CN9->CN9_ACNID,"Z3_DESCRIC")+CHR(13)+CHR(10)
			cMsg+="Product:" +SB1->B1_DESC+CHR(13)+CHR(10)
			cMsg+=" "+CHR(13)+CHR(10)

			For nL:=1 to Len(aCampos[1])
				SX3->(dbSetOrder(2))
				If SX3->(dbSeek( aCampos[1,nL] ))
					cDescri := X3DescriC()
				else
					cDescri :=aCampos[1,nL]
				End
				cMsg+=cDescri+'='+aCampos[5,nL]+" Origem = "+aCampos[6,nL]+chr(13)+chr(10)
			Next
			aCamC6:={}
			aCamZ3:={}
			aAdd(aCamC6,{"C6CCUSTO"  ,"C6_CLVL"     ,"C6_ITEMCC"     ,"C6_EC05CR"     ,"C6_EC06CR"     ,"C6_EC07CR"     ,"C6_EC08CR"     ,"C6_EC09CR"     ,"C6_CLORCC"     ,"C6_OPERC" } )
			aAdd(aCamZ3 ,{"SZ3->Z3_CC","SZ3->Z3_CLVL","SZ3->Z3_ITEMCT","SZ3->Z3_EC05DB","SZ3->Z3_EC06DB","SZ3->Z3_EC07DB","SZ3->Z3_EC08DB","SZ3->Z3_EC09DB","SZ3->Z3_CLORCC","SZ3->Z3_OPERC"})
			cUnidOrc:=''
			SZ3->(dbSetOrder(1))
			
			If SZ3->(dbSeek( xFilial("SZ3") + PadR( cAcnID,TamSX3("Z3_CODIGO")[1] ) ))
				cUnidOrc:=SZ3->Z3_UNIDORC
				For nll:=1 to len(aItens)
					For nX := 1 to Len( aCamZ3[1] )

						Aadd(aItens[nll],{aCamC6[1,nX] ,&(aCamZ3[1,nX]),nil})
					Next nX
					cUnidOrc:=iif(!(Empty(cUnidOrc)),cUnidOrc,SA1->A1_COD)
					Aadd(aItens[nll],{"C6_UNIORC",cUnidOrc,nil})
					Aadd(aItens[nll],{"C6_EC10C",CN9->CN9_ACNID,nil})
					nIndex  := aScan(aItens[nll], {|x| AllTrim(x[1]) == "C6_QTDVEN"})
					nQtdLib :=aItens[nll,nIndex,2]
					nIndex  := aScan(aItens[nll], {|x| AllTrim(x[1]) == "C6_QTDLIB"})
					if nIndex == 0 
						Aadd(aItens[nll],{"C6_QTDLIB",nQtdLib,nil})
					else
						aItens[nll,nIndex,2]:=nQtdLib
					endif
				NExt nLL
			endif
			cMsg+="Unid Orcamen ="+cUnidOrc+" Origem = Account ID"+chr(13)+chr(10)
			//MSGinfo(cMsg)
//			for nX := 1 to Len(aItens)
//				aUmItem := aItens[nX]
//				nIndex  := aScan(aUmItem, {|x| AllTrim(x[1]) == "C6_QTDVEN"})
//				if nIndex > 0
//					aTemp   := aClone(aUmItem[nIndex])
//					aTemp[1]:= "C6_QTDLIB"
//					aAdd(aUmItem, aTemp) //Equaliza a quantidade liberada com a quantidade, dessa forma o pedido é automaticamente liberado.
//					//É importante frisar que com essa liberação, ao tentar estornar a medição, será apresentado o alerta A410LIBER
//				endif
//			next nX
			// ACertando os campso customizados da e-Core no caeçalho do PV
			if POSC5MEDI == 0
				aAdd( aCab, { "C5_MEDICAO" 	, aCab[POSMEDICA,2],	  			Nil	} )
			else
				aCab[POSC5MEDI,2]:=  aCab[POSMEDICA]
			endif
			if POSC5ECCO == 0
				aAdd( aCab, { "C5_ECCONTR"	, cContrCN9,					Nil	} )
			else
				aCab[POSC5ECCO,2]:=cContrCN9
			endif
			if POSC5ECRE == 0
				aAdd( aCab, { "C5_ECREVCO"	, cRevisCN9,					Nil	} )
			else
				aCab[POSC5ECRE,2]:=cRevisCN9
			endif
			if POSC5EC09 == 0
				aAdd( aCab, { "C5_EC09" 		, cEC09,	   				 	Nil	} )
			else
				aCab[POSC5EC09,2]:=cEC09
			endif
			if POSC5MOED == 0
				aAdd( aCab, { "C5_MOEDA" 		, nMoeda,  						Nil	} )
			else
				aCab[POSC5MOED,2]:=nMoeda
			endif
			if POSC5NATU == 0
				aAdd( aCab, { "C5_NATUREZ"	, "101010001",	Nil	} )  // LEEF - MACHADO - 04/01/20
			else
				aCab[POSC5NATU,2]:='101010001'
			endif
			if POSC5MENN == 0
				aAdd( aCab, { "C5_MENNOTA"	, "4",	Nil	} )  // LEEF - MACHADO - 04/01/20
			else
				aCab[POSC5MENN,2] := '4'
			endif
		EndIf
	EndIf
	aResult[1] := aCab
	aResult[2] := aItens
	restarea(aAreaAnt)
Return aResult

//-----------------------------------------------
Static Function fQueEnt( )
//-----------------------------------------------
	Local nX			:= 0
//	Local nY			:= 0
	Local lAchou		:= .F.
// aAdd(aCampos,{"C6_CCUSTO","C6_CLVL"  ,"C6_ITEMCC" ,"C6_EC05CR" ,"C6_EC06CR" ,"C6_EC07CR" ,"C6_EC08CR" ,"C6_EC09CR" ,"C6_CLORCC" ,"C6_OPERC" } )
// aAdd(aCampos,{"CNB_CC"	,"CNB_CLVL"  ,"CNB_ITEMCT","CNB_EC05CR","CNB_EC06CR","CNB_EC07CR","CNB_EC08CR","CNB_EC09CR","CNB_CLORCC","CNB_OPERC"} )
// aAdd(aCampos,{"Z3_CC" 	,"Z3_CLVL"   ,"Z3_ITEMCT" ,"Z3_EC05CR" ,"Z3_EC06CR" ,"Z3_EC07CR" ,"Z3_EC08CR" ,"Z3_EC09CR" ,"Z3_CLORCC" ,"Z3_OPERC" } )
// aAdd(aCampos,{"B1_CC" 	,"B1_CLORCAM","B1_ITEMCC" ,"B1_EC05CR" ,"B1_EC06CR" ,"B1_EC07CR" ,"B1_EC08CR" ,"B1_EC09CR" ,"B1_CLORCC" ,"B1_OPERC" } )
// aAdd(aCampos,{"" 	    ,"  "        ," "         ,"  "        ,"   "       ,"   "       ,"   "       ,"   "       ,"  "        ," " } )
// aAdd(aCampos,{"" 	    ,"  "        ," "         ,"  "        ,"   "       ,"   "       ,"   "       ,"   "       ,"  "        ," " } )

// Array com os campos que serao gravados nas tabelas CNB, SZ3 e SB1
	For nX := 1 to Len( aCampos[1] )

		lAchou := .F.

		//1o nivel  - CONTRATO
		If !Empty( CNB->&( aCampos[2,nX] ) ) // CNB->CNB_??
			aCampos[5,nX]:= CNB->&( aCampos[2,nX] )
			aCampos[6,nX]:= "Planilha do Contrato"
			lAchou	:= .T.
		EndIf


		//2o nivel - ACCOUNT ID
		If !lAchou // Se nao encontrou na CNB, procura na SZ3
			If !Empty( SZ3->&(aCampos[3,nX]) ) //  Z3_??
				aCampos[5,nX]:= SZ3->&( aCampos[3,nX] )
				aCampos[6,nX]:= "Account ID"
				lAchou	:= .T.
			EndIf

		EndIf

		//3o nivel
		If !lAchou  // Se nao encontrou na SZ3, procura na SB1 DO PRODUTO DA MEDICAO

			If !Empty( SB1->&(aCampos[4,nX]) ) // SB1->B1_CC
				aCampos[5,nX]:= SB1->&( aCampos[4,nX] )
				aCampos[6,nX]:= "Cadastro de Produtos"
				lAchou	:= .T.
			EndIf
		END

		If !lAchou // Se nao encontrou nehum valor, adiciona uma string vazia
			aCampos[5,nX]:=""
			aCampos[6,nX]:= "Nenhuma Entidade Encontrada na Escadinha"
		EndIf

		If nX==6 //ROLE
			If Empty(aCampos[5,nX])
				aCampos[5,nX]:="0000000000"
				aCampos[6,nX]:= "Entidade Fixa pois não encontrou regra"
			End
		End
		If nX==7 //employeee
			If Empty(aCampos[5,nX])
				aCampos[5,nX]:="000000000"
				aCampos[6,nX]:= "Entidade Fixa pois não encontrou regra"
			End
		End

	Next nX

Return

