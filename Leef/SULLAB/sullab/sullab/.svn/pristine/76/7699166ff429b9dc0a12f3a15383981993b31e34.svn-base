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
WSSTRUCT STPedido
    WSDATA cPedido As String OPTIONAL      
    WSDATA cProduto As String OPTIONAL      
    WSDATA cQuantidade As String OPTIONAL
    WSDATA cSaldo As String OPTIONAL
ENDWSSTRUCT


// Cliente
WSSTRUCT STCliente
    WSDATA cA1COD AS String OPTIONAL
    WSDATA cA1NOME As String OPTIONAL       
    WSDATA cA1END As String OPTIONAL
    WSDATA cA1CEP As String OPTIONAL
    WSDATA cA1BAIRRO As String OPTIONAL
    WSDATA cA1EST As String OPTIONAL
    WSDATA cA1SALDO as String OPTIONAL
    WSDATA dPeds As ARRAY OF STPedido OPTIONAL
    WSDATA yRet AS String OPTIONAL
    WSDATA yMessage As String OPTIONAL      
ENDWSSTRUCT
 
// Lista de Clientes
WSSTRUCT STClientes         
    WSDATA aRegs As ARRAY OF STCliente OPTIONAL
    WSDATA cRet AS String OPTIONAL
    WSDATA cMessage As String OPTIONAL      
ENDWSSTRUCT
 
//========================================================================
// WSSERVICE                                                            
//========================================================================
WSSERVICE WSDLAndr DESCRIPTION "Serviço para Consulta Cliente - Assis"
 
    // Propriedades
    WSDATA _cClienteDe As String
    WSDATA _cLogin      As String
    WSDATA _cPassword   As String
     
    // Estruturas
    WSDATA _STCliente As STCliente
    WSDATA _STClientes As STClientes
    WSDATA _STPedido   As STPedido
     
    // Metodos
    WSMETHOD ClienteLST DESCRIPTION "Consulta de Clientes do Protheus" 
     
ENDWSSERVICE
 
//========================================================================
// METODOS                                                              
//========================================================================
 
// Listagem de clientes 
WSMETHOD ClienteLST WSRECEIVE _cClienteDe, _cLogin, _cPassword WSSEND _STClientes WSSERVICE WSDLAndr
     
    Local cCodIni   := ::_cClienteDe
    Local cQuery := ""
    Local _cAlias		:= GetNextAlias()    
    Local _E1SALDO  := 0
    Local _NTIT     := 0
    Local _uAuthOK      := .F.
    Local _uGruOk       := ""

    // Cria o objeto de retorno
    ::_STClientes       := WSClassNew("STClientes") 
    ::_STClientes:cRet  := "[T]"
    ::_STClientes:cMessage  := ""
    ::_STClientes:aRegs := {}   
     
PswOrder(2)
// posiciono no usuario pela senha
	If PswSeek(::_cLogin,.T.)
		// retorna array com dados do usuario
		_aUser := PswRet()
		
		// verifico se a senha esta correta e se login está ativo
		If PswName(::_cPassword) .and. !(_aUser[1,17]) 
            _uAuthOK := .T.
            _uGruOk  := iif(valtype(_aUser[1,10,1])='U',"",_aUser[1,10,1])
		Else
            _uAuthOK := .F.
            _uGruOk  := ""
		Endif
	Else
       _uAuthOK := .F.
       _uGruOk  := ""
	Endif

if !(_uAuthOK)
    ::_STClientes:cRet  := "[F]"
    ::_STClientes:cMessage  := "Nao está Logado !" 
   	RETURN .T.
endif 
    
    
TCCONTYPE("TCPIP") 
_cNomBco := "MSSQL/PROTHEUS_PRODUCAO"      //CRIAR O ODBC E CONFIG NO TOPCONNECT 
_cSrvBco := "192.168.0.5" 
_nTcConn := TCLink(_cNomBco,_cSrvBco) 
//IF _nTcConn < 0 
//    CONOUT("Não foi possivel conectar ao ...","ERROR","ERROR") 
//    RETURN 
//ENDIF 
TCSETCONN(_nTcConn)
/// ASSIS TENTATIVA DIRETA AO SQL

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

cSE1Query := "SELECT E1_CLIENTE,E1_LOJA,E1_SALDO  "
cSE1Query += " FROM SE1010 AS SE1 "
cSE1Query += " WHERE SE1.D_E_L_E_T_ <> '*' AND (SE1.E1_CLIENTE = '" + cCodIni + "') AND (SE1.E1_SALDO > 0 ) "

cQuery := "SELECT SA1.A1_COD,SA1.A1_LOJA,SA1.A1_NOME,SA1.A1_END,SA1.A1_CEP,SA1.A1_BAIRRO,SA1.A1_EST,SA1.A1_SALDUP "
cQuery += " FROM SA1010 AS SA1 "
cQuery += " WHERE SA1.D_E_L_E_T_ <> '*'"
cQuery += " AND (SA1.A1_COD = '" + cCodIni + "')"

//Criar alias temporário
TCQUERY cSE1Query NEW ALIAS qSE1
TCQUERY cSC5Query NEW ALIAS qSC5
TCQUERY cQuery NEW ALIAS (_cAlias)

//  AQUI A LEITURA DO CR. CLIENTE SALDO
DbSelectArea("qSE1")
DbGoTop()
If ("qSE1")->(Eof())
else
 While ("qSE1")->(!Eof())
        _E1SALDO += qSE1->E1_SALDO
        _NTIT ++
        ("qSE1")->(DbSkip())
 End
endif
qSE1->(DbCloseArea())


DbSelectArea(_cAlias)
DbGoTop()
If (_cAlias)->(Eof())
else
		   ::_STPedido            := WSClassNew("STPedido")      
		   ::_STPedido:cPedido 	  := ""
		   ::_STPedido:cProduto   := ""
		   ::_STPedido:cQuantidade:= ""
		   ::_STPedido:cSaldo 	  := ""
   oSTCliente      := WSClassNew("STCliente")      
   oSTCliente:cA1COD   := (_cAlias)->A1_COD
   oSTCliente:cA1NOME  := (_cAlias)->A1_NOME  
   oSTCliente:cA1END   := (_cAlias)->A1_END
   oSTCliente:cA1CEP       := (_cAlias)->A1_CEP
   oSTCliente:cA1BAIRRO    := (_cAlias)->A1_BAIRRO
   oSTCliente:cA1EST   := (_cAlias)->A1_EST
   oSTCliente:cA1SALDO   := Transform(_NTIT,"@E 999") + " Tit. com Saldo R$ " + Transform(_E1SALDO,"@E 999,999.99")
   oSTCliente:dPeds :={}
   	DbSelectArea("qSC5")
	DbGoTop()
	If ("qSC5")->(Eof())
	else
		 While ("qSC5")->(!Eof())
		   oSTPedido            := WSClassNew("STPedido")      
		   oSTPedido:cPedido 	:= qSC5->PEDIDO
		   oSTPedido:cProduto 	:= alltrim(qSC5->COD_PRODUTO) + " - " + qSC5->PRODUTO
		   oSTPedido:cQuantidade:= Transform(qSC5->QTD_PED,"@E 99,999")
		   oSTPedido:cSaldo 	:= Transform(qSC5->SALDO,"@E 99,999")
		   AADD(oSTCliente:dPeds,oSTPedido)
		   qSC5->(DbSkip())
		 enddo  
	endif
   	Aadd(::_STClientes:aRegs, oSTCliente)
endif
("qSC5")->(DbCloseArea())
(_cAlias)->(DbCloseArea())
TCUnLink(_nTcConn)    
IF Len(::_STClientes:aRegs) == 0
    ::_STClientes:cRet  := "[F]"
    ::_STClientes:cMessage  := "Essa consulta nao teve resultados!" 
EndIF
RETURN .T.