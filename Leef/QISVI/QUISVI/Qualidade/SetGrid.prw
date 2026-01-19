#INCLUDE "PROTHEUS.CH"
#INCLUDE "TOPCONN.CH"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณSetGrid     บAutor  ณSamuel Schneider  บ Data ณ  12/05/13   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Gatilho carrega acols com parametros para produto referenteบฑฑ
ฑฑบ          ณ caso ja exista lote cadastrado                             บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/


User Function SetGrid(cCodProd)

Local _cNum := ""
Local _aItens := {}
Local _a := 0
Local aAreaZP1:= GetArea("ZP1")
Local aAreaZP2:= GetArea("ZP2")
Local cQr := ""


If INCLUI
	
	_cNum := MostraTela(cCodProd)
	
	If !Empty(_cNum)
		
		cQr := " SELECT * FROM "+ RetSqlName("ZP2") +" "
		cQr += " WHERE ZP2_NUM = '"+ _cNum +"' "
		cQr += " AND D_E_L_E_T_ = '' "
		cQr += " ORDER BY ZP2_PARAM "
		
		
		If Select("TZP2") <> 0
			TZP2->(DbCloseArea())
		EndIf
		
		TcQuery cQr New Alias "TZP2"
		
		If MsgYesNo('Deseja carregar todas as informa็๕es do Lote Selecionado?','Aten็ใo')
			
			DbSelectArea("ZP1")
			ZP1->(DbSetOrder(1))
			If DbSeek(xFilial("ZP1")+_cNum)
				
				M->ZP1_LOTE := ZP1->ZP1_LOTE
				M->ZP1_DATA := ZP1->ZP1_DATA
				M->ZP1_PRAZO := ZP1->ZP1_PRAZO
				
				
				
			EndIf
			ZP1->(DbCloseArea())
			
			
			DbSelectArea("TZP2")
			TZP2->(DbGoTop())
			Do While TZP2->(!Eof())
				
				
				aAdd(_aItens,{TZP2->ZP2_PARAM,;
				TZP2->ZP2_DESC,;
				TZP2->ZP2_UNIDES,;
				TZP2->ZP2_TEXTO,;
				TZP2->ZP2_RESULT,;
				TZP2->ZP2_VALMIN,;
				TZP2->ZP2_VALNOR,;
				TZP2->ZP2_VALMAX,;
				TZP2->ZP2_MEDIA,;
				TZP2->ZP2_TIPO})
				
				TZP2->(DbSkip())
				
			EndDo
			
			
			If Len(_aItens) > 0
				
				For _a := 1 To Len(_aItens)
					
					If _a  == 1
						aCols[1][1]  := _aItens[_a][1]
						aCols[1][2]  := _aItens[_a][2]
						aCols[1][3]  := _aItens[_a][3]
						aCols[1][4]  := _aItens[_a][4]
						aCols[1][5]  := _aItens[_a][5]
						aCols[1][6]  := _aItens[_a][6]
						aCols[1][7]  := _aItens[_a][7]
						aCols[1][8]  := _aItens[_a][8]
						aCols[1][9]  := _aItens[_a][9]
						aCols[1][10] := _aItens[_a][10]
						aCols[1][11] := .F.
						
					Else
						aadd(aCols,{_aItens[_a][1],;
						_aItens[_a][2],;
						_aItens[_a][3],;
						_aItens[_a][4],;
						_aItens[_a][5],;
						_aItens[_a][6],;
						_aItens[_a][7],;
						_aItens[_a][8],;
						_aItens[_a][9],;
						_aItens[_a][10],;
						.F.})
						
					EndIf
					
				Next _a
				
				
				
			EndIf
			
			
			
		Else
			DbSelectArea("TZP2")
			TZP2->(DbGoTop())
			Do While TZP2->(!Eof())
				
				
				aAdd(_aItens,{TZP2->ZP2_PARAM,;
				TZP2->ZP2_DESC,;
				TZP2->ZP2_UNIDES,;
				TZP2->ZP2_TEXTO,;
				TZP2->ZP2_RESULT,;
				TZP2->ZP2_VALMIN,;
				TZP2->ZP2_VALNOR,;
				TZP2->ZP2_VALMAX,;
				TZP2->ZP2_MEDIA,;
				TZP2->ZP2_TIPO})
				
				TZP2->(DbSkip())
				
			EndDo
			
			
			If Len(_aItens) > 0
				
				For _a := 1 To Len(_aItens)
					
					If _a  == 1
						aCols[1][1]  := _aItens[_a][1]
						aCols[1][2]  := _aItens[_a][2]
						aCols[1][3]  := _aItens[_a][3]
						aCols[1][4]  := _aItens[_a][4]
						aCols[1][5]  := _aItens[_a][5]
						aCols[1][6]  := 0
						aCols[1][7]  := 0
						aCols[1][8]  := 0
						aCols[1][9]  := 0
						aCols[1][10] := ""
						aCols[1][11] := .F.
						
					Else
						aadd(aCols,{_aItens[_a][1],;
						_aItens[_a][2],;
						_aItens[_a][3],;
						_aItens[_a][4],;
						_aItens[_a][5],;
						0,;
						0,;
						0,;
						0,;
						"",;
						.F.})
						
					EndIf
					
				Next _a
				
				
				
			EndIf
			
			
		EndIf
		
		TZP1->(DbCloseArea())
		
	EndIf
EndIf

GetDRefresh()
RestArea(aAreaZP1)
RestArea(aAreaZP2)

Return(cCodProd)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณSETGRID   บAutor  ณMicrosiga           บ Data ณ  01/27/14   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function MostraTela(_cCod)

Local cQry:= ""
Local oDlg
Local oOK := LoadBitmap(GetResources(),'checked')
Local oNO := LoadBitmap(GetResources(),'unchecked')
Local cArrayEq := ""
Local nx  := 0
Local _lRet := .t.
Local _aDados := {}
Local cCod := ""
Private _nopc := 0


cQry:= " SELECT * FROM "+ RetSqlName("ZP1") +" "
cQry+= " WHERE D_E_L_E_T_ = '' "
cQry+= " AND ZP1_COD = '"+ALLTRIM(_cCod)+"'
cQry+= " ORDER BY ZP1_NUM "

If Select("TZP1") <> 0
	TZP1->(DbCloseArea())
EndIf

TcQuery cQry New Alias "TZP1"

DbSelectArea("TZP1")
TZP1->(DbGoTop())
Do While TZP1->(!Eof())
	
	Aadd(_aDados,{.F.,;
	TZP1->ZP1_NUM,;
	TZP1->ZP1_LOTE,;
	stod(TZP1->ZP1_DATA)})
	
	
	TZP1->(DbSkip())
EndDo


If Len(_aDados) > 0
	
	DEFINE MSDIALOG oDlg FROM 0,0 TO 355,490 PIXEL TITLE 'Lotes do Produto - ' +_cCod
	
	oBrowse := TWBrowse():New( 01 , 01, 245, 150,,;
	{'','Codigo','Lote','Dta.Fabrica็ใo',},{20,30,30}, oDlg, ,,,,;
	{||},,,,,,,.F.,,.T.,,.F.,,.T., .T.)
	
	oBrowse:SetArray(_aDados)
	oBrowse:bLine := {||{Iif(_aDados[oBrowse:nAt,01],oOK,oNO),;
	_aDados[oBrowse:nAt,02],;
	_aDados[oBrowse:nAt,03],;
	_aDados[oBrowse:nAt,04]}}
	
	oBrowse:bLDblClick :=bLDblClick := {|| aBrowse:= Seleciona(_aDados,oBrowse:nAt),oBrowse:Refresh()}
	
	TButton():New(160,101,'Ok',oDlg,{|| cCod:=GetEscolha(_aDados),oDlg:End()},40,10,,,,.T.)
	TButton():New(160,150,'Cancela',oDlg,{|| oDlg:End()},40,10,,,,.T.)
	
	ACTIVATE MSDIALOG oDlg CENTERED
	
	
EndIf

Return(cCod)




/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณSETGRID   บAutor  ณMicrosiga           บ Data ณ  01/27/14   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function Seleciona(_aArray, _nPos)

For _i:=1 to len(_aArray)
	_aArray[_i][1] := .f.
Next _i

_aArray[_nPos][1] :=!_aArray[_nPos][1]

Return(_aArray)




/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณSETGRID   บAutor  ณMicrosiga           บ Data ณ  01/27/14   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/


Static Function GetEscolha(aItens)

Local _aAux := {}
Local _n := 0
Local cCodRet := ""


_aAux :=  AClone(aItens)

For _n:= 1 to len(_aAux)
	If _aAux[_n][1]
		cCodRet:= _aAux[_n][2]
	EndIf
Next _n

Return(cCodRet)

