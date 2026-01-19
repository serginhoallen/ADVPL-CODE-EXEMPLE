#INCLUDE 'TOTVS.CH'
#INCLUDE "topconn.ch"
#include "Protheus.ch"
#INCLUDE "mata110.ch"
/*__________________________________________________________________________
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦Funçào    ¦ gwSCMonta  ¦ Autor ¦      ¦ Data ¦ 2019/02/15 	          ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦Descriçào ¦Monta a tela da Solicitacao de Compras				  ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦ Uso      ¦Concebra                                                    ¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
*/
user Function gwSCMonta(nOpc,bBlock,lCopia,nOpcX,aColsBKPRat)
	Local aArea     := GetArea()
	Local lPrjCni   := If(FindFunction("ValidaCNI"),ValidaCNI(),.F.)
	Local aNoFields := IIf(Str(nOpc,1) $ '124' ,{"C1_NUM","C1_ORIGEM","C1_TIPO","C1_MOEDA","C1_SIGLA","C1_PRECO","C1_TOTAL","C1_FABRICA","C1_LOJFABR","C1_FILENT"} , {"C1_NUM","C1_ORIGEM","C1_PROJET","C1_REVISA","C1_TAREFA","C1_TRT","C1_TIPO","C1_MOEDA","C1_SIGLA","C1_PRECO","C1_TOTAL","C1_FABRICA","C1_LOJFABR","C1_FILENT"})
	Local bCondicao := {||.T.}
	Local bTrue     := {||.T.}
	Local bFalse    := {||.T.}
	Local cNumSC1   := ""
	Local cSeek     := ""
	Local cWhile    := ""
	Local lRetorno  := .T.
	Local nX        := 0

	DEFAULT bBlock := {|| .T.}
	DEFAULT aColsBKPRat := {}

	//-- Se tipo por documento, remove campo dos itens
	If SuperGetMV("MV_TPOPDOC",.F.,.F.)
		aAdd(aNoFields,"C7_TPOP")
	EndIf

	lCopia	:= If(ValType(lCopia) == "L",lCopia,.F.)
	cNumSC1 := If(lCopia,SC1->C1_NUM,cA110Num)
	aCols   := {}

	If lPrjCni
		aAdd(aNoFields,"C1_XSOL")
		aAdd(aNoFields,"C1_XNUMCT")
		aAdd(aNoFields,"C1_XNUMREV")
		aAdd(aNoFields,"C1_XTIPOSC")
		aAdd(aNoFields,"C1_XTPDESC")
	EndIf

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Monta aHeader e aCols utilizando a funcao FillGetDados.      ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If ( nOpc <> 1 .Or. lCopia)
		cSeek  := xFilial("SC1")+cNumSC1
		cWhile := "SC1->C1_FILIAL+SC1->C1_NUM"

		bCondicao := {|| Eval(bBlock,"SC1") .And. If( nOpc <> 2 , SoftLock("SC1") , .T. ) }
		bTrue     := {|| lRetorno := lRetorno }
		bFalse    := {|| lRetorno := .F. }

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Sintaxe da FillGetDados(nOpcX,Alias,nOrdem,cSeek,bSeekWhile,uSeekFor,aNoFields,aYesFields,lOnlyYes,cQuery,bMontCols,lEmpty,aHeaderAux,aColsAux,bAfterCols,bBeforeCols,bAfterHeader,cAliasQry |
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		FillGetDados(nOpcX,"SC1",1,cSeek,{|| &cWhile },{{bCondicao,bTrue,bFalse}},aNoFields,,,,,,,, {|aColsX| A110After(lCopia,aColsX)},,{|aHeaderX| A110AfterH(aHeaderX)})
	Else
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Sintaxe da FillGetDados(nOpcX,Alias,nOrdem,cSeek,bSeekWhile,uSeekFor,aNoFields,aYesFields,lOnlyYes,cQuery,bMontCols,lEmpty,aHeaderAux,aColsAux,bAfterCols,bBeforeCols,bAfterHeader,cAliasQry |
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		FillGetDados(nOpcX,"SC1",1,,,,aNoFields,,,,,.T.,,,,,{|aHeaderX| A110AfterH(aHeaderX)})
		aCols[1][aScan(aHeader,{|x| Trim(x[2])=="C1_ITEM"})] := StrZero(1,Len(SC1->C1_ITEM))
	EndIf

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Copia o acols para verificar se houve mudança. ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aColsBKPRat := aClone(aCols)

	If ExistBlock("M110MONT")
		ExecBlock("M110MONT",.F.,.F.,{cNumSC1,nOpc,lCopia})
	EndIf

	RestArea(aArea)
Return(lRetorno)