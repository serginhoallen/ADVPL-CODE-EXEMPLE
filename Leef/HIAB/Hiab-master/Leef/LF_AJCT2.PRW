#include "protheus.ch"
#INCLUDE "RWMAKE.CH"
#INCLUDE "TOPCONN.CH"

//----------------------------------------------------------
/*/{Protheus.doc} LF_AJCT2
Função LF_AJCT2
@param Não recebe parâmetros
@return Não retorna nada
@author Daniel Assis
@owner Leef Tecnologia
@version Protheus 12
@since 
 
@sample 
// LF_AJCT2 - Ajuste dos historicos contabéis Tabela CT2
U_LF_AJCT2()
Return
 /*/



User Function LF_AJCT2()
    Local CdtDe := ctod("01/01/"+str(year(date())))
    Local CdtAte := ctod("31/12/"+str(year(date())))
    Local aRet := {}
    Local aParamBox := {}
    aAdd(aParamBox,{1,"De" ,CdtDe,"","","","",50,.F.}) // Tipo data
    aAdd(aParamBox,{1,"Até" ,CdtAte,"","","","",50,.F.}) // Tipo data
    If ParamBox(aParamBox,"Perido da CT2 a ajustar",@aRet)
        //U_AJSA2() 
        //U_AJSA1() 
        U_AJCT2(aRet[1],aRet[2]) 
    EndIf
Return



USer Function AJCT2(CdtDe,CdtAte)
    Local oProcess//incluído o parâmetro lEnd para controlar o cancelamento da janela
    Local nTotReg := 0
 	cQuery := "  SELECT CT2.CT2_DATA,CT2.R_E_C_N_O_ AS RECNO "+CRLF
	cQuery += "  FROM " + RetSqlName("CT2") + " CT2 "+CRLF
	cQuery += "  WHERE CT2.CT2_FILIAL = '" + xFilial("CT2") + "' "+CRLF
	cQuery += "    AND CT2.CT2_DATA  BETWEEN ('" + dtos(CdtDe)   + "') AND ('" + dtos(CdtAte)  + "') " + CRLF
	cQuery += "    AND CT2.D_E_L_E_T_ = ' ' " +CRLF
	dbUseArea( .T., 'TOPCONN', TCGENQRY(,,cQuery), "TCT2", .F., .T.) // executa query 
    DBSelectArea("TCT2")
    DbGotop()
    Count to nTotReg 
    oProcess := MsNewProcess():New({|lEnd| U_AJCT2x(@oProcess,@lEnd,nTotReg)},"Ajuste Historicos CT2( "+alltrim(str(nTotReg))+")","Leitura do Registro " , .T. ) 
    oProcess:Activate()
    //Processa( {|lEnd| AJCT2x(@oProcess,@lEnd,nTotReg)} ,"Processo Ajuste CT2  ( "+str(nTotReg)+" )","Leitura do Registro " , .T. ) 
Return

User Function AJCT2x(oProcess,lEnd,nTotReg)
    Local nRegistros       := 0
    Local wTexto	:= 'INICIO ' + time() + CRLF 
    Local cNovoCT2HIST := ''
    Default lEnd := .F.
    oProcess:SetRegua1(nTotReg)
    // ProcRegua(nTotReg())   
    DBSelectArea("TCT2")
    DbGotop()
    
    While !Eof()  
         if lEnd
            exit
         endif
         //IncProc()
         DBSelectArea("CT2")
         oProcess:IncRegua1( "Leitura do Registro "+str(nRegistros)) //"Atualizando Arquivos (SX2)..."
         CT2->( dbGoto( TCT2->RECNO) )
         if len(alltrim(CT2->CT2_HIST)) > 0 
            nRegistros++	
         	wTexto += "recno() " + str(TCT2->RECNO) + " CT2_HIST-> *" +CT2->CT2_HIST+"*" + CRLF
         	cNovoCT2HIST:= CT2->CT2_HIST
         	cNovoCT2HIST:= LFRemEsp(cNovoCT2HIST) 
         	if len(cNovoCT2HIST)>0
//         	    Alert("cNovoCT2HIST = " + cNovoCT2HIST )
         	endif 
         	RecLock("CT2",.F.)
         	CT2->CT2_HIST := rtrim(cNovoCT2HIST)
         	MsUnlock()
         	wTexto += "recno() " + str(TCT2->RECNO) + " POS -CT2->CT2_HIST-> *" + rtrim(cNovoCT2HIST) + "*" +  CRLF
         endif 
         DBSelectArea("TCT2")
         TCT2->(DBSkip())
    Enddo
    TCT2->(DbCloseArea())
    MEMOWRITE( "C:\leef\retorno_AJCT2.txt" ,wTexto ) // Grava query na pasta cprova
return



USer Function AJSA2(CdtDe,CdtAte)
    Local oProcess//incluído o parâmetro lEnd para controlar o cancelamento da janela
    Local nTotReg := 0 
 	cQuery := "  SELECT SA2.A2_NOME,SA2.R_E_C_N_O_ AS RECNO "+CRLF
	cQuery += "  FROM " + RetSqlName("SA2") + " SA2 "+CRLF
	cQuery += "  WHERE SA2.A2_FILIAL = '" + xFilial("SA2") + "' "+CRLF
	cQuery += "    AND SA2.D_E_L_E_T_ = ' ' " +CRLF
	dbUseArea( .T., 'TOPCONN', TCGENQRY(,,cQuery), "TSA2", .F., .T.) // executa query 
    MEMOWRITE( "C:\leef\Query_SA2.txt" ,cQuery ) // Grava query na pasta cprova
    DBSelectArea("TSA2")
    DbGotop()
    Count to nTotReg 
    DbGotop()
    oProcess := MsNewProcess():New({|lEnd| U_AJSA2x(@oProcess,@lEnd,nTotReg)},"Processo Ajuste Forncedores SA2  ( "+alltrim(str(nTotReg))+" )","Leitura do Registro " , .T. ) 
    oProcess:Activate()
    //Processa( {|lEnd| AJCT2x(@oProcess,@lEnd,nTotReg)} ,"Processo Ajuste CT2  ( "+str(nTotReg)+" )","Leitura do Registro " , .T. ) 
Return


User Function AJSA2x(oProcess,lEnd,nTotReg)
    Local nRegistros       := 0
    Local wTexto	:= 'INICIO ' + time() + CRLF 
    Local cNovoSA2HIST := ''
    Default lEnd := .F.
    oProcess:SetRegua1(nTotReg)
    // ProcRegua(nTotReg())   
    DBSelectArea("TSA2")
    DbGotop()
    While !Eof()  
         if lEnd
            exit
         endif
         //IncProc()
         DBSelectArea("SA2")
         oProcess:IncRegua1( "Leitura do Registro "+str(nRegistros) ) //"Atualizando Arquivos (SX2)..."
         SA2->( dbGoto( TSA2->RECNO) )
         if len(alltrim(SA2->A2_NOME)) > 0  
            nRegistros++	
         	wTexto += "recno() " + str(TSA2->RECNO) + " A2_NOME-> *" +SA2->A2_NOME+"*" + CRLF
         	cNovoSA2HIST:=SA2->A2_NOME
         	cNovoSA2HIST:= LFRemEsp(cNovoSA2HIST)
         	RecLock("SA2",.F.)
         	SA2->A2_NOME := alltrim(cNovoSA2HIST)
         	MsUnlock()
         	wTexto += "recno() " + str(TSA2->RECNO) + " POS -SA2->A2_NOME-> *" + rtrim(cNovoSA2HIST) + "*" +  CRLF
         endif 
         DBSelectArea("TSA2")
         TSA2->(DBSkip())
    Enddo
    TSA2->(DbCloseArea())
    MEMOWRITE( "C:\leef\retorno_AJSA2.txt" ,wTexto ) // Grava query na pasta cprova
return

USer Function AJSA1(CdtDe,CdtAte)
    Local oProcess//incluído o parâmetro lEnd para controlar o cancelamento da janela
    Local nTotReg := 0 
 	cQuery := "  SELECT SA1.A1_NOME,SA1.R_E_C_N_O_ AS RECNO "+CRLF
	cQuery += "  FROM " + RetSqlName("SA1") + " SA1 "+CRLF
	cQuery += "  WHERE SA1.A1_FILIAL = '" + xFilial("SA1") + "' "+CRLF
	cQuery += "    AND SA1.D_E_L_E_T_ = ' ' " +CRLF
	dbUseArea( .T., 'TOPCONN', TCGENQRY(,,cQuery), "TSA1", .F., .T.) // executa query 
    MEMOWRITE( "C:\leef\Query_SA1.txt" ,cQuery ) // Grava query na pasta cprova
    DBSelectArea("TSA1")
    DbGotop()
    Count to nTotReg 
    DbGotop()
    // Alert("Será feita leitura de " + str(nTotReg) + " Registros" )
    oProcess := MsNewProcess():New({|lEnd| U_AJSA1x(@oProcess,@lEnd,nTotReg)},"Processo Ajuste Cliente SA1 ( "+alltrim(str(nTotReg))+" )","Leitura do Registro " , .T. ) 
    oProcess:Activate()
    //Processa( {|lEnd| AJCT2x(@oProcess,@lEnd,nTotReg)} ,"Processo Ajuste CT2  ( "+str(nTotReg)+" )","Leitura do Registro " , .T. ) 
Return


User Function AJSA1x(oProcess,lEnd,nTotReg)
    Local nRegistros       := 0
    Local wTexto	:= 'INICIO ' + time() + CRLF 
    Local cNovoSA1HIST := ''
    Default lEnd := .F.
    oProcess:SetRegua1(nTotReg)
    // ProcRegua(nTotReg())   
    DBSelectArea("TSA1")
    DbGotop()
    
    While !Eof()  
         if lEnd
            exit
         endif
         //IncProc()
         DBSelectArea("SA1")
         oProcess:IncRegua1( "Leitura do Registro "+str(nRegistros) ) //"Atualizando Arquivos (SX2)..."
         SA1->( dbGoto( TSA1->RECNO) )
         if len(alltrim(SA1->A1_NOME)) > 0 
            nRegistros++	
         	wTexto += "recno() " + str(TSA1->RECNO) + " A1_NOME-> *" +SA1->A1_NOME+"*" + CRLF
         	cNovoSA1HIST:=SA1->A1_NOME
         	cNovoSA1HIST:=LFRemEsp(cNovoSA1HIST)
         	RecLock("SA1",.F.)
         	SA1->A1_NOME := alltrim(cNovoSA1HIST)
         	MsUnlock()
         	wTexto += "recno() " + str(TSA1->RECNO) + " POS -SA1->A1_NOME-> *" + rtrim(cNovoSA1HIST) + "*" +  CRLF
         endif 
         DBSelectArea("TSA1")
         TSA1->(DBSkip())
    Enddo
    TSA1->(DbCloseArea())
    MEMOWRITE( "C:\leef\retorno_AJSA1.txt" ,wTexto ) // Grava query na pasta cprova
return

    


Static Function LFRemEsp(cWord)
  cWord := OemToAnsi(AllTrim(cWord))
  cWord := FwNoAccent(cWord)
  cWord := FwCutOff(cWord,.T.)
  cWord := strtran(cWord,"ã","a")
  cWord := strtran(cWord,"º","")
  cWord := strtran(cWord,"%","")
  cWord := strtran(cWord,"*","")     
  cWord := strtran(cWord,"&","")
  cWord := strtran(cWord,"$","")
  cWord := strtran(cWord,"#","")
  cWord := strtran(cWord,"§","") 
  cWord := strtran(cWord,"ä","a")
  cWord := strtran(cWord,""+'"'+"","")
Return(cWord)
