#INCLUDE "RWMAKE.CH"
#Include "Topconn.ch"
#include "protheus.ch"

User function MA461ROT()   
// Ponto de entrada gera item no menu para rodar rotina na preparação do documento de saida.

// Insere um SetKey


// Apaga um SetKey
//SetKey(VK_F12, {||})
Local aRetorno := {}
SetKey(VK_F12, {|| U_MIPD()})
SetKey(VK_F11, {|| U_DIPD()})
SetKey(VK_F10, {|| U_SMSL()})
SetKey(VK_F9, {|| U_CIPD()})
AAdd( aRetorno, { "Ajuste.PV", "U_AJPD", 2, 0 } )
AAdd( aRetorno, { "Soma Selec.", "U_SMSL", 2, 0 } )
// AAdd( aRetorno, { "Impressão LC", "U_ImpLC", 2, 0 } )
AAdd( aRetorno, { "Gera LC", "U_GERALOC", 2, 0 } )
// AAdd( aRetorno, { "Marca Pedido.", "U_MIPD", 2, 0 } )
// AADD( aRetorno, { "Ret.Lib.Estoque", 'U_RL440', 2, 0 } )                  // AINDA NAO ESTA OK.
Return( aRetorno ) 

User function AJPD()
local oNewDialog
local _nC5_TRANSP := ""
local _nC5_CONDPAG := ""
local _nC5_TPFRETE := ""
local _nC5_FRETE := 0.00
local _nC5_MENNOTA:= ""
local _nC5_OBSNFSE:= ""
local _nC5_OBSINT := ""
local _nC5_VEND1 := ""
Local cCombo     := Space(40) 
Local oCombo     := nil
Local aArea := GetArea()
local nopcao:=0
local _Nfpedido := ""
nopcao:=0
_Pedido := SC9->C9_PEDIDO
_Nfpedido := alltrim(SC9->C9_NFISCAL)
DbSelectArea("SC5")      
DbSetOrder(1)            
If DbSeek(xFilial("SC5")  + _Pedido)
 _nC5_TRANSP := C5_TRANSP 
 _nC5_CONDPAG := C5_CONDPAG
 _nC5_FRETE := C5_FRETE
 _nC5_TPFRETE := C5_TPFRETE
  cCombo :=  C5_TPFRETE
 _nC5_MENNOTA:= C5_MENNOTA
 _nC5_OBSINT := NoAcento(OemToAnsi(C5_OBSINT))
 _nC5_OBSNFSE:= NoAcento(OemToAnsi(C5_OBSNFSE))
 _nC5_VEND1 := C5_VEND1
 _nC5_PARC1 := C5_PARC1
 _nC5_DATA1 := C5_DATA1
 _nC5_PARC2 := C5_PARC2
 _nC5_DATA2 := C5_DATA2
 _nC5_PARC3 := C5_PARC3
 _nC5_DATA3 := C5_DATA3
 _nC5_PARC4 := C5_PARC4
 _nC5_DATA4 := C5_DATA4
 aItens := {}
 AADD(aItens," ")
 AADD(aItens,"C=CIF")
 AADD(aItens,"F=FOB")
 AADD(aItens,"T=Por Conta Terceiros")
 AADD(aItens,"S=Sem Frete")
 
 if len(_Nfpedido) > 0
    MsgStop("Cuidade Pedido pode esta Encerrado!")
 endif
 DEFINE MSDIALOG oNewDialog TITLE 'Ajuste Ped. Venda : ' + _Pedido + " " FROM 000, 000  TO 360, 600 COLORS 0, 16777215 PIXEL

 @ 010,010 SAY "Transp.    :" OF oNewDialog PIXEL SIZE 070,009
 @ 010,070 MSGET _nC5_TRANSP PICTURE PesqPict('SC5','C5_TRANSP') F3 CpoRetF3('C5_TRANSP','SA4') OF oNewDialog PIXEL SIZE 80,009 HASBUTTON 
 
 @ 020,010 SAY 'Cond.Pagto :' OF oNewDialog PIXEL SIZE 070,009
 @ 020,070 MSGET _nC5_CONDPAG PICTURE PesqPict('SC5','C5_CONDPAG') F3 CpoRetF3('C5_CONDPAG','SE4') OF oNewDialog PIXEL SIZE 80,009 HASBUTTON
 
 @ 030,010 SAY 'Frete      :'  OF oNewDialog PIXEL SIZE 060,009
 @ 030,070 MSGET _nC5_FRETE PICTURE PesqPict('SC5','C5_FRETE') OF oNewDialog PIXEL SIZE 040,009
 
 @ 040,010 SAY 'Tp.Frete   :'  OF oNewDialog PIXEL SIZE 060,009
 @ 040,070 MSGET _nC5_TPFRETE PICTURE PesqPict('SC5','C5_TPFRETE') OF oNewDialog PIXEL SIZE 040,006 
// @ 040,070 COMBOBOX oCombo VAR cCombo ITEMS aItens SIZE 80,09 of oNewDialog PIXEL 

 @ 050,010 SAY "Vendedor   :" OF oNewDialog PIXEL SIZE 070,009
 @ 050,070 MSGET _nC5_VEND1 PICTURE PesqPict('SA3','C5_VEND1') F3 CpoRetF3('C5_VEND1','SA3') OF oNewDialog PIXEL SIZE 80,009 HASBUTTON 
 
 @ 060,010 SAY 'Mensg. NOTA:' OF oNewDialog PIXEL SIZE 060,009
 @ 060,070 MSGET _nC5_MENNOTA PICTURE PesqPict('SC5','C5_MENNOTA') OF oNewDialog PIXEL SIZE 160,009
 if _nC5_CONDPAG = '033'
    @ 070,010 SAY 'Parcela 1  : ' OF oNewDialog PIXEL SIZE 060,009
    @ 070,070 MSGET _nC5_PARC1 PICTURE PesqPict('SC5','C5_PARC1') OF oNewDialog PIXEL SIZE 045,009
    @ 070,115 SAY  'Vecto : ' OF oNewDialog PIXEL SIZE 060,009
    @ 070,130 MSGET _nC5_DATA1 PICTURE PesqPict('SC5','C5_DATA1') OF oNewDialog PIXEL SIZE 040,009

    @ 080,010 SAY 'Parcela 2  : ' OF oNewDialog PIXEL SIZE 060,009
    @ 080,070 MSGET _nC5_PARC2 PICTURE PesqPict('SC5','C5_PARC2') OF oNewDialog PIXEL SIZE 045,009
    @ 080,115 SAY  'Vecto : ' OF oNewDialog PIXEL SIZE 060,009
    @ 080,130 MSGET _nC5_DATA2 PICTURE PesqPict('SC5','C5_DATA2') OF oNewDialog PIXEL SIZE 040,009

    @ 090,010 SAY 'Parcela 3  : ' OF oNewDialog PIXEL SIZE 060,009
    @ 090,070 MSGET _nC5_PARC3 PICTURE PesqPict('SC5','C5_PARC3') OF oNewDialog PIXEL SIZE 045,009
    @ 090,115 SAY  'Vecto : ' OF oNewDialog PIXEL SIZE 060,009
    @ 090,130 MSGET _nC5_DATA3 PICTURE PesqPict('SC5','C5_DATA3') OF oNewDialog PIXEL SIZE 040,009

    @ 100,010 SAY 'Parcela 4  : ' OF oNewDialog PIXEL SIZE 060,009
    @ 100,070 MSGET _nC5_PARC4 PICTURE PesqPict('SC5','C5_PARC4') OF oNewDialog PIXEL SIZE 045,009
    @ 100,115 SAY  'Vecto : ' OF oNewDialog PIXEL SIZE 060,009
    @ 100,130 MSGET _nC5_DATA4 PICTURE PesqPict('SC5','C5_DATA4') OF oNewDialog PIXEL SIZE 040,009
    
 endif
 @ 110 , 010 SAY  'Observação Interna ' OF oNewDialog PIXEL SIZE 060,009
 @ 120 , 010 GET oMultiGet1 VAR _nC5_OBSINT OF oNewDialog MULTILINE SIZE 200,40 COLORS 0, 16777215 HSCROLL PIXEL
 @ 160,010 BUTTON '&Cancela' SIZE 55 ,15 ACTION  oNewDialog:End() Of oNewDialog PIXEL
 @ 160,070 BUTTON '&Grava' SIZE 35 ,15 ACTION  (nopcao := 1, oNewDialog:End()) Of oNewDialog PIXEL

 
 ACTIVATE MSDIALOG oNewDialog CENTERED

// _nC5_TPFRETE:=     Str(ASCAN(aItens, cCombo)) 

 if nopcao =1 
  RecLock("SC5",.F.)
  SC5->C5_MENNOTA := _nC5_MENNOTA
  SC5->C5_TRANSP := _nC5_TRANSP
  SC5->C5_VEND1 :=  _nC5_VEND1
  SC5->C5_CONDPAG :=_nC5_CONDPAG
  SC5->C5_FRETE := _nC5_FRETE 
  SC5->C5_TPFRETE :=_nC5_TPFRETE 
  SC5->C5_MENNOTA :=_nC5_MENNOTA
  SC5->C5_OBSNFSE :=_nC5_OBSNFSE
  SC5->C5_PARC1 := _nC5_PARC1
  SC5->C5_DATA1 := _nC5_DATA1
  SC5->C5_PARC2 := _nC5_PARC2
  SC5->C5_DATA2 := _nC5_DATA2
  SC5->C5_PARC3 := _nC5_PARC3
  SC5->C5_DATA3 := _nC5_DATA3
  SC5->C5_PARC4 := _nC5_PARC4
  SC5->C5_DATA4 := _nC5_DATA4
  SC5->C5_OBSINT := ALLTRIM(_nC5_OBSINT)
  MsUnlock("SC5")
 else
  // MsgStop("Saindo sem Alterar Especie/Volume !")
 endif
endif
RestArea( aArea )
return   

// *************************** FUNCAO QUE SOMA OS MARCADOS **************************************

User function SMSL()
local oNewDialog
local _nC9_TOTAL := 0.00
local _nC9_CONTA := 0
Local aArea := GetArea()
Local _NAOJUNTA := .F.
local nopcao := 0
Local _xni := 0
local _Nfpedido := ""
local _ListaPed := ""
Local _Frete    := ""
Local _Pedidos  := {}
Local _Texto := ""
Local _OBSINT := ""
Local _NoMark := .T.
local cQuery := ""
Local _cAlias		:= GetNextAlias()    
private cIteMark := ThisMark()

nopcao:=0
// ,SDC.DC_LOCALIZ,
cQuery := "SELECT DISTINCT SC9.C9_PEDIDO,SC9.C9_ITEM,SC9.C9_SEQUEN,SC9.C9_OK,SC9.C9_QTDLIB,SC9.C9_PRCVEN,(SC9.C9_PRCVEN * SC9.C9_QTDLIB) AS C9_TOTAL,SC9.C9_LOTECTL,SC9.R_E_C_N_O_,"
cQuery += " SC5.C5_FRETE,SC5.C5_CONDPAG,SC5.C5_VEND1,SC5.C5_TRANSP,SC5.C5_CLIENTE,ISNULL( CONVERT( VARCHAR(4096), CONVERT(VARBINARY(4096),SC5.C5_OBSINT)),'') AS C5MEMO,"
cQuery += " (SELECT TOP (100) PERCENT C6_TES AS wDATVIG FROM "+RetSqlName('SC6')+" AS SC6 WHERE (D_E_L_E_T_ = ' ') AND (C6_ITEM = SC9.C9_ITEM) "
cQuery += " AND (C6_PRODUTO = SC9.C9_PRODUTO)AND (C6_NUM = SC9.C9_PEDIDO)) AS C6_TES "
cQuery += " FROM "+RetSqlName('SC9')+" AS SC9 "
cQuery += " INNER JOIN "+RetSqlName('SC5')+" AS SC5 ON SC9.C9_PEDIDO = SC5.C5_NUM "
cQuery += " WHERE SC9.C9_FILIAL = '"+xFilial("SC9")+"' "
cQuery += "   AND SC9.C9_NFISCAL = '         ' "
cQuery += "   AND SC9.C9_OK = '"+cIteMark+"'  "
cQuery += "   AND SC9.D_E_L_E_T_ <> '*' "
cQuery += "   AND SC5.D_E_L_E_T_ <> '*' "
cQuery += "   ORDER BY SC9.C9_PEDIDO,SC9.C9_ITEM"
//Criar alias temporário
TCQUERY cQuery NEW ALIAS (_cAlias)
DbSelectArea(_cAlias)
DbGoTop()
If (_cAlias)->(Eof())
	MsgAlert('Nada Selecionado ',' ATENCAO ')  //"Relatório vazio! Verifique os parâmetros."##"Atenção"
else
  _Nfpedido  := 	(_cAlias)->C9_PEDIDO
 _ListaPed := ""
 _Texto := "" 
 _OBSINT := ALLTRIM((_cAlias)->C5MEMO)
 _ListaPed := _ListaPed + TRANSFORM((_cAlias)->C9_PEDIDO,"@E 999999") 
 AADD(_Pedidos,{(_cAlias)->C9_PEDIDO,(_cAlias)->C5_CONDPAG,(_cAlias)->C5_VEND1,(_cAlias)->C5_TRANSP,(_cAlias)->C5_FRETE,(_cAlias)->C5_CLIENTE,(_cAlias)->C6_TES})
 _nC9_TOTAL := 0.00
 _nC9_CONTA := 0
 While (_cAlias)->(!Eof())
        if (_cAlias)->C9_PEDIDO <> _Nfpedido
            _Nfpedido  := 	(_cAlias)->C9_PEDIDO
            AADD(_Pedidos,{(_cAlias)->C9_PEDIDO,(_cAlias)->C5_CONDPAG,(_cAlias)->C5_VEND1,(_cAlias)->C5_TRANSP,(_cAlias)->C5_FRETE,(_cAlias)->C5_CLIENTE,(_cAlias)->C6_TES})
            _ListaPed := _ListaPed + '; ' + TRANSFORM((_cAlias)->C9_PEDIDO,"@E 999999")
 		endif 
        _nC9_TOTAL := _nC9_TOTAL + (_cAlias)->C9_TOTAL
        _nC9_CONTA := _nC9_CONTA ++ 
	    (_cAlias)->(dBskip())
 EndDo
 if LEN(_Pedidos)>1
    _XCOMP:= _Pedidos[1,2] + _Pedidos[1,3] + _Pedidos[1,4] + _Pedidos[1,6] + _Pedidos[1,7]
    For nopcao := 1 to Len(_Pedidos)	
         _Texto := _Texto + "Ped: " + _Pedidos[nopcao,1] + " - CdPg: " + _Pedidos[nopcao,2] + " - Vnd: " + _Pedidos[nopcao,3] + " - Transp: " + _Pedidos[nopcao,4] + " - Cli :"  + _Pedidos[nopcao,6] +  " - TES:"  + _Pedidos[nopcao,7] + " / Frete: R$ " + Transform(_Pedidos[nopcao,5],"@E 999,999.99") + "  "
	    if  _Pedidos[nopcao,2] + _Pedidos[nopcao,3] + _Pedidos[nopcao,4] + _Pedidos[nopcao,6] + _Pedidos[nopcao,7] <> _XCOMP
           _NAOJUNTA  := .T.
	    endif
   	Next
 else
    _Texto := "Ped: " + _Pedidos[1,1] + " - CdPg: " + _Pedidos[1,2] + " - Vnd: " + _Pedidos[1,3] + " - Transp: " + _Pedidos[1,4] + " - Cli :"  + _Pedidos[1,6] +  " - TES:"  + _Pedidos[1,7] + " / Frete: R$ " + transform(_Pedidos[1,5],"@E 999,999.99") + "  "
 endif
 if _NAOJUNTA
    MsgAlert('OS PEDIDOS NAO SERÃO AGLUTINADOS - VERIFIQUE  (CLIENT,VEND,TRANSP,COND,TES) ' ,' ATENCAO ') 
 endif
 nopcao := 0
 _Nlin:= 50             
 _xni := 0
 DEFINE MSDIALOG oNewDialog TITLE ' TOTAL SELECIONADO ' FROM 000, 000  TO 350, 600 COLORS 0, 16777215 PIXEL
 @ 010,010 SAY "N. de Itens   : " + TRANSFORM( _nC9_CONTA,"@E 999,999") OF oNewDialog PIXEL SIZE 070,009
 @ 020,010 SAY "Valor Total  R$ " + TRANSFORM( _nC9_TOTAL,"@E 999,999.99") OF oNewDialog PIXEL SIZE 070,009
 @ 030,010 SAY "Pedidos selecionados :" OF oNewDialog PIXEL SIZE 070,009
 @ 040,010 SAY _Texto OF oNewDialog PIXEL SIZE 250,050
 @ 090,010 SAY "Obs. Interna:" OF oNewDialog PIXEL SIZE 070,009
 @ 100,010 SAY _OBSINT OF oNewDialog PIXEL SIZE 250,050
 @ 160,010 BUTTON ' &Ok ' SIZE 35 ,15 ACTION  (nopcao := 1, oNewDialog:End()) Of oNewDialog PIXEL
 ACTIVATE MSDIALOG oNewDialog CENTERED
 (_cAlias)->(DbCloseArea())
endif 
RestArea( aArea )
return   

// *************************** FUNCAO QUE MARCA TODOS OS ITENS DO PEDIDO POSICIONADO **************************************

User function MIPD()
Local aArea := GetArea()
Local nTotPed := 0
Local _nC5_FRETE := 0
Local nMarkPed := 0 
private cIteMark := ThisMark()
private cPedido := SC9->C9_PEDIDO
DbSelectArea("SC5")      
DbSetOrder(1)            
If DbSeek(xFilial("SC5")  + cPedido)
 _nC5_FRETE := C5_FRETE
endif 
RestArea( aArea )
DbSelectArea("SC9")      
DbGoTop()
dbSetOrder(1)
dbSeek(xFilial("SC9")+cPedido)
While (SC9->(!Eof())) .and.  (SC9->C9_PEDIDO = cPedido)
      if (SC9->C9_NFISCAL = '         ') .and.(SC9->C9_BLCRED = '  ') .and.(SC9->C9_BLEST = '  ') 
        if  empty(SC9->C9_OK) .or. SC9->C9_OK = cIteMark
            nMarkPed ++
            RecLock("SC9",.F.)
            SC9->C9_OK := cIteMark
            MsUnlock("SC9")
        endif
        nTotPed ++
      else
        if (SC9->C9_NFISCAL = '         ') 
           nTotPed ++
        endif   
      endif  
      SC9->(dBskip())
EndDo
if (nTotped <>  nMarkPed) 
    _TxtMsg :=  'Pedido ' + cPedido + ', tem ' + alltrim(str(nTotped,3)) + 'Ite' + iif(nTotped>1,'ns','m') + ' Liberado'+iif(nTotped>1,'s','')+'  e ' + alltrim(str(nMarkPed,3)) + ' Marcado'+iif(nMarkPed>1,'s','')+'.'  
    if (_nC5_FRETE > 0)
        _TxtMsg +=   ' Tem Frete !! Irá Ratear o Frete.'
    endif
    MsgAlert( _TxtMsg ,' ATENCAO ') 
endif
RestArea( aArea )
_oObj := GetObjBrow()
_oObj:Refresh() 
return 

User function DIPD()
Local aArea := GetArea()
private cIteMark := ThisMark()
private cPedido := SC9->C9_PEDIDO
DbGoTop()
dbSetOrder(1)
dbSeek(xFilial("SC9")+cPedido)
While (SC9->(!Eof())) .and.  (SC9->C9_PEDIDO = cPedido)
      if (SC9->C9_NFISCAL = '         ') .and.(SC9->C9_BLCRED = '  ') .and.(SC9->C9_BLEST = '  ') 
        if  SC9->C9_OK = cIteMark  
            RecLock("SC9",.F.)
            SC9->C9_OK := '' 
            MsUnlock("SC9")
        endif
      endif
      SC9->(dBskip())
EndDo
dbSeek(xFilial("SC9")+cPedido)
RestArea( aArea )
_oObj := GetObjBrow()
_oObj:Refresh() 
return

User function CIPD()
Local aArea := GetArea()
Local aTrab := {}
Local aCampos :={}
private cPedido := SC9->C9_PEDIDO

Private TRB	 := GetNextAlias() //Alias Tabela Temporária 
 
 ////////////////////////////////////////////
 ////// ROTINA VER AS IMPRESSOES - INICIO ///
 ////////////////////////////////////////////
 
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
 cQuery += " WHERE Z4_PEDIDO='"+cPedido+"' AND D_E_L_E_T_ <> '*'"
 MemoWrit("CLSZ4.sql",cQuery)
 dbUseArea(.T.,"TOPCONN", TCGenQry(,,cQuery),"TRB1", .F., .T.)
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
		(TRB)->(DBAppend())  //RECLOCK( "TRB", .T. )

		(TRB)->zPEDIDO  := _zPEDIDO
		(TRB)->zUSUARIO := _zUSUARIO
		(TRB)->zDATA    := _zDATA
		(TRB)->zHORA    := _zHORA
		(TRB)->zIMPRESS := _zIMPRESS
		
		(TRB)->(DBCommit()) //MSUNLOCK()
		
		
		dbSelectArea("TRB1")
		dbSkip()
	EndDo
	
	dbselectarea(TRB)
	(TRB)->(DbGoTop())
	

	// AADD(aCampos,{"MARK"      ,"BORDERO" })
	AADD(aCampos,{"zPEDIDO"   ,"PEDIDO" })
	AADD(aCampos,{"zDATA"     ,"DATA"})
	AADD(aCampos,{"zHORA"    ,"HORA"  })
	AADD(aCampos,{"zUSUARIO"    ,"USUARIO"  })
	AADD(aCampos,{"zIMPRESS"    ,"IMPRESSORA"  })
	
	@ 100,1 TO 500,640 DIALOG oDlg2 TITLE "Impressoes do Pedido " + cPedido
	@ 10,010 TO 170,320 BROWSE (TRB) FIELDS aCampos  
    @ 180,010 BUTTON '&Ok' SIZE 35 ,15 ACTION  (nopcao := 1, oDlg2:End()) Of oDlg2 PIXEL
	ACTIVATE DIALOG oDlg2 CENTERED
 EndIf
(TRB)->(dbCloseArea())
TRB1->(dbCloseArea())	
RestArea( aArea )
return
 ////////////////////////////////////////////
 ////// FINAL - ROTINA VER AS IMPRESSOES ////////////
 ////////////////////////////////////////////
