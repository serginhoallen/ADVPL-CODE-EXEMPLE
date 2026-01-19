#include "rwmake.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ IPS008A ³ Autor ³Paola		            ³ Data ³ 14/05/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Programa Modelo 3 Arquivos ZZ7 e ZZ5 Inclusao              ³±±
±±³          ³ ZZ7 - Cabecalho comissionamento                            ³±±
±±³          ³ ZZ5 - Item de comissionamento                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
*/

User Function IPS008A( cAlias1, cAlias2, cBlock )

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
			&(cAlias1+"->" + Substr(cAlias1,1,3) + "_FILIAL") := xFilial(cAlias1)
			&(cAlias1+"->" + Substr(cAlias1,1,3) + "_EMISSAO"):= M->ZZ7_EMISSAO
			&(cAlias1+"->" + Substr(cAlias1,1,3) + "_CODIGO") := M->ZZ7_CODIGO
	        cNumero := M->ZZ7_CODIGO
			MsUnlock()
		 
			//Para verificar os campos
			nItem    := 001
			nProdut  := aScan(aHeader,{|x| AllTrim(Upper(x[2]))=="ZZ5_PRODUT" })
			nPercen  := aScan(aHeader,{|x| AllTrim(Upper(x[2]))=="ZZ5_PERCEN" })
			nTipo    := aScan(aHeader,{|x| AllTrim(Upper(x[2]))=="ZZ5_TIPO"   })
			nFaixai  := aScan(aHeader,{|x| AllTrim(Upper(x[2]))=="ZZ5_FAIXAI"  })
			nFaixaF  := aScan(aHeader,{|x| AllTrim(Upper(x[2]))=="ZZ5_FAIXAF" })
			nGrupo   := aScan(aHeader,{|x| AllTrim(Upper(x[2]))=="ZZ5_GRUPO"  })

			For nn := 1 to Len( aCols )
				If !acols[nn,nUsado + 1]
					nItem += 001
				   //	nItem:=ztrzero(nItem,3)
					
					
				   	RecLock(cAlias2,.t.)
					& ( cAlias2 + "->" + Substr(cAlias2,1,3) + "_FILIAL"  ) := xFilial(cAlias2)
					& ( cAlias2 + "->" + Substr(cAlias2,1,3) + "_ITEM"  ):= STRZERO(nItem ,3)
					& ( cAlias2 + "->" + Substr(cAlias2,1,3) + "_CODIGO"  ) := cNumero
					& ( cAlias2 + "->" + Substr(cAlias2,1,3) + "_PRODUT"  ) := aCols[nn,nProdut]
				 	& ( cAlias2 + "->" + Substr(cAlias2,1,3) + "_PERCEN"  ) := aCols[nn,nPercen]
			        & ( cAlias2 + "->" + Substr(cAlias2,1,3) + "_TIPO"    ) := aCols[nn,nTipo]
			        & ( cAlias2 + "->" + Substr(cAlias2,1,3) + "_FAIXAI"  ) := aCols[nn,nFaixaI]
					& ( cAlias2 + "->" + Substr(cAlias2,1,3) + "_FAIXAF"  ) := aCols[nn,nFaixaF]
					& ( cAlias2 + "->" + Substr(cAlias2,1,3) + "_GRUPO"   ) := aCols[nn,nGrupo]

			
			
			
					For nl := 1 to Len(aheader)	
						if  AllTrim(aHeader[nl,2]) == "ZZ7_FILIAL"    
							& ( cAlias2 + "->" + Substr(cAlias2,1,3) + "_FILIAL"  )  := xFilial(cAlias2)
						Elseif  AllTrim(aHeader[nl,2]) == "ZZ7_ITEM"    
							& ( cAlias2 + "->" + Substr(cAlias2,1,3) + "_ITEM"  ) := nItem
						Elseif  AllTrim(aHeader[nl,2]) == "ZZ7_CODIGO"    
							& ( cAlias2 + "->" + Substr(cAlias2,1,3) + "_CODIGO"  ) := cNumero
						Elseif  AllTrim(aHeader[nl,2]) == "ZZ7_PRODUT"    
							& ( cAlias2 + "->" + Substr(cAlias2,1,3) + "_PRODUT"  )  := aCols[nn,nProdut]
						Elseif  AllTrim(aHeader[nl,2]) == "ZZ7_FAIXAI"    
							& ( cAlias2 + "->" + Substr(cAlias2,1,3) + "_FAIXAI"  )  := aCols[nn,nFaixaI]
   						Elseif  AllTrim(aHeader[nl,2]) == "ZZ7_FAIXAF"    
							& ( cAlias2 + "->" + Substr(cAlias2,1,3) + "_FAIXAF"  )  := aCols[nn,nFaixaF]
						Elseif  AllTrim(aHeader[nl,2]) == "ZZ7_PERCENT"    
							& ( cAlias2 + "->" + Substr(cAlias2,1,3) + "_PERCENT"  )  := aCols[nn,nPercen]
						Elseif  AllTrim(aHeader[nl,2]) == "ZZ7_TIPO"    
							& ( cAlias2 + "->" + Substr(cAlias2,1,3) + "_TIPO"  )  := aCols[nn,nTipo]
						Elseif  AllTrim(aHeader[nl,2]) == "ZZ7_GRUPO"    
							& ( cAlias2 + "->" + Substr(cAlias2,1,3) + "_GRUPO"  )  := aCols[nn,nGrupo]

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

