#INCLUDE 'TOTVS.CH'
// #INCLUDE 'TOTVSWEBSRV.CH'
#INCLUDE "APWEBSRV.CH"
#INCLUDE "TOPCONN.CH"
#include "TbiConn.ch" 
#include "TbiCode.ch" 

//---------------------------------------------------------------------------
WSSERVICE FRDDROID DESCRIPTION "WebService para integração com Android" 
	WSDATA dData as Date
	WSDATA aReturn as Array of FRDBANCO

	WSMETHOD sldBnc DESCRIPTION "Retorna todos os bancos e os saldos da data especificada"
ENDWSSERVICE

//---------------------------------------------------------------------------
WSMETHOD sldBnc WSRECEIVE dData WSSEND aReturn WSSERVICE FRDDROID
Local cAlias := getNextAlias(), dDt := ::dData, nX := 0

BEGINSQL ALIAS cAlias
	SELECT A6_NOME, E8_SALATUA
	  FROM %table:SE8% X
	 INNER JOIN %table:SA6% A ON A6_COD = E8_BANCO AND A6_AGENCIA = E8_AGENCIA AND A6_NUMCON = E8_CONTA
	 WHERE X.D_E_L_E_T_ = ' '
	   AND A.D_E_L_E_T_ = ' '
	   AND E8_DTSALAT = (
	SELECT MAX(E8_DTSALAT)
	  FROM %table:SE8% Y
	 WHERE D_E_L_E_T_ = ' '
	   AND X.E8_FILIAL = Y.E8_FILIAL
	   AND X.E8_BANCO = Y.E8_BANCO
	   AND X.E8_AGENCIA = Y.E8_AGENCIA
	   AND X.E8_CONTA = Y.E8_CONTA
	   AND Y.E8_DTSALAT <= %exp:dDt%
	)
ENDSQL

DO WHILE !(cAlias)->( EOF() )
	aAdd(::aReturn,WSClassNew("FRDBANCO"))

	nX := len(::aReturn)

	::aReturn[nX]:cNome  := allTrim((cAlias)->A6_NOME)
	::aReturn[nX]:nSaldo := (cAlias)->E8_SALATUA

	(cAlias)->( dbSkip() )
ENDDO

(cAlias)->( dbCloseArea() )

Return .T.

//---------------------------------------------------------------------------
WSSTRUCT FRDBANCO
	WSDATA cNome as String
	WSDATA nSaldo as Float
ENDWSSTRUCT