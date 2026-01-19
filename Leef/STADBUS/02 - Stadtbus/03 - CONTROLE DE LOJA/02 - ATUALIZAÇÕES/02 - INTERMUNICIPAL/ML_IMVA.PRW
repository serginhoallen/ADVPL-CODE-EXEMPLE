#INCLUDE "rwmake.ch"
#INCLUDE "protheus.ch"

/*/{Protheus.doc} ML_IMVA
Impressao do recibo de vale transportes.  
@author Stadtbus
@since 11/12/2006
@version 1.0
@table SZ9,SZ4
/*/User Function ML_IMVA()

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ML_IMVA   º Autor ³ Jose Vergani       º Data ³  11/12/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Impressao do recibo de vale transportes.                   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Exclusivo para cliente Stadtbus                            º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Declaracao de Variaveis                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local oEdit1
Local oEdit2
Local oEdit3
Local oEdit4
Local oEdit5
Local oEdit6
Local oEdit7
Local oEdit8
Local oEdit9
Local oEdit10
Local oEdit11
Local oEdit12
Local oEdit13
Local oEdit14
Local oEdit15
Local oEdit16
Local oEdit17
Local oEdit18
Local oEdit19
Local oEdit20

Local dEdit1	 := dDataBase //DATA
Local cEdit2	 := GETMV("ML_PROXSEQ") //NUMERO - SERA GRAVADA A ULTIMA SEQUENCIA EM UM PARAMETRO (ML_PROXSEQ)
Local cEdit3	 := Space(03) //SERIE
Local cEdit4	 := Space(06) //CODIGO DO CLIENTE
Local cEdit5	 := Space(02) //LOJA DO CLIENTE
Local cEdit6	 := Space(40) //DESCRICAO DO CLIENTE
Local cEdit7	 := Space(06) //CODIGO DA ORIGEM
Local cEdit8	 := Space(40) //DESCRICAO DA ORIGEM
Local cEdit9	 := Space(06) //CODIGO DO DESTINO
Local cEdit10	 := Space(40) //DESCRICAO DO DESTINO
Local nEdit11	 := 0         //QUANTIDADE DE VALES
Local nEdit12    := GetNewPar("ML_DIASVLD",60)         //DIAS DE VALIDADE
Local nEdit13	 := 0         //VALOR DA TARIFA
Local nEdit14	 := 0         //VALOR DA TAXA DE MANUTENCAO
Local nEdit15	 := 0         //VALOR DO SEGURO
Local nEdit16	 := 0         //VALOR TOTAL
Local nPass      := 0         //VALOR DA PASSAGEM
Local cMsg       := Left(GetNewPar("ML_MSGVALE","(Uso Interno)")+Space(30),30) //MENSAGEM PARA A VALIDADE

Local nCredito   := 0         //VALOR DO CREDITO (TROCA)
Local cValesTro  := ""        //STRING COM NUMERO VALES TROCADOS

// Se for rotina externa, vem essas variaveis
If ( Type("Paramixb[1]") == "N" )
	nCredito  := Paramixb[1]
Endif
If ( Type("Paramixb[2]") == "C" )
	cValesTro := Paramixb[2]
Endif
If ( Type("Paramixb[3]") == "C" )
	cEdit4    := Paramixb[3]
Endif
If ( Type("Paramixb[4]") == "C" )
	cEdit5    := Paramixb[4]
Endif

DEFINE MSDIALOG _oDlg TITLE "Impressão de Vale Transportes - Intermunicipal" FROM 276,434 TO 494,990 PIXEL

@ 005,005 Say "Data:"               Size 015,008 COLOR CLR_BLACK PIXEL OF _oDlg
@ 005,163 Say "Número/Série:"       Size 036,008 COLOR CLR_BLACK PIXEL OF _oDlg
@ 017,005 Say "Cliente:"            Size 019,008 COLOR CLR_BLACK PIXEL OF _oDlg
@ 029,005 Say "Origem:"             Size 020,008 COLOR CLR_BLACK PIXEL OF _oDlg
@ 041,005 Say "Destino:"            Size 021,008 COLOR CLR_BLACK PIXEL OF _oDlg
@ 054,005 Say "Qtde. Vales:"        Size 031,008 COLOR CLR_BLACK PIXEL OF _oDlg
@ 054,152 Say "Taxa Manutenção R$:" Size 055,008 COLOR CLR_BLACK PIXEL OF _oDlg
@ 066,005 Say "Dias Validade:"      Size 036,008 COLOR CLR_BLACK PIXEL OF _oDlg
@ 066,178 Say "Seguro R$:"          Size 029,008 COLOR CLR_BLACK PIXEL OF _oDlg
@ 078,005 Say "Tarifa R$:"          Size 025,008 COLOR CLR_BLACK PIXEL OF _oDlg
@ 078,183 Say "Total R$:"           Size 024,008 COLOR CLR_BLACK PIXEL OF _oDlg
@ 090,005 Say "Credito R$:"         Size 036,008 COLOR CLR_BLACK PIXEL OF _oDlg
@ 005,045 MsGet oEdit1  Var dEdit1  PICTURE "99/99/9999"                   Size 060,009 COLOR CLR_BLACK                                                                                                 PIXEL OF _oDlg
@ 005,202 MsGet oEdit2  Var cEdit2  PICTURE "@!"                           Size 038,009 COLOR CLR_BLACK                                                                                                 PIXEL OF _oDlg
@ 005,248 MsGet oEdit3  Var cEdit3  PICTURE "@!"                           Size 024,009 COLOR CLR_BLACK                                                                                                 PIXEL OF _oDlg
@ 017,045 MsGet oEdit4  Var cEdit4  PICTURE "@!"                 F3 "SA1"  Size 034,009 COLOR CLR_BLACK          Valid ExistCpo("SA1", cEdit4)                                                          PIXEL OF _oDlg
@ 017,083 MsGet oEdit5  Var cEdit5  PICTURE "@!"                           Size 006,009 COLOR CLR_BLACK          Valid IIF ( ExistCpo("SA1", cEdit4)  == .T. , cEdit6 := Alltrim(fBuscaCpo("SA1", 1, xFilial("SA1")+cEdit4+cEdit5, "A1_NOME")), .F. ) PIXEL OF _oDlg
@ 017,098 MsGet oEdit6  Var cEdit6  PICTURE "@!"                           Size 174,009 COLOR CLR_BLACK WHEN .F.                                                                                        PIXEL OF _oDlg
@ 029,045 MsGet oEdit7  Var cEdit7  PICTURE "@!"                 F3 "SZ42" Size 034,009 COLOR CLR_BLACK          Valid IIF ( ExistCpo("SZ4", cEdit7)  == .T. , _Ok(@cEdit7,@cEdit8,@cEdit9,@cEdit10,@nEdit13), .F.  ) PIXEL OF _oDlg
@ 029,083 MsGet oEdit8  Var cEdit8  PICTURE "@!"                           Size 189,009 COLOR CLR_BLACK WHEN .F.                                                                                        PIXEL OF _oDlg
@ 041,045 MsGet oEdit9  Var cEdit9  PICTURE "@!"                 F3 "SZ43" Size 034,009 COLOR CLR_BLACK WHEN .F. Valid IIF ( (cEdit9 == cEdit7), _Ok(@cEdit10, @nEdit13), .F.)                          PIXEL OF _oDlg
@ 042,085 MsGet oEdit17 Var nPass   PICTURE "@E 999,999,999.99"            Size 000,006 COLOR CLR_BLACK WHEN .F.                                                                                        PIXEL OF _oDlg
@ 041,083 MsGet oEdit10 Var cEdit10 PICTURE "@!"	                   Size 189,009 COLOR CLR_BLACK WHEN .F.                                                                                        PIXEL OF _oDlg
@ 054,045 MsGet oEdit11 Var nEdit11 PICTURE "99999"                        Size 060,009 COLOR CLR_BLACK          Valid ( nEdit11 > 0 .And. U_ValTot(@nEdit16,nEdit13,nEdit14,nEdit15) )                                                                  PIXEL OF _oDlg
@ 066,045 MsGet oEdit12 Var nEdit12 PICTURE "999"                          Size 030,009 COLOR CLR_BLACK                                                                                                 PIXEL OF _oDlg
@ 066,075 MsGet oEdit18 Var cMsg    PICTURE "@!"                           Size 080,009 COLOR CLR_BLACK                                                                                                 PIXEL OF _oDlg
@ 078,045 MsGet oEdit13 Var nEdit13 PICTURE "@E 999,999,999.99"            Size 061,009 COLOR CLR_BLACK          Valid U_ValTot(@nEdit16,nEdit13,nEdit14,nEdit15)                                       PIXEL OF _oDlg
@ 054,208 MsGet oEdit14 Var nEdit14 PICTURE "@E 999,999,999.99"            Size 064,009 COLOR CLR_BLACK          Valid U_ValTot(@nEdit16,nEdit13,nEdit14,nEdit15)                                       PIXEL OF _oDlg
@ 066,208 MsGet oEdit15 Var nEdit15 PICTURE "@E 999,999,999.99"            Size 064,009 COLOR CLR_BLACK          Valid U_ValTot(@nEdit16,nEdit13,nEdit14,nEdit15)                                       PIXEL OF _oDlg
@ 078,208 MsGet oEdit16 Var nEdit16  PICTURE "@E 999,999,999.99"            Size 064,009 COLOR CLR_HRED  WHEN .F.                                                                                       PIXEL OF _oDlg
@ 090,045 MsGet oEdit19 Var nCredito PICTURE "@E 999,999,999.99"            Size 064,009 COLOR CLR_HRED  WHEN .F.                                                                                       PIXEL OF _oDlg

@ 095,183 Button "Imprimir" 				 	 Size 037,012 PIXEL OF _oDlg ACTION (_impVal(dEdit1,;  //DATA
cEdit2,;  //NUMERO
cEdit3,;  //SERIE
cEdit4,;  //CODIGO DO CLIENTE
cEdit5,;  //LOJA DO CLIENTE
cEdit6,;  //DESCRICAO DO CLIENTE
cEdit7,;  //CODIGO DA ORIGEM
cEdit8,;  //DESCRICAO DA ORIGEM
cEdit9,;  //CODIGO DO DESTINO
cEdit10,; //DESCRICAO DO DESTINO
nEdit11,; //QUANTIDADE DE VALES
nEdit12,; //DIAS DE VALIDADE
nEdit13,; //VALOR DA TARIFA
nEdit14,; //VALOR DA TAXA DE MANUTENCAO
nEdit15,; //VALOR DO SEGURO
nEdit16,; //VALOR TOTAL
cMsg   ,;  // MENSAGEM
nCredito,; //VALOR DO CREDITO
cValesTro ) , _oDlg:End()) /*VALOR TOTAL*/
@ 095,226 Button "Cancelar" 					 Size 040,012 PIXEL OF _oDlg ACTION _oDlg:End()

ACTIVATE MSDIALOG _oDlg CENTERED

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ML_IMVA   ºAutor  ³Microsiga           º Data ³  12/11/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function _impVal(dEdit1,;  //DATA
cEdit2,;  //NUMERO
cEdit3,;  //SERIE
cEdit4,;  //CODIGO DO CLIENTE
cEdit5,;  //LOJA DO CLIENTE
cEdit6,;  //DESCRICAO DO CLIENTE
cEdit7,;  //CODIGO DA ORIGEM
cEdit8,;  //DESCRICAO DA ORIGEM
cEdit9,;  //CODIGO DO DESTINO
cEdit10,; //DESCRICAO DO DESTINO
nEdit11,; //QUANTIDADE DE VALES
nEdit12,; //DIAS DE VALIDADE
nEdit13,; //VALOR DA TARIFA
nEdit14,; //VALOR DA TAXA DE MANUTENCAO
nEdit15,; //VALOR DO SEGURO
nEdit16,; //VALOR TOTAL
cMsg    ,; // MENSAGEM
nCredito,; // VALOR DO CREDITO
cValesTro) // VALES TROCADOS

Private _dData     := dEdit1                    //DATA
Private _cNumero   := ALLTRIM(cEdit2)           //NUMERO
Private _cSerie    := ALLTRIM(cEdit3)           //SERIE
Private _cCodCli   := cEdit4                    //CODIGO DO CLIENTE
Private _cLojCli   := cEdit5                    //LOJA DO CLIENTE
Private _cDesCli   := LEFT(ALLTRIM(cEdit6),38)  //DESCRICAO DO CLIENTE
Private _cCodOri   := cEdit7	                //CODIGO DA ORIGEM
Private _cDesOri   := LEFT(ALLTRIM(cEdit8),38)  //DESCRICAO DA ORIGEM
Private _cCodDes   := cEdit9           	        //CODIGO DO DESTINO
Private _cDesDes   := LEFT(ALLTRIM(cEdit10),38) //DESCRICAO DO DESTINO
Private _nQtdVal   := nEdit11                   //QUANTIDADE DE VALES
Private _nNumDias  := nEdit12                   //DIAS VALIDADE
Private _nValTar   := nEdit13       	        //TARIFA
Private _nValTax   := nEdit14                   //TAXA MANUTENCAO
Private _nValSeg   := nEdit15                   //SEGURO
Private _nValTot   := nEdit16                   //TOTAL
Private _cMsg      := cMsg
Private _nCredito  := nCredito
Private _cValesTro := cValesTro

//CALCULA OS DIAS DE VALIDADE ANTES DE IMPRIMIR
Private _dValidade := _dData + _nNumDias        //DIAS DE VALIDADE
Private li         := 0

Private aReturn    := { "Zebrado", 1, "Administracao", 2, 2, 1, "", 1}
Private cString := "SZ9"
Private cDesc1  := "Este programa tem como objetivo imprimir os recibos "
Private cDesc2  := "de vale-transporte conforme os dados informados pelo"
Private cDesc3  := "usuario."
Private tamanho := "M"
Private aReturn := {"Zebrado", 1,"Administracao", 1, 1, 1, "",1}
Private aLinha  := {}
Private nLastKey:= 0
Private cPerg   := ""
Private titulo  := "Impressao do Recibo de Vale Transporte"
Private wnrel   := "ML_IMVA"
Private nTipo   := 0

wnrel:=SetPrint(cString,wnrel,cPerg,titulo,cDesc1,cDesc2,cDesc3,.F.)

If nLastKey == 27
	Return
Endif

SetDefault(aReturn,cString)

If nLastKey == 27
	Return
Endif

RptStatus({|| RptDetail()})
Return                                                                           

Static Function RptDetail()

nTipo := IIF(aReturn[4]==1,15,18)

SetPrc(0,0)
@ li, 000 PSAY chr(255)+CHR(27)+"0"         && OITAVOS
li       := 0

_xIDSZ9 := Soma1(GetMv("ML_IDSZ9"))
PutMv("ML_IDSZ9",_xIDSZ9)

//IMPRESSAO
For nX:=1 To _nQtdVal
	li:=li+8
	@ li, 01 PSAY dToC(_dData)
	@ li, 30 PSAY _cNumero+"/"+_cSerie
	li:=li+2
	@ li, 01 PSAY _cDesOri
	@ li, 44 PSAY _nValTar PICTURE "@E 999,999,999.99"
	li:=li+2
	@ li, 01 PSAY _cDesDes
	@ li, 44 PSAY _nValSeg PICTURE "@E 999,999,999.99"
	li:=li+2
	@ li, 01 PSAY Left(dToC(_dValidade)+" - "+_cMsg,38)
	@ li, 44 PSAY _nValTax PICTURE "@E 999,999,999.99"
	li:=li+2
	@ li, 01 PSAY Left(_cDesCli,40)
	@ li, 44 PSAY _nValTot PICTURE "@E 999,999,999.99"
	li:=li+8
	
	//FAZ A GRAVACAO DOS DADOS NA TABELA
	//TABELA SZ9 - VALE TRANSP. INTERMUNICIPAL
	DbSelectArea("SZ9")
	DbSetOrder(1)
	If !(DbSeek(xFilial("SZ9")+_cNumero+_cSerie))
		RecLock("SZ9",.T.)
		SZ9->Z9_FILIAL  := xFilial("SZ9")
		SZ9->Z9_NUMERO  := _cNumero
		SZ9->Z9_SERIE   := _cSerie
		SZ9->Z9_DTEMISS := _dValidade
		SZ9->Z9_CLIENTE := _cCodCli
		SZ9->Z9_LOJACLI := _cLojCli
		SZ9->Z9_ORIGEM  := _cCodOri
		SZ9->Z9_DESCORI := _cDesOri
		SZ9->Z9_DESTINO := _cCodDes
		SZ9->Z9_DESCDES := _cDesDes
		SZ9->Z9_QTDVALE := nX
		SZ9->Z9_TARIFA  := _nValTar
		SZ9->Z9_TXMANUT := _nValTax
		SZ9->Z9_SEGURO  := _nValSeg
		SZ9->Z9_TOTAL   := _nValTot
		SZ9->Z9_SIT     := "I"
		SZ9->Z9_IDSZ9   := _xIDSZ9
		SZ9->Z9_DATA    := dDataBase
		SZ9->Z9_TROCRED := _nCredito
		SZ9->Z9_TROVL   := _cValesTro
		MsUnlock("SZ9")
	Endif
	
	//INCREMENTA O NUMERO SEQUENCIAL
	_cNumero := Soma1(_cNumero,6)
	
Next nX

PutMV("ML_PROXSEQ", _cNumero)

@ li, 000 PSAY CHR(27)+"2"         && SEXTOS

Set Device To Screen

SetPgEject(.F.)

If aReturn[5]==1
	Set Printer TO
	dbcommitAll()
	ourspool(wnrel)
Endif

MS_FLUSH() // Libera fila de relatorios em spool

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ML_IMVA   ºAutor  ³Microsiga           º Data ³  01/03/07   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function ValTot(nTotal, nVlMan, nVlTar, nVlSeg)

nTotal := nVlMan + nVlSeg + nVlTar

Return(nTotal)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atualiza Variaveis                                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Static Function _Ok(cEdit7,cEdit8,cEdit9,cEdit10, nEdit13)

cEdit7  := SZ4->Z4_COD
cEdit8  := SZ4->Z4_SAIDA
cEdit9  := SZ4->Z4_COD
cEdit10 := SZ4->Z4_CHEGADA
nEdit13 := SZ4->Z4_TARIFA

Return