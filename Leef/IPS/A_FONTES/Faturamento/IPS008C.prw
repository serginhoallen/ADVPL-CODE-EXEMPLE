#include "rwmake.ch"

/*
/===========================================================================\
|===========================================================================|
|/-----------+----------+-------+--------------------+------+--------------\|
|| Programa  |IPS008C   | Autor | Paola              | Data |  14/05/2007  ||
||-----------+----------+-------+--------------------+------+--------------||
|| Descricao | Programa Modelo 3 Arquivos ZZ7 e ZZ5 exclusaoo              ||
||           | ZZ7 - Cabecalho faixa de comissionamento                    ||
||           | ZZ5 -                                                       ||
||-----------+-------------------------------------------------------------||
|| Manutencao| Revisao 01 - DELETA                                         ||
||           |                                                             ||
||-----------+-------------------------------------------------------------||
|| Uso       |                                                             ||
|\-------------------------------------------------------------------------/|
|===========================================================================|
\===========================================================================/
*/

User Function IPS008C(cAlias1,cAlias2,aCampos,cBlock)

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

cOpcao :="DELETA"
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
While !eof().and. &cCampo4  == &cCampo4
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
	
	lGrava := .t.

	If lGrava
		
		DbSelectArea(cAlias1)
		RecLock(cAlias1,.F.)
		&(cAlias1+"->" + Substr(cAlias1,1,3) + "_EMISSA" )    := M->ZZ7_EMISSA
		&(cAlias1+"->" + Substr(cAlias1,1,3) + "_CODIGO" )    := M->ZZ7_CODIGO
		MsUnlock()
		cNumero:= M->ZZ7_CODIGO
		nRecs := 0
		nItem := 0
		
		nItem   := aScan(aHeader,{|x| AllTrim(Upper(x[2]))=="ZZ5_ITEM"   })
		nProduto:= aScan(aHeader,{|x| AllTrim(Upper(x[2]))=="ZZ5_PRODUT" })
		nPercen := aScan(aHeader,{|x| AllTrim(Upper(x[2]))=="ZZ5_PERCEN" })
		nTipo   := aScan(aHeader,{|x| AllTrim(Upper(x[2]))=="ZZ5_TIPO"   })		
		nFaixaI := aScan(aHeader,{|x| AllTrim(Upper(x[2]))=="ZZ5_FAIXAI" })		
		nFaixaX := aScan(aHeader,{|x| AllTrim(Upper(x[2]))=="ZZ5_FAIXAX" })
		nGrupo  := aScan(aHeader,{|x| AllTrim(Upper(x[2]))=="ZZ5_GRUPO"  })				

		DbSelectArea(cAlias2)
		For nn := 1 to Len( aCols )
			If acols[nn,nUsado + 1]
				nRecs += 1
				nItem += 1
				DbGoto(aRecs[nRecs])
				RecLock(cAlias2,.f.)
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

