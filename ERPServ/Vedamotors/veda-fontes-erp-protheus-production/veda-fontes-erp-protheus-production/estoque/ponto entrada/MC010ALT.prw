#include "protheus.ch"
#include "topconn.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณMC010ALT  บAutor  ณFabricio Cargnin    บ Data ณ  09/05/18   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณPE implementado para tratar erro na forma็ใo de pre็os      บฑฑ
ฑฑบ          ณat้ resolu็ใo do chamado #3837184                           บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function MC010ALT
**********************
Local aEstru:=ParamIXB[1]

If len(aEstru)==1 .and. !aEstru[1][8]   /// Produto possui estrutura cadastrada mas sem revisใo vigente (Ex. produtos anteriormente produzidos (PA) que passaram a ser comprados (ME))
	aEstru[1][8]:=.T.  /// Considera o custo do produto para forma็ใo de pre็o.
Endif

aEstru:=fAddMOD(aEstru)

Return aEstru

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณMC010ALT  บAutor  ณFabricio Cargnin    บ Data ณ  17/06/11   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณPE para adicionar itens na estrutura do array da formacao   บฑฑ
ฑฑบ          ณde precos.                                                  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fAddMOD(aEstrut)
********************************
	Local aSaveSB1 :=SB1->(GetArea())
	Local aSaveSG1 :=SG1->(GetArea())
	Local aSaveSG2 :=SG2->(GetArea())
	Local aSaveSH1 :=SH1->(GetArea())
	Local aEstrutN := { }
	Local nItem:=1
	Local c
	Local cRoteiro 	:= ""
	Local cLevel   	:= ""
	Local cProduto 	:= ""
	Local cOperPad	:=""
	Local nQuant:=0
	Local cCodPai:=""
	Local aEstrAux:={}
	Local nTempo:=0
	Local nTemSet:=0
	Private cTipoTemp :=GetMV("MV_TPHR")
	

	SB1->(DBSetOrder(1))
	SG1->(DBSetOrder(1))
	SG2->(DBSetOrder(1))
	SH1->(DBSetOrder(1))

	For c:=1 to len(aEstrut)
		SB1->(DBSeek(xFilial("SB1")+aEstrut[c][4]))
	
		aadd(aEstrutN,aEstrut[c])
		aEstrutN[nItem][1]:=nItem
		nItem++
	
		If Subs(aEstrut[c][4],1,3)=="MOD"
			
			If SG2->(DBSeek(xFilial("SG2")+cCodPai+If(Empty(cOperPad),"01",cOperPad)+aEstrut[c][14]))
				
				If((fConsUnMed(aEstrut[c][4])<>"HM") .and. (fConsUnMed(aEstrut[c][4])<>"HR")) //Se nใo for hora maquina e nem hora recurso
			
					nTempo:=SG2->G2_TEMPAD/SG2->G2_LOTEPAD*MAX(SG2->G2_MAOOBRA,1)*nQuant
					nTemSet:=SG2->G2_SETUP/SG2->G2_LOTEPAD*MAX(SG2->G2_MAOOBRA,1)*nQuant
			
				ElseIf(fConsUnMed(aEstrut[c][4])=="HM")	//se for hora mแquina
			
					nTempo:=SG2->G2_TEMPAD/SG2->G2_LOTEPAD*1*nQuant
					nTemSet:=SG2->G2_SETUP/SG2->G2_LOTEPAD*1*nQuant
			
				ElseIf(fConsUnMed(aEstrut[c][4])=="HR")	//Se for hora recurso
			
					//Nใo faz nada.
			
				EndIf
			
					aEstrut[c][5]:=Round(nTempo+nTemSet,5)
							
			EndIf
		EndIf

		If Subs(aEstrut[c][4],1,3)=="MOD"
		
			If SG2->(DBSeek(xFilial("SG2")+cCodPai+If(Empty(cOperPad),"01",cOperPad)+aEstrut[c][14]))

				If SH1->(DBSeek(xFilial("SH1")+SG2->G2_RECURSO))

					If !Empty(SH1->H1_ZVDCC)
						If SB1->(DBSeek(xFilial("SB1")+"MOD"+Alltrim(SH1->H1_ZVDCC)))
							
							nTempo:=SG2->G2_TEMPAD/SG2->G2_LOTEPAD*MAX(SG2->G2_MAOOBRA,1)*nQuant
							nTemSet:=SG2->G2_SETUP/SG2->G2_LOTEPAD*MAX(SG2->G2_MAOOBRA,1)*nQuant
							
							aEstrAux:=aClone(aEstrut[c])
							
							aEstrAux[1]:=nItem
							aEstrAux[3]:=SB1->B1_DESC
							aEstrAux[4]:=SB1->B1_COD
							aEstrAux[5]:=Round(nTempo+nTemSet,5)

							aadd(aEstrutN,aEstrAux)

							nItem++
							
///							AAdd(aEstrutN,{nItem, cLevel ,SB1->B1_DESC,SB1->B1_COD,nTempo+nTemSet,0, 0, .T., SB1->B1_TIPO, .F., " ", .T., "V", aEstrut[c][15]})
						Endif
					Endif

				Endif

/*			
				cRoteiro := SG2->G2_CODIGO
				cLevel	 := Space(Val(aEstrut[c][2]))+Alltrim(Str(Val(aEstrut[c][2])+1))
				
				cProduto:=SG2->G2_PRODUTO
				nQuant:=aEstrut[c][5]
				While SG2->G2_PRODUTO=cProduto .AND. SG2->G2_CODIGO=cRoteiro .AND. SG2->(!EOF()) 
					If SH1->(DBSeek(xFilial("SH1")+SG2->G2_RECURSO))
	
						If !Empty(SH1->H1_ZVDCC)
							If SB1->(DBSeek(xFilial("SB1")+"MOD"+Alltrim(SH1->H1_ZVDCC)))
	
								nTempo:=SG2->G2_TEMPAD/SG2->G2_LOTEPAD*MAX(SG2->G2_MAOOBRA,1)*nQuant
								nTemSet:=SG2->G2_SETUP/SG2->G2_LOTEPAD*MAX(SG2->G2_MAOOBRA,1)*nQuant
	
								AAdd(aEstrutN,{nItem, cLevel ,SB1->B1_DESC,SB1->B1_COD,nTempo+nTemSet,0, 0, .T., SB1->B1_TIPO, .F., " ", .T., "V", aEstrut[c][15]})
								nItem++
							Endif
						Endif
	
					Endif
					SG2->(DBSkip())
				End
*/
			Endif	
		Else
			cCodPai:=aEstrut[c][4]
			cOperPad:=SB1->B1_OPERPAD
			nQuant:=aEstrut[c][5]
		Endif
	Next

	RestArea(aSaveSH1)
	RestArea(aSaveSG2)
	RestArea(aSaveSG1)
	RestArea(aSaveSB1)


Return aEstrutN

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณMC010ALT  บAutor  ณWillian Wamser    บ Data ณ  01/02/21     บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณFun็ใo que consulta a unidade de medida do produto.		  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fConsUnMed(cCodProduto)

	Local cQuery:=""
	Local cUnMed:=""
	
	cQuery+=" SELECT "
	cQuery+="  B1_UM "
	cQuery+=" FROM "
	cQuery+="  "+retSqlName("SB1")+" "
	cQuery+=" WHERE "
	cQuery+="  B1_FILIAL='"+xFilial("SB1")+"' "
	cQuery+="  AND "
	cQuery+="  B1_COD='"+cCodProduto+"' "
	cQuery+="  AND "
	cQuery+="  D_E_L_E_T_<>'*' "

	If Select("QRYSB1UM") > 0
        dbSelectARea("QRYSB1UM")
        dbCloseArea()
    Endif

    cQuery := ChangeQuery(cQuery)
    TCQUERY cQuery NEW ALIAS "QRYSB1UM"

    If(QRYSB1UM->(!Eof()))
		
		cUnMed:=QRYSB1UM->B1_UM

		QRYSB1UM->(DBSkip())
	EndIf     

Return cUnMed
