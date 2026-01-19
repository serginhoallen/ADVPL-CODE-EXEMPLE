#INCLUDE "RWMAKE.CH"
#Include "Topconn.ch"
#include "protheus.ch"

User function MTA106MNU()
    
    Local _PrgChm := FunName()
	
    SetKey( VK_F10,{|| U_ENDEPRD('SCP->CP_PRODUTO')} )
    SetKey( VK_F9, {|| U_MATR105()} )
    
	AAdd( aRotina, { "Saldos " + _PrgChm , "U_ENDEPRD('SCP->CP_PRODUTO')", 0, 2, 0 , Nil } )
    AAdd( aRotina, { "Imprime " + _PrgChm, "U_MATR105()"				 , 0, 2, 0 , Nil } )

Return()


User function ENDEPRD(_cParam)
    
	local oNewDialog
    Local aArea := GetArea()
    local nopcao:=0
    Local cDesc := ""
    Local cQRYCMP := ""
    Local _PrgChm := FunName()
    
	SetKey(VK_F10, {||})
    aCampos := {}
    aTrabc7   := {}
    aCamposc7 := {}
    nopcao:=0
    _Produto := &_cParam
    if alltrim(_PrgChm)="MATA105"
        if INCLUI
            IF TYPE ("M->CP_PRODUTO") <> "U"
                _Produto := M->CP_PRODUTO
            else
                msgAlert("Variavel de Pesquisa Vazia")
            endif
        endif
    endif
    aTrab      := {}
    _QTDB2   := 0
    _QTD     := 0
    cDesc := POSICIONE("SB1", 1, xFilial("SB1") + _Produto, "B1_DESC")

	// ASSIS FLAG TESTE
	// msgAlert("Rotina chamada via "+ _PrgChm )
	// RETIRAR 
    DbSelectArea("SB2")
    DbSetOrder(1)
    DbGoTop()
    If DbSeek(xFilial("SB2")  + _Produto)
        While !EOF() .and. (SB2->B2_COD=_Produto)
            _QTDB2 += (SB2->B2_QATU - (SB2->B2_RESERVA + SB2->B2_QEMP + SB2->B2_QEMPSA))
            _QTD += SB2->B2_QATU
            dbSkip()
        enddo
        AADD(aTrab,{ "zARM","C", 2, 0 })
        AADD(aTrab,{ "zENDERE" ,"C", 15, 0 })
        AADD(aTrab,{ "zLOTE" ,"C", 15, 0 })
        AADD(aTrab,{ "zDATA" ,"C", 10, 0 })
        AADD(aTrab,{ "zDATA1" ,"C", 10, 0 })
        AADD(aTrab,{ "zSERIE" ,"C", 25, 0 })
        AADD(aTrab,{ "zQUANT"  ,"N", 4, 0 })
        AADD(aTrab,{ "zDISPO"  ,"N", 4, 0 })
        cArqDBF0 := CriaTrab( aTrab, .T. )
        cArqNTX0 := CriaTrab( NIL, .F. )
        Use &cArqDBF0 Alias "TSLB" Exclusive New

        cQuery := " SELECT SBF.BF_PRODUTO AS COD_PRO, SBF.BF_LOCAL AS ARMAZEM, SBF.BF_QUANT AS QTDLOC, SBF.BF_LOCALIZ AS ENDERE, SBF.BF_LOTECTL AS LOTES, (SBF.BF_QUANT - SBF.BF_EMPENHO) AS DISPONIVEL, "
        cQuery += " SBF.BF_NUMSERI AS SERIE, "
        cQuery += " CONVERT(varchar(10),CAST((SELECT TOP 1 B8_DTVALID AS B8VALIDA FROM " + RetSqlName("SB8") + " AS SB8 WHERE (D_E_L_E_T_ = ' ') AND (B8_PRODUTO = SBF.BF_PRODUTO) AND (B8_LOTECTL = SBF.BF_LOTECTL) AND (B8_LOCAL = SBF.BF_LOCAL)) AS date), 103) AS VALIDA, "
        cQuery += " CONVERT(varchar(10),CAST((SELECT TOP 1 B8_DFABRIC AS B8FABRIC FROM " + RetSqlName("SB8") + " AS SB8 WHERE (D_E_L_E_T_ = ' ') AND (B8_PRODUTO = SBF.BF_PRODUTO) AND (B8_LOTECTL = SBF.BF_LOTECTL) AND (B8_LOCAL = SBF.BF_LOCAL)) AS date), 103) AS DFABRIC "
        cQuery += " FROM " + RetSqlName("SBF") + " AS SBF "
        cQuery += " WHERE (SBF.BF_PRODUTO = '"+_Produto+"') AND (SBF.BF_QUANT>0) AND (SBF.D_E_L_E_T_ <> '*')"

        //MemoWrit("c:\temp\CLSBF.sql",cQuery)
        dbUseArea(.T.,"TOPCONN", TCGenQry(,,cQuery),"TSLB1", .F., .T.)
        COUNT TO nRecCount
        If nRecCount > 0
            dbSelectArea("TSLB1")
            dbGoTop()
            While !EOF()
                _zARM    := TSLB1->ARMAZEM
                _zQUANT  := TSLB1->QTDLOC
                _zENDERE := TSLB1->ENDERE
                _zLOTE   := TSLB1->LOTES
                _zSERIE  := TSLB1->SERIE
                _zDATA   := TSLB1->VALIDA
                _zDATA1  := TSLB1->DFABRIC
                _zDISPO  := TSLB1->DISPONIVEL
                DbSelectarea("TSLB")
                RECLOCK( "TSLB", .T. )
					TSLB->zARM     := _zARM
					TSLB->zQUANT   := _zQUANT
					TSLB->zENDERE  := _zENDERE
					TSLB->zLOTE    := _zLOTE
					TSLB->zSERIE   := _zSERIE
					TSLB->zData    := _zDATA
					TSLB->zData1   := _zDATA1
					TSLB->zDISPO   := _zDISPO
                MSUNLOCK()

                dbSelectArea("TSLB1")
                dbSkip()
            EndDo

            dbselectarea("TSLB")
            DbGoTop()
            // AADD(aCampos,{"MARK"      ,"BORDERO" })
            AADD(aCampos,{"zARM"   ,"ARM" })
            AADD(aCampos,{"zENDERE","ENDERECO" })
            AADD(aCampos,{"zLOTE"  ,"LOTE"  })
            AADD(aCampos,{"zDATA"  ,"VALIDADE"})
            AADD(aCampos,{"zDATA1" ,"D.FABRIC"})
            AADD(aCampos,{"zSERIE" ,"SERIE"  })
            AADD(aCampos,{"zQUANT" ,"QTD(B7)"})
            AADD(aCampos,{"zDISPO" ,"DISP(B7)"})

        EndIf
        TSLB1->(dbCloseArea())

		//**********************************************************
		// COMPRAS **************************************************
		//***********************************************************
        AADD(aTrabc7,{ "zPED","C", 6, 0 })
        AADD(aTrabc7,{ "zQUANT"  ,"N", 4, 0 })
        AADD(aTrabc7,{ "zDATA" ,"C", 10, 0 })
        AADD(aTrabc7,{ "zENTRE" ,"C", 10, 0 })
        AADD(aTrabc7,{ "zFORN" ,"C", 30, 0 })
        cArqDBF0 := CriaTrab( aTrabc7, .T. )
        cArqNTX0 := CriaTrab( NIL, .F. )
        Use &cArqDBF0 Alias "TSC7" Exclusive New
        cQRYCMP := "SELECT SC7.C7_PRODUTO AS COD_PROD, SC7.C7_QUANT AS QTD, SC7.C7_PRECO AS UNITARIO, SC7.C7_TOTAL AS SUBTOTAL, SC7.C7_LOCAL AS ARMAZEM, SC7.C7_OBS AS OBS, "
        cQRYCMP +=       " SC7.C7_ENCER AS ENCERRADO, CONVERT(varchar(10),CAST(SC7.C7_EMISSAO AS DATE),103) AS EMISSAO, SC7.C7_NUM AS PEDIDO,  "
        cQRYCMP +=       " SC7.C7_QUJE AS QTD_JE, (SC7.C7_QUANT - SC7.C7_QUJE) AS SALDO, SC7.C7_QTDSOL, SC7.C7_FORNECE AS COD_FORN, "
        cQRYCMP +=       " SA2.A2_NOME AS FORNECEDOR, CONVERT(varchar(10),CAST(SC7.C7_DATPRF AS DATE),103) AS ENTREGA "
        cQRYCMP +=  " FROM " + RetSqlName("SC7") + " AS SC7  INNER JOIN "
        cQRYCMP +=       " " + RetSqlName("SA2") + " AS SA2 ON SC7.C7_FORNECE = SA2.A2_COD "
        cQRYCMP += " WHERE (SC7.D_E_L_E_T_ = ' ') AND (SA2.D_E_L_E_T_ = ' ') AND (SC7.C7_ENCER = ' ') AND ((SC7.C7_QUANT - SC7.C7_QUJE) > 0 ) AND (SC7.C7_PRODUTO = '"+_Produto+"')"
        //MemoWrit( "c:\temp\CLSC7.sql", cQRYCMP )
        dbUseArea(.T.,"TOPCONN", TCGenQry(,,cQRYCMP),"TSLB1", .F., .T.)
        COUNT TO c7nRecCount
        If c7nRecCount > 0
            dbSelectArea("TSLB1")
            dbGoTop()
            While !EOF()
                _zPED    := TSLB1->PEDIDO
                _zQUANT  := TSLB1->SALDO
                _zDATA   := TSLB1->EMISSAO
                _zENTRE  := TSLB1->ENTREGA
                _zFORN   := TSLB1->FORNECEDOR
                DbSelectarea("TSC7")
                RECLOCK( "TSC7", .T. )
                	TSC7->zPED    := _zPED
					TSC7->zQUANT  := _zQUANT
					TSC7->zDATA   := _zDATA
					TSC7->zENTRE  := _zENTRE
					TSC7->zFORN   := _zFORN
                MSUNLOCK()
                dbSelectArea("TSLB1")
                dbSkip()
            EndDo
            dbselectarea("TSC7")
            DbGoTop()
            AADD(aCamposc7,{"zPED"   ,"PEDIDO" })
            AADD(aCamposc7,{"zQUANT" ,"QTD."  })
            AADD(aCamposc7,{"zENTRE" ,"PREVISAO DE ENTREGA"})
            AADD(aCamposc7,{"zDATA"  ,"EMISSAO"  })
            AADD(aCamposc7,{"zFORN"  ,"FORNECEDOR"})
        EndIf
        TSLB1->(dbCloseArea())

		//**********************************************************
		// FIM COMPRAS *********************************************
		//**********************************************************
        DEFINE MSDIALOG oNewDialog TITLE 'PRODUTO ' + _Produto + " " FROM 000, 000  TO 500, 1024 COLORS 0, 16777215 PIXEL
        @ 10 , 010 SAY  cDesc OF oNewDialog PIXEL SIZE 250,010
        @ 20,  010 SAY "Estoque : Quantidade / Disponivel  -> " + AllTrim( TRANSFORM(_QTD,"@E 999,999") )+ " / " + AllTrim( TRANSFORM(_QTDB2,"@E 999,999") ) OF oNewDialog PIXEL SIZE 200,010
        if nRecCount <> 0
            @ 30,010 TO 150,500 BROWSE "TSLB" FIELDS aCampos
        endif
        if c7nRecCount <> 0
            @ 152,010 SAY  "*** COMPRAS ***"  OF oNewDialog PIXEL SIZE 150,010
            @ 160,010 TO 230,500 BROWSE "TSC7" FIELDS aCamposc7
        endif
        @ 232,010 BUTTON '&Ok' SIZE 35 ,15 ACTION  (nopcao := 1, oNewDialog:End()) Of oNewDialog PIXEL
        @ 232,060 BUTTON '&Preços' SIZE 35 ,15 ACTION  U_PRCTABS(_Produto) Of oNewDialog PIXEL
        ACTIVATE MSDIALOG oNewDialog CENTERED
        TSLB->(dbCloseArea())
        TSC7->(dbCloseArea())
    else
        msgAlert("Codigo "+ _Produto + " Sem Movimentação.")
    endif
    if alltrim(_PrgChm)="MATA106" .or. alltrim(_PrgChm)="MATA105"
        SetKey(VK_F10, {|| U_ENDEPRD('SCP->CP_PRODUTO')})
    elseif  alltrim(_PrgChm)="MATA010"
        SetKey(VK_F10, {|| U_ENDEPRD('SB1->B1_COD')})
    endif
    RestArea( aArea )
return

User Function PRCTABS(_cProduto)

    Local oJanDialog
    Local jArea := GetArea()
    Local cDesc := ""
    Local cQRYCMP := ""
    Local cTrabc7   := {}
    Local cCamposc7 := {}
    Local _PrLista := 0

    AADD(cTrabc7,{ "zTAB","C", 6, 0 })
    AADD(cTrabc7,{ "zDESCRI" ,"C", 50, 0 })
    AADD(cTrabc7,{ "zPRECO"  ,"C", 10, 0 })
    xArqDBF0 := CriaTrab( cTrabc7, .T. )
    Use &xArqDBF0 Alias "TSB7" Exclusive New

    cQRYCMP := "SELECT DISTINCT DA1.DA1_CODTAB AS CTABELA, DA1.DA1_CODPRO AS CODPROD, SB1.B1_DESC AS PRODUTO, DA0.DA0_DESCRI AS NTABELA, "
    cQRYCMP += "(SELECT MAX(DA1_DATVIG) AS wDATVIG FROM " + RetSqlName("DA1") + " AS XA1 WHERE(D_E_L_E_T_ = ' ') AND "
    cQRYCMP += "(DA1.DA1_CODTAB = DA1_CODTAB) AND (DA1.DA1_CODPRO = DA1_CODPRO)) AS INICIO_VIG, "
    cQRYCMP += "(SELECT MAX(DA1_PRCVEN) AS VENDA FROM " + RetSqlName("DA1") + " AS XA1 WHERE(D_E_L_E_T_ = ' ') AND "
    cQRYCMP += "(DA1.DA1_CODTAB = DA1_CODTAB) AND (DA1.DA1_CODPRO = DA1_CODPRO)) AS PRECO_TAB, "
    cQRYCMP += "DA0.DA0_DATATE, SB1.B1_PRV1 AS PRECO_LISTA "
    cQRYCMP += "FROM " + RetSqlName("SB1") + " AS SB1 "
    cQRYCMP += "LEFT OUTER JOIN " + RetSqlName("DA1") + " AS DA1 ON SB1.B1_COD = DA1.DA1_CODPRO "
    cQRYCMP += "INNER JOIN " + RetSqlName("DA0") + " AS DA0 ON DA0.DA0_CODTAB = DA1.DA1_CODTAB "
    cQRYCMP += "WHERE (DA0.D_E_L_E_T_ = '') AND (DA1.D_E_L_E_T_ = '') AND (SB1.D_E_L_E_T_ = '') AND (DA0.DA0_ATIVO = '1') AND "
    cQRYCMP += "(DA1.DA1_ATIVO = '1') AND (DA1.DA1_CODPRO = '"+_cProduto+"')"
    //MemoWrit("c:\temp\CLSB7.sql",cQRYCMP)
    dbUseArea(.T.,"TOPCONN", TCGenQry(,,cQRYCMP),"TSLB7", .F., .T.)
    COUNT TO b1nRecCount
    If b1nRecCount > 0
        dbSelectArea("TSLB7")
        dbGoTop()
        _PrLista := TSLB7->PRECO_LISTA
        While !EOF()
            _zTAB    := TSLB7->CTABELA
            _zDESCRI := TSLB7->NTABELA
            _zPRECO  := TSLB7->PRECO_TAB
            DbSelectarea("TSB7")
            RECLOCK( "TSB7", .T. )
				TSB7->zTAB    := _zTAB
				TSB7->zDESCRI := _zDESCRI
				TSB7->zPRECO  :=space(10- len(alltrim(TRANSFORM( _zPRECO,"@E 999,999.99"))))+alltrim(TRANSFORM( _zPRECO,"@E 999,999.99"))
            MSUNLOCK()
            dbSelectArea("TSLB7")
            dbSkip()
        EndDo
        
        dbselectarea("TSB7")
        DbGoTop()
        AADD(cCamposc7,{"zTAB"   ,"C.TAB" })
        AADD(cCamposc7,{"zDESCRI","TABELA"  })
        AADD(cCamposc7,{"zPRECO" ,"PREÇO"})
        DEFINE MSDIALOG oJanDialog TITLE 'PRODUTO ' + _cProduto + " " FROM 000, 000  TO 400, 1024 COLORS 0, 16777215 PIXEL
        @ 10 , 010 SAY  cDesc OF oJanDialog PIXEL SIZE 250,010
        @ 20,  010 SAY "Preço de Lista  -> " + AllTrim( TRANSFORM(_PrLista,"@E 999,999.99") ) OF oJanDialog PIXEL SIZE 200,010
        if b1nRecCount <> 0
            @ 030,010 SAY  "PREÇOS NAS TABELAS "  OF oJanDialog PIXEL SIZE 150,010
            @ 040,010 TO 180,300 BROWSE "TSB7" FIELDS cCamposc7
        endif
        @ 185,010 BUTTON '&Ok' SIZE 35 ,15 ACTION  (oJanDialog:End()) Of oJanDialog PIXEL
        ACTIVATE MSDIALOG oJanDialog CENTERED
    endif
	TSLB7->(dbCloseArea())
    TSB7->(dbCloseArea())
    RestArea( jArea )
return Nil