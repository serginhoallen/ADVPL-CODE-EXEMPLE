#INCLUDE "MATR777.ch" 
#INCLUDE "FIVEWIN.Ch"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ MATR777  ³ Autor ³ Flavio Luiz Vicco     ³ Data ³ 30.06.06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Pick-List (Expedicao)                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe e ³ MATR777(void)                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ ATUALIZACOES SOFRIDAS DESDE A CONSTRUCAO INICIAL.                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ PROGRAMADOR  ³ DATA   ³ BOPS ³  MOTIVO DA ALTERACAO                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³              ³        ³      ³                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
User Function MATR777K             // USADO PELO ROGER PARA FAZER HEMACIAS
Local _NomeImp   := "Tela"
Private wnrel   := "MATR777"
Private tamanho := "M="
Private titulo  := OemToAnsi(STR0001) //"Pick-List  (Expedicao)"
Private cDesc1  := OemToAnsi(STR0002) //"Emissao de produtos a serem separados pela expedicao, para"
Private cDesc2  := OemToAnsi(STR0003) //"determinada faixa de pedidos."
Private cDesc3  := ""
Private cString := "SC9"
Private cPerg   := "MTR777    "

/*/
Local wnrel   := "MATR777"
Local tamanho := "P="
Local titulo  := OemToAnsi(STR0001) //"Pick-List  (Expedicao)"
Local cDesc1  := OemToAnsi(STR0002) //"Emissao de produtos a serem separados pela expedicao, para"
Local cDesc2  := OemToAnsi(STR0003) //"determinada faixa de pedidos."
Local cDesc3  := ""
Local cString := "SC9"
Local cPerg   := "MTR777    "
/*/
PRIVATE aReturn  := {STR0004, 1,STR0005, 1, 1, 1, "",0 } //"Zebrado"###"Administracao"
PRIVATE nomeprog := "MATR777"
PRIVATE nLastKey := 0
PRIVATE nBegin   := 0
PRIVATE aLinha   := {}
PRIVATE li       := 0
PRIVATE limite   := 80
PRIVATE lRodape  := .F.
PRIVATE m_pag    := 1
PRIVATE _PrgChm  := FunName() 
PRIVATE PINEG	:= chr(27)+ chr(69)
PRIVATE PFNEG	:= chr(27)+ chr(70)
// Private _USUPCT  := ""
Private cUsrAux := ""
Private cPswAux := ""
mv_par01 := ""
mv_par02 := ""
mv_par03 := 1
pergunte(cPerg,.f.)
if _PrgChm = "MATA455"
   mv_par01 := SC9->C9_PEDIDO
   mv_par02 := SC9->C9_PEDIDO
//   MsgInfo('PArametros MV_PAR01/02  ' + MV_PAR01 + chr(13) + chr(10) + 'MV_PAR02 -> ' + MV_PAR02 + chr(13) + chr(10) + 'MV_PAR03 -> ' + str(MV_PAR03,1), "VERIFICAO PARAMETRO PERGUNTA MTR777")
endif
While .t.
_NomeImp := "Tela"
wnrel   := "MATR777"
tamanho := "M="
titulo  := OemToAnsi(STR0001) //"Pick-List  (Expedicao)"
cDesc1  := OemToAnsi(STR0002) //"Emissao de produtos a serem separados pela expedicao, para"
cDesc2  := OemToAnsi(STR0003) //"determinada faixa de pedidos."
cDesc3  := ""
cString := "SC9"
cPerg   := "MTR777    "
aReturn  := {STR0004, 1,STR0005, 1, 1, 1, "",0 } //"Zebrado"###"Administracao"
nomeprog := "MATR777"
nLastKey := 0
nBegin   := 0
aLinha   := {}
li       := 0
limite   := 80
lRodape  := .F.
m_pag    := 1

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica as perguntas selecionadas                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ


// Assis 05/01/17 - Rotina para pegar usuario na frente do pc.
//_USUPCT := U_slbauth()
//if _USUPCT = "ERRADO"
//   return
//endif   


// Rotina 2 para pegar usuario na frente do pc.
  
cUsrAux := ""
cPswAux := ""
//If ! u_zLogin(@cUsrAux, @cPswAux)   // Funcao usuario zLogin esta neste fonte;
//    return
//endif   

if _PrgChm = "MATA455"
else
   &("pergunte(cPerg,.T.)")
endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis utilizadas para parametros                      ³
//³ mv_par01  De Pedido                                       ³
//³ mv_par02  Ate Pedido                                      ³
//³ mv_par03  Imprime pedidos ? 1 - Estoque                   ³
//³                             2 - Credito                   ³
//³                             3 - Estoque/Credito           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

// wnrel:=SetPrint(cString,wnrel,cPerg,@Titulo,cDesc1,cDesc2,cDesc3,.F.,,.t.,tamanho,,.T.)

wnrel:=SetPrint(cString,wnrel,"",@Titulo,cDesc1,cDesc2,cDesc3,.F.,,.t.,tamanho,,.T.)
_NomeImp := GetPrtSelected()

If nLastKey == 27
	dbClearFilter()
	Return
Endif

SetDefault(aReturn,cString)
If nLastKey == 27
	dbClearFilter()
	Return
Endif

RptStatus({|lEnd| C777Imp(@lEnd,wnRel,cString,cPerg,tamanho,@titulo,@cDesc1,@cDesc2,@cDesc3)},Titulo)
    _NomeImp := GetPrtSelected()
    aArea := GetArea()
	DbSelectArea("SZ4")
    RecLock("SZ4",.T.)
    SZ4->Z4_FILIAL := xFilial("SZ4")
    SZ4->Z4_USUARIO := &("UsrRetName( RetCodUsr ())")
    SZ4->Z4_DATA := date()
    SZ4->Z4_HORA := time()
    SZ4->Z4_PEDIDO := mv_par01
    SZ4->Z4_IMPRESS :=  _NomeImp
    MsUnlock()
    RestArea(aArea)
	/////////////////////////////////
endd
Return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ C777IMP  ³ Autor ³ Flavio Luiz Vicco     ³ Data ³ 30.06.06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Chamada do Relatorio                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ MATR777                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function C777Imp(lEnd,WnRel,cString,cPerg,tamanho,titulo,cDesc1,cDesc2,cDesc3)

Local cFilterUser := aReturn[7]
Local _nDisp      := aReturn[5]
Local lUsaLocal  := (SuperGetMV("MV_LOCALIZ") == "S")
Local cbtxt      := SPACE(10)
Local cbcont	 := 0
Local lQuery     := .F.
Local lRet       := .F.
Local cEndereco  := ""
Local nQtde      := 0
Local cAliasNew  := "SC9"
Local aStruSC9   := {}
Local cName      := ""
Local cQryAd     := ""
Local nX         := 0
// Local _NomeImp   := "Tela"
Local cCodUser := RetCodUsr() //Retorna o Codigo do Usuario
Local cNamUser := UsrRetName( cCodUser )//Retorna o nome do usuario 
Public wPEDIDO   := ""
Public wTRANSP   := ""
Public wVEND     := ""
Public wCOND     := ""
Public wCLIENTE  := ""
Public wDATA     := ""
Public WOBS_NOT:=WOBS_NOT1:=WOBS_NOT2:=WOBS_NOT3:=""
Public WOBS_INT:=WOBS_INT1:=WOBS_INT2:=WOBS_INT3:=""
Public wSaldoPed := 0
cFilterUser := aReturn[7]
_nDisp := aReturn[5]
lUsaLocal  := (SuperGetMV("MV_LOCALIZ") == "S")
cbtxt      := SPACE(10)  
_NomeImp := GetPrtSelected()
cbcont	 := 0
lQuery     := .F.
lRet       := .F.
cEndereco  := ""
nQtde      := 0
cAliasNew  := "SC9"
aStruSC9   := {}
cName      := ""
cQryAd     := ""
nX         := 0
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis utilizadas para Impressao do Cabecalho e Rodape    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Definicao dos cabecalhos                                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
titulo := OemToAnsi(STR0007) //"PICK-LIST"

// "Codigo          Desc. do Material              UM Quantidade  Amz Endereco       Lote      SubLote  Dat.de Validade Potencia"
//            1         2         3         4         5         6         7         8         9        10        11        12        13
//  0123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012
cAliasNew:= GetNextAlias()
aStruSC9 := SC9->(dbStruct())
lQuery := .T.
cQuery := "SELECT SC9.R_E_C_N_O_ SC9REC,"
cQuery += "SC9.C9_PEDIDO,SC9.C9_FILIAL,SC9.C9_QTDLIB,SC9.C9_ITEM,SC9.C9_PRODUTO,C9_PRCVEN, "
cQuery += "SC9.C9_LOCAL,SC9.C9_LOTECTL,SC9.C9_POTENCI,"
cQuery += "SC9.C9_NUMLOTE,SC9.C9_DTVALID,SC9.C9_NFISCAL"
If cPaisLOC <> "BRA" 	
	cQuery += ",SC9.C9_REMITO " 
EndIf	

If lUsaLocal
	cQuery += ",SDC.DC_LOCALIZ,SDC.DC_QUANT,SDC.DC_QTDORIG,SDC.DC_SEQ,SDC.DC_NUMSERI"
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Esta rotina foi escrita para adicionar no select os campos do SC9 usados no filtro do usuario ³
//³quando houver, a rotina acrecenta somente os campos que forem adicionados ao filtro testando  ³
//³se os mesmo ja existem no selec ou se forem definidos novamente pelo o usuario no filtro.     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !Empty(aReturn[7])
	For nX := 1 To SC9->(FCount())
		cName := SC9->(FieldName(nX))
		If AllTrim( cName ) $ aReturn[7]
			If aStruSC9[nX,2] <> "M"
				If !cName $ cQuery .And. !cName $ cQryAd
					cQryAd += ",SC9."+ cName
				EndIf
			EndIf
		EndIf
	Next nX
EndIf 
		
cQuery += cQryAd
cQuery += " FROM "
cQuery += RetSqlName("SC9") + " SC9 "
If lUsaLocal
	cQuery += "LEFT JOIN "+RetSqlName("SDC") + " SDC "
	cQuery += "ON SDC.DC_PEDIDO=SC9.C9_PEDIDO AND SDC.DC_ITEM=SC9.C9_ITEM AND SDC.DC_SEQ=SC9.C9_SEQUEN AND SDC.D_E_L_E_T_ = ' '"
EndIf
cQuery += "WHERE SC9.C9_FILIAL  = '"+xFilial("SC9")+"'"
cQuery += " AND  SC9.C9_PEDIDO >= '"+mv_par01+"'"
cQuery += " AND  SC9.C9_PEDIDO <= '"+mv_par02+"'"
If mv_par03 == 1 .Or. mv_par03 == 3
	cQuery += " AND SC9.C9_BLEST  = '  '"
EndIf
If mv_par03 == 2 .Or. mv_par03 == 3
	cQuery += " AND SC9.C9_BLCRED = '  '"
EndIf
If cPaisLOC <> "BRA"
	cQuery += " AND SC9.C9_REMITO = '" +Space(Len(SC9->C9_REMITO))+"' "
EndIf	
cQuery += " AND SC9.D_E_L_E_T_ = ' '"
cQuery += "ORDER BY SC9.C9_FILIAL,SC9.C9_PEDIDO,SC9.C9_CLIENTE,SC9.C9_LOJA,SC9.C9_PRODUTO,SC9.C9_LOTECTL,"
cQuery += "SC9.C9_NUMLOTE,SC9.C9_DTVALID"
cQuery := ChangeQuery(cQuery)
dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasNew,.T.,.T.)
For nX := 1 To Len(aStruSC9)
	If aStruSC9[nX][2] <> "C" .and.  FieldPos(aStruSC9[nX][1]) > 0
		TcSetField(cAliasNew,aStruSC9[nX][1],aStruSC9[nX][2],aStruSC9[nX][3],aStruSC9[nX][4])
	EndIf
Next nX

SetRegua(RecCount())
(cAliasNew)->(dbGoTop())
While (cAliasNew)->(!Eof())

	If!Empty(cFilterUser) .AND. !(&cFilterUser)
	dbSelectArea(cAliasNew)
		dbSkip()
		Loop
	EndIf

	If lUsaLocal
		cEndereco := (cAliasNew)->DC_LOCALIZ
		nQtde     := Iif((cAliasNew)->DC_QUANT>0,(cAliasNew)->DC_QUANT,(cAliasNew)->C9_QTDLIB)
	Else
		cEndereco := ""
		nQtde     := (cAliasNew)->C9_QTDLIB
	EndIf

	lRet := C777ImpDet(cAliasNew,lQuery,nQtde,cEndereco,@lEnd,titulo,cDesc1,cDesc2,cDesc3,tamanho)

	If !lRet
		Exit
	EndIf
	/////////////////////////////////
	//// ASSIS - GRAVACAO DO LOG ////
	////////////////////////////////
//	  aArea := GetArea()
//      DbSelectArea("SZ4")
//    RecLock("SZ4",.T.)
//    SZ4->Z4_FILIAL := xFilial("SZ4")
//    SZ4->Z4_USUARIO := cNamUser
//    SZ4->Z4_DATA := date()
//    SZ4->Z4_HORA := time()
//    SZ4->Z4_PEDIDO := (cAliasNew)->C9_PEDIDO
//    SZ4->Z4_PRODUTO := (cAliasNew)->C9_PRODUTO
//    SZ4->Z4_QUANT := nQtde
//    SZ4->Z4_ITEM := (cAliasNew)->C9_ITEM
//    SZ4->Z4_SEQ  := (cAliasNew)->DC_SEQ
//    SZ4->Z4_LOCAL := (cAliasNew)->C9_LOCAL
//    SZ4->Z4_LOCALIZ := (cAliasNew)->DC_LOCALIZ
//    SZ4->Z4_LOTECTL := (cAliasNew)->C9_LOTECTL
//    SZ4->Z4_DTVALID := (cAliasNew)->C9_DTVALID
//    SZ4->Z4_IMPRESS := _NomeImp
//    MsUnlock()
//    RestArea(aArea)
	/////////////////////////////////
	(cAliasNew)->(dbSkip())
EndDo

If lRodape
       wDATA :=wDATA + "    ** Tot.Embarque ** " + transform(wSaldoPed,"@E 999,999.99")
       li++
       li++
       @ li , 1 Psay chr(15)+wDATA  
       li++
       @ li , 1 Psay chr(15)+wCLIENTE  
       li++
       @ li , 1 Psay chr(15)+wTRANSP
       li++
       @ li , 1 Psay chr(15)+wCOND
       li++
       @ li , 1 Psay chr(15)+wVEND
       li++
       if len(alltrim(WOBS_INT1))>0
           li++
           @ li,1 Psay "___________********** OBSERVACAO INTERNA **********___________________________________"
           li++
           @ li,1 Psay WOBS_INT1
           li++
       endif    
       if len(alltrim(WOBS_INT2))>0
           @ li,1 Psay WOBS_INT2
           li++
       endif    
       if len(alltrim(WOBS_INT3))>0
           @ li,1 Psay WOBS_INT3
           li++
       endif    
       if len(alltrim(WOBS_NOT1))>0
           li++
           @ li,1 Psay "___________********** OBSERVACAO NOTA FISCAL **********___________________________________"
           li++
           @ li,1 Psay WOBS_NOT1
           li++
       endif    
       if len(alltrim(WOBS_NOT2))>0
           @ li,1 Psay WOBS_NOT2
           li++
       endif    
       if len(alltrim(WOBS_NOT3))>0
           @ li,1 Psay WOBS_NOT3
           li++
       endif    
       XSALDO := 0
       XTOTPED := 0
       wSaldoped :=0
       lFirst := .T.
       wPEDIDO   := ""
       wTRANSP   := ""
       wVEND     := ""
       wCOND     := ""
       wCLIENTE  := ""
       wDATA     := ""
       WOBS_NOT:=WOBS_NOT1:=WOBS_NOT2:=WOBS_NOT3:=""
       WOBS_INT:=WOBS_INT1:=WOBS_INT2:=WOBS_INT3:=""
// roda(cbcont,cbtxt,"M")
EndIf
If lQuery
	dbSelectArea(cAliasNew)
	dbCloseArea()
	dbSelectArea("SC9")
Else
	RetIndex("SC9")
	Ferase(cIndexSC9+OrdBagExt())
	dbSelectArea("SC9")
	dbClearFilter()
	dbSetOrder(1)
	dbGotop()
EndIf
If aReturn[5] = 1
	Set Printer TO
	dbCommitAll()
  	OurSpool(wnrel)
EndIf
MS_FLUSH()
Return NIL

Static Function C777ImpDet(cAliasNew,lQuery,nQtde,cEndereco,lEnd,titulo,cDesc1,cDesc2,cDesc3,tamanho)
Local cabec1 :=         "Codigo          Desc. do Material                           Qtd  Amz  Endereco    Lote/N.Ser    Validade       Unitario    SubTotal"
//                      "Codigo          Desc. do Material                           Qtd  Amz  Endereco    Lote/N.Ser    Validade       Unitario    SubTotal"
// OemToAnsi(STR0006) //"Codigo          Desc. do Material                          Qtd  Amz  Endereco       Lote        Validade       Unitario    SubTotal"
Local cabec2 := ""
// "                                                  Qtd  Amz  Endereco       Lote        Validade       Unitario    SubTotal"
Local kk     := 1
static XSALDO := 0
static XTOTPED :=0
Static lFirst := .T.
//If lEnd
//	@PROW()+1,001 Psay STR0009 //"CANCELADO PELO OPERADOR"
//	Return .F.
//EndIf
If !lQuery
//	IncRegua()
EndIf
If li > 55 .or. lFirst .or. wPEDIDO <> transform((cAliasNew)->C9_PEDIDO,"@!")
    if ! lFirst .and. li<56
       li++
       li++
       wDATA :=wDATA + "    ** Tot.Embarque ** " + transform(wSaldoPed,"@E 999,999.99")
       @ li , 1 Psay chr(15)+wDATA 
       li++
       @ li , 1 Psay chr(15)+wCLIENTE  
       li++
       @ li , 1 Psay chr(15)+wTRANSP
       li++
       @ li , 1 Psay chr(15)+wCOND
       li++
       @ li , 1 Psay chr(15)+wVEND
       li++
       if len(alltrim(WOBS_INT1))>0
           li++
           @ li,1 Psay "___________********** OBSERVACAO INTERNA **********___________"
           li++
           @ li,1 Psay WOBS_INT1
           li++
       endif    
       if len(alltrim(WOBS_INT2))>0
           @ li,1 Psay WOBS_INT2
           li++
       endif    
       if len(alltrim(WOBS_INT3))>0
           @ li,1 Psay WOBS_INT3
           li++
       endif    
       if len(alltrim(WOBS_NOT1))>0
           li++
           @ li,1 Psay "___________********** OBSERVACAO NOTA FISCAL **********___________"
           li++
           @ li,1 Psay WOBS_NOT1
           li++
       endif    
       if len(alltrim(WOBS_NOT2))>0
           @ li,1 Psay WOBS_NOT2
           li++
       endif    
       if len(alltrim(WOBS_NOT3))>0
           @ li,1 Psay WOBS_NOT3
           li++
       endif
    endif
    if wPEDIDO <> transform((cAliasNew)->C9_PEDIDO,"@!")
       WSALDOPED :=0
    endif
    wPEDIDO := transform((cAliasNew)->C9_PEDIDO,"@!")
    XSALDO  := 0
    XTOTPED := 0
    SC5->(dbSeek(xFilial("SC5")+(cAliasNew)->C9_PEDIDO))
    SA1->(dbSeek(xFilial("SA1")+SC5->C5_CLIENTE))
    SA4->(dbSeek(xFilial("SA4")+SC5->C5_TRANSP))
    SA3->(dbSeek(xFilial("SA3")+SC5->C5_VEND1))
    SE4->(dbSeek(xFilial("SE4")+SC5->C5_CONDPAG))
    wDATA     := "DATA    : " + dtoc(SC5->C5_EMISSAO) 
    wTRANSP   := "TRANSP. : " + SC5->C5_TRANSP  + " " + SA4->A4_NOME
    wVEND     := "VENDEDOR: " + SC5->C5_VEND1 + " " + SA3->A3_NOME  // + "   Usuario Sep " + cUsrAux
    wCOND     := "C.PAGTO : " + SE4->E4_CODIGO + " " + SE4->E4_DESCRI + "                                       FRETE : "  + transform(SC5->C5_FRETE,"@E 999,999.99")
    wCLIENTE  := "CLIENTE : " + SA1->A1_COD + " " + alltrim(SA1->A1_NREDUZ)+ " CID: " + alltrim(SA1->A1_MUN) + " / " +SA1->A1_EST
	lFirst  := .F.
	lSaiC6  :=.F.
	SC6->(dbGoTop())
	SC6->(dbSetOrder(1))
	SC6->(dbSeek(xFilial("SC6")+wPEDIDO))
	While SC6->(!Eof()) .and. !(lSaiC6)
		If SC6->C6_NUM<>wPEDIDO
			SC6->(dbSkip())
			lSaiC6 := .T.
			Loop
		EndIf
		if SC6->C6_BLQ="R"
			SC6->(dbSkip())
			Loop
		EndIf
		XSALDO:=XSALDO + (SC6->C6_PRCVEN *  (SC6->C6_QTDVEN - SC6->C6_QTDENT))
		XTOTPED:=XTOTPED + ( SC6->C6_PRCVEN *  SC6->C6_QTDVEN) 
		SC6->(dbSkip())
	EndDo
    wDATA     := wDATA +  "                       TOTAL PEDIDO R$ " + transform(XTOTPED,"@E 999,999.99") + "    ** SALDO ** " + transform(XSALDO,"@E 999,999.99") 
    WOBS_INX:=SC5->C5_OBSINT
    WOBS_INT:=WOBS_INT1:=WOBS_INT2:=WOBS_INT3:=""
    for kk:=1 to len(WOBS_INX)
        ODIGITO:=subs(WOBS_INX,kk,1)
        if asc(ODIGITO)=141 .or. asc(ODIGITO)=13 .or. asc(ODIGITO)=10
        else
           WOBS_INT:=WOBS_INT+ODIGITO
        endif
    next kk
    XTAMOBS:=LEN(WOBS_INT)
    if XTAMOBS<=130
       WOBS_INT1:=WOBS_INT
    else
       WOBS_INT1:=left(WOBS_INT,130)
       WOBS_INT2:=subs(WOBS_INT,131,130)
       WOBS_INT3:=subs(WOBS_INT,261,130)
    endif
    WOBS_INX:=SC5->C5_MENNOTA
    WOBS_NOT:=WOBS_NOT1:=WOBS_NOT2:=WOBS_NOT3:=""
    for kk:=1 to len(WOBS_INX)
        ODIGITO:=subs(WOBS_INX,kk,1)
        if asc(ODIGITO)=141 .or. asc(ODIGITO)=13 .or. asc(ODIGITO)=10
        else                                    
           WOBS_NOT:=WOBS_NOT+ODIGITO
        endif
    next kk
    XTAMOBS:=LEN(WOBS_NOT)
    if XTAMOBS<=130
       WOBS_NOT1:=WOBS_NOT
       li++
    else
       WOBS_NOT1:=left(WOBS_NOT,130)
       WOBS_NOT2:=subs(WOBS_NOT,131,130)
       WOBS_NOT3:=subs(WOBS_NOT,261,130)
    endif

   
	li:=7
	dbSelectArea(cAliasNew)
	cabec("Pedido: " + wPEDIDO ,cabec1,cabec2,nomeprog,tamanho,15)
	lRodape := .T.
EndIf
SB1->(dbSeek(xFilial("SB1")+(cAliasNew)->C9_PRODUTO))
// ----
@ li, 00 Psay PINEG+(cAliasNew)->C9_PRODUTO	Picture "@!"
@ li, 16 Psay Subs(SB1->B1_DESC,1,40)	Picture "@!"
@ li, 56 Psay transform(nQtde,"@E 999,999")
@ li, 66 Psay (cAliasNew)->C9_LOCAL
@ li, 70 Psay cEndereco
if len(alltrim((cAliasNew)->C9_LOTECTL))>0
   @ li, 85 Psay (cAliasNew)->C9_LOTECTL	Picture "@!"
else
   @ li, 85 Psay (cAliasNew)->DC_NUMSERI	Picture "@!"
endif
@ li, 97 Psay dtoc((cAliasNew)->C9_DTVALID)
//	Picture "99/99/9999"
@ li, 110 Psay transform((cAliasNew)->C9_PRCVEN,"@E 999,999.99")
@ li, 122 Psay transform((nQtde * (cAliasNew)->C9_PRCVEN),"@E 999,999.99")+PFNEG
wSaldoPed := wSaldoPed + (nQtde * (cAliasNew)->C9_PRCVEN)
li++
@ li, 00 Psay repl("_",132)
li++

/*/
Local cabec1 := "
Codigo          Desc. do Material"
// OemToAnsi(STR0006) //"Codigo          Desc. do Material              UM Quantidade  Amz Endereco       Lote      SubLote  Validade   Potencia    Pedido"
Local cabec2 := "
"                                       Qtd  Amz  Endereco       Lote        Validade       Unitario    SubTotal"
................Qtd  Amz  Endereco       Lote        Validade       Unitario    SubTotal"
                                    999,999                                  99/99/99999  999,999.99  999,999.99
@ li, 00 Psay (cAliasNew)->C9_PRODUTO	Picture "@!"
@ li, 16 Psay Subs(SB1->B1_DESC,1,30)	Picture "@!"
@ li, 47 Psay SB1->B1_UM   				Picture "@!"
@ li, 50 Psay nQtde						Picture "@E 999,999.99"
@ li, 62 Psay (cAliasNew)->C9_LOCAL
@ li, 66 Psay cEndereco
@ li, 81 Psay (cAliasNew)->C9_LOTECTL	Picture "@!"
@ li, 91 Psay (cAliasNew)->C9_NUMLOTE	Picture "@!"
@ li,101 Psay (cAliasNew)->C9_DTVALID	Picture PesqPict("SC9","C9_DTVALID")
@ li,116 PSay (cAliasNew)->C9_POTENCI	Picture PesqPict("SC9","C9_POTENCI")
@ li,123 Psay (cAliasNew)->C9_PEDIDO	Picture "@!"
li++
/*/
Return .T.




/*
aRet(vetor)
Retorna array contendo as informações do usuário ou do grupo.
OBSERVAÇÕES:
nArray
1 - Informações do usúario
2 - Detalhes do usuário (impressão, configuração de página, tipo de ambiente e etc)
3 - Menus do usuário.

aRet

Informações do usuário:
Índice       Tipo Conteudo
[1][1]   C     Número de identificação seqüencial com o tamanho de 6 caracteres
[1][2]   C     Nome do usuário
[1][3]   C     Senha (criptografada)
[1][4]   C     Nome completo do usuário
[1][5]   A     Vetor contendo as últimas n senhas do usuário
[1][6]   D     Data de validade
[1][7]   N     Número de dias para expirar
[1][8]   L      Autorização para alterar a senha
[1][9]   L      Alterar a senha no próximo logon
[1][10] A     Vetor com os grupos
[1][11] C     Número de identificação do superior
[1][12] C     Departamento
[1][13] C     Cargo
[1][14] C     E-mail
[1][15] N     Número de acessos simultâneos
[1][16] D     Data da última alteração
[1][17] L      Usuário bloqueado
[1][18] N     Número de dígitos para o ano
[1][19] L      Listner de ligações
[1][20] C     Ramal
[1][21] C     Log de operações
[1][22] C     Empresa, filial e matricula
[1][23] A     Informações do sistema 
    [1][23][1]  L  Permite alterar database do sistema
    [1][23][1]  N  Dias a retroceder
    [1][23][1]  N  Dias a avançar
[1][24] D     Data de inclusão no sistema
[1][25] C     Nível global de campo
[1][26] U     Não usado   

[2][1]   A    Vetor contendo os horários dos acessos, cada elemento do vetor corresponde um dia da semana com a hora inicial e final.
[2][2]   N    Uso interno
[2][3]   C    Caminho para impressão em disco
[2][4]   C    Driver para impressão direto na porta. Ex: EPSON.DRV
[2][5]   C    Acessos
[2][6]   A    Vetor contendo as empresas, cada elemento contem a empresa e a filial. Ex:"9901", se existir "@@@@" significa acesso a todas as empresas
[2][7]   C    Elemento alimentado pelo ponto de entrada USERACS
[2][8]   N    Tipo de impressão: 1 - em disco, 2 - via Windows e 3 direto na porta
[2][9]   N    Formato da página: 1 – retrato, 2 - paisagem
[2][10] N    Tipo de Ambiente: 1 – servidor, 2 - cliente
[2][11] L     Priorizar configuração do grupo
[2][12] C    Opção de impressão
[2][13] L    Acessar outros diretórios de impressão

[3]       A    Vetor contendo o módulo, o nível e o menu do usuário. 
      Ex: [3][1] = "019\sigaadv\sigaatf.xnu"
            [3][2] = "029\sigaadv\sigacom.xnu"

Se o parâmetro lNoAll for igual a .F., a dimensão 4 do array também será mostrada.

[4]       A    Vetor contendo as informações do SenhaP
[4][1]  L     Utiliza SenhaP
[4][2]  C    Número de série do SenhaP
[4][3]  C    Não usado
[4][4]  C    Não usado

[5]       A    Array com as informações do painel de gestão
[6]       A    Array com as informações dos indicadores nativos

Informações do grupo:

Índice Tipo Conteudo

[1][1]   C      Número de identificação sequencial com o tamanho de 6 caracteres
[1][2]   C      Nome do grupo
[1][3]   A      Vetor contendo os horários dos acessos,  cada elemento corresponde a um dia da semana com a hora inicial e final.
[1][4]   D      Data de validade
[1][5]   N      Número de dias para expirar
[1][6]   L      Autorização para alterar a senha
[1][7]   N     Uso interno
[1][8]   C     Caminho para impressão em disco
[1][9]   C     Driver para impressão direto na porta. Ex: EPSON.DRV
[1][10] C     Acessos
[1][11] A     Vetor contendo as empresas, cada elemento contem a empresa e a filial. Ex:9901, se existir "@@@@" significa acesso a todas as empresas
[1][12] D     Data da última alteração
[1][13] N     Tipo de impressão: 1 - em disco, 2 - via Windows e 3 direto na porta
[1][14] N     Formato da página: 1 - retrato, 2 - paisagem
[1][15] N     Tipo de Ambiente: 1 - servidor, 2 - cliente
[1][16] C     Opção de impressão
[1][17] L      Acessar outros diretórios de impressão
[1][18] A      Range da database
     [1][18][1] - Permite retroceder ou avançar database.
     [1][18][2] - Dias a retroceder
     [1][18][3] - Dias a avançar
[1][19] D      Data de inclusão
[1][20] C      Nível global de campo


[2]  A Vetor contendo o módulo, o nível e o menu do usuário.
     Ex: [2][1] = "019\sigaadv\sigaatf.xnu"
           [2][2] = "029\sigaadv\sigacom.xnu"

EXEMPLO:
// Exemplo 1
User Function Sample1( cUsuario )
Local aArray := {}
PswOrder(2)
If PswSeek( cUsuario, .T. )  
   aArray := PswRet() // Retorna vetor com informações do usuário
EndIf
Return
*/

//Bibliotecas
#Include "Protheus.ch"
 
/*/{Protheus.doc} zLogin
Função para montar a tela de login simplificada
@type function
@author Atilio
@since 17/09/2015
@version 1.0
    @param cUsrLog, Caracter, Usuário para o login (ex.: "admin")
    @param cPswLog, Caracter, Senha para o login (ex.: "123")
    @return lRet, Retorno lógico se conseguiu encontrar o usuário digitado
    @example
    //Verificando se o login deu certo
    If u_zLogin(@cUsrAux, @cPswAux)
        //....
    EndIf
/*/
 
User Function zLogin(cUsrLog, cPswLog)
    Local oGrpLog
    Local oBtnConf
    Local aArea := GetArea()
    Local oDlgPvt
    //Says e Gets
    Local oSayUsr
    Local oSayPsw
    //Dimensões da janela
    Local nJanLarg := 200
    Local  nJanAltu := 200 
    private oGetPsw, cGetPsw := Space(20)
    private oGetErr, cGetErr := ""
    private oGetUsr, cGetUsr := Space(25)
    Private lRetorno := .F.
    
    //Criando a janela
    DEFINE MSDIALOG oDlgPvt TITLE "Login" FROM 000, 000  TO nJanAltu, nJanLarg COLORS 0, 16777215 PIXEL
        //Grupo de Login
        @ 003, 001  GROUP oGrpLog TO (nJanAltu/2)-1, (nJanLarg/2)-3         PROMPT "Login: "    OF oDlgPvt COLOR 0, 16777215 PIXEL
            //Label e Get de Usuário
            @ 013, 006   SAY   oSayUsr PROMPT "Usuário:"        SIZE 030, 007 OF oDlgPvt                    PIXEL
            @ 020, 006   MSGET oGetUsr VAR    cGetUsr           SIZE (nJanLarg/2)-12, 007 OF oDlgPvt COLORS 0, 16777215 PIXEL
         
            //Label e Get da Senha
            @ 033, 006   SAY   oSayPsw PROMPT "Senha:"          SIZE 030, 007 OF oDlgPvt                    PIXEL
            @ 040, 006   MSGET oGetPsw VAR    cGetPsw           SIZE (nJanLarg/2)-12, 007 OF oDlgPvt COLORS 0, 16777215 PIXEL PASSWORD
         
            //Get de Log, pois se for Say, não da para definir a cor
            @ 060, 006   MSGET oGetErr VAR    cGetErr        SIZE (nJanLarg/2)-12, 007 OF oDlgPvt COLORS 0, 16777215 NO BORDER PIXEL
            oGetErr:lActive := .F.
            oGetErr:setCSS("QLineEdit{color:#FF0000; background-color:#FEFEFE;}")
         
            //Botões
            @ (nJanAltu/2)-18, 006 BUTTON oBtnConf PROMPT "Confirmar"             SIZE (nJanLarg/2)-12, 015 OF oDlgPvt ACTION (fVldUsr(),oDlgPvt:End()) PIXEL
            oBtnConf:SetCss("QPushButton:pressed { background-color: qlineargradient(x1: 0, y1: 0, x2: 0, y2: 1, stop: 0 #dadbde, stop: 1 #f6f7fa); }")
    ACTIVATE MSDIALOG oDlgPvt CENTERED
     
    //Se a rotina foi confirmada e deu certo, atualiza o usuário e a senha
    If lRetorno
        cUsrLog := Alltrim(cGetUsr)
        cPswLog := Alltrim(cGetPsw)
    EndIf
     
    RestArea(aArea)
Return lRetorno
 
/*---------------------------------------------------------------------*
 | Func:  fVldUsr                                                      |
 | Autor: Daniel Atilio                                                |
 | Data:  17/09/2015                                                   |
 | Desc:  Função para validar se o usuário existe                      |
 *---------------------------------------------------------------------*/
 
Static Function fVldUsr()
    Local cUsrAux := Alltrim(cGetUsr)
    Local cPswAux := Alltrim(cGetPsw)
    Local cCodAux := ""
     
    //Pega o código do usuário
    PswOrder(2)
  
    If !Empty(cUsrAux) .And. PswSeek(cUsrAux)
        cCodAux := PswRet(1)[1][1]
     
        //Agora verifica se a senha bate com o usuário
//        MsgInfo('Usuario : ' + cUsrAux + chr(13) + chr(10) + 'Vendo Senha ' + cPswAux + ' id->' + cCodAux, "AUTENTICAÇÃO DE USUARIO")
        If !PswName(cPswAux)
            cGetErr := "Senha inválida!"
            oGetErr:Refresh()
            Return
         
        //Senão, atualiza o retorno como verdadeiro
        Else
            lRetorno := .T.
        endif
     
    //Senão atualiza o erro e retorna para a rotina
    Else
        cGetErr := "Usuário não encontrado!"
        oGetErr:Refresh()
        Return
    EndIf
     
    //Se o retorno for válido, fecha a janela
    If lRetorno
//        oDlgPvt:End()
    EndIf
Return


