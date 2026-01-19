#Include "Topconn.ch"
#Include "Rwmake.ch"
#Include "Protheus.ch"

/*/{Protheus.doc} WMSR001
//Relatorio Analise saldo Empenhos x Separacao
@author Celso Rene
@since 08/08/2019
@version 1.0
@type function
/*/
User Function WMSR001()

Private cPerg           := "WMSR001"+SPACE(3)
Private cCabec1 		:= "PEDIDO DE VENDA: "
Private cCabec2 		:= "Item   Produto          Desc. Produto                                Lote           Q. Orig.   Q. Separ.  Q. Saldo     Prev. Entreg.  "
Private nLin        	:= 80
Private lEnd       		:= .F.
Private CbTxt       	:= ""
Private Tamanho			:= "M"
Private nTipo       	:= 18
Private nLastKey    	:= 0
Private cbtxt      		:= Space(10)
Private cbcont     	    := 00
Private CONTFL      	:= 01
Private	m_pag       	:= 01
Private cLogo       	:= "kll.bmp"
Private _cQry 			:= ""
Private cDesc1      	:= "Rel. Saldos Empenhos x Apanhes"
Private cDesc2      	:= ""
Private cDesc3      	:= ""
Private titulo      	:= "Rel. Saldos Empenhos x Apanhes"
Private lAbortPrint		:= .F.
Private _limite     	:= 70
Private NomeProg   		:= "WMSR001"
Private cString 		:= "DCT"
Private aOrd			:= {}
Private	wnrel       	:= ""
Private	cPag			:= "00"
Private aReturn	     	:= { "Zebrado", 1, "Administracao", 2, 2, 1, "", 1}
Private _aCabec			:= {}
Private	_aItens			:= {}
Private lRet			:= .T.
Private _nProc			:= 0

Pergunte(cPerg,.F.)

    wnrel := SetPrint(cString,NomeProg,cPerg,@titulo,cDesc1,cDesc2,cDesc3,.T.,aOrd,.T.,Tamanho, ,.T.)
    
	
    If aReturn[5] == 1 // OPCAO OK - SetPrint

        SetDefault(aReturn,"DCT")         
		nTipo := If(aReturn[4]==1,15,18)
		
		If nLastKey == 27
			Return
		Endif
		            
            //RptStatus({|| Process(cCabec1,cCabec2,Titulo,nLin) },Titulo)
            Processa( {|| Process(cCabec1,cCabec2,Titulo,nLin) }, "Aguarde...", "Rel. Saldos Empenhos x Apanhes",.F.)

    EndIf


Return()


/*/{Protheus.doc} Process
processamento impressao relatorio
@type function
@author Celso Rene
@since 08/08/2019
@version 1.0
/*/
Static Function Process(cCabec1,cCabec2,Titulo,nLin) 

Local  nRegist      := 0
Local  _cQuery      := ""
Local _cNomeCli     := ""
Local _cRaiz        := ""


_cQuery := " SELECT TABELA.*, (TABELA.D4_QTDEORI - TABELA.DC_QUANT) SALDO_EMP " + chr(13)
_cQuery += " FROM ( " + chr(13)
_cQuery += " SELECT " + chr(13)
_cQuery += " SD4.D4_OP,SD4.D4_COD,SUM(SD4.D4_QTDEORI) AS D4_QTDEORI ,SUM(SD4.D4_QUANT) AS D4_QUANT,SD4.D4_LOCAL,SD4.D4_LOTECTL,SD4.D4_TRT " + chr(13)
_cQuery += " ,SC2.C2_PRODUTO,SC2.C2_QUANT,SC2.C2_QUJE,SC2.C2_PEDIDO,SC2.C2_ITEMPV,SC2.C2_EMISSAO, SC6.C6_ENTREG " + chr(13)
_cQuery += " ,SB1.B1_DESC " + chr(13)
_cQuery += " ,NVL(SUM(DCT.DCT_QTSEPA),0) AS DCT_QTSEPA " + chr(13)
_cQuery += " ,NVL(SUM(SDC.DC_QUANT),0) AS DC_QUANT " + chr(13)
_cQuery += " FROM "+ Retsqlname("SD4")+" SD4  " + chr(13)
_cQuery += " INNER JOIN "+ Retsqlname("SC2")+" SC2 ON SC2.D_E_L_E_T_ <> '*' AND SC2.C2_PEDIDO = '" + mv_par01 + "' AND SC2.C2_NUM + SC2.C2_ITEM + SC2.C2_SEQUEN = SD4.D4_OP AND SC2.C2_PEDIDO <> '' AND SC2.C2_PEDIDO + SC2.C2_ITEMPV <> '' " + chr(13)
_cQuery += " INNER JOIN "+ Retsqlname("SC6")+" SC6 ON SC6.D_E_L_E_T_ <> '*' AND SC6.C6_NUM = SC2.C2_PEDIDO AND SC6.C6_ITEM = SC2.C2_ITEMPV " + chr(13)
_cQuery += " INNER JOIN "+ Retsqlname("SB1")+" SB1 ON SB1.D_E_L_E_T_ <> '*' AND SB1.B1_COD = SD4.D4_COD  " + chr(13)
_cQuery += " LEFT JOIN "+ Retsqlname("DCT")+" DCT ON DCT.D_E_L_E_T_ <> '*' AND DCT.DCT_CODPRO = SD4.D4_COD AND DCT.DCT_LOTE = SD4.D4_LOTECTL AND DCT.DCT_PEDIDO = SC2.C2_PEDIDO " + chr(13)
_cQuery += " LEFT JOIN "+ Retsqlname("SDC")+" SDC ON SDC.D_E_L_E_T_ <> '*' AND SDC.DC_OP = SD4.D4_OP AND SDC.DC_PRODUTO = SD4.D4_COD AND SDC.DC_LOTECTL = SD4.D4_LOTECTL AND SDC.DC_TRT = SD4.D4_TRT AND SDC.DC_ORIGEM = 'SC2' " + chr(13)
_cQuery += " WHERE SD4.D_E_L_E_T_ <> '*'  " + chr(13)
_cQuery += " GROUP BY SD4.D4_OP,SC2.C2_PEDIDO,SC2.C2_ITEMPV,SD4.D4_COD,SD4.D4_LOCAL,SD4.D4_LOTECTL,SD4.D4_TRT" + chr(13)
_cQuery += " ,SC2.C2_PRODUTO,SC2.C2_QUANT,SC2.C2_QUJE,SC2.C2_EMISSAO, SC6.C6_ENTREG " + chr(13)
_cQuery += " ,SB1.B1_DESC " + chr(13)

_cQuery += " UNION ALL " + chr(13)

_cQuery += " SELECT  " + chr(13)
_cQuery += " '' AS D4_OP, SC6.C6_PRODUTO AS D4_COD, SUM(SC9.C9_QTDLIB) AS D4_QTDEORI, SUM(SC9.C9_QTDLIB) AS D4_QUANT, SC9.C9_LOCAL AS D4_LOCAL, SC9.C9_LOTECTL AS D4_LOTECTL,SC9.C9_SEQUEN AS D4_TRT " + chr(13)
_cQuery += " ,SC9.C9_PRODUTO AS C2_PRODUTO, SC6.C6_QTDVEN AS C2_QUANT, SC6.C6_QTDVEN AS C2_QUJE, SC9.C9_PEDIDO AS C2_PEDIDO, SC9.C9_ITEM AS C2_ITEMPV, " + chr(13)
_cQuery += " SC5.C5_EMISSAO AS C2_EMISSAO , SC6.C6_ENTREG AS C6_ENTREG " + chr(13)
_cQuery += " ,SB1.B1_DESC " + chr(13)
_cQuery += " ,NVL(SUM(DCT.DCT_QTSEPA),0) AS DCT_QTSEPA " + chr(13)
_cQuery += " ,NVL(SUM(SDC.DC_QUANT),0) AS DC_QUANT " + chr(13)
_cQuery += " FROM "+ Retsqlname("SC9")+" SC9 " + chr(13)
_cQuery += " INNER JOIN "+ Retsqlname("SC5")+" SC5 ON SC5.D_E_L_E_T_ <> '*' AND SC5.C5_NUM = SC9.C9_PEDIDO  " + chr(13)
_cQuery += " INNER JOIN "+ Retsqlname("SC6")+" SC6 ON SC6.D_E_L_E_T_ <> '*' AND SC6.C6_NUM = SC9.C9_PEDIDO AND SC6.C6_ITEM = SC9.C9_ITEM AND SC6.C6_PRODUTO = SC9.C9_PRODUTO " + chr(13)
_cQuery += " INNER JOIN "+ Retsqlname("SB1")+" SB1 ON SB1.D_E_L_E_T_ <> '*' AND SB1.B1_COD = SC9.C9_PRODUTO " + chr(13)
_cQuery += " LEFT JOIN "+ Retsqlname("DCT")+" DCT ON DCT.D_E_L_E_T_ <> '*' AND DCT.DCT_CODPRO = SC9.C9_PRODUTO AND DCT.DCT_LOTE = SC9.C9_LOTECTL AND DCT.DCT_PEDIDO = SC9.C9_PEDIDO " + chr(13)
_cQuery += " LEFT JOIN "+ Retsqlname("SDC")+" SDC ON SDC.D_E_L_E_T_ <> '*' AND SDC.DC_PEDIDO = SC9.C9_PEDIDO AND SDC.DC_ITEM = SC9.C9_ITEM AND SDC.DC_PRODUTO = SC9.C9_PRODUTO AND SDC.DC_LOTECTL = SC9.C9_LOTECTL AND SDC.DC_SEQ = SC9.C9_SEQUEN AND SDC.DC_ORIGEM = 'SC6' " + chr(13)
_cQuery += " WHERE SC9.D_E_L_E_T_ <> '*'  " + chr(13)
_cQuery += " AND NOT EXISTS (SELECT SC2.C2_NUM + SC2.C2_ITEM + SC2.C2_SEQUEN FROM "+ Retsqlname("SC2")+" SC2 WHERE SC2.C2_PEDIDO + SC2.C2_ITEMPV = SC9.C9_PEDIDO + SC9.C9_ITEM AND SC2.D_E_L_E_T_ <> '*') " + chr(13)
_cQuery += " AND SC9.C9_PEDIDO = '" + mv_par01 + "'  " + chr(13)
_cQuery += " GROUP BY  " + chr(13)
_cQuery += " SC9.C9_PEDIDO , SC9.C9_ITEM ,SC6.C6_PRODUTO , SC9.C9_LOCAL, SC9.C9_LOTECTL , SC9.C9_SEQUEN" + chr(13)
_cQuery += " ,SC9.C9_PRODUTO, SC6.C6_QTDVEN , SC6.C6_QTDVEN , " + chr(13)
_cQuery += " SC5.C5_EMISSAO , SC6.C6_ENTREG  " + chr(13)
_cQuery += " ,SB1.B1_DESC " + chr(13)
_cQuery += " ) TABELA " + chr(13)
_cQuery += " ORDER BY D4_OP, C2_PEDIDO, C2_ITEMPV, D4_COD, D4_TRT, D4_LOTECTL " + chr(13)


    if ( Select( "TMP" ) <> 0 )
		TMP->( DbCloseArea() )
    endif

   // _cQuery := ChangeQuery(_cQuery)

	TcQuery _cQuery New Alias "TMP"

	dbSelectArea("TMP")
	TMP->(dbGoTop())

    if (TMP->( EOF()) )
		MsgInfo("Conforme parametros informados não foi encontrado nenhum registro!","#Registros")
		Return()
    endif 

	//Contando os registros e voltando ao topo da query
    Count To nRegist

    ProcRegua(nRegist) 

    dbSelectarea("SC5")
    dbSetOrder(1)
    dbSeek(xFilial("SC5") + mv_par01 )

    _cNomeCli := Posicione("SA1",1,xFilial("SA1") + SC5->C5_CLIENTE + SC5->C5_LOJACLI , "A1_NOME")

	TMP->(DbGotop())
    While TMP->(!Eof())

        if (nLin > 75) // Salto de Página. Neste caso o formulario tem 65 linhas...
			Cabec(Titulo,cCabec1 + mv_par01 + " - CLIENTE: " + Alltrim(_cNomeCli) ,cCabec2,NomeProg,Tamanho,nTipo, , ,cLogo)
			nLin := 08
		endif

        if (_cRaiz <> TMP->D4_OP + TMP->C2_PEDIDO + TMP->C2_ITEMPV)
            nLin++
            @nLin , 00  PSAY "O.P.: " + Padr( Alltrim(TMP->D4_OP) , 11 ) + " - PRODUTO PAI:" + TMP->C2_PRODUTO  + " - EMISSAO: " + DtoC(StoD(TMP->C2_EMISSAO)) + " - QTD. O.P.: " + Transform(TMP->C2_QUANT  ,PesqPict("SD3","D3_QUANT",10))
            nLin++
            @nLin , 00  PSAY "------------------------------------------------------------------------------------------------------------------------------------"
            nLin++
        endif

        @nLin , 00   PSAY TMP->C2_ITEMPV
        @nLin , 05   PSAY TMP->D4_COD 
        @nLin , 24   PSAY Left(TMP->B1_DESC,42)
        @nLin , 69   PSAY TMP->D4_LOTECTL
        @nLin , 83   PSAY Transform(TMP->D4_QTDEORIG ,PesqPict("SD3","D3_QUANT",10)) 
        @nLin , 94   PSAY Transform(TMP->DC_QUANT    ,PesqPict("SD3","D3_QUANT",10)) 
        @nLin , 105  PSAY Transform(TMP->SALDO_EMP   ,PesqPict("SD3","D3_QUANT",10)) 
        @nLin , 120  PSAY DtoC(StoD(TMP->C6_ENTREG))

        nLin++

        _cRaiz := TMP->D4_OP + TMP->C2_PEDIDO + TMP->C2_ITEMPV

	    IncProc("Empenho: " + Alltrim(TMP->D4_COD) + " - " + Left(TMP->B1_DESC,25))
	    TMP->(DbSkip())
    
    EndDo
    
    dbCloseArea("TMP")

    

SET DEVICE TO SCREEN

If aReturn[5]==1
	dbCommitAll()
	SET PRINTER TO
	OurSpool(wnrel)
Endif

MS_FLUSH()


Return()
