#include 'protheus.ch'
#include 'parmtype.ch'

/*/{Protheus.doc} KLLTW00
Efetua a transferência de produtos via WMS - Seleção por markbrowse

@type function
@author Rafael Scheibler
@since 07/11/2018
@version P12.1.017

@return null
/*/

user function KLLTW00()

Local cquery := ""
Local aTemp := {}
Local _cEndereco := GETMV("ES_ENDALMO")
Local aPrdTmp := {}

Private cDestino	:= ""

//Variáveis para MarkBrowse
Private oMark
Private cMark    :=   GetMark()

Private lInverte := .F.
Private oTempTable 

Private oDlg

    IF !Pergunte('KLLTW00',.T.)
	Return()
    ENDIF

	if Select("TMP") <> 0
	TMP->(DbCloseArea())
    endif

    if Select("TEMP1") <> 0
	TEMP1->(DbCloseArea())
    endif

    if Select("TEMP2") <> 0
	TEMP2->(DbCloseArea())
    endif


    IF MV_PAR01 == 1 //Mostra Ressuprimentos
    	
    	//Ligação da SBF com SDB
    	cquery1 := "SELECT DISTINCT SBF.BF_FILIAL FILIAL,SBF.BF_PRODUTO PRODUTO,SBF.BF_LOCAL LOCAL,SBF.BF_LOCALIZ ENDERECO,SBF.BF_LOTECTL LOTE " +CHR(13)+CHR(10)
    	cquery1 += ",SDB.DB_QUANT AS QUANT, 'RESSUPRIMENTO' AS OP,SDB.DB_DOC DOCTO,SDB.R_E_C_N_O_ RECNOSDB, ZZC.R_E_C_N_O_ RECNOZZC " +CHR(13)+CHR(10)
    	cquery1 += "FROM "+RetSqlName("SBF")+" SBF, "+RetSqlName("SDB")+" SDB, "+RetSqlName("ZZC")+" ZZC " +CHR(13)+CHR(10)
    	cquery1 += "WHERE SBF.D_E_L_E_T_ <> '*' AND SDB.D_E_L_E_T_ <> '*' AND ZZC.D_E_L_E_T_ <> '*' " +CHR(13)+CHR(10)
    	cquery1 += "AND SBF.BF_FILIAL = SDB.DB_FILIAL " +CHR(13)+CHR(10)
    	cquery1 += "AND SBF.BF_PRODUTO = SDB.DB_PRODUTO " +CHR(13)+CHR(10)
    	cquery1 += "AND (SBF.BF_PRODUTO IN (SELECT DISTINCT UPPER(ZZB_PRODUT) FROM "+RetSqlName("ZZB")+" WHERE D_E_L_E_T_ <> '*') OR " +CHR(13)+CHR(10)
		cquery1 += "SBF.BF_PRODUTO IN (SELECT DISTINCT ZZA_PRODUT FROM "+RetSqlName("ZZA")+" WHERE ZZA_PRODUT = ZZC.ZZC_PRODUT AND ZZA_DOCDCF = ZZC.ZZC_DOCDCF AND D_E_L_E_T_ <> '*' AND ZZA_LOCALI = ZZC.ZZC_LOCALI)) " +CHR(13)+CHR(10)
    	cquery1 += "AND SBF.BF_LOTECTL = SDB.DB_LOTECTL " +CHR(13)+CHR(10)
    	cquery1 += "AND SBF.BF_LOCALIZ = SDB.DB_ENDDES AND SBF.BF_LOCALIZ = 'SAIDAALMOX' " +CHR(13)+CHR(10)
    	cquery1 += "AND SDB.DB_ORIGEM = 'SD4' AND SDB.DB_TM = '501' AND SDB.DB_ESTORNO <> 'S' AND SDB.DB_SERVIC <> '905' " +CHR(13)+CHR(10)
    	cquery1 += "AND SDB.DB_TROK <> '*' AND SDB.DB_STATUS = '1' " +CHR(13)+CHR(10)
		cquery1 += "AND SBF.BF_QUANT > 0 "
	
    	//Ligação com ZZC - comando do ressuprimento
    	cquery1 += "AND SDB.DB_DOC = ZZC.ZZC_DOCDCF " +CHR(13)+CHR(10)
    	cquery1 += "AND SDB.DB_PRODUTO = ZZC.ZZC_PRODUT " +CHR(13)+CHR(10)
    	cquery1 += "AND SDB.DB_LOTECTL = ZZC.ZZC_LOTECT " +CHR(13)+CHR(10)
  
    	cquery1 += "ORDER BY SBF.BF_PRODUTO,SBF.BF_LOTECTL " +CHR(13)+CHR(10)
    
		DbUseArea( .T., "TOPCONN", TcGenQry( , , cquery1 ), "TEMP1", .F., .T. )
		TEMP1->(DBGoTOP())

    ENDIF

    IF MV_PAR02 == 1 //Mostra OPs

		cquery2 := "SELECT DISTINCT SBF.BF_FILIAL FILIAL,SBF.BF_PRODUTO PRODUTO,SBF.BF_LOCAL LOCAL,SBF.BF_LOCALIZ ENDERECO,SBF.BF_LOTECTL LOTE,SDB.DB_QUANT QUANT,SD4.D4_OP OP, "  +CHR(13)+CHR(10)
	    cquery2 += "            SDB.DB_DOC DOCTO,SDB.R_E_C_N_O_ RECNOSDB " +CHR(13)+CHR(10)
	    cquery2 += "FROM "+RetSqlName("SBF")+" SBF, "+RetSqlName("SD4")+" SD4, "+RetSqlName("SDB")+" SDB " +CHR(13)+CHR(10)
	    cquery2 += "WHERE SBF.BF_FILIAL = '"+xFilial("SBF")+"' AND SBF.BF_LOCALIZ = '"+_cEndereco+"' " +CHR(13)+CHR(10)
	    cquery2 += "  AND SBF.BF_PRODUTO NOT IN (SELECT DISTINCT ZZB_PRODUT FROM "+RetSqlName("ZZB")+" WHERE ZZB_FILIAL = '"+xFilial("ZZB")+"' AND D_E_L_E_T_ <> '*') " +CHR(13)+CHR(10)
	    cquery2 += "  AND SD4.D4_COD = SBF.BF_PRODUTO " +CHR(13)+CHR(10)
	    cquery2 += "  AND SD4.D4_FILIAL = SBF.BF_FILIAL " +CHR(13)+CHR(10)
	    cquery2 += "  AND (SD4.D4_LOTECTL = SBF.BF_LOTECTL OR SD4.D4_LOTECTL = ' ') " +CHR(13)+CHR(10)
	    cquery2 += "  AND SBF.D_E_L_E_T_ <> '*' AND SD4.D_E_L_E_T_ <> '*' AND SDB.D_E_L_E_T_ <> '*' " +CHR(13)+CHR(10)
	    cquery2 += "  AND SD4.D4_IDDCF <> ' ' AND SD4.D4_QUANT > 0 " +CHR(13)+CHR(10)
	
	    cquery2 += "  AND SDB.DB_LOTECTL = SBF.BF_LOTECTL " +CHR(13)+CHR(10)
	    cquery2 += "  AND SDB.DB_IDDCF = SD4.D4_IDDCF " +CHR(13)+CHR(10)
	    cquery2 += "  AND SDB.DB_ORIGEM = 'SD4' " +CHR(13)+CHR(10)
	    cquery2 += "  AND SDB.DB_ESTORNO <> 'S' " +CHR(13)+CHR(10)
	    cquery2 += "  AND SDB.DB_STATUS = '1' " +CHR(13)+CHR(10)
	    cquery2 += "  AND SDB.DB_TROK <> '*' " +CHR(13)+CHR(10) //somente os que não foram transferidos ainda
	    cquery2 += "  AND SDB.DB_SERVIC <> '905' " //o apanhevl não pode entrar aqui

		cquery2 += "AND SBF.BF_QUANT > 0 "

	    cquery2 += "ORDER BY OP "
	
		DbUseArea( .T., "TOPCONN", TcGenQry( , , cquery2 ), "TEMP2", .F., .T. )
		TEMP2->(DBGoTOP())
		
    ENDIF


//Estrutura da tabela temporária para mostrar o MSbrowse
aAdd(aTemp,{"OK"    	,"C",002					,0}) //Campo Mark
aAdd(aTemp,{"PRODUTO"	,"C",LEN(SBF->BF_PRODUTO)	,0}) //Produto
aAdd(aTemp,{"LOCAL"		,"C",LEN(SBF->BF_LOCAL)		,0}) //Armazém Origem
aAdd(aTemp,{"ENDERECO"	,"C",LEN(SBF->BF_LOCALIZ)	,0}) //Endereço Origem
aAdd(aTemp,{"LOTE"		,"C",LEN(SBF->BF_LOTECTL)	,0}) //Lote
aAdd(aTemp,{"QTDE"      ,"N",014	               	,4}) //Quantidade
aAdd(aTemp,{"OP"        ,"C",LEN(SDC->DC_OP)  		,0}) //OP
aAdd(aTemp,{"PENDENTE"  ,"N",014	               	,4}) //Quantidade Pendente WMS
aAdd(aTemp,{"DOCTO"     ,"C",LEN(ZZC->ZZC_DOCDCF)	,0}) //Documeto Original Movimentação
aAdd(aTemp,{"RECNOSDB"  ,"N",10						,0}) //RECNOSDB
aAdd(aTemp,{"RECNOZZC"  ,"N",10						,0}) //RECNOZZC

If Select("TMP") > 1
	TMP->(DbCloseArea())
EndIf

oTempTable := FWTemporaryTable():New( "TMP", aTemp ) //-> Objeto FWTemporaryTable
oTempTable:Create()

//CARREGA PRODUTOS DO RESSUPRIMENTO
    IF MV_PAR01 == 1
        While TEMP1->(!EOF())

		TMP->(DBAppend(.f.))
			TMP->PRODUTO 	:= TEMP1->PRODUTO
			TMP->LOCAL		:= TEMP1->LOCAL
			TMP->ENDERECO	:= TEMP1->ENDERECO
			TMP->LOTE		:= TEMP1->LOTE
			TMP->QTDE		:= TEMP1->QUANT
			TMP->OP			:= TEMP1->OP
			TMP->PENDENTE	:= WmsSaldoSBF(TEMP1->LOCAL,TEMP1->ENDERECO,TEMP1->PRODUTO,space(20),TEMP1->LOTE,space(6),.F.,.T.,.F.,.T.,'3')
			TMP->DOCTO		:= TEMP1->DOCTO
			TMP->RECNOSDB	:= TEMP1->RECNOSDB
			TMP->RECNOZZC	:= TEMP1->RECNOZZC
		TMP->(DBCommit())

		TEMP1->(DBSkip())
        EndDo
    ENDIF

//CARREGA PRODUTOS DAS OPS
    IF MV_PAR02 == 1
        While TEMP2->(!EOF())

		TMP->(DBAppend(.f.))
			TMP->PRODUTO 	:= TEMP2->PRODUTO
			TMP->LOCAL		:= TEMP2->LOCAL
			TMP->ENDERECO	:= TEMP2->ENDERECO
			TMP->LOTE		:= TEMP2->LOTE
			TMP->QTDE		:= TEMP2->QUANT
			TMP->OP			:= TEMP2->OP
			TMP->PENDENTE	:= WmsSaldoSBF(TEMP2->LOCAL,TEMP2->ENDERECO,TEMP2->PRODUTO,space(20),TEMP2->LOTE,space(6),.F.,.T.,.F.,.T.,'3')
			TMP->DOCTO		:= TEMP2->DOCTO
			TMP->RECNOSDB	:= TEMP2->RECNOSDB
		TMP->(DBCommit())

		TEMP2->(DBSkip())
        EndDo

    ENDIF

nTotReg := Contar("TMP","!Eof()")
TMP->(DbGoTop())

IF nTotReg == 0
	Alert("Não há dados para exibição.")

	//Exclui a tabela temporária TMP
	CloseTMP()

	if Select("TEMP1") <> 0
		TEMP1->(DbCloseArea())
    endif

    if Select("TEMP2") <> 0
		TEMP2->(DbCloseArea())
    endif

	Return()
ELSE
	//Chama função que exibe a janela com MarkBrowse
	SelLista()
ENDIF

return



//=======================================================//
Static Function SelLista(lExecucaoPosterior)

Local _stru		:= {}
Local aCpoBro 	:= {}
Local lRet 		:= .T.
Local lOk		:= .f.

//Define quais colunas serao exibidas na MsSelect
aCpoBro	:= 	{{ "OK"	 		,, "" 					,"@!" },;
           	 { "PRODUTO"	,, "Produto" 			,"@!" },;
           	 { "LOCAL"		,, "Arm." 				,"@!" },;
			 { "ENDERECO"	,, "Endereco" 			,"@!" },;
			 { "LOTE"		,, "Lote" 				,"@!" },;
			 { "QTDE"		,, "Quant" 				,"@E 99999999.999999" },;
			 { "OP"			,, "OP" 				,"@!" },;
			 { "PENDENTE"	,, "Pendente WMS" 		,"@E 99999999.999999" },;
			 { "DOCTO"		,, "Docto. Mov."		,"@!" }}

DbSelectArea("TMP")
DbGotop()

//TELA DE MARCAÇÃO PARA AS ETIQUETAS A IMPRIMIR
   DEFINE MSDIALOG oDlg TITLE "|| S E L E C A O  T R A N S F E R E N C I A S  A L M O X A R I F A D O || " From 9,0 To 360,800 PIXEL

   oFCourier12	:= TFont():New( "Courier",0,-12,,.T.,0,,700,.T.,.F.,,,,,, ) //negrito

   oMark := MsSelect():New("TMP","OK","",aCpoBro,@lInverte,@cMark,{30,1,150,399},,,,,)
   oMark:bMark := {| | Disp()}
   oMark:oBrowse:lCanAllmark := .T.
   oMark:oBrowse:bAllMark :={|| RdMarkAll("TMP", oMark, cMark, "OK")}

   ACTIVATE MSDIALOG oDlg CENTERED ON INIT EnchoiceBar (oDlg,{|| ( lOk:=.T.,oDlg:End() )}, {|| ( lOk:=.F.,oDlg:End() )} )

	if lOk
		U_KLLTW01()
	endif

	//Exclui a tabela temporária TMP
	CloseTMP()

	if Select("TEMP1") <> 0
		TEMP1->(DbCloseArea())
    endif

    if Select("TEMP2") <> 0
		TEMP2->(DbCloseArea())
    endif

Return



//FUNÇÃO PARA MARCAR E DESMARCAR ITENS NO GRID
Static Function Disp()

RecLock("TMP",.F.)
    If Marked("OK")
	TMP->OK := cMark
    Else
	TMP->OK := ""
    Endif
MSUNLOCK()
oMark:oBrowse:Refresh()

Return()


//Função para marcar todos os itens no GRID
Static Function RDMarkAll( cAlias, oMark, cMarca, cCpoMark )
Local nRecno
DbSelectArea( cAlias )
nRecno:=Recno()
DbGoTop()

    Do While !Eof()
	RecLock(cAlias,.F.)

        If Empty(&(cCpoMark))
		Replace &(cCpoMark) With cMarca
        Else
		Replace &(cCpoMark) With "  "
        EndIf
	MsUnlock()
	DbSkip()
    End
DbGoTo(nRecno)
oMark:oBrowse:Refresh()
Return( .T. )


//Fecha tabela temporaria TMP
Static Function CloseTMP()

oTempTable:Delete()

Return