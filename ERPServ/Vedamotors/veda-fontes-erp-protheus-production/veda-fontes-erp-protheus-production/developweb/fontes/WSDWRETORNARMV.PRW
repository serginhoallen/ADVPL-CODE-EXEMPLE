#INCLUDE "APWEBSRV.CH"
#INCLUDE "TOPCONN.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "TBICONN.CH"
#INCLUDE "TBICODE.CH"
            

// INICIA
// -----------------------------------------------------------
// strRiscos 	- Array  - Retorno do webservices
// 	-> nRiscoB 	- String 
// 	-> nRiscoC 	- String 
// 	-> nRiscoD 	- String 
// 	-> nRiscoE 	- String 
// -----------------------------------------------------------
WSSTRUCT strMV                   
                                    
	WSDATA EMPRESA 	 	As String	
	WSDATA FILIAL 	 	As String	
	WSDATA MV_RISCOB 	As String
	WSDATA MV_RISCOC	As String
	WSDATA MV_RISCOD	As String
	WSDATA MV_ESTADO 	As String 
 
ENDWSSTRUCT
// -----------------------------------------------------------
// strRiscos - Array
// -----------------------------------------------------------
// FIM

WSSERVICE WSRETORNARMV DESCRIPTION "Retornar parametros do Protheus (MV)" 
                            
	WSDATA nEmpresa as String
	WSDATA nFilial as String
	WSDATA Retorno as Array of strMV  
 
	WSMETHOD RetornarMV DESCRIPTION "Retornar parametros do Protheus (MV)"

ENDWSSERVICE

WSMETHOD RetornarMV WSRECEIVE nEmpresa, nFilial  WSSEND Retorno WSSERVICE WSRETORNARMV                         
 
RPCSetType(3) 
RpcSetEnv(nEmpresa, nFilial)      

If File("SX6"+nEmpresa+".DBF").and.File("SX6"+nEmpresa+".CDX")
	cEmpAnt := nEmpresa
	cFilAnt := nFilial 
Endif

If Select("SX6") <> 0
	dbSelectArea("SX6")
	dbCloseArea()
Endif
//Abre o indice e o SX2 da empresa passada como parametro

////////////////////////////////////////////////////////////////////////
/////////////////
dbUseArea(.T.,,"SX6"+nEmpresa,"SX6",Nil,.F.)
dbSetIndex("SX6"+nEmpresa)


aadd(::Retorno,WSClassNew("strMV"))    
     
//DADOS DO PORTAL PARA SALVAR  
::Retorno[1]:EMPRESA 	:= nEmpresa
::Retorno[1]:FILIAL 	:= nFilial

//MV 
::Retorno[1]:MV_RISCOB 	:= cValToChar(SUPERGETMV("MV_RISCOB", .F., .F., nFilial))    
::Retorno[1]:MV_RISCOC 	:= cValToChar(SUPERGETMV("MV_RISCOC", .F., .F., nFilial))  
::Retorno[1]:MV_RISCOD 	:= cValToChar(SUPERGETMV("MV_RISCOD", .F., .F., nFilial))               
::Retorno[1]:MV_ESTADO 	:= cValToChar(SUPERGETMV("MV_ESTADO", .F., .F., nFilial))
                    
Return .T.