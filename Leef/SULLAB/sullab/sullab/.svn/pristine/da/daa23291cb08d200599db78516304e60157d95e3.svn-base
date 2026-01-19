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
WSSTRUCT STStok2         
    WSDATA cLote As String OPTIONAL      
    WSDATA cValidade As String OPTIONAL      
    WSDATA cDispLote As String OPTIONAL
    WSDATA yRet AS String OPTIONAL
    WSDATA yMessage As String OPTIONAL      
ENDWSSTRUCT
// Lista de Estoques
WSSTRUCT STStok         
    WSDATA cDisp As String OPTIONAL
    WSDATA cProd As String OPTIONAL
    WSDATA dRegs As ARRAY OF STStok2 OPTIONAL
    WSDATA zRet AS String OPTIONAL
    WSDATA zMessage As String OPTIONAL      
ENDWSSTRUCT 
//========================================================================
// WSSERVICE                                                            
//========================================================================
WSSERVICE WSDLESTL DESCRIPTION "Serviço para Consulta Estoque LOTES  - Assis"
 
    // Propriedades
    WSDATA _cEstoqueCod As String
    WSDATA _cLogin      As String
    WSDATA _cPassword   As String
    

    // Estruturas
    WSDATA _STStok2 As STStok2
    WSDATA _STStok  As STStok

    // Metodos
    WSMETHOD EstoqueWS DESCRIPTION "Consulta Estoques Lotes - Retorno String" 
     
ENDWSSERVICE
 
//========================================================================
// METODOS                                                              
//========================================================================
 
// Listagem de Estoques 
WSMETHOD EstoqueWS WSRECEIVE _cEstoqueCod, _cLogin, _cPassword WSSEND _STStok WSSERVICE WSDLESTL
     

    Local cCodIni   := ::_cEstoqueCod
    Local cNomeUsu  := ::_cLogin
    Local cQuery := ""
    Local _cAlias		:= GetNextAlias()    
    Local _uAuthOK      := .F.
    Local _uGruOk       := ""
    Local _LotePrio     := .T.
SET DATE BRITISH
SET CENTURY ON 
SET DELETE ON

    ::_STStok       := WSClassNew("STStok") 
    ::_STStok:cDisp  := ""
    ::_STStok:cProd  := ""
    ::_STStok:dRegs := {} 
    ::_STStok:zRet  := "[T]"
    ::_STStok:zMessage  := ""

// nOrder
// 1 - ID do usuário/grupo
// 2 - Nome do usuário/grupo;
// 3 - Senha do usuário
// 4 - E-mail do usuário
// 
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
	::_STStok:zRet  := "[F]"
    ::_STStok:zMessage  := "!Auth - Essa consulta nao teve resultados!" 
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

cQuery := "SELECT SB2.B2_COD AS B1_COD, SB2.B2_LOCAL AS B1_ARM, (SB2.B2_QATU - (SB2.B2_QEMP + B2_RESERVA + B2_QACLASS + B2_QEMPSA )) AS B1_DISP, SB1.B1_DESC AS B1_PRODUTO,SB1.B1_GRUPO AS B1_GRUPO, SBF.BF_LOTECTL AS LOTE, "
cQuery += " (SBF.BF_QUANT - SBF.BF_EMPENHO) AS QTDLOTE,SBF.BF_NUMSERI AS N_SERIE,SBF.BF_LOCAL AS BF_ARM, "
cQuery += " (SELECT CONVERT(DATETIME,B8_DTVALID) AS Expr1 FROM  SB8010 AS SB8 "
cQuery += " WHERE (SB8.D_E_L_E_T_ = ' ') AND (B8_PRODUTO = SBF.BF_PRODUTO) AND (B8_LOTECTL = SBF.BF_LOTECTL) AND (B8_LOCAL = SBF.BF_LOCAL)) AS VALIDADE "
cQuery += " FROM SB2010 AS SB2 INNER JOIN "
cQuery += " SB1010 AS SB1 ON SB1.B1_COD = SB2.B2_COD INNER JOIN"
cQuery += " SBF010 AS SBF ON SB1.B1_COD = SBF.BF_PRODUTO "
cQuery += " WHERE (SB1.D_E_L_E_T_ = ' ') AND (SB2.D_E_L_E_T_ =  ' ') AND (SBF.D_E_L_E_T_ =  ' ') "
cQuery += " AND (SBF.BF_QUANT - SBF.BF_EMPENHO) > 0 "
cQuery += " AND (SB1.B1_COD = '" + cCodIni + "') " 
cQuery += " AND (SB2.B2_LOCAL = 'EX') "
// cQuery += " AND (SBF.BF_LOCAL = 'EX') "
// cQuery += " AND B1_DISP > 0 "
// cQuery += " ORDER BY VALIDADE " 
TCQUERY cQuery NEW ALIAS (_cAlias)
DbSelectArea(_cAlias)
DbGoTop()
If (_cAlias)->(Eof())
    ::_STStok:zRet  := "[F]"
    ::_STStok:zMessage  := "Essa consulta nao teve resultados!" 
else
  While (_cAlias)->(!Eof())
      oSTCliente      := WSClassNew("STStok2")      
      ::_STStok:cDisp  := "Estoque ->: " + str((_cAlias)->B1_DISP,4)
      ::_STStok:cProd  := (_cAlias)->B1_PRODUTO
       
//      oSTCliente:cLote  := iif(val(_uGruOk)>0,(_cAlias)->LOTE,"")
//      oSTCliente:cValidade := iif(val(_uGruOk)>0,Transform((_cAlias)->VALIDADE,"@E 99/99/9999"),"")
//      oSTCliente:cDispLote := iif(val(_uGruOk)>0,Transform(((_cAlias)->QTDLOTE),"@E 9999"),"")

      oSTCliente:cLote  := (_cAlias)->LOTE
      oSTCliente:cDispLote := Transform(((_cAlias)->QTDLOTE),"@E 9999") + " " + (_cAlias)->BF_ARM
      oSTCliente:yRet  := "[T]"
      if _LotePrio
          oSTCliente:cValidade := Transform((_cAlias)->VALIDADE,"@E 99/99/9999")
          oSTCliente:yMessage  := "Prioridade"
         _LotePrio := .F.
      else
      	if alltrim(cNomeUsu)="silvio" .or. (_cAlias)->B1_GRUPO="34"
            oSTCliente:cValidade := Transform((_cAlias)->VALIDADE,"@E 99/99/9999")
      	else
            oSTCliente:cValidade := ""
        endif
        oSTCliente:yMessage  := ""
      endif   
      Aadd(::_STStok:dRegs, oSTCliente)       
      (_cAlias)->(DbSkip())
    End
endif
(_cAlias)->(DbCloseArea())
TCUnLink(_nTcConn)    
 IF Len(::_STStok:dRegs) == 0
    ::_STStok:zRet  := "[F]"
    ::_STStok:zMessage  := "No Reg. Essa consulta nao teve resultados!" 
 EndIF

RETURN .T.