#INCLUDE "TOTVS.CH"

User Function ZEN_FTP()

    Private oProcess
    oProcess := MsNewProcess():New( { || fProcessa() } , "Imprimindo Relatório" , "Aguarde..." , .F. )
    oProcess:Activate()
    
Return NIL    

Static Function fProcessa()
Local cOrigem  := "C:\TOTVS\TOTVS Logs Ambientes\Producao\"
Local cDestino :="\log\"
Local cData    := subs( DtoS( date() ), 1, 4 ) + "-" + subs( DtoS( date() ), 5, 2 ) + "-" +subs( DtoS( date() ), 7, 2 ) + "_" 
Local cHora    := subs( time(), 1, 2 ) + subs( time(), 4, 2 )
Local cMakeDir := cOrigem + cData + cHora
Local lSucess  := .F.

	Alert( "Inicio..." )

	oProcess:SetRegua1( 4 )	

	ConOut( "Criado diretorio: " + cMakeDir )
	MakeDir( cMakeDir )

	ConOut( "Inicio daa copia..." )
	
	oProcess:IncRegua1("Processando primeira barra de progresso: totvsconsole_h1ubcm__ws.log.log" )			
	CpyS2T( cDestino + "totvsconsole_h1ubcm_ws.log", cMakeDir, .F. )		
	oProcess:IncRegua1("Processando primeira barra de progresso: totvsconsole_h1ubcm_ws2.log.log" )		
	CpyS2T( cDestino + "totvsconsole_h1ubcm_ws_2.log", cMakeDir, .F. )	
	oProcess:IncRegua1("Processando primeira barra de progresso: totvsconsole_h1ubcm__ws.log.bak" )			
	CpyS2T( cDestino + "totvsconsole_h1ubcm_ws.bak", cMakeDir, .F. )		
	oProcess:IncRegua1("Processando primeira barra de progresso: totvsconsole_h1ubcm_ws2.log.bak" )		
	CpyS2T( cDestino + "totvsconsole_h1ubcm_ws_2.bak", cMakeDir, .F. )	

	oProcess:IncRegua1("Processando primeira barra de progresso: totvsconsole_h1ubcm.log" )	
	CpyS2T( cDestino + "totvsconsole_h1ubcm.log"         , cMakeDir, .F. )
	oProcess:IncRegua1("Processando primeira barra de progresso: totvsconsole_h1ubcm__desenv.log" )		
	CpyS2T( cDestino + "totvsconsole_h1ubcm_desenv.log"    , cMakeDir, .F. )                              
	oProcess:IncRegua1("Processando primeira barra de progresso: totvsconsole_h1ubcm_wf.log" )			
	CpyS2T( cDestino + "totvsconsole_h1ubcm_wf.log", cMakeDir, .F. )                              

	oProcess:IncRegua1("Processando primeira barra de progresso: totvsconsole_H1UBCM_BALANCE01.log" )	
	CpyS2T( cDestino + "totvsconsole_H1UBCM_BALANCE01.log"         , cMakeDir, .F. )
	oProcess:IncRegua1("Processando primeira barra de progresso: totvsconsole_H1UBCM_BALANCE02.log" )	
	CpyS2T( cDestino + "totvsconsole_H1UBCM_BALANCE02.log"         , cMakeDir, .F. )

	oProcess:IncRegua1("Processando primeira barra de progresso: totvsconsole_h1ubcm.bak" )	
	CpyS2T( cDestino + "totvsconsole_h1ubcm.bak"         , cMakeDir, .F. )
	oProcess:IncRegua1("Processando primeira barra de progresso: totvsconsole_h1ubcm__desenv.bak" )		
	CpyS2T( cDestino + "totvsconsole_h1ubcm_desenv.bak"    , cMakeDir, .F. )                              
	oProcess:IncRegua1("Processando primeira barra de progresso: totvsconsole_h1ubcm_wf.bak" )			
	CpyS2T( cDestino + "totvsconsole_h1ubcm_wf.bak", cMakeDir, .F. )                             
	oProcess:IncRegua1("Processando primeira barra de progresso: totvsconsole_H1UBCM_BALANCE01.bak" )	
	CpyS2T( cDestino + "totvsconsole_H1UBCM_BALANCE01.bak"         , cMakeDir, .F. )
	oProcess:IncRegua1("Processando primeira barra de progresso: totvsconsole_H1UBCM_BALANCE02.bak" )	
	CpyS2T( cDestino + "totvsconsole_H1UBCM_BALANCE02.bak"         , cMakeDir, .F. )

	ConOut( "Fim    daa copia..." )
	Alert( "Fim.." )

Return NIL

