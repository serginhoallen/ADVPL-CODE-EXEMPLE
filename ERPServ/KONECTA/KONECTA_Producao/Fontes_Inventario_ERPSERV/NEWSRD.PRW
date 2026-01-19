#include "rwmake.ch"     
#INCLUDE "TOPCONN.CH"

User Function NEWSRD()

@ 0,0   TO 160,330 DIALOG oDlg1 TITLE "Update Srd"
@ 05,5  TO 050,160  
@ 15,15 SAY "Este programa ira atualizar os novos campos" // Size 105,13
@ 30,15 SAY "da tabela SRD (Roteiro - Semana - Periodo - Processo)"  Size 105,13
* 070,020 BMPBUTTON TYPE 05 ACTION Pergunte(cPerg,.t.)
@ 065,060 BMPBUTTON TYPE 1 ACTION Proc__()
@ 065,095 BMPBUTTON TYPE 2 ACTION Close(oDlg1)
ACTIVATE DIALOG oDlg1 CENTERED                                
Return


STATIC FUNCTION Proc__()           

Processa({|| Proc1__()})
Close(oDlg1)
MsgAlert("Atualizacao finalizada !")

Return
                                                        
Static Function Proc1__()

Local aAreaW 	:= GetArea()
Local cUpd	 	:= ""
Local cUpd1	    := "" 

Begin Transaction


	cUpd := ""
	cUpd := "UPDATE SRD010 SET RD_ROTEIR = 'FOL', RD_PERIODO = RD_DATARQ, RD_SEMANA = '01', RD_PROCES = '00001'  "
	Upd += "WHERE RD_DATARQ >= '201701' AND RD_DATARQ <= '201706' AND RD_ROTEIR <> 'FOL' AND RD_ROTEIR <> 'ADI' AND D_E_L_E_T_ <> '*'  AND RD_FILIAL <= '03' "
	TcSqlExec(cUpd)   

	cUpd1 := ""	
	cUpd1 := "UPDATE SRD010 SET RD_ROTEIR = 'ADI', RD_PERIODO = RD_DATARQ, RD_SEMANA = '01', RD_PROCES = '00001' "
	cUpd1 += "WHERE RD_DATARQ >= '201701' AND RD_DATARQ <= '201706'  AND RD_PD IN ('122','505','703','732','067') AND RD_ROTEIR <> 'ADI' AND D_E_L_E_T_ <> '*'  AND RD_FILIAL <= '03' "
	TcSqlExec(cUpd1)     
 
	//cUpd := ""
	//cUpd := "UPDATE SRD010 SET RD_ROTEIR = 'FOL', RD_PERIODO = RD_DATARQ, RD_SEMANA = '01', RD_PROCES = '00001'  "
	//cUpd += "WHERE RD_DATARQ >= '201707' AND RD_DATARQ <= '201713'  AND RD_ROTEIR <> 'FOL' AND RD_ROTEIR <> 'ADI' AND D_E_L_E_T_ <> '*'  AND RD_FILIAL > '03' "
	//TcSqlExec(cUpd)   

	//cUpd1 := ""	
	//cUpd1 := "UPDATE SRD010 SET RD_ROTEIR = 'ADI', RD_PERIODO = RD_DATARQ, RD_SEMANA = '01', RD_PROCES = '00001' "
	//cUpd1 += "WHERE RD_DATARQ >= '201707' AND RD_DATARQ <= '201713' AND RD_PD IN ('122','505','703','732','067') AND RD_ROTEIR <> 'ADI' AND D_E_L_E_T_ <> '*'  AND RD_FILIAL > '03' "
	//TcSqlExec(cUpd1)     

	
End Transaction

RestArea(aAreaW)                                                   
Return   
