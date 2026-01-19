
#include "rwmake.ch"

#INCLUDE "protheus.ch"

// ------------------------------------------------------------------------------- //
// SOSYS                                                                           //
// ------------------------------------------------------------------------------- //
// Referencia: EQUALIZACOM.PRW                                                     //
// Tipo......: (X) Programa  ( ) Gatilho  ( ) Ponto de Entrada                     //
// ------------------------------------------------------------------------------- //
// Autor.....: Harald Hans Löschenkohl                                             //
// Data......: 22/07/2021                                                          // 
// Objetivo..: Programa que verifica se comissões calculadas estão corretas após a //
//             emissão do documento de saída                                       //
// Parâmetros: pFilial, pDocumento, pSerie, pCliente, pLoja                        //
// ------------------------------------------------------------------------------- //

user function EQUALIZACOM(pFilial, pDocumento, pSerie, pCliente, pLoja)

   Local cSql := ""
   Local _cAlias   := Alias()
   Local _cCpoProd := "C6_PRODUTO"
   Local _nPosProd := aScan(aHeader, {|x| AllTrim(upper(x[2])) == _cCpoProd})
   Local _cProd    := aCols[n, _nPosProd]
   Local _nMoeda   := M->C5_MOEDA
   Local _nTaxa2   := SM2->M2_MOEDA2
 
   cSql := "SELECT SD2.D2_FILIAL ," + Chr(13) + chr(10)
   cSql += "       SD2.D2_DOC    ," + Chr(13) + chr(10)
   cSql += "       SD2.D2_SERIE  ," + Chr(13) + chr(10)
   cSql += "       SD2.D2_CLIENTE," + Chr(13) + chr(10)
   cSql += "       SD2.D2_LOJA   ," + Chr(13) + chr(10)
   cSql += "       SF2.F2_MOEDA  ," + Chr(13) + chr(10)
   cSql += "       SF2.F2_VEND1  ," + Chr(13) + chr(10)
   cSql += "       SF2.F2_VEND2  ," + Chr(13) + chr(10)
   cSql += "       SF2.F2_VEND3  ," + Chr(13) + chr(10)
   cSql += "       SF2.F2_VEND4  ," + Chr(13) + chr(10)
   cSql += "       SF2.F2_VEND5  ," + Chr(13) + chr(10)
   cSql += "       SD2.D2_COD    ," + Chr(13) + chr(10)
   cSql += "       SD2.D2_UM     ," + Chr(13) + chr(10)
   cSql += "       SD2.D2_QUANT  ," + Chr(13) + chr(10)
   cSql += "       SD2.D2_PRCVEN ," + Chr(13) + chr(10)
   cSql += "       SD2.D2_TOTAL  ," + Chr(13) + chr(10)
   cSql += "       SD2.D2_VALICM ," + Chr(13) + chr(10)
   cSql += "       SD2.D2_VALIPI  " + Chr(13) + chr(10)
   cSql += "  FROM " + RetSqlName("SD2") + " SD2 "                   + Chr(13) + chr(10)
   cSql += "       INNER JOIN " + RetSqlName("SF2") + " SF2  "       + Chr(13) + chr(10)
   cSql += "               ON SF2.F2_FILIAL  = SD2.D2_FILIAL "       + Chr(13) + chr(10)
   cSql += "              AND SF2.F2_DOC     = SD2.D2_DOC    "       + Chr(13) + chr(10)
   cSql += "              AND SF2.F2_SERIE   = SD2.D2_SERIE  "       + Chr(13) + chr(10)
   cSql += "              AND SF2.F2_CLIENTE = SD2.D2_CLIENTE"       + Chr(13) + chr(10)
   cSql += "              AND SF2.F2_LOJA    = SD2.D2_LOJA   "       + Chr(13) + chr(10) 
   cSql += "              AND SF2.D_E_L_E_T_ = ''"                   + Chr(13) + chr(10)  
   cSql += " WHERE SD2.D2_FILIAL  = '" + Alltrim(pFilial)      + "'" + Chr(13) + chr(10)  
   cSql += "   AND SD2.D2_DOC     = '" + Alltrim(pDocumento)   + "'" + Chr(13) + chr(10)  
   cSql += "   AND SD2.D2_SERIE   = '" + Alltrim(pSerie)       + "'" + Chr(13) + chr(10)  
   cSql += "   AND SD2.D2_CLIENTE = '" + Alltrim(pCliente)     + "'" + Chr(13) + chr(10)  
   cSql += "   AND SD2.D2_LOJA    = '" + Alltrim(pLoja)        + "'" + Chr(13) + chr(10)  
   cSql += "   AND SD2.D_E_L_E_T_ = ''"                              + Chr(13) + chr(10)  

   dbSelectArea("SZ7")
   dbSetOrder(2)
   dbSeek(xFilial("SZ7")+&("M->C5_VEND"+_cVend)+_cProd)


If !Eof()
	If _nMoeda == 2 .And. SZ7->Z7_MOEDA == 1
		_nPreco := _nPreco * _nTaxa2
	ElseIf _nMoeda == 1 .And. SZ7->Z7_MOEDA == 2
		_nPreco := _nPreco / _nTaxa2
	EndIf
	If _nPreco <= SZ7->Z7_FAIXATE
		_nComis := SZ7->Z7_COMIS1	
	ElseIf _nPreco > SZ7->Z7_FAIXATE .And. _nPreco <= SZ7->Z7_FXATE2
		_nComis := SZ7->Z7_COMIS2
	ElseIf _nPreco > SZ7->Z7_FXATE2 .And. _nPreco <= SZ7->Z7_FXATE3
		_nComis := SZ7->Z7_COMIS3
	Else
		_nComis := _nComis
	EndIf
EndIf

dbSelectArea(_cAlias)

Return(_nComis)
