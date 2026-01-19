#include 'rwmake.ch'
/*___________________________________________________________________________
|||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||
||-------------------------------------------------------------------------||
|| Função: LeefcalcH6   || Autor: JP                    || Data: 02/06/21  ||
||-------------------------------------------------------------------------||
|| Descrição: Função para retornar o saldo da operação PCP                 ||
||-------------------------------------------------------------------------||
|| Uso: Gatilhos das colunas H6_OPERAC                                     ||
||-------------------------------------------------------------------------||
|||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||
¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯*/
User Function LeefcalcH6()


Local cOP			:= subStr(M->H6_OP,1,6)
Local cItemOp		:= subStr(M->H6_OP,7,2)
Local cSeqOp		:= subStr(M->H6_OP,9,3)
Local cOperac		:= M->H6_OPERAC
local aArea  		:= getArea()

	if  M->H6_OPERAC <> ""

		beginSql alias 'TMPH6'

		SELECT	C2_FILIAL AS FILIAL
		,C2_NUM+C2_ITEM+C2_SEQUEN AS OP
		,C2_PRODUTO AS PRODUTO
		,C2_QUANT AS QUANT
		,C2_QUJE AS QENT
		,G2_CODIGO AS ROTEIRO
		,G2_OPERAC AS OPERAC
		,G2_DESCRI AS NOPER
		,SUM(H6_QTDPROD) AS APON
		,(CASE WHEN C2_QUANT - SUM(H6_QTDPROD) IS NULL THEN C2_QUANT ELSE C2_QUANT - SUM(H6_QTDPROD) END) AS SALDOOPER
		//,C2_QUANT - SUM(H6_QTDPROD) AS SALDOOPER

		FROM %table:SC2% (NOLOCK) LEFT JOIN %table:SG2% (NOLOCK) ON
		C2_FILIAL = G2_FILIAL AND C2_PRODUTO = G2_PRODUTO AND C2_ROTEIRO = G2_CODIGO AND SG2010.D_E_L_E_T_ <> '*' 
		LEFT OUTER JOIN %table:SH6% (NOLOCK) ON
		C2_FILIAL = H6_FILIAL AND C2_NUM+C2_ITEM+C2_SEQUEN = H6_OP AND G2_PRODUTO = H6_PRODUTO AND G2_OPERAC = H6_OPERAC AND SH6010.D_E_L_E_T_ <> '*' 

		WHERE SC2010.D_E_L_E_T_ <> '*' 
		AND C2_NUM = %exp:cOP%
		AND C2_ITEM = %exp:cItemOp%
		AND C2_SEQUEN = %exp:cSeqOp%
		AND C2_FILIAL = '020001'
		AND G2_OPERAC = %exp:cOperac%
		GROUP BY
		 C2_FILIAL
		,C2_NUM+C2_ITEM+C2_SEQUEN
		,C2_PRODUTO
		,C2_QUJE
		,G2_CODIGO 
		,G2_OPERAC
		,G2_DESCRI
		,C2_QUANT
			
//			 where FILIAL = %xFilial:SH6%
//			   and OP = %exp:cOP%
//			   and OPERAC = %exp:cOperac%

		endSql

		aQuery := getLastQuery()
		cQuery := aQuery[2]

		dbSelectArea('TMPH6')

		//ALERT(TMPH6->SALDOOPER)

		nSaldo := TMPH6->SALDOOPER

		//if empty(nSaldo)
		//	nSaldo := TMPH6->QUANT
		//endif

		dbSelectArea('TMPH6')
		dbCloseArea()



		//alert("TESTE mostrando saldo da OPERAC "+str(nSaldo))



//else
//C	ALERT("NO HAY OPERA")

	ENDIF

	If  nSaldo <= 0
		Alert ("Operação totalizada! Redigite a Operação!")
		cOperac := ""
	endif
	restArea(aArea)

RETURN(nSaldo)
