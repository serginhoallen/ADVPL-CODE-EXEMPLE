#INCLUDE "rwmake.ch"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³emp650    º Autor ³ Marcos Rogerio     º Data ³  31/07/01   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Ajusta empenho especifico para Vedamotor                   º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ mata650                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

User Function EMP650
********************
Local aAreaSav	:= SaveArea1({"SB1"})
Local aAreaSC2	:= SaveArea1({"SC2"})
Local cAliasAnt	:= alias()
Local x
Local cPV:= cItPV:= cCli:= cLoja:= cCli2:=""
Local dDtPro:=ctod("")
Local aCodsRibon:={'113','86','114','118','90'}
Local nQtdRevi:=0
Local cEmpenha:="S"

If SC2->C2_SEQUEN<>"001"  /// Busca dados de cliente / PV da OP original
	SC2->(DBSetorder(1))
    If SC2->(DBSeek(xFilial("SC2")+SC2->(C2_NUM+C2_ITEM)))
	    cPV		:=SC2->C2_PEDIDO
	    cItPV	:=SC2->C2_ITEMPV
	    cCli	:=SC2->C2_CLIENTE
		cLoja	:=SC2->C2_LOJA
		cCli2	:=SC2->C2_CLIENT2
		cNomCl	:=SC2->C2_NOMCLI
		cNomCl	:=SC2->C2_NOMCLI
		dDtPro	:=SC2->C2_DTPRO
		RestArea1(aAreaSC2)
	
		Reclock("SC2",.F.)
	
	    SC2->C2_PEDIDO	:=cPV
	    SC2->C2_ITEMPV	:=cItPV
	    SC2->C2_CLIENTE	:=cCli
		SC2->C2_LOJA	:=cLoja	
		SC2->C2_CLIENT2	:=cCli2	
		SC2->C2_NOMCLI	:=cNomCl
		If Empty(SC2->C2_DTPRO)
			SC2->C2_DTPRO	:=dDtPrO
	    Endif
		SC2->(MSunlock())
    Endif
Endif
	
SB1->(DBSetOrder(1))
SB1->(DBSeek(xFilial("SB1")+SC2->C2_PRODUTO))
Reclock("SC2",.F.)
SC2->C2_REVISAO := SB1->B1_REVATU
If Empty(SC2->C2_TPPR)        //// Campo não estava sendo preenchido pelas rotinas MATA760 e MATA720
	SC2->C2_TPPR := "I"
Endif	

SC2->(MSunlock())
SB5->(DBSetOrder(1))
For x:= 1 to len(acols)
	If SB1->(dbseek(xFilial("SB1")+acols[x,01]))
		cEmpenha:="S"
		
		If SB5->(dbseek(xFilial("SB5")+SB1->B1_COD))
			IF SB5->B5_VDEMPXE=="N"
				cEmpenha:="N"
			Endif 
		Endif

		If (SB1->B1_EMPENHA == "N" .and. SB1->B1_TIPO<>"XE" ) .or. (cEmpAnt=="99" .and. SB1->B1_TIPO=="MO") ;//// Alterado em 07/02/2020 (Embalagens B1_EMPENHA=N serão baixadas pela apropriação indireta)  
			.or. Ascan(aCodsRibon,Alltrim(SB1->B1_COD))<>0 ; /// Ajuste temporário solicitado por Thagor em 28/09/2020 até que estruturas sejam corrigidas
			.or. cEmpenha=="N"
///		If SB1->B1_EMPENHA == "N" .or. (cEmpAnt=="99" .and. SB1->B1_TIPO=="MO") //// Alterado em 02/10/2019 (Embalagens B1_EMPENHA=N serão baixadas pela apropriação indireta)  //// Empresa 99 - SERVITEC (temporário) não empenha o serviço de industrialização
		//If  (cEmpAnt=="99" .and. SB1->B1_TIPO=="MO")   //// Empresa 99 - SERVITEC (temporário) não empenha o serviço de industrialização 
			ACOLS[x,02] := 0.00							
			ACOLS[x,len(acols[x])] := .T. 
	    	aadd(aColsDele,x)
		EndIf
	Endif
Next X
/* Retirado em 15/06/2021 conforme reunião com Thagor (Já existe um WF que revisa diariamente empenhos e alerta PCP)
SB1->(DBSetOrder(1))
SG1->(DBSetOrder(1))
SB1->(dbseek(xFilial("SB1")+SC2->C2_PRODUTO))

/// Verifica possíveis empenhos duplicados na relação de empenhos gerados pelo sistema
For x:= 1 to len(acols)
	SB1->(dbseek(xFilial("SB1")+SC2->C2_PRODUTO))
	If !ACOLS[x,len(acols[x])].and.Subs(acols[x,01],1,3)<>"MOD".and.SG1->(dbseek(xFilial("SG1")+SC2->C2_PRODUTO+acols[x,01])) .and. ACOLS[x,02]<>0
		nQtdRevi:=0
		
		While SG1->(G1_FILIAL+G1_COD+G1_COMP)==xFilial("SG1")+SC2->C2_PRODUTO+acols[x,01] .and. SG1->(!Eof()) 
			If  SG1->G1_REVINI<=SC2->C2_REVISAO .and. SG1->G1_REVFIM>=SC2->C2_REVISAO
				nQtdRevi+=(SG1->G1_QUANT/(1-(SG1->G1_PERDA/100)))*SC2->C2_QUANT
			Endif
			SG1->(DBSkip())
		End
		
		If Round(nQtdRevi,TamSx3("D4_QUANT")[2])<>Round(ACOLS[x,02],TamSx3("D4_QUANT")[2]) 
			SB1->(dbseek(xFilial("SB1")+acols[x,01]))
			Aviso("Empenho Divergente","O produto "+Alltrim(acols[x,01])+"-"+Alltrim(SB1->B1_DESC)+" está com quantidade empenhada divergente para OP "+SC2->(C2_NUM+C2_ITEM)+" e foi excluido. Favor comunicar a equipe da Engenharia para revisar a estrutura de produto."+;
						"Qtd Empenho:"+Transf(Round(ACOLS[x,02],TamSx3("D4_QUANT")[2]),"@E 9999,999.999999")+" Qtd.Estrutura:"+Transf(Round(nQtdRevi,TamSx3("D4_QUANT")[2]),"@E 9999,999.999999"),{"OK"})
			ACOLS[x,02] := 0.00							
			ACOLS[x,len(acols[x])] := .T. 
	    	aadd(aColsDele,x)
		Endif		
	Endif
Next x

*/

EmpenhaMOD()

DbSelectArea(cAliasAnt)
RestArea1(aAreaSav)

Return(.T.)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AjustaLocalºAutor ³ Fabricio Cargnin   º Data ³  28/01/2020 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Empenha MOD de apoio amarrada ao recurso                   º±±
±±º          ³                                                            º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function EmpenhaMOD
**************************
Local aArea      := GetArea()
Local aAreaSG2   := SG2->(GetArea())
Local aAreaSB1   := SB1->(GetArea())
Local aAreaSH1   := SH1->(GetArea())
Local i
Local nQuant
Local nQtd2UM
Local nPosCod       := aScan(aHeader,{|x| AllTrim(x[2])=="G1_COMP"})
Local nPosQuant     := aScan(aHeader,{|x| AllTrim(x[2])=="D4_QUANT"})
Local nPosLocal     := aScan(aHeader,{|x| AllTrim(x[2])=="D4_LOCAL"})
Local nPosTrt       := aScan(aHeader,{|x| AllTrim(x[2])=="G1_TRT"})
Local nPosLote      := aScan(aHeader,{|x| AllTrim(x[2])=="D4_NUMLOTE"})
Local nPosLotCTL    := aScan(aHeader,{|x| AllTrim(x[2])=="D4_LOTECTL"})
Local nPosDValid    := aScan(aHeader,{|x| AllTrim(x[2])=="D4_DTVALID"})
Local nPosPotenc    := aScan(aHeader,{|x| AllTrim(x[2])=="D4_POTENCI"})
Local nPosLocLz     := aScan(aHeader,{|x| AllTrim(x[2])=="DC_LOCALIZ"})
Local nPosnSerie    := aScan(aHeader,{|x| AllTrim(x[2])=="DC_NUMSERI"})
Local nPosUM        := aScan(aHeader,{|x| AllTrim(x[2])=="B1_UM"})
Local nPosQtSegum   := aScan(aHeader,{|x| AllTrim(x[2])=="D4_QTSEGUM"})
Local nPos2UM       := aScan(aHeader,{|x| AllTrim(x[2])=="B1_SEGUM"})
Local nPosDescr     := aScan(aHeader,{|x| AllTrim(x[2])=="B1_DESC"})
Local nPosOperac 	:= aScan(aHeader,{|x| AllTrim(x[2])=="D4_OPERAC"})

Private cTipoTemp	:= SuperGetMV("MV_TPHR") // Utilizado na funcao A690HoraCt() 

SG2->(dbSetOrder(1)) // G2_FILIAL+G2_PRODUTO+G2_CODIGO+G2_OPERAC
SG2->(dbSeek(xFilial("SG2")+SC2->C2_Produto+SC2->C2_Roteiro))

While SG2->(!Eof()) .And. (SG2->(G2_Filial+G2_Produto+G2_CODIGO) == xFilial("SG2")+SC2->C2_Produto+C2_Roteiro)

	SH1->(dbSetOrder(1)) // H1_FILIAL+H1_CODIGO
	SH1->(dbSeek(xFilial("SH1")+SG2->G2_Recurso))

	If !Empty(SH1->H1_ZVDCC)

		cMOD := "MOD"+SH1->H1_ZVDCC
	
		SB1->(dbSetOrder(1))
		If SB1->(dbSeek(xFilial("SB1")+cMOD))
			
			nQuant   := ((SC2->C2_Quant / SG2->G2_LotePad) * A690HoraCt(SG2->G2_TemPad)) * IIf(SG2->G2_MaoObra == 0, 1, SG2->G2_MaoObra)
			nQtd2UM  := ConvUM(SB1->B1_Cod,nQuant,0,2)
		
			aAdd(aCols,ARRAY(Len(aHeader)+1))
			
			// Abastece o aCols conforme aHeader com valores em branco
			For i := 1 to Len(aHeader)
				If ((Alltrim(aHeader[i][2])<>"PRDALTERN").AND.(Alltrim(aHeader[i][2])<>"TRTORI"))
					GDFieldPut(aHeader[i][2],CriaVar(aHeader[i][2], .f.),Len(aCols))
				Else
					GDFieldPut(aHeader[i][2],"",Len(aCols))
				Endif
			Next i
			aCols[Len(aCols),Len(aHeader)+1]:= .F.
			
			aCols[Len(aCols),nPosCod    ] := Padr(cMOD,TamSX3("B1_COD")[1])
			aCols[Len(aCols),nPosQuant  ] := nQuant
			aCols[Len(aCols),nPosLocal  ] := RetFldProd(SB1->B1_COD,"B1_LOCPAD")
			If !__lPyme
				aCols[Len(aCols),nPosLote   ] := CriaVar("D4_NUMLOTE")
				aCols[Len(aCols),nPosLotCtl ] := CriaVar("D4_LOTECTL")
				aCols[Len(aCols),nPosdValid ] := dDataBase
				aCols[Len(aCols),nPosPotenc ] := CriaVar("D4_POTENCI")
				aCols[Len(aCols),nPosLocLz  ] := CriaVar("DC_LOCALIZ")
				aCols[Len(aCols),nPosnSerie ] := CriaVar("DC_NUMSERI")
			EndIf
			aCols[Len(aCols),nPosTRT    ] := SG2->G2_OPERAC
			aCols[Len(aCols),nPosUM     ] := SB1->B1_UM
			aCols[Len(aCols),nPosQtSegum] := nQtd2UM
			aCols[Len(aCols),nPos2UM    ] := SB1->B1_SEGUM
			aCols[Len(aCols),nPosDescr  ] := SB1->B1_Desc
	
			aCols[Len(aCols),nPosOperac  ] := SG2->G2_OPERAC
	
			If ExistBlock("A650ADCOL")
				ExecBlock("A650ADCOL",.F.,.F.,{cProduto,nQuantPai,cOpcionais,cRevisao})
			EndIf
	
		Endif	
	Endif	
	
////	If 1<>1 .and. !Empty(SH1->H1_ZVDCC2)
	If  !Empty(SH1->H1_ZVDCC2)

		cMOD := "MOD"+SH1->H1_ZVDCC2
	
		SB1->(dbSetOrder(1))
		If SB1->(dbSeek(xFilial("SB1")+cMOD))
			
			nQuant   := ((SC2->C2_Quant / SG2->G2_LotePad) * A690HoraCt(SG2->G2_TemPad)) * IIf(SG2->G2_MaoObra == 0, 1, SG2->G2_MaoObra)
			nQtd2UM  := ConvUM(SB1->B1_Cod,nQuant,0,2)
		
			aAdd(aCols,ARRAY(Len(aHeader)+1))
			
			// Abastece o aCols conforme aHeader com valores em branco
			For i := 1 to Len(aHeader)
				If ((Alltrim(aHeader[i][2])<>"PRDALTERN").AND.(Alltrim(aHeader[i][2])<>"TRTORI"))
					GDFieldPut(aHeader[i][2],CriaVar(aHeader[i][2], .f.),Len(aCols))
				Else
					GDFieldPut(aHeader[i][2],"",Len(aCols))
				Endif
			Next i
			aCols[Len(aCols),Len(aHeader)+1]:= .F.
			
			aCols[Len(aCols),nPosCod    ] := Padr(cMOD,TamSX3("B1_COD")[1])
			aCols[Len(aCols),nPosQuant  ] := nQuant
			aCols[Len(aCols),nPosLocal  ] := RetFldProd(SB1->B1_COD,"B1_LOCPAD")
			If !__lPyme
				aCols[Len(aCols),nPosLote   ] := CriaVar("D4_NUMLOTE")
				aCols[Len(aCols),nPosLotCtl ] := CriaVar("D4_LOTECTL")
				aCols[Len(aCols),nPosdValid ] := dDataBase
				aCols[Len(aCols),nPosPotenc ] := CriaVar("D4_POTENCI")
				aCols[Len(aCols),nPosLocLz  ] := CriaVar("DC_LOCALIZ")
				aCols[Len(aCols),nPosnSerie ] := CriaVar("DC_NUMSERI")
			EndIf
			aCols[Len(aCols),nPosTRT    ] := SG2->G2_OPERAC
			aCols[Len(aCols),nPosUM     ] := SB1->B1_UM
			aCols[Len(aCols),nPosQtSegum] := nQtd2UM
			aCols[Len(aCols),nPos2UM    ] := SB1->B1_SEGUM
			aCols[Len(aCols),nPosDescr  ] := SB1->B1_Desc
	
			aCols[Len(aCols),nPosOperac  ] := SG2->G2_OPERAC
	
			If ExistBlock("A650ADCOL")
				ExecBlock("A650ADCOL",.F.,.F.,{cProduto,nQuantPai,cOpcionais,cRevisao})
			EndIf
	
		Endif	
	
	EndIf
	SG2->(dbSkip())
End

RestArea(aAreaSB1)
RestArea(aAreaSH1)
RestArea(aAreaSG2)
RestArea(aArea)

Return
