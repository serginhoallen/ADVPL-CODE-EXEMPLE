#INCLUDE "RWMAKE.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "APWEBSRV.CH"
#INCLUDE "TOPCONN.CH"
#include "TbiConn.ch" 
#include "TbiCode.ch" 
 
//========================================================================
// Estruturas                                                           
//========================================================================
 
// Estoque
 WSSTRUCT STEstoque1         
    WSDATA c1Disp As String OPTIONAL
    WSDATA c2Prod As String OPTIONAL
    WSDATA c3ret AS String OPTIONAL
    WSDATA c4Message As String OPTIONAL      
ENDWSSTRUCT
// Lista de Estoques
 
//========================================================================
// WSSERVICE                                                            
//========================================================================
WSSERVICE WSDLEST1 DESCRIPTION "Serviço para Consulta Estoque - Assis"
 
    // Propriedades
    WSDATA _cEstoqueCod As String
    WSDATA _STEstoqu1 As STEstoque1
    // Metodos
    WSMETHOD EstoqueCS1 DESCRIPTION "Consulta Estoques do Protheus - Retorno String" 
     
ENDWSSERVICE
 
//========================================================================
// METODOS                                                              
//========================================================================
 
// Listagem de Estoques 
WSMETHOD EstoqueCS1 WSRECEIVE _cEstoqueCod WSSEND _STEstoqu1 WSSERVICE WSDLEST1
     
    Local cCodIni   := ::_cEstoqueCod
    Local cQuery := ""
    Local _cAlias		:= GetNextAlias()    

    ::_STEstoqu1:c1Disp  := ""
    ::_STEstoqu1:c2Prod  := ""
    ::_STEstoqu1:c3Ret  := "[T]"
    ::_STEstoqu1:c4Message  := ""


   
    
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

cQuery := "SELECT SB2.B2_COD AS B1_COD, SB2.B2_LOCAL AS B1_ARM, (SB2.B2_QATU - (SB2.B2_QEMP + B2_RESERVA)) AS B1_DISP, SB1.B1_DESC AS B1_PRODUTO "
cQuery += " FROM SB2010 AS SB2 INNER JOIN "
cQuery += " SB1010 AS SB1 ON SB1.B1_COD = SB2.B2_COD "
cQuery += " WHERE (SB1.D_E_L_E_T_ = ' ') AND (SB2.D_E_L_E_T_ =  ' ') "
cQuery += " AND (SB1.B1_COD = '" + cCodIni + "') " 
cQuery += " AND (SB2.B2_LOCAL = 'EX')" 

TCQUERY cQuery NEW ALIAS (_cAlias)
DbSelectArea(_cAlias)
DbGoTop()
If (_cAlias)->(Eof())
else
 While (_cAlias)->(!Eof())
      ::_STEstoqu1:c1Disp  := "Saldo Disponivel: " + str((_cAlias)->B1_DISP,4)
      ::_STEstoqu1:c2Prod  := (_cAlias)->B1_PRODUTO 
      ::_STEstoqu1:c3Ret  := "[T]"
      ::_STEstoqu1:c4Message  := ""
      (_cAlias)->(DbSkip())
    End
endif
(_cAlias)->(DbCloseArea())
TCUnLink(_nTcConn)    
RETURN .T.