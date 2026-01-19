#include "rwmake.ch"        // incluido pelo assistente de conversao do AP5 IDE em 31/07/00

User Function Flo025()        // incluido pelo assistente de conversao do AP5 IDE em 31/07/00

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Declaracao de variaveis utilizadas no programa atraves da funcao    ³
//³ SetPrvt, que criara somente as variaveis definidas pelo usuario,    ³
//³ identificando as variaveis publicas do sistema utilizadas no codigo ³
//³ Incluido pelo assistente de conversao do AP5 IDE                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

SetPrvt("CLOTE,DDATAI,DDATAF,ACRA,NOPCA,CDOC")
SetPrvt("NPRI,")

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao     ³ FLO025   ³ Autor ³ Salvador da Silva     ³ Data ³ 21/02/97 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao  ³ PREPARAR PARA NOVA CONTABILIZACAO DO FINANCEIRO            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso       ³ Especifico para a Floral                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/                

SET DEVICE TO SCREEN

cLOTE  := SPACE(04)
dDATAI :=CTOD("  /  /  ")                        
dDATAF :=CTOD("  /  /  ")

@ 0,0 TO 180,340 DIALOG oDlg1 TITLE "Desmarca Geracao da Contabilidade (Financeiro)"
@ 10,010 SAY "Lote: " SIZE 100,12
@ 25,010 SAY "Data Inicial: " SIZE 200,12
@ 40,010 SAY "Data final: " SIZE 200,12
@ 10,040 GET cLote  pict "@!" 
@ 25,040 GET dDataI SIZE 40,12 //pict "@D" 
@ 40,040 GET dDataF SIZE 40,12 //pict "@D" 
@ 65,090 BMPBUTTON TYPE 1 ACTION Ok()// Substituido pelo assistente de conversao do AP5 IDE em 14/06/00 ==> @ 29,193 BMPBUTTON TYPE 1 ACTION Execute(Browse2)
@ 65,120 BMPBUTTON TYPE 2 ACTION Close(oDlg1)// Substituido pelo assistente de conversao do AP5 IDE em 14/06/00 ==> @ 29,228 BMPBUTTON TYPE 2 ACTION Execute(fvolta)
ACTIVATE DIALOG oDlg1 CENTER
Return 

Static Function Ok()

Processa( {|| ProcTitPG() })
Processa( {|| Proc03() })
                                             
Close(oDlg1)
Return


Static Function ProcTitPG()

cDOC   := SPACE(03)
nPRI   := 0 

SELE SE1
DBSETORDER(6)

ProcRegua(2500)
nContar:=0

SELE SE1
DBGOTOP()
DBSEEK(XFILIAL("SE1")+DTOS(dDATAI),.T.)

WHILE !EOF() .AND. SE1->E1_EMISSAO <= dDATAF


        //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
        //³ Movimenta a Regua de processamento  ³
        //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
        
        IF SE1->E1_EMISSAO >= DDATAI .AND. SE1->E1_EMISSAO <= DDATAF
                nContar:=nContar + 1
                IncProc("Selecionando "+AllTrim(Transf(nContar,"@e 999,999,999"))+" registros Titulos a Receber.")
                RECLOCK("SE1",.F.)
                SE1->E1_LA := SPACE(02)
                MSUNLOCK("SE1")
        ENDIF
        SELE SE1
        SKIP
        LOOP
END
                
SELE SE2
DBSETORDER(3) 

ProcRegua(2500)
nContar:=0

SELE SE2 
DBGOTOP()
DBSEEK(XFILIAL("SE2")+DTOS(dDATAI),.T.)

WHILE !EOF() .AND. SE2->E2_VENCREA <= dDATAF

        //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
        //³ Movimenta a Regua de processamento  ³
        //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
        

        IF SE2->E2_VENCREA >= DDATAI .AND. SE2->E2_VENCREA <= DDATAF
                nContar:=nContar + 1
                IncProc("Selecionando "+AllTrim(Transf(nContar,"@e 999,999,999"))+" registros Titulos a Pagar.")
                RECLOCK("SE2",.F.)
                SE2->E2_LA := SPACE(02)
                MSUNLOCK("SE2")
        ENDIF
        SELE SE2
        SKIP    
        LOOP
END
            ´
SELE SE5            
DBSETORDER(1)
    
ProcRegua(2500)
nContar:=0

SELE SE5
DBGOTOP()
DBSEEK(xFILIAL("SE5")+DTOS(dDATAI),.T.)

WHILE !EOF() .AND. SE5->E5_DATA <= dDATAF

        //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
        //³ Movimenta a Regua de processamento  ³
        //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
        
        IF SE5->E5_DATA >= DDATAI .AND. SE5->E5_DATA <= DDATAF
                nContar:=nContar + 1
                IncProc("Selecionando "+AllTrim(Transf(nContar,"@e 999,999,999"))+" registros Mov. Bancario")
                RECLOCK("SE5",.F.)
                SE5->E5_LA := SPACE(02)
                MSUNLOCK("SE5")
        ENDIF
        SELE SE5
        SKIP    
        LOOP
END

/*/
DBSELECTAREA("SEF")
DBSETORDER(NAO EXISTE)
DBGOTOP()
DBSEEK(XFILIAL("SEF")+DTOS(dDATAI),.T.)

DRAWADVWINDOW(" MENSAGEM ", 11,06,15,60)
@ 13,08 SAY "*** Aguarde *** Ajustando Cheques              "  COLOR   'N/BG'

WHILE !EOF() .AND. SEF->EF_DATA <= dDATAF

        //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
        //³ Movimenta a Regua de processamento  ³
        //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
        
        INCREGUA()

        IF SEF->EF_DATA >= DDATAI .AND. SEF->EF_DATA <= DDATAF
                RECLOCK("SEF",.F.)
                SEF->EF_LA := SPACE(02)
                MSUNLOCK("SEF")
        ENDIF
        SELE SEF
        SKIP
        LOOP
END

/*/

Return

Static Function Proc03()
************************

SELE SI2
DBSETORDER(3)
DBGoTop()
tregs := RecCount()
dbSeek(XFILIAL("SI2")+DTOS(dDATAI)+cLote,.T.)
ProcRegua(SI2->(RECCOUNT()))
nContar:=0

WHILE !EOF() .AND. SI2->I2_DATA <= dDATAF

        //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
        //³ Movimenta a Regua de processamento  ³
        //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

		IF SI2->I2_LOTE # cLote
			SELE SI2
			SKIP
			LOOP
		ENDIF
        
        IF SI2->I2_DATA >= DDATAI .AND. SI2->I2_DATA <= DDATAF
  			    nContar:=nContar + 1
    			IncProc("Deletando "+AllTrim(Transf(nContar,"@e 999,999,999"))+" registros Contabeis.")
                RECLOCK("SI2",.F.)
    			dbdelete()
                MSUNLOCK("SI2")
        ENDIF
        SELE SI2
        SKIP
        LOOP
END
Return