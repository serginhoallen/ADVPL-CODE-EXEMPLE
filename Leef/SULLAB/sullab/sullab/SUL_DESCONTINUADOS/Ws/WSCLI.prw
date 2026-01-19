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
 
// Cliente
WSSTRUCT STCliente
    WSDATA cA1COD AS String OPTIONAL
    WSDATA cA1NOME As String OPTIONAL       
    WSDATA cA1END As String OPTIONAL
    WSDATA cA1CEP As String OPTIONAL
    WSDATA cA1BAIRRO As String OPTIONAL
    WSDATA cA1EST As String OPTIONAL
    WSDATA cA1SALDO as String OPTIONAL
    WSDATA cRet AS String OPTIONAL
    WSDATA cMessage As String OPTIONAL      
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
WSSERVICE WSDLAndr DESCRIPTION "ASR - Consulta posicao Cliente."
 
    // Propriedades
    WSDATA _cClienteDe As String
         
    // Estruturas
    WSDATA _STCliente As STCliente
    WSDATA _STClientes As STClientes
     
    // Metodos
    WSMETHOD ClienteLST DESCRIPTION "Lista de clientes do Protheus" 
     
ENDWSSERVICE
 
//========================================================================
// METODOS                                                              
//========================================================================
 
// Listagem de clientes 
WSMETHOD ClienteLST WSRECEIVE _cClienteDe WSSEND _STClientes WSSERVICE WSDLAndr
     
    Local cCodIni   := ::_cClienteDe
    Local cQuery := ""
    Local _cAlias		:= GetNextAlias()    
    Local _E1SALDO  := 0
    Local _NTIT     := 0
    // Cria o objeto de retorno
    ::_STClientes       := WSClassNew("STClientes") 
    ::_STClientes:cRet  := "[T]"
    ::_STClientes:cMessage  := ""
    ::_STClientes:aRegs := {}   
     
    
    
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

cSE1Query := "SELECT E1_CLIENTE,E1_LOJA,E1_SALDO  "
cSE1Query += " FROM SE1010 AS SE1 "
cSE1Query += " WHERE SE1.D_E_L_E_T_ <> '*' AND (SE1.E1_CLIENTE = '" + cCodIni + "') AND (SE1.E1_SALDO > 0 ) "


cQuery := "SELECT SA1.A1_COD,SA1.A1_LOJA,SA1.A1_NOME,SA1.A1_END,SA1.A1_CEP,SA1.A1_BAIRRO,SA1.A1_EST "
cQuery += " FROM SA1010 AS SA1 "
cQuery += " WHERE SA1.D_E_L_E_T_ <> '*'"
cQuery += " AND (SA1.A1_COD = '" + cCodIni + "')"
//Criar alias temporário
TCQUERY cSE1Query NEW ALIAS SE1
TCQUERY cQuery NEW ALIAS (_cAlias)

//  AQUI A LEITURA DO CR. CLIENTE SALDO
DbSelectArea("SE1")
DbGoTop()
If ("SE1")->(Eof())
else
 While ("SE1")->(!Eof())
        _E1SALDO += SE1->E1_SALDO
        _NTIT ++
        ("SE1")->(DbSkip())
 End
endif
DbSelectArea(_cAlias)
DbGoTop()
If (_cAlias)->(Eof())
else
 While (_cAlias)->(!Eof())
        oSTCliente      := WSClassNew("STCliente")      
        oSTCliente:cA1COD   := (_cAlias)->A1_COD
        oSTCliente:cA1NOME  := (_cAlias)->A1_NOME  
        oSTCliente:cA1END   := (_cAlias)->A1_END
        oSTCliente:cA1CEP       := (_cAlias)->A1_CEP
        oSTCliente:cA1BAIRRO    := (_cAlias)->A1_BAIRRO
        oSTCliente:cA1EST   := (_cAlias)->A1_EST
        oSTCliente:cA1SALDO   := Transform(_NTIT,"@E 999") + " Tit. com Saldo R$ " + Transform(_E1SALDO,"@E 999,999.99")
        Aadd(::_STClientes:aRegs, oSTCliente)
        (_cAlias)->(DbSkip())
    End
endif
(_cAlias)->(DbCloseArea())
 SE1->(DbCloseArea())
//TCUnLink(_nTcConn)    
    IF Len(::_STClientes:aRegs) == 0
            ::_STClientes:cRet  := "[F]"
        ::_STClientes:cMessage  := "Essa consulta nao teve resultados!" 
    EndIF
RETURN .T.