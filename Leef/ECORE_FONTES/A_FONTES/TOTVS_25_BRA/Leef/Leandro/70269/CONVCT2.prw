#INCLUDE "RWMAKE.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "TBICONN.CH"
#INCLUDE "XMLXFUN.CH"
#INCLUDE "FILEIO.CH"
#INCLUDE "TOPCONN.CH"
#Include 'FWMVCDef.ch'       
#DEFINE ENTER chr(13)+chr(10)

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±± Programa  : CONVCT2                                                     ±±
±± Autor     : Leandro - Leef                                              ±±
±± Data      : 24/01/2024                                                  ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±± Descricao: Rotina q gera gera lancamento moeda 5                        ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±± Uso : Leef tecnologia                                                   ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
/*/ 
User Function CONVCT2
Local nAtual := 0
// Declaracao de variavel
cQuery := "SELECT * FROM "+ RetSqlName("CT2") +" WHERE CT2_DATA BETWEEN '20240101' AND '20240131' AND CT2_DC IN ('1','2','3') AND CT2_MOEDLC = '01' AND D_E_L_E_T_ <> '*' AND CT2_FILIAL = '" + xFilial("CT2") + "'"

//Se o alias estiver aberto, irei fechar, isso ajuda a evitar erros
IF Select("TRB") <> 0
    DbSelectArea("TRB")
    DbCloseArea()
ENDIF
    
//crio o novo alias
cQuery  :=  ChangeQuery(cQuery)
dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"TRB",.T.,.T.)
DbselectArea("TRB")
TRB->(dbGoTop())

//Conta quantos registros existem, e seta no tamanho da régua
Count To nTotal
ProcRegua(nTotal)
TRB->(dbGoTop())
While !Eof()

    //Incrementa a mensagem na régua
    nAtual++
    IncProc("Analisando registro " + cValToChar(nAtual) + " de " + cValToChar(nTotal) + "...")

    DbselectArea("CT2")
    Dbsetorder(1)
    Dbgotop()
    If !(Dbseek(TRB->CT2_FILIAL+TRB->CT2_DATA+TRB->CT2_LOTE+TRB->CT2_SBLOTE+TRB->CT2_DOC+TRB->CT2_LINHA+TRB->CT2_TPSALD+TRB->CT2_EMPORI+TRB->CT2_FILORI+"05"))

        dDataLanc   := STOD(TRB->CT2_DATA)    
        cLote       := TRB->CT2_LOTE  
        cSubLote    := TRB->CT2_SBLOTE
        cDoc        := TRB->CT2_DOC
        cLinha      := TRB->CT2_LINHA 
        cTipo       := TRB->CT2_DC 
        cMoeda      := "05"  
        cHistPad    := TRB->CT2_HP  
        cHistorico  := TRB->CT2_HIST + " (CONVCT2)" 
        cDebito     := TRB->CT2_DEBITO 
        cCredito    := TRB->CT2_CREDIT 
        nValor      := xMoeda(TRB->CT2_VALOR,1,5,STOD(TRB->CT2_DATA))
        cTpSaldo    := TRB->CT2_TPSALD     
        cSeqLan     := TRB->CT2_SEQLAN 
        cDCD        := TRB->CT2_DCD 
        cDCC        := TRB->CT2_DCC     
        cCritConv   := TRB->CT2_CRCONV
        cNumEmp     := TRB->CT2_EMPORI  
        _CT2_SLBASE := TRB->CT2_SLBASE

        Ctb340Grv(dDataLanc,cLote,cSubLote,cDoc,cLinha,cTipo,cMoeda,cHistPad,cHistorico,cDebito,cCredito,nValor,cTpSaldo,cSeqLan,cDCD,cDCC,cCritConv,cNumEmp,_CT2_SLBASE) 

    Endif

    DbselectArea("TRB")
    Dbskip()

Enddo

Return 
/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±± Programa  : Ctb340Grv                                                   ±±
±± Autor     : Leandro - Leef                                              ±±
±± Data      : 24/01/2024                                                  ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±± Descricao: Gravar o lancamento de Translation	                        ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±± Uso : Leef tecnologia                                                   ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
/*/ 
Static Function Ctb340Grv(dDataLanc,cLote,cSubLote,cDoc,cLinha,cTipo,cMoeda,cHistPad,cHistorico,cDebito,cCredito,nValor,cTpSaldo,cSeqLan,cDCD,cDCC,cCritConv,cNumEmp,_CT2_SLBASE)              
// Declaracao de variavel
Local aSaveArea	:= GetArea()

aTravas := {}

IF !Empty(cDebito)
   AADD(aTravas,cDebito)
Endif
IF !Empty(cCredito)
   AADD(aTravas,cCredito)
Endif

/// VERIFICA SE O SEMAFORO DE CONTAS PERMITE GRAVAÇÃO DOS LANÇAMENTOS/SALDOS
If CtbCanGrv(aTravas,.T.)
	                            
	dbSelectArea("CT2")
	dbSetOrder(1)
	RecLock("CT2",.T.)
	CT2->CT2_FILIAL			:= xFilial()
	CT2->CT2_DATA			:= dDataLanc
	CT2->CT2_LOTE			:= cLote
	CT2->CT2_SBLOTE			:= cSubLote
	CT2->CT2_DOC			:= cDoc
	CT2->CT2_LINHA			:= cLinha
	CT2->CT2_FILORI			:= cFilAnt
	CT2->CT2_EMPORI			:= cNumEmp 
	CT2->CT2_DC				:= cTipo
	CT2->CT2_DEBITO			:= cDebito
	CT2->CT2_CREDIT			:= cCredito
	CT2->CT2_MOEDLC			:= cMoeda
	CT2->CT2_VALOR			:= Abs(nValor)
	CT2->CT2_HP				:= cHistPad
	CT2->CT2_HIST			:= cHistorico
	CT2->CT2_SEQHIST		:= "001"
	CT2->CT2_TPSALD			:= cTpSaldo
	CT2->CT2_SEQLAN			:= cLinha
	CT2->CT2_ROTINA			:= "CONVCT2"		// Indica qual o programa gerador
	CT2->CT2_MANUAL			:= "1"				// Lancamento manual
	CT2->CT2_AGLUT			:= "2"				// Nao aglutina
	CT2->CT2_DCD			:= cDCD
	CT2->CT2_DCC			:= cDCC             
	CT2->CT2_CRCONV			:= cCritConv 
	CT2->CT2_SLBASE			:= _CT2_SLBASE
	MsUnlock()
	
	cLinha	:= CT2->CT2_LINHA
	
	//Grava os saldos
	If nValor	<> 	0

		CtbGravSaldo(   CT2->CT2_LOTE,;
                        CT2->CT2_SBLOTE,;
                        CT2->CT2_DOC,;
					    CT2->CT2_DATA,;
                        cTipo,;
                        cMoeda,;
					    CT2->CT2_DEBITO,;
                        CT2->CT2_CREDIT,;
                        ,;
                        ,;
                        ,;
                        ,;
                        ,;
                        ,;
                        Abs(nValor),;
					    CT2->CT2_TPSALD,;
                        3,;
                        "",;
                        "",;
                        "",;
                        "",;
                        "",;
                        "",;
                        "",;
                        "",;
                        0,;
                        " ",;
					    " ",;
                        "  ",;
                        .F.,;
                        .F.,;
                        .F.,;
                        0.00,;
                        ,;
                        ,;
                        ,;
                        ,;
                        ,;
                        ,;
                        ,;
                        ,;
                        ,;
                        ,;
                        ,;
                        ,;
                        "+"/*cOperacao*/,;
					    ,;
                        ,;
                        cHistorico)
	
    EndIf

EndIf
			
RestArea(aSaveArea)

Return
