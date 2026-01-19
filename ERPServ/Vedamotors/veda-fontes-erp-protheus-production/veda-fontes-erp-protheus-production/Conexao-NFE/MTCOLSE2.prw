#Include "Protheus.ch"

/*/{Protheus.doc} MTCOLSE2
// Ponto de entrada utilizado pelo importador da ConexãoNF-e para manipular a data de vencimento e data da duplicata
de acordo com o XML.
@author ConexãoNF-e
@since 02/03/2022
@version 1.0
@return aSE2, aCols manipulado
@see (https://atendimento.conexaonfe.com.br/kb/)
/*/
User Function MTCOLSE2()
Local aSE2 := ParamIXB[1]

	// Ponto de chamada ConexãoNF-e sempre como primeira instrução.
	aSE2 := U_GTPE013()

	//	Regra existente
	 /*Local nOpc:= PARAMIXB[2] //0-Tela de visualização / 1-Inclusão ou Classificação
    Local aArea:= GetArea()
    Local cDia:=""
    Local cDtVenc:= ""
    Local cAnoMes:= AnoMes(Date())
    Local dDtVenc:=Date()
   
    If(nOpc=1)

        DBSelectArea("SF1")

        If(AllTrim(SF1->F1_ESPECIE)=='CTE')

            cDia:=fConsFornec(SF1->F1_FORNECE,SF1->F1_LOJA)

            If(!Empty(cDia).and. cDia<>"")

                cDtVenc:=(cAnoMes+cDia)
                dDtVenc:= StoD(cDtVenc)

                If(Empty(dDtVenc))
                    dDtVenc:=MonthSum(DataValida(cDtVenc,.T.),1)
                EndIf

                If(date()>dDtVenc)
                    dDtVenc:= MonthSum(dDtVenc,1)
                EndIf

                dDtVenc:= DataValida(dDtVenc,.T.)
                aSE2[1][2]:=dDtVenc
                nQtdExec:=1
            EndIf

        EndIf

        RestArea(aArea)

    EndIf*/

Return aSE2

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  MTCOLSE2  ºAutor  Willian Wamser    º Data ³  31/08/20       º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Função feita para consultar dados do fornecedor.           º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function fConsFornec(cCodFornec,cLojFornec)

    Local cRetorno:=""

    DbSelectArea("SA2")
    DBSetOrder(1)
    DBSeek(xFilial("SA2")+cCodFornec+cLojFornec)
    cRetorno:=SA2->A2_NDVCCP
    DBCloseArea("SA2")

Return cRetorno
