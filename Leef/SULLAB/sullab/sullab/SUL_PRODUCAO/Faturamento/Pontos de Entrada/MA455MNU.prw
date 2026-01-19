#INCLUDE "RWMAKE.CH"
#Include "Topconn.ch"
#include "protheus.ch"

User function MA455MNU()   
Local aRetorno := {}
SetKey(VK_F12, {|| U_MATR777N()})
SetKey(VK_F11, {|| U_OI_PD()})
SetKey(VK_F9, {|| U_ETQNF01()})
SetKey(VK_F8, {|| U_zExempF1()})
AAdd( aRetorno, { "Pick-List", "U_MATR777N", 2, 0 ,NIL} )
AAdd( aRetorno, { "Obs.Interna.", "U_OI_PD", 2, 0 ,NIL} )
AAdd( aRetorno, { "Etiqueta.", "U_ETQNF01", 2, 0 ,NIL} )
AAdd( aRetorno, { "zExempF1", "U_zExempF1", 2, 0 ,NIL } )
Return( aRetorno ) 

User function OI_PD()
local oNewDialog
local _nC5_OBSINT := ""
local _nC5_OBSNOT := ""
Local aArea := GetArea()
local nopcao:=0
local _Nfpedido := ""
Local nContador :=0
Local nRecCount :=0
Local _CCodCli := ""
Local cQuery :=""
Local cConPed :=""

Private TRB	 := GetNextAlias() //Alias Tabela Temporária
Private TRC	 := GetNextAlias() //Alias Tabela Temporária

SetKey(VK_F11, {||})
aTrab      := {}
bTrab      := {}
aCampos := {}
bCampos := {}
nopcao:=0
_Pedido := SC9->C9_PEDIDO
_CCodCli:= SC9->C9_CLIENTE
If Select("TRB") > 0 
     dbSelectArea("TRB") 
     dbCloseArea() 
EndIf 
If Select("TRB1") > 0 
     dbSelectArea("TRB1") 
     dbCloseArea() 
EndIf 
If Select("TRC") > 0 
     dbSelectArea("TRC") 
     dbCloseArea() 
EndIf 
If Select("TRC1") > 0 
     dbSelectArea("TRC1") 
     dbCloseArea() 
EndIf 
DbSelectArea("SC5")      
DbSetOrder(1)            
If DbSeek(xFilial("SC5")  + _Pedido)
 _nC5_OBSINT := NoAcento(OemToAnsi(C5_OBSINT))
 _nC5_OBSNOT :=NoAcento(OemToAnsi(C5_MENNOTA))
 ////////////////////////////////////////////
 ////// ROTINA VER AS IMPRESSOES - INICIO ///
 ////////////////////////////////////////////
 // AADD(aTrab,{ "MARK"   ,"C", 02, 0 })
 AADD(aTrab,{ "zPEDIDO","C", 6, 0 })
 AADD(aTrab,{ "zDATA"  ,"D", 8, 0 })
 AADD(aTrab,{ "zHORA" ,"C", 5, 0 })
 AADD(aTrab,{ "zUSUARIO" ,"C", 15, 0 })
 AADD(aTrab,{ "zIMPRESS" ,"C", 40, 0 })
 
 //cArqDBF0 := CriaTrab( aTrab, .T. )
 //cArqNTX0 := CriaTrab( NIL, .F. )
 //Use &cArqDBF0 Alias "TRB" Exclusive New

//-------------------
//Criação do objeto
//-------------------
If (Select(TRB) > 0)
    oTRB:Delete()
EndIf
oTRB := FWTemporaryTable():New( TRB, aTrab )
oTRB:AddIndex("01", { "zPEDIDO" } )	
oTRB:Create()
 
 
 cQuery := " SELECT DISTINCT Z4_PEDIDO AS zPEDIDO, Z4_DATA AS zDATA,LEFT(Z4_HORA, 5) AS zHORA, Z4_USUARIO AS zUSUARIO, Z4_IMPRESS AS zIMPRESS FROM SZ4010 "
 cQuery += " WHERE Z4_PEDIDO='"+_Pedido+"' AND D_E_L_E_T_ <> '*'"
 MemoWrit("CLSZ4.sql",cQuery)
 dbUseArea(.T.,"TOPCONN", TCGenQry(,,cQuery),"TRB1", .F., .T.)
 dbSelectArea("TRB1")
 dbGoTop()
 COUNT TO nRecCount
 If nRecCount > 0
	dbSelectArea("TRB1")
	dbGoTop()
	While !EOF()
		_zPEDIDO := TRB1->zPEDIDO
		_zDATA  := ctod(right(TRB1->zDATA,2) + "/" + substr(TRB1->zDATA,5,2) + "/" + left(TRB1->zDATA,4))
		_zUSUARIO := TRB1->zUSUARIO
		_zHORA  := TRB1->zHORA
		_zIMPRESS  := TRB1->zIMPRESS
		
		DbSelectarea(TRB)
		(TRB)->(DBAppend()) //RECLOCK( "TRB", .T. )
		(TRB)->zPEDIDO  := _zPEDIDO
		(TRB)->zUSUARIO := _zUSUARIO
		(TRB)->zDATA    := _zDATA
		(TRB)->zHORA    := _zHORA
		(TRB)->zIMPRESS := _zIMPRESS
		(TRB)->(DBCommit()) //MSUNLOCK()
		dbSelectArea("TRB1")
		dbSkip()
	EndDo
	
	TRB1->(dbCloseArea())	
	dbselectarea(TRB)
	(TRB)->(DbGoTop())
	// AADD(aCampos,{"MARK"      ,"BORDERO" })
	AADD(aCampos,{"zPEDIDO"   ,"PEDIDO" })
	AADD(aCampos,{"zDATA"     ,"DATA"})
	AADD(aCampos,{"zHORA"    ,"HORA"  })
	AADD(aCampos,{"zUSUARIO"    ,"USUARIO"  })
	AADD(aCampos,{"zIMPRESS"    ,"IMPRESSORA"  })
	
//	@ 100,1 TO 500,640 DIALOG oDlg2 TITLE "Impressoes do Pedido " + _Pedido
//	@ 10,7 TO 170,320 BROWSE "TRB" FIELDS aCampos  MARK "MARK"
//	@ 180,80 BUTTON "_Ok"       SIZE 40,15 ACTION fcontinua()
//	@ 180,160 BUTTON "_Cancela" SIZE 40,15 ACTION fSai()
//	ACTIVATE DIALOG oDlg2 CENTERED
 EndIf
 ////////////////////////////////////////////
 ////// FINAL - ROTINA VER AS IMPRESSOES ////////////
 ////////////////////////////////////////////

 ////////////////////////////////////////////////////////////
 ////// ROTINA VER AS PEDIDOS PROXIMOS 7 DIAS DO CLIENTE  ///
 ////////////////////////////////////////////////////////////
 AADD(bTrab,{ "zPEDIDO","C", 6, 0 })
 AADD(bTrab,{ "zDATA"  ,"D", 8, 0 })
 AADD(bTrab,{ "zCODPRO" ,"C", 5, 0 })
 AADD(bTrab,{ "zPRODUTO" ,"C", 15, 0 })
 AADD(bTrab,{ "zSALDO" ,"N", 10, 0 })
 
 //cArqDBF1 := CriaTrab( bTrab, .T. )
 //cArqNTX1 := CriaTrab( NIL, .F. )
 //Use &cArqDBF1 Alias "TRC" Exclusive New 
 
 //-------------------
//Criação do objeto
//-------------------
If (Select(TRC) > 0)
    oTRC:Delete()
EndIf
oTRC := FWTemporaryTable():New( TRC, bTrab )
oTRC:AddIndex("01", { "zPEDIDO" } )	
oTRC:Create()
 
 
 cConPed := " SELECT SC5.C5_NUM AS PEDIDO, SC5.C5_EMISSAO AS EMISSAO,SA1.A1_NOME AS NOME_CLI, "
 cConPed += " SC6.C6_PRIORI AS PRIORIDADE, SC6.C6_PRODUTO AS CODPRO, SC6.C6_QTDVEN AS QTD_PED, SC6.C6_QTDENT AS QTD_ENTR, "
 cConPed += " SC6.C6_QTDVEN - SC6.C6_QTDENT AS SALDO, SC6.C6_PRUNIT AS PRC_LISTA, SC6.C6_PRCVEN AS UNITARIO, (SC6.C6_QTDVEN - SC6.C6_QTDENT) * SC6.C6_PRCVEN AS SUB_TOTAL_SALDO, "
 cConPed += " SC6.C6_TES AS TES, SC6.C6_LOCAL AS ARMAZEM, SC6.C6_CF AS CFOP,  SC6.C6_ENTREG AS ENTREGA, SB1.B1_DESC AS PRODUTO,SA3.A3_NREDUZ AS VENDEDOR, "
 cConPed += " SC5.C5_TRANSP AS COD_TRANSP, "
 cConPed += " (SELECT A4_NOME AS wDATVIG FROM " +RetSqlName("SA4") + " AS XA1 WHERE (D_E_L_E_T_ = ' ') AND (SC5.C5_TRANSP = A4_COD)) AS TRANSPORTADORA,"
 cConPed += " SC5.C5_CLIENTE AS COD_CLI"
 cConPed += " FROM " + RetSqlName("SC5") + " AS SC5 INNER JOIN "
 cConPed += " " + RetSqlName("SC6") + " AS SC6 ON SC5.C5_NUM = SC6.C6_NUM INNER JOIN "
 cConPed += " " + RetSqlName("SA1") + " AS SA1 ON SC5.C5_CLIENTE = SA1.A1_COD INNER JOIN "
 cConPed += " " + RetSqlName("SA3") + " AS SA3 ON SC5.C5_VEND1 = SA3.A3_COD INNER JOIN "
 cConPed += " " + RetSqlName("SB1") + " AS SB1 ON SC6.C6_PRODUTO = SB1.B1_COD "
 cConPed += "  WHERE (SC6.C6_CLI='"+_CCodCli+"') AND "
 cConPed += " (SC6.C6_ENTREG>'" + DTOS(date()) + "') AND (SC6.C6_ENTREG<='" + DTOS((date()+7)) + "') AND "
 cConPed += " (SC6.C6_BLQ = '  ') AND "
 cConPed += " (SC6.D_E_L_E_T_ = ' ') AND (SB1.D_E_L_E_T_ = ' ') AND (SA1.D_E_L_E_T_ = ' ') AND (SA3.D_E_L_E_T_ = ' ') AND (SC5.D_E_L_E_T_ = ' ') "  
 dbUseArea(.T.,"TOPCONN", TCGenQry(,,cConPed),"TRC1", .F., .T.)
 COUNT TO nContador
 If nContador > 0
	dbSelectArea("TRC1")
	dbGoTop()
	_XPEDIDO:=""
	While !EOF()
		_zPEDIDO := TRC1->PEDIDO
		_zDATA   := ctod(right(TRC1->ENTREGA,2) + "/" + substr(TRC1->ENTREGA,5,2) + "/" + left(TRC1->ENTREGA,4))
		_zCODPRO := TRC1->CODPRO
		_zPRODUTO := TRC1->PRODUTO
		_zSALDO   := TRC1->SALDO
        IF  _XPEDIDO <> TRC1->PEDIDO
        	_XPEDIDO:= TRC1->PEDIDO
			
			DbSelectarea(TRC)
			(TRC)->(DBAppend()) //RECLOCK( "TRC", .T. )
			(TRC)->zPEDIDO  := _zPEDIDO
			(TRC)->zDATA    := _zDATA
			(TRC)->zCODPRO  := _zCODPRO
			(TRC)->zPRODUTO := _zPRODUTO
			(TRC)->zSALDO   := _zSALDO
			(TRC)->(DBCommit()) //MSUNLOCK()
        else	
			DbSelectarea(TRC)
			RECLOCK( TRC, .F. )
			(TRC)->zCODPRO  := "999999"
			(TRC)->zPRODUTO := "MAIS DE 1 ITEM"
			(TRC)->zSALDO   += _zSALDO
			(TRC)->(MSUNLOCK())
	    ENDIF
		dbSelectArea("TRC1")
		dbSkip()
	EndDo
    TRC1->(dbCloseArea())	
	dbselectarea(TRC)
	(TRC)->(DbGoTop())
	AADD(bCampos,{"zPEDIDO"   ,"PEDIDO" })
	AADD(bCampos,{"zDATA"     ,"ENTREGA"})
	AADD(bCampos,{"zCODPRO"   ,"CODIGO"  })
	AADD(bCampos,{"zPRODUTO"  ,"PRODUTO"  })
	AADD(bCampos,{"zSALDO"    ,"SALDO"  })
 EndIf
 /////////////////////////////////////////////////////////////
 ////// FINAL - ROTINA PEDIDOS PROXIMOS 7 DIAS DO CLIENTE  ///
 /////////////////////////////////////////////////////////////
 nLinJan := 230
 LI_7D:= 110
 LI_IM:= 110
 if nRecCount > 0
	nLinJan+=130
 endif
 If nContador > 0
	nLinJan+=130
 endif
 DEFINE MSDIALOG oNewDialog TITLE 'PEDIDO VENDA -> ' + _Pedido + " " FROM 000, 000  TO nLinJan, 700 COLORS 0, 16777215 PIXEL
 @ 10 , 010 SAY  'Observação Interna ' OF oNewDialog PIXEL SIZE 060,009
 @ 20 , 010 GET oMultiGet1 VAR _nC5_OBSINT OF oNewDialog MULTILINE SIZE 290,040 COLORS 0, 16777215 HSCROLL PIXEL
 @ 60 , 010 SAY  'Observação Nota ' OF oNewDialog PIXEL SIZE 060,009
 @ 70 , 010 GET oMultiGet1 VAR _nC5_OBSNOT OF oNewDialog MULTILINE SIZE 290,040 COLORS 0, 16777215 HSCROLL PIXEL
 if nRecCount > 0
	DbSelectarea(TRB)
    @ 110,010 SAY  "Pick-List Impressões"  OF oNewDialog PIXEL SIZE 060,009
    @ 120,010 TO 170,300 BROWSE TRB FIELDS aCampos 
    LI_7D+=60
 endif
 If nContador > 0
	DbSelectarea(TRC)
    @ LI_7D,010 SAY  "ENTREGAS +7 DIAS "  OF oNewDialog PIXEL SIZE 060,009
    @ (LI_7D+10),010 TO (LI_7D+60),300 BROWSE (TRC) FIELDS bCampos 
 endif
 @ 20,310 BUTTON '&Ok' SIZE 35 ,15 ACTION  (nopcao := 1, oNewDialog:End()) Of oNewDialog PIXEL
 ACTIVATE MSDIALOG oNewDialog CENTERED
 (TRB)->(dbCloseArea())
 (TRC)->(dbCloseArea())
endif
RestArea( aArea )
SetKey(VK_F11, {|| U_OI_PD()})
return

