#include "rwmake.ch"

/*
/===========================================================================\
|===========================================================================|
|/-----------+----------+-------+--------------------+------+--------------\|
|| Programa  |IPS008B   | Autor | Paola              | Data |  14/05/2007  ||
||-----------+----------+-------+--------------------+------+--------------||
|| Descricao | Programa Modelo 3 Arquivos ZZ7 e ZZ5 Alteracao              ||
||           | ZZ7 - Comissionamento                                       ||
||           | ZZ5 - comissionamento                                       ||
||-----------+-------------------------------------------------------------||
|| Manutencao| Revisao 01 -                                                ||
||           |                                                             ||
||-----------+-------------------------------------------------------------||
|| Uso       |                                                             ||
|\-------------------------------------------------------------------------/|
|===========================================================================|
\===========================================================================/
*/

User Function IPS008B(cAlias1,cAlias2,aCampos,cBlock)

Local aArea
Local aIncerteza := 0


Private cOpcao, nOpce, nOpcg, aCols, _ni, i1
Private aCpoEnchoice, _lRet, cItem, nRecs, nn
Private n1, n2, n3
Private lPrimeiro, cNumero, lGrava
Private cCampo1, cCampo9


//旼컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴커
//� Cria variaveis M->????? da Enchoice                          �
//읕컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴켸

cOpcao :="ALTERAR"
nOpcE  := nOpcG := 4
lPrimeiro := .t.
RegToMemory(cAlias1,.f.)
//.. se Opcao falsa traz o conteudo do banco de dados

aCols := {}
aRecs := {}
cCampo1 := aCampos[1]
cCampo9 := aCampos[4]

dbSelectArea(cAlias2)
dbSetOrder(1)
Dbgotop()
dbSeek( xFilial(cAlias2)+ &cCampo1)
While !eof().and. &cCampo9  == &cCampo1
	aAdd(aRecs,Recno() )
	AADD(aCols,Array(nUsado+1))
	For _ni := 1 to nUsado
		aCols[Len(aCols),_ni]  := FieldGet( FieldPos(aHeader[_ni,2]))
	Next
	aCols[Len(aCols),nUsado+1] := .F.
	dbSkip()
End
If Len(aCols) == 0
	Msgbox(Substr(cUsuario,7,13) + ", Ocorreu erro de gravacao no arquivo de itens , nao localizei nunhum item","Mensagem de erro","STOP")
	Return
End

aCpoEnchoice:={""}

_lRet:=Modelo3(cTitulo,cAliasEnchoice,cAliasGetD,aCpoEnchoice,cLinOk,cTudOk,nOpcE,nOpcG,cFieldOk)
If _lRet
	
   //	aVar := U_INCO18Z(cAlias1)
	
   //	For i1 := 1 to Len(aVar)
	 //	If AllTrim(aVar[i1,2]) == "_NUM"
	  //		cNumero := &("M->"+aVar[i1,2])
	//	EndIf
	//Next
	
	lGrava := .t.

	If lGrava
		
		DbSelectArea(cAlias1)
		RecLock(cAlias1,.F.)
		&(cAlias1+"->" + Substr(cAlias1,1,3) + "_EMISSAO" )    := M->ZZ7_EMISSAO
	
		MsUnlock()
		cNumero:= M->ZZ7_CODIGO
		nRecs := 0
		nItem := 0
	
        nProdut  := aScan(aHeader,{|x| AllTrim(Upper(x[2]))=="ZZ5_PRODUT" })
		nPercen  := aScan(aHeader,{|x| AllTrim(Upper(x[2]))=="ZZ5_PERCEN" })
		nTipo    := aScan(aHeader,{|x| AllTrim(Upper(x[2]))=="ZZ5_TIPO"   })
		nFaixai  := aScan(aHeader,{|x| AllTrim(Upper(x[2]))=="ZZ5_FAIXAI"  })
		nFaixaF  := aScan(aHeader,{|x| AllTrim(Upper(x[2]))=="ZZ5_FAIXAF" })
		nGrupo   := aScan(aHeader,{|x| AllTrim(Upper(x[2]))=="ZZ5_GRUPO"  })


		DbSelectArea(cAlias2)
		For nn := 1 to Len( aCols )
			If !acols[nn,nUsado + 1]
				nRecs += 1
				nItem += 1
				If nRecs > Len(aRecs)
					
					RecLock(cAlias2,.t.)
					
					& ( cAlias2 + "->" + Substr(cAlias2,1,3) + "_Filial"  ) := xFilial(cAlias2)
					& ( cAlias2 + "->" + Substr(cAlias2,1,3) + "_CODIGO"  ) := cNumero
				   	& ( cAlias2 + "->" + Substr(cAlias2,1,3) + "_PRODUT"  ) := aCols[nn,nProdut]
				 	& ( cAlias2 + "->" + Substr(cAlias2,1,3) + "_PERCEN"  ) := aCols[nn,nPercen]
			        & ( cAlias2 + "->" + Substr(cAlias2,1,3) + "_TIPO"    ) := aCols[nn,nTipo]
			        & ( cAlias2 + "->" + Substr(cAlias2,1,3) + "_FAIXAI"  ) := aCols[nn,nFaixaI]
					& ( cAlias2 + "->" + Substr(cAlias2,1,3) + "_FAIXAF"  ) := aCols[nn,nFaixaF]
					& ( cAlias2 + "->" + Substr(cAlias2,1,3) + "_GRUPO"   ) := aCols[nn,nGrupo]

				else
					DbGoto(aRecs[nRecs])
					RecLock(cAlias2,.f.)
				End
				
				For nl := 1 to Len(aheader)
					If AllTrim(aHeader[nl,2]) == "ITEM"
						&( cAlias2 + "->" + aHeader[nl,2] ) := Strzero(nItem,2)
					Elseif  AllTrim(aHeader[nl,2]) == "ZZ5_CODIGO"    
						&( cAlias2 + "->" + aHeader[nl,2] ) := Strzero(cNumero,6)
					Elseif  AllTrim(aHeader[nl,2]) == "ZZ5_PRODUT"    
						&( cAlias2 + "->" + aHeader[nl,2] ) :=aCols[ nn, nProdut]
					Elseif  AllTrim(aHeader[nl,2]) == "ZZ5_FAIXAI"    
						&( cAlias2 + "->" + aHeader[nl,2] ) :=aCols[ nn, nFaixaI]
					Elseif  AllTrim(aHeader[nl,2]) == "ZZ5_FAIXAF"    
						&( cAlias2 + "->" + aHeader[nl,2] ) :=aCols[ nn, nFaixaF]
					Elseif  AllTrim(aHeader[nl,2]) == "ZZ5_GRUPO"    
						&( cAlias2 + "->" + aHeader[nl,2] ) :=aCols[ nn, nGrupo]
					Elseif  AllTrim(aHeader[nl,2]) == "ZZ5_TIPO"    
						&( cAlias2 + "->" + aHeader[nl,2] ) :=aCols[ nn, nTipo]
					Else
						&( cAlias2 + "->"+aHeader[nl,2] ) := aCols[ nn, nl ]
					EndIf
				Next
				
				MsUnLock()
			End
		Next
		
		
		If nRecs < Len(aRecs)
			For nn := nRecs+1 To Len(aRecs)
				DbGoto( aRecs[nn] )
				RecLock(cAlias2,.f.)
				DbDelete()
				MsUnLock()
			Next
		EndIf
		
		If nRecs == 0
			RecLock(cAlias1,.f.)
			DbDelete()
			MsUnLock()
		EndIf
		
		
	EndIf
	
Endif

Return

