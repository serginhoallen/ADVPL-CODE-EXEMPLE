#include "protheus.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณMA140BUT  บAutor  ณFabricio Cargnin    บ Data ณ  11/16/17   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Inclui botใo para preenchimento dos itens da NF com base   บฑฑ
ฑฑบ          ณ em uma NF de Saida                                         บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User function MA140BUT()
************************
Local aButUser:={}

aadd(aButUser,{ 'SDUPROP', {||MsgRun("Aguarde, prenchendo dados da NF...",,{ || U_VD140BUT() })}, 'Nota de Saida' } )

Return aButUser


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณMA140BUT  บAutor  ณMicrosiga           บ Data ณ  11/16/17   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณProcessa o preenchimeto dos itens                           บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function VD140BUT()
************************
Local cPerg:="VD140BUT"
Local lPri
Local nPosCod:=GdFieldPos("D1_COD")
Local nPosLoc:=GdFieldPos("D1_LOCAL")
Local nPosQtd:=GdFieldPos("D1_QUANT")
Local nPosItem:=GdFieldPos("D1_ITEM")
Local nBCK_N:=N
Local i

fAjusSX1(cPerg)

If Pergunte(cPerg,.T.)
	SD2->(DBSetOrder(3))
	SB1->(DBSetOrder(1))
	
	If SD2->(DBSeek(xFilial("SD2")+mv_par01+mv_par02))
		
		While SD2->D2_DOC==mv_par01 .and. SD2->D2_SERIE==mv_par02 .and. SD2->D2_FILIAL==xFilial("SD2")
			cItem:=aCols[len(aCols)][nPosItem]
			SB1->(DBSeek(xFilial("SB1")+SD2->D2_COD))
			
			If !Empty(aCols[N][nPosCod])
				aadd(aCols,array(len(aHeader)+1))
				N++
				cItem:=Soma1(cItem)
			Endif
			
			For i:=1 to len(aHeader)
				If ( AllTrim(aHeader[i][2]) == "D1_ITEM" )
					aCols[N][i] := cItem
				ElseIf ( AllTrim(aHeader[i][2]) == "D1_COD" )
					aCols[N][i] := SD2->D2_COD
				ElseIf ( AllTrim(aHeader[i][2]) == "D1_CLVL" )
					aCols[N][i] := xFilial("SD1")
				ElseIf ( AllTrim(aHeader[i][2]) == "D1_DESCPRO" )
					aCols[N][i] := SB1->B1_DESC
				ElseIf ( AllTrim(aHeader[i][2]) == "D1_QUANT" )
					aCols[N][i] := SD2->D2_QUANT
				ElseIf ( AllTrim(aHeader[i][2]) == "D1_VUNIT" )
					aCols[N][i] := SD2->D2_PRCVEN
				ElseIf ( AllTrim(aHeader[i][2]) == "D1_LOCAL" )
					aCols[N][i] := SB1->B1_LOCPAD
				ElseIf ( AllTrim(aHeader[i][2]) == "D1_TOTAL" )
					aCols[N][i] := SD2->D2_TOTAL
				ElseIf ( AllTrim(aHeader[i][2]) == "D1_UM" )
					aCols[N][i] := SB1->B1_UM
				ElseIf ( AllTrim(aHeader[i][2]) == "D1_SEGUM" )
					aCols[N][i] := SB1->B1_SEGUM
				ElseIf ( AllTrim(aHeader[i][2]) == "D1_REC_WT" )
					aCols[N][i] :=0
				ElseIf ( AllTrim(aHeader[i][2]) == "D1_ALI_WT" )
					aCols[N][i] :="SD1"
				Else
					aCols[N][i] := CriaVar(aHeader[i][2])
				EndIf                           
			Next i
			aCols[N][len(aHeader)+1]:=.F.
			SD2->(DBSkip())
			
		End
		
	Else
		Alert("Nใo foram localizados documentos de saida conforme os parโmetros informados!")
	Endif
	
Endif

N:=nBCK_N

Pergunte("MTA140",.F.)

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณMA140BUT  บAutor  ณFabricio Cargnin    บ Data ณ  11/16/17   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณCria็ใo dos parโmetros da rotina                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fAjusSX1(cPerg)
*******************************
Local aHelpPor:={}

aadd(aHelpPor,"Informe o documento de saida para importa็ใo")
U_XPutSx1(cPerg,"01","Documento de Saida"			,"","","mv_ch1","C",9,0,1,"G","","SF2"	,"","","mv_par01","","","","","","","","","","","","","","","","",aHelpPor,{},{})

aHelpPor:={} ;aadd(aHelpPor,"Informe o Armaz้m Destino")
U_XPutSx1(cPerg,"02","Serie"			,"","","mv_ch2","C",3,0,1,"G","",""	,"","","mv_par02","","","","","","","","","","","","","","","","",aHelpPor,{""},{""})

Return


