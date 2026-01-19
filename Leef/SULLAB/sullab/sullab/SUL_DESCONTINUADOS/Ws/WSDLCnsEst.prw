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
WSSTRUCT STEstoque
    WSDATA cB1COD AS String OPTIONAL
    WSDATA cB1PRODUTO As String OPTIONAL       
    WSDATA cB1ARM As String OPTIONAL
    WSDATA cB1DISP As String OPTIONAL
    WSDATA cRet AS String OPTIONAL
    WSDATA cMessage As String OPTIONAL      
ENDWSSTRUCT
 
// Lista de Estoques
WSSTRUCT STEstoques         
    WSDATA aRegs As ARRAY OF STEstoque OPTIONAL
    WSDATA cRet AS String OPTIONAL
    WSDATA cMessage As String OPTIONAL      
ENDWSSTRUCT
 
//========================================================================
// WSSERVICE                                                            
//========================================================================
WSSERVICE WSDLCNSEST DESCRIPTION "Serviço para Consulta Estoque - Assis"
 
    // Propriedades
    WSDATA _cEstoqueDe As String
    WSDATA _cEstoqueAte As String
         
    // Estruturas
    WSDATA _STEstoque As STEstoque
    WSDATA _STEstoques As STEstoques
     
    // Metodos
    WSMETHOD EstoqueLST DESCRIPTION "Consulta Estoques do Protheus" 
     
ENDWSSERVICE
 
//========================================================================
// METODOS                                                              
//========================================================================
 
// Listagem de Estoques 
WSMETHOD EstoqueLST WSRECEIVE _cEstoqueCod WSSEND _STEstoques WSSERVICE WSDLCNSEST
     
    Local cCodIni   := ::_cEstoqueCod
    Local cQuery := ""
    Local _cAlias		:= GetNextAlias()    
    // Cria o objeto de retorno
    ::_STEstoques       := WSClassNew("STEstoques") 
    ::_STEstoques:cRet  := "[T]"
    ::_STEstoques:cMessage  := ""
    ::_STEstoques:aRegs := {}   
     
   
    
TCCONTYPE("TCPIP") 
_cNomBco := "MSSQL/PROTHEUS_TESTE"      //CRIAR O ODBC E CONFIG NO TOPCONNECT 
_cSrvBco := "192.168.0.5" 
_nTcConn := TCLink(_cNomBco,_cSrvBco) 
//IF _nTcConn < 0 
//    CONOUT("Não foi possivel conectar ao ...","ERROR","ERROR") 
//    RETURN 
//ENDIF 
TCSETCONN(_nTcConn)
/// ASSIS TENTATIVA DIRETA AO SQL

cQuery := "SELECT SB2.B2_COD AS B1_COD, SB2.B2_LOCAL AS B1_ARM, (SB2.B2_QATU - SB2.B2_QEMP) AS B1_DISP, SB1.B1_DESC AS B1_PRODUTO "
cQuery += " FROM SB2010 AS SB2 INNER JOIN "
cQuery += " SB1010 AS SB1 ON SB1.B1_COD = SB2.B2_COD "
cQuery += " WHERE SB1.D_E_L_E_T_ <> '*') AND (SB2.D_E_L_E_T_ = <> '*') AND (SZ3.D_E_L_E_T_ = <> '*') AND (SBM.D_E_L_E_T_ = <> '*') "
cQuery += " AND SB1.B1_COD = '" + cCodIni + "'" 
cQuery += " AND SB2.B2_LOCAL = 'EX'" 


//cQuery := "SELECT SA1.A1_COD,SA1.A1_NOME,SA1.A1_END,SA1.A1_CEP,SA1.A1_BAIRRO,SA1.A1_EST "
//cQuery += " FROM SA1010 AS SA1 "
//cQuery += " WHERE SA1.D_E_L_E_T_ <> '*'"
//cQuery += " AND (SA1.A1_COD BETWEEN '" + cCodIni + "' AND '" + cCodFin + "')"
//Criar alias temporário
TCQUERY cQuery NEW ALIAS (_cAlias)
DbSelectArea(_cAlias)
DbGoTop()
If (_cAlias)->(Eof())
else
 While (_cAlias)->(!Eof())
        oSTEstoque      := WSClassNew("STEstoque")      
        oSTEstoque:cB1COD     := (_cAlias)->B1_COD
        oSTEstoque:cB1PRODUTO := (_cAlias)->B1_PRODUTO  
        oSTEstoque:cB1ARM     := (_cAlias)->B1_ARM
        oSTEstoque:cB1DISP   := (_cAlias)->B1_DISP
        Aadd(::_STEstoques:aRegs, oSTEstoque)       
        (_cAlias)->(DbSkip())
    End
endif
(_cAlias)->(DbCloseArea())
TCUnLink(_nTcConn)    
    IF Len(::_STEstoques:aRegs) == 0
            ::_STEstoques:cRet  := "[F]"
        ::_STEstoques:cMessage  := "Essa consulta nao teve resultados!" 
    EndIF
RETURN .T.