// Programa:  ImpParam
// Autor:     Robert Koch - TCX021
// Data:      03/2007
// Cliente:   Generico
// Descricao: Imprime parametros no corpo do relatorio, quando solicitado.
//
// Historico de alteracoes:
// 02/05/2007 - Robert - Busca largura para filtro cfe. tamanho do relatorio.
//

#include "rwmake.ch"

// --------------------------------------------------------------------------

/*/{Protheus.doc} ImpParam
Imprime parametros no corpo do relatorio, quando solicitado.
@author Stadtbus
@since 01/03/2007
@version 1.0
/*/user function ImpParam ()
	local nLargura  := iif (tamanho == "M", 132, iif (tamanho == "G", 220, 80))
	local _aAreaAnt := U_ML_SRArea ()

	// Imprime o cabecalho padrao
	cAlias := Alias()
	DbSelectArea("SX1")
	MsSeek(cPerg)
	@ li, 0 psay "Parametros: "
	While !EOF() .AND. X1_GRUPO = Alltrim(cPerg)
		cVar := "MV_PAR"+StrZero(Val(X1_ORDEM),2,0)
		@li, 14 PSAY X1_ORDEM + ": "+ AllTrim(X1Pergunt())
		If X1_GSC == "C"
			xStr:=StrZero(&cVar,2)
			If ( &(cVar)==1 )
				@ li, 50 PSAY X1Def01()
			ElseIf ( &(cVar)==2 )
				@ li, 50 PSAY X1Def02()
			ElseIf ( &(cVar)==3 )
				@ li, 50 PSAY X1Def03()
			ElseIf ( &(cVar)==4 )
				@ li, 50 PSAY X1Def04()
			ElseIf ( &(cVar)==5 )
				@ li, 50 PSAY X1Def05()
			Else
				@ li, 50 PSAY ''
			EndIf
		Else
			uVar := &(cVar)
			If ValType(uVar) == "N"
				cPicture:= "@E "+Replicate("9",X1_TAMANHO-X1_DECIMAL-1)
				If( X1_DECIMAL>0 )
					cPicture+="."+Replicate("9",X1_DECIMAL)
				Else
					cPicture+="9"
				EndIf
				@li, 50 PSAY Transform(Alltrim(Str(uVar)),cPicture)
			Elseif ValType(uVar) == "D"
				@li, 50 PSAY DTOC(uVar)
			Else
				@li, 50 PSAY uVar
			EndIf
		EndIf
		li ++
		DbSkip()
	Enddo
	cFiltro := Iif (!Empty(aReturn[7]),MontDescr(cString,aReturn[7]),"")
	nCont := 1
	If !Empty(cFiltro)
		li+=2
		@ li,5  PSAY  "Filtro: " + Substr(cFiltro,nCont,nLargura-19)  // "Filtro      : "
		While Len(AllTrim(Substr(cFiltro,nCont))) > (nLargura-19)
			nCont += nLargura - 19
			li+=1
			@ li,19	PSAY Substr(cFiltro,nCont,nLargura-19)
		Enddo
		li++
	EndIf
	li += 2

	U_ML_SRArea (_aAreaAnt)
return
