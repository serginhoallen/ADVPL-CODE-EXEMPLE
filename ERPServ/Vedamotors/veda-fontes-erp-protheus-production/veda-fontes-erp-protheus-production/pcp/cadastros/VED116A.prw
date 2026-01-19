#include "rwmake.ch" 

User Function VED116A()
                                                    
/**********************************************************************************************************************************************************
Data...........: 24.02.2006
Descricao…: PROGRAMA PARA MANUTENCAO DE EMPENHOS - MODULO DE INCLUSAO
***********************************************************************************************************************************************************/
	cProduto		:= space(15)  	//D4_COD
	cLocal			:= space(02) 		//D4_LOCAL
	cOp 				:= space(11) 		//D4_OP
	cData			:= dDatabase 	//D4_DATA
	nQtdeOri		:= 0.00             //D4_QTDORI
	nQuant			:= 0.00       	   //D4_QUANT

                                                        
	@ 000,000 TO 250,320 DIALOG oDlg1 TITLE "Ajuste de Empenhos(Inclusao)"

	@ 005,001 SAY "Produto"
	@ 005,025 GET cProduto Picture "@!" Size 55,10 F3 "SB1" valid existcpo("SB1")
	@ 005,082 SAY "Local"
	@ 005,105 GET cLocal Picture "@!" Size 55,10  valid (cLocal ==POSICIONE("SB1",1,XFILIAL("SB1")+cProduto,"B1_LOCPAD"))

	@ 017,001 SAY "OP"
	@ 017,025 GET cOp Picture "@!" Size 55,10 F3 "SC2" Valid ExistCpo("SC2").AND.ValidaEncerrada()
	@ 017,082 SAY "Dt Emp."
	@ 017,105 GET cData Size 55,10 

	@ 029,001 SAY "Qtd.Emp."
	@ 029,025 GET nQtdeOri Picture "99999999.999" Size 55,10          
	@ 029,082 SAY "Sal.Emp."
	@ 029,105 GET nQuant Picture "99999999.999" Size 55,10

	@ 110,090 BMPBUTTON TYPE 1 ACTION Grava_Mata380()
	@ 110,130 BMPBUTTON TYPE 2 ACTION Close(oDlg1)


	ACTIVATE DIALOG oDlg1

Return

Static Function Grava_Mata380()

	Local aEmp := {} 
	Local nOpc := 3 // inclusao 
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
    	
		MSExecAuto({|x,y,z| mata380(x,y,z)},aEmp,nOpc) 

		If lMsErroAuto
			DisarmTransaction()
			break
		EndIf

	End Transaction 

	If lMsErroAuto
		Mostraerro() 
		Return .f.
	EndIf  
	
	Inicializa()

Return .t.             

Static Function Inicializa()
	cProduto		:= space(15)  	//D4_COD
	cLocal			:= space(02) 		//D4_LOCAL
	cOp 				:= space(11) 		//D4_OP
	cData			:= dDatabase 	//D4_DATA
	nQtdeOri		:= 0.00             //D4_QTDORI
	nQuant			:= 0.00       	   //D4_QUANT
Return

Static Function ValidaEncerrada()
	lRet := .t.
	DbSelectArea("SC2")
	DbSetOrder(1)
	DbSeek(xFilial("SC2")+cOp)
	if !Empty(SC2->C2_DATRF)
		MsgBox("OP já esta encerrada","Veda","INFO")
		lRet := .f.
	endif
Return(lRet)