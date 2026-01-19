#INCLUDE "TOPCONN.CH"
/*

1 - Incluisão de PA contas a pagar tem que obrigar o preenchimento do campo E2_XNATURE
2 - Vincular PA ao pedido de compras
3 - Controlar o saldo do pedido com as PAs
4 - Parâmetro da variação da tolerância passando.
5 - Mostrar saldo e em quais PAs estão.

Parametro criado MV_XTOLERA - % Tolerancia da permitida
Campo E2_XPEDIDO número do pedido de compra
Consulta especifica do campo E2_XPEDIDO com o nome de SE2X

*/
/*
//2 - Vincular PA ao pedido de compras
USER FUNCTION CBRA003

PRIVATE CRETORNO := ""
PRIVATE APED     := {}
//COLOCAR NO WHEN DO CAMPO E2_XPEDIDO

IF EMPTY(M->E2_FORNECE) .OR. EMPTY(M->E2_LOJA)
	MSGINFO("Digitar o código do fornecedor e loja!")
	RETURN(.T.)
ENDIF
//BUSCAR PEDIDOS DO FORNECEDOR, OBRIGATÓRIO DIGITAR O FORNECEDOR ANTES
IF ALLTRIM(M->E2_TIPO) == 'PA'
	APED := U_BUSCA_PED(1,"",.F.)[1]
	IF !EMPTY(APED)
		CRETORNO := TELA()
	ENDIF
ENDIF


DbSelectArea("SC7")
SC7->(DbSetOrder(1))
if ! Empty(CRETORNO) .And. ! SC7->( DbSeek(xFilial("SC7") + CRETORNO )  )

	MSGINFO("Pedido de compras invalido!")
	return(.T.)

endif

RETURN(.T.)

USER FUNCTION BUSCA_PED(_NOPC,_CPED,LTODOS)

LOCAL CQUERY := ""
LOCAL ADADOS := {}
Local nSaldoTotal := 0

IF !LTODOS
	CQUERY += " SELECT FILIAL, PEDIDO, TOTAL_PED, ISNULL(SUM(E2_VALOR),0) PA FROM (
ELSE
	CQUERY += " SELECT FILIAL, PEDIDO, TOTAL_PED, ISNULL(E2_VALOR,0) PA, E2_NUM FROM (
ENDIF

CQUERY += " SELECT C7_FILIAL FILIAL, C7_NUM PEDIDO, SUM(C7_TOTAL) TOTAL_PED FROM " + RETSQLNAME("SC7") + " SC7"
CQUERY += " WHERE SC7.D_E_L_E_T_ = ' '
CQUERY += " AND C7_FORNECE = '"+M->E2_FORNECE+"'
CQUERY += " AND C7_LOJA = '"+M->E2_LOJA+"'
CQUERY += " AND C7_FILIAL = '"+XFILIAL('SC7')+"'
CQUERY += " AND C7_QUANT >  C7_QUJE"

IF _NOPC == 2
	CQUERY += " AND C7_NUM = '"+_CPED+"'
ENDIF

CQUERY += " AND C7_CONAPRO = 'L'
CQUERY += " GROUP BY C7_FILIAL,C7_NUM

CQUERY += " ) TMP
CQUERY += " LEFT OUTER JOIN " + RETSQLNAME("SE2") + " SE2 ON SE2.D_E_L_E_T_ = ' ' AND E2_FILORIG = TMP.FILIAL AND E2_XPEDIDO = TMP.PEDIDO AND E2_TIPO = 'PA'

IF !LTODOS
	CQUERY += " GROUP BY FILIAL, PEDIDO, TOTAL_PED
ENDIF

CQUERY += " ORDER BY PEDIDO

IF SELECT("TMPSC7") > 0
	TMPSC7->(DBCLOSEAREA())
ENDIF

TCQUERY CQUERY NEW ALIAS "TMPSC7"

TcSetField("TMPSC7","TOTAL_PED","N",TamSx3("E2_VALOR")[1],TamSx3("E2_VALOR")[2])
TcSetField("TMPSC7","PA","N",TamSx3("E2_VALOR")[1],TamSx3("E2_VALOR")[2])

IF TMPSC7->(EOF())
	MSGINFO("Não existem pedidos liberados para esse fornecedor!")
	RETURN
ENDIF

WHILE ! TMPSC7->(EOF())
	//Caso seja somente um pedido e ele já passe o saldo, não dá erro por não preencher o ADADOS?!
	//IF TMPSC7->TOTAL_PED <= TMPSC7->PA  //SEM SALDO
	//	TMPSC7->(DBSKIP())
	//	LOOP
	//ENDIF
	
	IF !LTODOS
		AADD(ADADOS,{TMPSC7->PEDIDO,TMPSC7->TOTAL_PED,TMPSC7->PA,TMPSC7->TOTAL_PED-TMPSC7->PA})
	ELSE
		AADD(ADADOS,{TMPSC7->PEDIDO,TMPSC7->TOTAL_PED,TMPSC7->PA,TMPSC7->TOTAL_PED-TMPSC7->PA,TMPSC7->E2_NUM})
	ENDIF	
	
	nSaldoTotal += TMPSC7->TOTAL_PED - TMPSC7->PA 
	TMPSC7->(DBSKIP())

ENDDO

RETURN( { ADADOS, nSaldoTotal } ) 

STATIC FUNCTION TELA()

Local cTitulo:="Pedidos de Compras"
Local MvPar
Local MvParDef:=""

aSit:={}

lTipoRet := .T.

cAlias := Alias() 					 // Salva Alias Anterior

IF lTipoRet
	MvPar:=&(Alltrim(ReadVar()))		 // Carrega Nome da Variavel do Get em Questao
	mvRet:=Alltrim(ReadVar())			 // Iguala Nome da Variavel ao Nome variavel de Retorno
EndIF

FOR NX := 1 TO LEN(APED)
	MvParDef += APED[NX,1]
	AADD(aSit,"Total pedido: " + Transform(APED[NX,2],"@E 999,999,999.99") + " Total PA: " + Transform(APED[NX,3],"@E 999,999,999.99") + " Saldo: " + Transform(APED[NX,4],"@E 999,999,999.99") )
NEXT NX

IF lTipoRet
	IF f_Opcoes(@MvPar,cTitulo,aSit,MvParDef,12,49,.T.,6,6)  // Chama funcao f_Opcoes
		&MvRet := mvpar		
	EndIF	
EndIF

//msginfo(mvret)
//msginfo(mvpar)

dbSelectArea(cAlias) 								 // Retorna Alias

RETURN(MVPAR)
*/