#include "rwmake.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ IPS004A ³ Autor ³Paola		            ³ Data ³ 14/05/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Programa Modelo 3 Arquivos ZZ3 e ZZ4 Inclusao              ³±±
±±³          ³ ZZ3 - Cabecalho LACRES                                     ³±±
±±³          ³ ZZ4 - Item dos lacres                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
*/

User Function IPS004A( cAlias1, cAlias2, cBlock )

Local aArea
Local nEMISSAO   :=CTOD("  /  /  ")

Private cOpcao, nOpce, nOpcg, _lRet, aCols, _ni, nItem
Private aCpoEnchoice, cNum, cItem, nn
Private n1, n2, n3
Private cNumero, cTabela, lGrava
Private nCampo

//+--------------------------------------------------------------+
//| Cria variaveis M->????? da Enchoice                          |
//+--------------------------------------------------------------+

cOpcao := "INCLUIR"
Store 3 to nOpcE, nOpcG
lPrimeiro := .t.

_lRet := .t.
While _lRet
	RegToMemory(cAlias1,(cOpcao=="INCLUIR"))
	aCols := {Array(nUsado+1)}
	aCols[1,nUsado+1] := .F.
	For _ni := 1 to nUsado
		aCols[1,_ni] := CriaVar(aHeader[_ni,2])
	Next
	
	aCpoEnchoice:={""}

	_lRet:=Modelo3(cTitulo,cAliasEnchoice,cAliasGetD,aCpoEnchoice,cLinOk,cTudOk,nOpcE,nOpcG,cFieldOk)
	If _lRet
		
		lGrava := .t.

		If lGrava

			confirmsx8() //- gravação 
				
			DbSelectArea(cAlias1)
		
			RecLock(cAlias1,.t.)
			&(cAlias1+"->" + Substr(cAlias1,1,3) + "_FILIAL"):= xFilial(cAlias1)
			&(cAlias1+"->" + Substr(cAlias1,1,3) + "_EMISSA" ):= M->ZZ3_EMISSA

	        cNumero := M->ZZ3_NUM
			&(cAlias1+"->" + Substr(cAlias1,1,3) + "_NUM" ):= cNumero
			MsUnlock()
		 
			//Para verificar os campos
			nItem    := 001
		
			cLacre := aScan(aHeader,{|x| AllTrim(Upper(x[2]))=="ZZ4_LACRE"})

			For nn := 1 to Len( aCols )
				If !acols[nn,nUsado + 1]
					nItem += 001
					RecLock(cAlias2,.t.)
					& ( cAlias2 + "->" + Substr(cAlias2,1,3) + "_FILIAL"  ) := xFilial(cAlias2)
					& ( cAlias2 + "->" + Substr(cAlias2,1,3) + "_ITEM"  ):= STRZERO(nItem ,3)
					& ( cAlias2 + "->" + Substr(cAlias2,1,3) + "_NUM"  ) := cNumero
					& ( cAlias2 + "->" + Substr(cAlias2,1,3) + "_LACRE"  ) :=aCols[nn,cLacre]
			
					For nl := 1 to Len(aheader)	
						if  AllTrim(aHeader[nl,2]) == "ZZ4_FILIAL"    
							& ( cAlias2 + "->" + Substr(cAlias2,1,3) + "_FILIAL"  )  := xFilial(cAlias2)
						Elseif  AllTrim(aHeader[nl,2]) == "ZZ4_ITEM"    
							& ( cAlias2 + "->" + Substr(cAlias2,1,3) + "_ITEM"  ) := nItem
						Elseif  AllTrim(aHeader[nl,2]) == "ZZ4_LACRE"    
							& ( cAlias2 + "->" + Substr(cAlias2,1,3) + "_LACRE"  )  :=aCols[nn,cLacre]
						Elseif  AllTrim(aHeader[nl,2]) == "ZZ4_NUM"    
							& ( cAlias2 + "->" + Substr(cAlias2,1,3) + "_NUM"  )  := cNumero
						Endif	
			       Next
				MsUnLock()
				End
			Next

		EndIf

	EndIf

    rollbacksx8() 
		 
EndDo
Return

