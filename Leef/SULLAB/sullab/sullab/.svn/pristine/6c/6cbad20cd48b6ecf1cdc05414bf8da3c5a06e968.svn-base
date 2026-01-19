#Include "Protheus.ch"
#Include "Rwmake.ch"
#INCLUDE "tbiconn.ch"
#Include "topconn.ch"

/*/{Protheus.doc} MT100AGR
//P.E. chamado apos a confirmacao da NF, fora da transacao.
@author Celso Rene
@since 10/09/2019
@version 1.0
@type function
/*/
User Function MT100AGR()

    Local _aArea   	:= GetArea()
    Local aAreaSD1  := SD1->(GetArea())

    Local _cFilial 	:= SF1->F1_FILIAL
    Local _cDoc    	:= SF1->F1_DOC
    Local _cSerie  	:= SF1->F1_SERIE
    Local _cFornece	:= SF1->F1_FORNECE
    Local _cLoja   	:= SF1->F1_LOJA
    Local _cConfFis := ""
    Local _cStatus	:= SF1->F1_STATUS

    Local _lEnderec := .F.

    //funcionalidade aplicada somente para a empresa 03 - DIEX
    if ( cEmpAnt == "03" .and. SF1->F1_TIPO = "N" .and. !Empty(_cStatus) .and. (Inclui .or. Altera)  )

        dbSelectArea("SD1")
        SD1->(dbGoTop())
        SD1->(dbSetOrder(1))
        If (dbSeek(xFilial("SD1") + _cDoc + _cSerie + _cFornece + _cLoja))

            While ( !SD1->(EOF()) .and. _cFilial + _cDoc+_cSerie+_cFornece+_cLoja == ;
                    SD1->D1_FILIAL + SD1->D1_DOC + SD1->D1_SERIE + D1_FORNECE + D1_LOJA )

                dbSelectArea("SB1")
                dbSetOrder(1)
                dbSeek(xFilial("SB1") + SD1->D1_COD )

                if ( Found() .and. SB1->B1_LOCALIZ == "S") //produto controla enderecamento

                    //enderecamento automatico
                    xEndereca(SD1->D1_COD, SD1->D1_QUANT, PADR("U",TamSX3("DB_LOCALIZ")[1]) ,SD1->D1_NUMSEQ, SD1->D1_ITEM , SD1->D1_LOCAL , SD1->D1_DOC )

                endif

                dbSelectArea("SD1")
                SD1->(dBSkip())

            EndDo

        EndIf

    endif

    RestArea(aAreaSD1)
    RestArea(_aArea)


Return()


/*/{Protheus.doc} xEndereca
//Gera enderecamento automatico - documento de entrada - SDA - SDB - SBF
@author Celso Rene
@since 10/09/2019
@version 1.0
@type function
/*/
Static Function xEndereca(_cProduto, _nQuant, _cLocaliz, _cSeq, _cItem, _cLoc, _cDocum)

    Local   _aArea2     := GetArea()
    Local   _lRet       := .F.
    Local	lMsErroAuto := .F.
    Local   aCabEnd     := {}
    Local   aItensEnd   := {}

    //posicionando no registro de saldos a distribuir
    dbSelectArea("SDA")
    dbSetOrder(1)

    if DBSeek(xFilial("SD1")+SD1->D1_COD+SD1->D1_LOCAL+SD1->D1_NUMSEQ+SD1->D1_DOC+SD1->D1_SERIE+SD1->D1_FORNECE+SD1->D1_LOJA)

        //montando cabecalho - SDA
        aCabEnd		:= {{"DA_DOC",     SD1->D1_DOC		, NIL},;
						{"DA_NUMSEQ",  SD1->D1_NUMSEQ	, NIL},;
	  					{"DA_PRODUTO", SD1->D1_COD		, NIL},;
						{"DA_LOTECTL", SD1->D1_LOTECTL	, NIL},;
		          		{"DA_LOCAL",   SD1->D1_LOCAL	, NIL}}

        //montando itens - SDB
        aAdd(aItensEnd, {{"DB_ITEM",       "0001"			, NIL},;
        				 {"DB_LOCALIZ",    _cLocaliz		, NIL},;
        				 {"DB_NUMSEQ",     SD1->D1_NUMSEQ	, NIL},;
        				 {"DB_DATA",       SD1->D1_DTDIGIT	, NIL},;
        				 {"DB_DOC",        SD1->D1_DOC		, NIL},;
        				 {"DB_LOTECTL",    SD1->D1_LOTECTL	, NIL},;
        				 {"DB_QUANT",      SD1->D1_QUANT	, NIL}})

        MSExecAuto({|x,y,z,w| Mata265(x,y,z)},aCabEnd,aItensEnd,3)
        if (lMsErroAuto)
            lMostraErro := .T.
            _lRet        := .F.
            Mostraerro()
        endif
    endif


    RestArea(_aArea2)

Return()
