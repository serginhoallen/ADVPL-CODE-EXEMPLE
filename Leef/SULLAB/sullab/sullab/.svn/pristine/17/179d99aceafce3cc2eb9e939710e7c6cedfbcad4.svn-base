#INCLUDE "RWMAKE.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "APWEBSRV.CH"
#INCLUDE "TOPCONN.CH"
#include "TbiConn.ch" 
#include "TbiCode.ch" 
 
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
WSSERVICE WSDLAndr DESCRIPTION "Serviço para estudo .::blog.leonardods.com.br"
 
    // Propriedades
    WSDATA _cClienteDe As String
    WSDATA _cClienteAte As String
         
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
WSMETHOD ClienteLST WSRECEIVE _cClienteDe, _cClienteAte WSSEND _STClientes WSSERVICE WSDLAndr
     
    Local cCodIni   := ::_cClienteDe
    Local cCodFin   := ::_cClienteAte 
    Local cQuery := ""
    Local _cAlias		:= GetNextAlias()    
    // Cria o objeto de retorno
    ::_STClientes       := WSClassNew("STClientes") 
    ::_STClientes:cRet  := "[T]"
    ::_STClientes:cMessage  := ""
    ::_STClientes:aRegs := {}   
     
    IF _cClienteDe > _cClienteAte
        cCodIni := ::_cClienteAte
        cCodFin := ::_cClienteDe
    EndIF
//TCCONTYPE("TCPIP") 
//_cNomBco := "MSSQL/ODBC"      //CRIAR O ODBC E CONFIG NO TOPCONNECT 
//_cSrvBco := "192.168.0.5" 
//_nTcConn := TCLink(_cNomBco,_cSrvBco) 
//IF _nTcConn < 0 
//    CONOUT("Não foi possivel conectar ao ...","ERROR","ERROR") 
//    RETURN 
//ENDIF 
//TCSETCONN(_nTcConn)
/// ASSIS TENTATIVA DIRETA AO SQL
cQuery := "SELECT SA1.A1_COD,SA1.A1_NOME,SA1.A1_END,SA1.A1CEP,SA1.A1_BAIRRO,SA1.A1_EST "
cQuery += " FROM SA1010 AS SA1 "
cQuery += " WHERE SA1.D_E_L_E_T_ <> '*'"
cQuery += " AND (SA1.A1_COD BETWEEN '" + cCodIni + "' AND '" + cCodFin + "')"
//Criar alias temporário
TCQUERY cQuery NEW ALIAS (_cAlias)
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
        Aadd(::_STClientes:aRegs, oSTCliente)       
        (_cAlias)->(DbSkip())
    End
endif
(_cAlias)->(DbCloseArea())
TCUnLink(_nTcConn)    
    IF Len(::_STClientes:aRegs) == 0
            ::_STClientes:cRet  := "[F]"
        ::_STClientes:cMessage  := "Essa consulta nao teve resultados!" 
    EndIF
RETURN .T.