#include "rwmake.ch"

/*
/===========================================================================\
|===========================================================================|
|/-----------+----------+-------+--------------------+------+--------------\|
|| Programa  |IPS004B   | Autor | Paola              | Data |  14/05/2007  ||
||-----------+----------+-------+--------------------+------+--------------||
|| Descricao | Programa Modelo 3 Arquivos ZZ3 e ZZ4 Alteracao              ||
||           | ZZ3 - Cabecalho lacre                                       ||
||           | ZZ4 - Item de lacre                                         ||
||-----------+-------------------------------------------------------------||
|| Manutencao| Revisao 01 -                                                ||
||           |                                                             ||
||-----------+-------------------------------------------------------------||
|| Uso       |                                                             ||
|\-------------------------------------------------------------------------/|
|===========================================================================|
\===========================================================================/
*/

User Function IPS004B(cAlias1,cAlias2,aCampos,cBlock)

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
cCampo4 := aCampos[4]

dbSelectArea(cAlias2)
dbSetOrder(1)
Dbgotop()
dbSeek( xFilial(cAlias2)+ &cCampo1)
While !eof().and. &cCampo4  == &cCampo1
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
		&(cAlias1+"->" + Substr(cAlias1,1,3) + "_EMISSA" )    := M->ZZ3_EMISSA
	
		MsUnlock()
		cNumero:= M->ZZ3_NUM
		nRecs := 0
		nItem := 0
		nLacre:= aScan(aHeader,{|x| AllTrim(Upper(x[2]))=="ZZ4_LACRE" })

		DbSelectArea(cAlias2)
		For nn := 1 to Len( aCols )
			If !acols[nn,nUsado + 1]
				nRecs += 1
				nItem += 1
				If nRecs > Len(aRecs)
					
					RecLock(cAlias2,.t.)
					
					& ( cAlias2 + "->" + Substr(cAlias2,1,3) + "_Filial"  ) := xFilial(cAlias2)
					& ( cAlias2 + "->" + Substr(cAlias2,1,3) + "_NUM" ) := cNumero
				   	& ( cAlias2 + "->" + Substr(cAlias2,1,3) + "_LACRE" ) := acols[nn,nLacre]
				Else
					DbGoto(aRecs[nRecs])
					RecLock(cAlias2,.f.)
				End
				
				For nl := 1 to Len(aheader)
					If AllTrim(aHeader[nl,2]) == "ITEM"
						&( cAlias2 + "->" + aHeader[nl,2] ) := Strzero(nItem,2)
					Elseif  AllTrim(aHeader[nl,2]) == "ZZ4_LACRE"    
						&( cAlias2 + "->" + aHeader[nl,2] ) := aCols[ nn, nl]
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

