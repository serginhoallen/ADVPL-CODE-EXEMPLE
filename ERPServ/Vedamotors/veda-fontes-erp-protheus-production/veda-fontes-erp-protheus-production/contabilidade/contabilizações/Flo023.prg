#include "rwmake.ch"        // incluido pelo assistente de conversao do AP5 IDE em 31/07/00
User Function Flo023()        // incluido pelo assistente de conversao do AP5 IDE em 31/07/00

SetPrvt("CLOTE,DDATAI,DDATAF,ACRA,NOPCA,CDOC")
SetPrvt("NPRI,NPOSANT,NPOSATU,NPOSCNT,TREGS,M_MULT")
SetPrvt("M_SAV20,M_SAV7,")

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao     ³ FLO023   ³ Autor ³ Salvador da Silva     ³ Data ³ 20/02/97 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao  ³ PREPARAR PARA NOVA CONTABILIZACAO DO FATURAMENTO           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso       ³ 						                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/                

cLOTE  := SPACE(04)
dDATAI :=CTOD("  /  /  ")                        
dDATAF :=CTOD("  /  /  ")
@ 0,0 TO 180,340 DIALOG oDlg1 TITLE "Desmarca Geracao da Contab.(Faturamento)"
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
      
DBSELECTAREA("SF2")
DBSETORDER(3)
DBGOTOP()
DBSEEK(XFILIAL("SF2")+" "+DTOS(dDATAI),.T.)
ProcRegua(2500)
nContar:=0

WHILE !EOF() .AND. SF2->F2_EMISSAO <= dDATAF

        //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
        //³ Movimenta a Regua de processamento  ³
        //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

        IF SF2->F2_EMISSAO >= DDATAI .AND. SF2->F2_EMISSAO <= DDATAF
                nContar:=nContar + 1
                IncProc("Selecionando "+AllTrim(Transf(nContar,"@e 999,999,999"))+" registros Notas Fiscais.")
                RECLOCK("SF2",.F.)
                SF2->F2_DTLANC := CTOD('  /  /  ')
                MSUNLOCK("SF2")
        ENDIF
        DBSELECTAREA("SF2")
        SKIP
END

DBSELECTAREA("SD2")
DBSETORDER(5)
DBGOTOP()
DBSEEK(XFILIAL("SD2")+DTOS(dDATAI),.T.)
ProcRegua(2500)
nContar:=0

WHILE !EOF() .AND. SD2->D2_EMISSAO <= dDATAF

        IF SD2->D2_EMISSAO >= DDATAI .AND. SD2->D2_EMISSAO <= DDATAF
                nContar:=nContar + 1
                IncProc("Selecionando "+AllTrim(Transf(nContar,"@e 999,999,999"))+" registros Itens Notas Fiscais.")
                RECLOCK("SD2",.F.)
                SD2->D2_ORIGLAN := SPACE(02)
                MSUNLOCK("SD2")
        ENDIF
        DBSELECTAREA("SD2")
        SKIP
END

Return

Static Function Proc03()
************************

DBSELECTAREA("SI2")
DBSETORDER(3)
DBGoTop()
tregs := RecCount()
dbSeek(XFILIAL("SI2")+DTOS(dDATAI)+cLOTE,.T.)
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
END
Return