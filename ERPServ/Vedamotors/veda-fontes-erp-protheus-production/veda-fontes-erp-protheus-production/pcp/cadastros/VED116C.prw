#include "rwmake.ch" 

User Function VED116C()
                                                    
/**********************************************************************************************************************************************************
Data...........: 24.02.2006
Descricao…: PROGRAMA PARA MANUTENCAO DE EMPENHOS - MODULO DE EXCLUSÃO
***********************************************************************************************************************************************************/
	DbSelectArea("SD4")
	
	cProduto		:= SD4->D4_COD
	cLocal			:= SD4->D4_LOCAL
	cOp 				:= SD4->D4_OP
	cData			:= DTOC(SD4->D4_DATA)
	nQtdeOri		:= SD4->D4_QTDEORI
	nQuant			:= SD4->D4_QUANT
                                                        
	@ 000,000 TO 250,320 DIALOG oDlg1 TITLE "Ajuste de Empenhos(Exclusao)"

	@ 005,001 SAY "Produto"
	@ 005,025 SAY cProduto Picture "@!"
	@ 005,082 SAY "Local"
	@ 005,105 SAY cLocal Picture "@!"

	@ 017,001 SAY "OP"
	@ 017,025 SAY cOp Picture "@!"
	@ 017,082 SAY "Dt Emp."
	@ 017,105 SAY cData

	@ 029,001 SAY "Qtd.Emp."
	@ 029,030 SAY nQtdeOri Picture "999999.999" 
	@ 029,082 SAY "Sal.Emp."
	@ 029,110 SAY nQuant Picture "999999.999"

	@ 110,090 BMPBUTTON TYPE 1 ACTION Grava_Mata380()
	@ 110,130 BMPBUTTON TYPE 2 ACTION Close(oDlg1)


	ACTIVATE DIALOG oDlg1

Return

Static Function Grava_Mata380()

	Local aEmp := {} 
	Local nOpc := 5 // exclusão
	Private lMsHelpAuto := .t. // se .t. direciona as mensagens de help para o arq. de log
	Private lMsErroAuto := .f. //necessario a criacao, pois sera //atualizado quando houver alguma incosistencia nos parametros

	//inicia a transacao da rotina automatica
	Begin Transaction 
		aEmp := {{"D4_COD" ,cProduto ,Nil},;
		{"D4_LOCAL" ,cLocal,Nil},;
		{"D4_OP" ,cOp ,Nil},; 
		{"D4_DATA" ,cData ,Nil},;
		{"D4_QTDEORI" ,nQtdeOri,Nil},; 
		{"D4_QUANT" ,nQuant,Nil}} 
    	
		MSExecAuto({|x,y| mata380(x,y)},aEmp,nOpc) 

		If lMsErroAuto
			DisarmTransaction()
			break
		EndIf

	End Transaction 

	If lMsErroAuto
		Mostraerro() 
		Return .f.
	EndIf  
	
	Close(oDlg1)

Return .t.             

Static Function Inicializa()
	cProduto		:= space(15)  	//D4_COD
	cLocal			:= space(02) 		//D4_LOCAL
	cOp 				:= space(11) 		//D4_OP
	cData			:= dDatabase 	//D4_DATA
	nQtdeOri		:= 0.00             //D4_QTDORI
	nQuant			:= 0.00       	   //D4_QUANT
Return