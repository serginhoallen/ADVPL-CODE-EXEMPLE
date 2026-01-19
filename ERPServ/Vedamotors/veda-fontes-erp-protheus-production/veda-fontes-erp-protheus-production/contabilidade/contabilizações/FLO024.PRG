#include "rwmake.ch"        // incluido pelo assistente de conversao do AP5 IDE em 31/07/00

User Function Flo024()        // incluido pelo assistente de conversao do AP5 IDE em 31/07/00

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Declaracao de variaveis utilizadas no programa atraves da funcao    ³
//³ SetPrvt, que criara somente as variaveis definidas pelo usuario,    ³
//³ identificando as variaveis publicas do sistema utilizadas no codigo ³
//³ Incluido pelo assistente de conversao do AP5 IDE                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

SetPrvt("CLOTE,DDATAI,DDATAF,ACRA,NOPCA,CDOC")
SetPrvt("NPRI,NPOSANT,NPOSATU,NPOSCNT,TREGS,M_MULT")
SetPrvt("M_SAV20,M_SAV7,")

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao     ³ FLO024   ³ Autor ³ Salvador da Silva     ³ Data ³ 20/02/97 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao  ³ PREPARAR PARA NOVA CONTABILIZACAO DO ESTOQUE               ³±±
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
@ 0,0 TO 180,340 DIALOG oDlg1 TITLE "Desmarca Geracao da Contab.(Compras)"
@ 10,010 SAY "Lote: " SIZE 100,12
@ 25,010 SAY "Data Inicial: " SIZE 200,16
@ 40,010 SAY "Data final: " SIZE 200,16
@ 10,040 GET cLote  pict "@!" 
@ 25,040 GET dDataI SIZE 40,12//pict "@D" 
@ 40,040 GET dDataF SIZE 40,12//pict "@D" 
@ 65,090 BMPBUTTON TYPE 1 ACTION Ok()// Substituido pelo assistente de conversao do AP5 IDE em 14/06/00 ==> @ 29,193 BMPBUTTON TYPE 1 ACTION Execute(Browse2)
@ 65,120 BMPBUTTON TYPE 2 ACTION Close(oDlg1)// Substituido pelo assistente de conversao do AP5 IDE em 14/06/00 ==> @ 29,228 BMPBUTTON TYPE 2 ACTION Execute(fvolta)
ACTIVATE DIALOG oDlg1 CENTER
Return 

Static Function Ok()
********************

processa ({|| Proc01()})
processa ({|| Proc03()})
ALERT ("Descontabilizaçao terninada com sucesso")
Close(oDlg1)
Return 

Static function Proc01()
************************

cDOC   := SPACE(03)
nPRI   := 0
      
DBSELECTAREA("SF1")
DBSETORDER(7)
DBGOTOP()
tregs := RecCount()
DBSEEK(XFILIAL("SF1")+DTOS(dDATAI),.T.)
ProcRegua(2500)
nContar:=0

WHILE !EOF() .AND. SF1->F1_DTDIGIT <= dDATAF

        //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
        //³ Movimenta a Regua de processamento  ³
        //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

        IF SF1->F1_DTDIGIT >= DDATAI .AND. SF1->F1_DTDIGIT <= DDATAF
                nContar:=nContar + 1
                IncProc("Selecionando "+AllTrim(Transf(nContar,"@e 999,999,999"))+" registros Notas Fiscais.")
                RECLOCK("SF1",.F.)
                SF1->F1_DTLANC := CTOD('  /  /  ')
                SF1->F1_ORIGLAN :=SPACE(2)
                MSUNLOCK("SF1")
        ENDIF
        DBSELECTAREA("SF1")
        SKIP
END

DBSELECTAREA("SD1")
DBSETORDER(6)
DBGOTOP()
DBSEEK(XFILIAL("SD1")+DTOS(dDATAI),.T.)
ProcRegua(2500)
nContar:=0

WHILE !EOF() .AND. SD1->D1_DTDIGIT <= dDATAF

        IF SD1->D1_DTDIGIT >= DDATAI .AND. SD1->D1_DTDIGIT <= DDATAF
                nContar:=nContar + 1
                IncProc("Selecionando "+AllTrim(Transf(nContar,"@e 999,999,999"))+" registros Itens Notas Fiscais.")
                RECLOCK("SD1",.F.)
                SD1->D1_ORIGLAN := SPACE(02)
                MSUNLOCK("SD1")
        ENDIF
        DBSELECTAREA("SD1")
        SKIP
END

Return

Static Function Proc03()
************************

DBSELECTAREA("SI2")
DBSETORDER(3)
DBGoTop()
tregs := RecCount()
dbSeek(XFILIAL("SI2")+DTOS(dDATAI)+"8810",.T.)
ProcRegua(2500)
nContar:=0

WHILE !EOF() .AND. SI2->I2_DATA <= dDATAF

        //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
        //³ Movimenta a Regua de processamento  ³
        //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

   		IF SI2->I2_LOTE # cLote
			DBSELECTAREA("SI2")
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
        DBSELECTAREA("SI2")
        SKIP
        LOOP
END
Return