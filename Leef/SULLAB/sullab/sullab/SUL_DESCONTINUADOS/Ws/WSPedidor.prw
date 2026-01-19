#INCLUDE "RWMAKE.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "APWEBSRV.CH"
#INCLUDE "TOPCONN.CH"
#include "TbiConn.ch" 
#include "TbiCode.ch" 
#include "initvars.ch"
 
//========================================================================
// Estruturas                                                           
//========================================================================
 
//Pedidos



WSSTRUCT STPed
    WSDATA cPedido As String OPTIONAL      
	WSDATA cProduto As String OPTIONAL      
    WSDATA cQuantidade As String OPTIONAL
    WSDATA vUNITARIO As Float OPTIONAL
    WSDATA cSaldo As String OPTIONAL
//    WSDATA aItens As ARRAY OF STItem OPTIONAL 
ENDWSSTRUCT

WSSTRUCT SLTPeds
    WSDATA cCliente As String OPTIONAL      
    WSDATA aPedidos As Array OF STPed OPTIONAL 
ENDWSSTRUCT


 
//========================================================================
// WSSERVICE                                                            
//========================================================================
WSSERVICE WSDLPedido DESCRIPTION "Serviço para Consulta de Pedidos(Saldo) do Cliente - Assis"
 
    // Propriedades
    WSDATA _cClienteDe As String
     
    // Estruturas
    WSDATA _SLTPeds 	As SLTPeds
     
    // Metodos
    WSMETHOD WSPedido DESCRIPTION "Consulta Pedidos do Cliente no Protheus" 
     
ENDWSSERVICE
 
//========================================================================
// METODOS                                                              
//========================================================================

// Listagem de Pedidos de clientes 
WSMETHOD WSPedido WSRECEIVE _cClienteDe WSSEND _SLTPeds WSSERVICE WSDLPedido
     
Local cCodIni   := ::_cClienteDe
Local cQuery := ""
Local _cAlias		:= GetNextAlias()    
Local cSC5Query := ""
Local _C5PEDIDO  := ""

// Cria o objeto de retorno
::_SLTPeds:= WSClassNew("SLTPeds")
::_SLTPeds:cCliente := ""
::_SLTPeds:aPedidos := {}

//*****************************************************************
// Acesso de forma direta ao Banco de dados 
/// ASSIS TENTATIVA DIRETA AO SQL
//*****************************************************************
TCCONTYPE("TCPIP") 
_cNomBco := "MSSQL/PROTHEUS_PRODUCAO"      //CRIAR O ODBC E CONFIG NO TOPCONNECT 
_cSrvBco := "192.168.0.5" 
_nTcConn := TCLink(_cNomBco,_cSrvBco) 
//IF _nTcConn < 0 
//    CONOUT("Não foi possivel conectar ao ...","ERROR","ERROR") 
//    RETURN 
//ENDIF 
TCSETCONN(_nTcConn)
//*****************************************************************

//*****************************************************************
// QUERY de Consulta ao Cliente
//*****************************************************************
cQuery := "SELECT SA1.A1_COD,SA1.A1_LOJA,SA1.A1_NOME,SA1.A1_END,SA1.A1_CEP,SA1.A1_BAIRRO,SA1.A1_EST,SA1.A1_SALDUP "
cQuery += " FROM SA1010 AS SA1 "
cQuery += " WHERE SA1.D_E_L_E_T_ <> '*'"
cQuery += " AND (SA1.A1_COD = '" + cCodIni + "')"
//*****************************************************************


//*****************************************************************
// QUERY de Consulta aos Pedidos
//*****************************************************************
cSC5Query := " SELECT SC5.C5_NUM AS PEDIDO, CONVERT(DATETIME, SC5.C5_EMISSAO) AS EMISSAO, SC5.C5_CLIENTE AS COD_CLI, SA1.A1_NOME AS NOME_CLI,"
cSC5Query += " SC6.C6_PRODUTO AS COD_PRODUTO, SC6.C6_QTDVEN AS QTD_PED, SC6.C6_QTDENT AS QTD_ENTR, (SC6.C6_QTDVEN - SC6.C6_QTDENT) AS SALDO," 
cSC5Query += " SC6.C6_PRUNIT AS PRC_LISTA, SC6.C6_PRCVEN AS UNITARIO, (SC6.C6_QTDVEN - SC6.C6_QTDENT) * SC6.C6_PRCVEN AS SUB_TOTAL_SALDO,"
cSC5Query += " CONVERT(DATETIME, SC6.C6_ENTREG) AS ENTREGA, SC6.C6_NOTA AS NOTAFISCAL, CONVERT(DATETIME, SC6.C6_DATFAT) AS DATA_FAT, SB1.B1_DESC AS PRODUTO"
cSC5Query += " FROM dbo.SC5010 AS SC5 INNER JOIN"
cSC5Query += " dbo.SC6010 AS SC6 ON SC5.C5_NUM = SC6.C6_NUM INNER JOIN"
cSC5Query += " dbo.SA1010 AS SA1 ON SC5.C5_CLIENTE = SA1.A1_COD INNER JOIN"
cSC5Query += " dbo.SB1010 AS SB1 ON SC6.C6_PRODUTO = SB1.B1_COD"
cSC5Query += " WHERE (SC6.D_E_L_E_T_ = ' ') AND (SB1.D_E_L_E_T_ = ' ') AND (SA1.D_E_L_E_T_ = ' ') AND (SC5.D_E_L_E_T_ = ' ') AND (SC6.C6_BLQ = '  ') AND (SC5.C5_CLIENTE = '"+ cCodIni +"') AND (SC6.C6_QTDVEN - SC6.C6_QTDENT)>0 "
cSC5Query += " ORDER BY PEDIDO"
//*****************************************************************

//*****************************************************************
//Criar alias temporário
//*****************************************************************
TCQUERY cQuery NEW ALIAS (_cAlias)
//*****************************************************************
// Tem que testar o retorna, ainda nao sei como fazer kkk
//*****************************************************************
     

//*****************************************************************
// Seleciona SA1 - Clientes, Verifica se retorno algo e alimenta 
// e caso o codigo exista 
//*****************************************************************
If !((_cAlias)->(Eof()))
	::_SLTPeds:cCliente := (_cAlias)->A1_NOME  
endif 
(_cAlias)->(DbCloseArea())

_cAlias		:= GetNextAlias()    
TCQUERY cSC5Query NEW ALIAS (_cAlias)

_C5PEDIDO := ""
While !(_cAlias)->(Eof())
	oSTPedido   := WSClassNew("STPed")      
	oSTPedido:cPedido 	:= (_cAlias)->PEDIDO
	oSTPedido:cProduto  := (_cAlias)->COD_PRODUTO
   	oSTPedido:cQuantidade := Transform((_cAlias)->QTD_PED,"@E 99,999")
   	oSTPedido:vUNITARIO := (_cAlias)->UNITARIO
   	oSTPedido:cSaldo :=Transform((_cAlias)->SALDO,"@E 99,999")
//	AADD(oSTPedido,{(_cAlias)->PEDIDO,alltrim((_cAlias)->COD_PRODUTO) + " - " + (_cAlias)->PRODUTO,Transform((_cAlias)->QTD_PED,"@E 99,999"),Transform((_cAlias)->SALDO,"@E 99,999")})
	AADD(::_SLTPeds:aPedidos,oSTPedido)
  	(_cAlias)->(DbSkip())
enddo  
(_cAlias)->(DbCloseArea())
TCUnLink(_nTcConn)    
RETURN .T.
