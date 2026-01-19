#include "rwmake.ch"

User Function VED50C
 
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³VED50B º Autor ³ Adriano               º Data ³  13/05/03   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Impressao de Etiqueta de codigo de barras                  º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Sigafat                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Declaracao de variaveis                                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

Private cPerg  := "VED50C"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica as perguntas selecionadas                                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

//ValidPerg()

bT:=.F.
While !bT
	If Pergunte(cPerg,.T.)
		_Eti()  
	Else
		bT:=.T.
	Endif      
EndDo

Return

Static Function _Eti()

Local cDesc1 := Space(30)
Local cDesc2 := Space(30)
Local cDesc3 := Space(30)
Local cDesc4 := Space(30)
Local cDesc5 := Space(30)
Local cDesc6 := Space(30)
Local cUM     := Space(2)
Local cLoc     := Space(15) 

// *** SETANDO PRODUTO PARA O PARAMETRO MV_PAR02
DbSelectArea("SC2")
DbSetOrder(1)
if DbSeek(xFilial("SC2")+MV_PAR02)
	MV_PAR01 := SC2->C2_PRODUTO
endif
// ********************************************

//******* VERIFICANDO SE EXISTE AMARRAÇÃO CASO MODELO DE ETIQUETA SEJA 3(OREGON)
If (mv_par06 == '3')
	dbSelectArea("SA7")
	dbSetOrder(1)
	dbGoTop()
	if !dbSeek(xFilial("SA7")+mv_par09+mv_par10+mv_par01)
		MsgBox("PRODUTO não cadastrado para este CLIENTE.","Etiquetas","STOP")
		Return
	endif
endif
//***********************************************************************************************************************

_cPorta := "LPT1:9600,n,8,1"
If mv_par07 = 1
	MSCBPRINTER("ALLEGRO",_cPorta,Nil,) //Seta tipo de impressora
EndIf
If mv_par07 = 2
	MSCBPRINTER("Z105S-6",_cPorta,Nil,) //Seta tipo de impressora
EndIf
MSCBCHKSTATUS(.F.)
MSCBBEGIN(mv_par05,4) 

//*******************Inicio da Imagem da Etiqueta
dbSelectArea("SB1")
dbSetOrder(1)
dbGoTop()
If dbSeek(xFilial("SB1")+mv_par01,.T.)
	cUM := SB1->B1_UM
	If mv_par04 == 1
		cDesc1 := SubStr(SB1->B1_DESING,1,44)
		cDesc2 := SubStr(SB1->B1_DESING,45,44)
		cDesc3 := SubStr(SB1->B1_DESING,90,44)    
		cLoc := SubStr(SB1->B1_LOCFIS,1,15)      //Adicionado por Adriano
	Endif
	If mv_par04 == 2
		cDesc1 := SubStr(SB1->B1_DESESP,1,44)
		cDesc2 := SubStr(SB1->B1_DESESP,45,44)
		cDesc3 := SubStr(SB1->B1_DESESP,90,44)    
		cLoc := SubStr(SB1->B1_LOCFIS,1,15)       //Adicionado por Adriano
	EndIf
	If mv_par04 == 3
		cDesc1 := SubStr(SB1->B1_DESITA,1,44)
		cDesc2 := SubStr(SB1->B1_DESITA,45,44)
		cDesc3 := SubStr(SB1->B1_DESITA,90,45)     
		cDesc4 := ("")  
		cDesc5 := ("")  
		cDesc6 := ("")  
		cLoc := SubStr(SB1->B1_LOCFIS,1,15)       //Adicionado por Adriano
	EndIf
	If mv_par04 == 4
		cDesc1 := SubStr(SB1->B1_DESC,1,44)
		cDesc2 := SubStr(SB1->B1_DESC,45,44)
		cDesc3 := SubStr(SB1->B1_DESC,90,44) 
		cDesc4 := ("")  
		cDesc5 := ("")  
		cDesc6 := ("")           
		cLoc := SubStr(SB1->B1_LOCFIS,1,15)       //Adicionado por Adriano
	EndIf         
	If mv_par04 == 5
		cDesc1 := SubStr(SB1->B1_DSCP1,1,50)
		cDesc2 := SubStr(SB1->B1_DSCESP1,1,50)
		cDesc3 := SubStr(SB1->B1_DSCIN1,1,50) 
		cDesc4 := ("")    
		cDesc5 := SubStr(SB1->B1_APLIC,1,50) 
		cDesc6 := SubStr(SB1->B1_APLIC,51,50) 
		cLoc := SubStr(SB1->B1_LOCFIS,1,15)       //Adicionado por Adriano
	EndIf   
Endif
If mv_par04 <> 5
	cDesc1 := ALLTRIM(cDesc1)+space(44-len(alltrim(cDesc1)))+"."
	cDesc2 := ALLTRIM(cDesc2)+space(44-len(alltrim(cDesc2)))+"."
	cDesc3 := ALLTRIM(cDesc3)+space(44-len(alltrim(cDesc3)))+"."         
 Else         
 	cDesc1 := ALLTRIM(cDesc1)+space(50-len(alltrim(cDesc1)))+"."
	cDesc2 := ALLTRIM(cDesc2)+space(50-len(alltrim(cDesc2)))+"."
	cDesc3 := ALLTRIM(cDesc3)+space(50-len(alltrim(cDesc3)))+"." 
	cDesc4 := ALLTRIM(cDesc4)+space(50-len(alltrim(cDesc4)))+"."
	cDesc5 := ALLTRIM(cDesc5)+space(50-len(alltrim(cDesc5)))+"."
	cDesc6 := ALLTRIM(cDesc6)+space(50-len(alltrim(cDesc6)))+"."  
Endif
/************* Adicionado por Adriano para Inclusão oregon********************/
If mv_par06 == '3'
	dbSelectArea("SA7")
	dbSetOrder(1)
	dbGoTop()
	If dbSeek(xFilial("SA7")+mv_par09+mv_par10+mv_par01,.T.)
		cDesc1 := SubStr(SA7->A7_DESCCLI,1,42)
		cDesc2 := SubStr(SA7->A7_DESCCLI,43,46)
		cDesc3 := SubStr(SA7->A7_DESCCLI,90,46)
	Endif
	cDesc1 := ALLTRIM(cDesc1)+space(42-len(alltrim(cDesc1)))+"."
	cDesc2 := ALLTRIM(cDesc2)+space(46-len(alltrim(cDesc2)))+"."
	cDesc3 := ALLTRIM(cDesc3)+space(46-len(alltrim(cDesc3)))+"."
Endif
/******************************************************************************/   
/************* Adicionado por Adriano para Inclusáo SAYTO**********************/
If mv_par06 == '4'
	cDesc1 := SubStr(SB1->B1_DESESP,1,44)
	cDesc2 := SubStr(SB1->B1_DESESP,45,44)
	cDesc3 := SubStr(SB1->B1_DESESP,90,44)
	cLoc		:= SubStr(SB1->B1_LOCFIS,1,15)  
	cDesc1 := ALLTRIM(cDesc1)+space(44-len(alltrim(cDesc1)))+"."
	cDesc2 := ALLTRIM(cDesc2)+space(44-len(alltrim(cDesc2)))+"."
	cDesc3 := ALLTRIM(cDesc3)+space(44-len(alltrim(cDesc3)))+"."
Endif
/******************************************************************************/   
/* Adicionado por Adriano para Inclusáo FILTRO*/
If mv_par06 == '5'
	cDesc1 := SubStr(SB1->B1_APLIC,1,20)
	cDesc2 := SubStr(SB1->B1_APLIC,21,40)
	cDesc3 := SubStr(SB1->B1_APLIC,41,60)
	cLoc		:= SubStr(SB1->B1_LOCFIS,1,15)  
	cDesc1 := ALLTRIM(cDesc1)+space(20-len(alltrim(cDesc1)))+"."
	cDesc2 := ALLTRIM(cDesc2)+space(20-len(alltrim(cDesc2)))+"."
	cDesc3 := ALLTRIM(cDesc3)+space(20-len(alltrim(cDesc3)))+"."
Endif          

/*****************************************/
/******************************** SELEÇÃO DE IMPRESSORA ********************************/
If mv_par07 == 1 // Alegro - prestige 400
	If mv_par06 == '1' //INICIO ETIQUETA
		If mv_par04 == 4
			MSCBSAY(04,50,"Descricao","N","1","001,002") //Imprime Texto
			MSCBSAY(15,50,"Loc.","N","1","001,002") //Imprime Localização Física (Adicionado por Adriano)			
			MSCBSAY(38,50,"Num. O.F.","N","1","001,002") //Imprime Texto         Era 32,35
		Else
			MSCBSAY(04,50,"Suitable for","N","1","001,002") //Imprime Texto  
			MSCBSAY(15,50,"Loc.","N","1","001,002") //Imprime Localização Física (Adicionado por Adriano)	
			MSCBSAY(38,50,"F.O. Number","N","1","001,002") //Imprime Texto     Era 32,35
		Endif
		MSCBSAY(20,50,cLoc,"N","2","001,001") //Imprime Ordem de Produção (Adicionado por Adriano)
		MSCBSAY(47,50,mv_par02,"N","2","001,001") //Imprime Ordem de Produção
		MSCBSAY(04,46,cDesc1,"N","2","001,001") //Imprime descricao
		MSCBSAY(04,42,cDesc2,"N","2","001,001") //Imprime descricao
		MSCBSAY(04,38,cDesc3,"N","2","001,001") //Imprime descricao
		MSCBSAY(04,34,cDesc4,"N","2","001,001") //Imprime descricao         
		MSCBSAY(04,30,cDesc5,"N","2","001,001") //Imprime descricao         
		MSCBSAY(04,26,cDesc6,"N","2","001,001") //Imprime descricao         
		MSCBSAY(04,23,cDesc4,"N","2","001,001") //Imprime descricao         
		MSCBSAY(04,15,AllTrim(SB1->B1_CODBAR),"N","3","001,002") //Imprime codigo produto     
		MSCBSAY(40,05,"Vedamotors","N","2","001,002") //Imprime Texto
		MSCBSAY(04,11,"Qtd: "+StrZero(Val(mv_par03),5)+" "+cUM,"N","1","001,002") //Imprime Texto
		If mv_par04 <> 4
			MSCBSAY(04,05,"Date Product","N","1","001,002") //Imprime Texto
		Else
			MSCBSAY(04,05,"Data Producao","N","1","001,002") //Imprime Texto
		Endif
		MSCBSAY(04,01,DTOC(dDataBase),"N","2","001,001") //Imprime Texto
		MSCBSAYBAR(20,01,AllTrim(SB1->B1_CODBAR),"N","E",12,.F.,.T.,,,3,2,.F.) //monta codigo de barras caixa

	ElseIf mv_par06 == '2' .or. mv_par06 == '6'
//*************************************** ETIQUETA UM - 02 COLUNAS OU CENTAURO ******************************************
		If mv_par04 == 5
		//************************** INICIO DA ETIQUETA 03 IDIOMAS NORMAL ************************************************
			MSCBSAY(98,78,"Suitable for","R","1","001,002") //Imprime Texto  
			MSCBSAY(98,61,"Loc.","R","1","001,002") //Imprime Localização Física (Adicionado por Adriano)
			MSCBSAY(98,29,"OF N.","R","1","001,002") //Imprime Texto
			MSCBSAY(98,56,cLoc,"R","2","001,001") //Imprime Ordem de Produção (Adicionado por Adriano)
			MSCBSAY(98,22,mv_par02,"R","2","001,001") //Imprime Ordem de Produção
			MSCBSAY(95,78,cDesc1,"R","2","001,001") //Imprime Descrição Português 1
			MSCBSAY(92,78,cDesc2,"R","2","001,001") //Imprime Descrição Português 2
			MSCBSAY(89,78,cDesc3,"R","2","001,001") //Imprime Descrição Espanhol 1
			//MSCBSAY(87,76,cDesc4,"R","2","001,001") //Imprime Descrição Espanhol 2
			MSCBSAY(86,78,cDesc5,"R","2","001,001") //Imprime Descrição Inglês 1
			MSCBSAY(83,78,cDesc6,"R","2","001,001") //Imprime Descrição Inglês 2
			//MSCBSAY(78,76,cDesc4,"R","2","001,001") //Imprime Descrição Espanhol 2
			MSCBSAY(75,78,AllTrim(SB1->B1_CODBAR),"R","3","001,002") //Imprime Código
			If mv_par06 == '2' 
				MSCBSAY(78,32,"Vedamotors","R","2","001,002") //Imprime Texto - Toni (70,30)
				MSCBSAY(75,32,"Made in Brazil","R","1","001,002") //Imprime Texto
			EndIf
			MSCBSAY(70,78,"Qtd: "+StrZero(Val(mv_par03),5)+" "+cUM,"R","1","001,002") //Imprime Texto
			If mv_par04 <> 4
				MSCBSAY(66,78,"Date Product","R","1","001,002") //Imprime Texto
			Else
				MSCBSAY(66,78,"Data Producao","R","1","001,002") //Imprime Texto
			Endif
			MSCBSAY(62,78,DTOC(dDataBase),"R","2","001,001") //Imprime Texto
			MSCBSAYBAR(61,59,AllTrim(SB1->B1_CODBAR),"R","E",12,.F.,.T.,,,3,2,.F.) //monta codigo de barras caixa
			//*********************************** ETIQUETA DOIS - 03 IDIOMAS *****************************************
	    	MSCBSAY(45,78,"Suitable for","R","1","001,002") //Imprime Texto
			MSCBSAY(45,61,"Loc.","R","1","001,002") //Imprime Localização Física (Adicionado por Adriano)
			MSCBSAY(45,29,"OF N.","R","1","001,002") //Imprime Texto        (era 39,40)                                   
			MSCBSAY(45,56,cLoc,"R","2","001,001") //Imprime Ordem de Produção (Adicionado por Adriano)
			MSCBSAY(45,22,mv_par02,"R","2","001,001") //Imprime Ordem de Produção              (era 39,22)
			MSCBSAY(42,78,cDesc1,"R","2","001,001") //Imprime Descrição
			MSCBSAY(39,78,cDesc2,"R","2","001,001") //Imprime Descrição
			MSCBSAY(36,78,cDesc3,"R","2","001,001") //Imprime Descrição
			//MSCBSAY(35,78,cDesc4,"R","2","001,001") //Imprime Descrição
			MSCBSAY(33,78,cDesc5,"R","2","001,001") //Imprime Descrição
			MSCBSAY(30,78,cDesc6,"R","2","001,001") //Imprime Descrição    
			//MSCBSAY(26,78,cDesc4,"R","2","001,001") //Imprime Descrição
			MSCBSAY(22,78,AllTrim(SB1->B1_CODBAR),"R","3","001,002") //Imprime Código
			If mv_par06 == '2'
				MSCBSAY(25,32,"Vedamotors","R","2","001,002") //Imprime Texto - Toni (16,30
				MSCBSAY(22,32,"Made in Brazil","R","1","001,002") //Imprime Texto			
			EndIf
			MSCBSAY(17,78,"Qtd: "+StrZero(Val(mv_par03),5)+" "+cUM,"R","1","001,002") //Imprime Texto
			If mv_par04 <> 4
				MSCBSAY(13,78,"Date Product","R","1","001,002") //Imprime Texto
			Else
				MSCBSAY(13,78,"Data Producao","R","1","001,002") //Imprime Texto
			Endif
			MSCBSAY(09,78,DTOC(dDataBase),"R","2","001,001") //Imprime Texto
			MSCBSAYBAR(08,59,AllTrim(SB1->B1_CODBAR),"R","E",12,.F.,.T.,,,3,2,.F.) //monta codigo de barras caixa
			//****************************************** FIM DA ETIQUETA 03 IDIOMAS ****************************************************************
		ElseIf mv_par04 <> 5 //************************ ETIQUETAS QUE NÃO SÃO 03 IDIOMAS ************************************			
			If mv_par04 == 4
				MSCBSAY(80,69,"Suitable for","R","1","001,002") //Imprime Texto 78 /66
				MSCBSAY(80,52,"Loc.","R","1","001,002") //Imprime Localização Física (Adicionado por Adriano)
				MSCBSAY(80,33,"F.O. Number","R","1","001,002") //Imprime Texto
			Else
				MSCBSAY(80,69,"Descricao","R","1","001,002") //Imprime Texto 
		  		MSCBSAY(80,52,"Loc.","R","1","001,002") //Imprime Localização Física (Adicionado por Adriano)
				MSCBSAY(80,33,"Num. O.F.","R","1","001,002") //Imprime Texto
			Endif
			MSCBSAY(80,52,cLoc,"R","2","001,001") //Imprime Ordem de Produção (Adicionado por Adriano)
			MSCBSAY(80,22,mv_par02,"R","2","001,001") //Imprime Ordem de Produção
			MSCBSAY(76,69,cDesc1,"R","2","001,001") //Imprime Descrição  74
			MSCBSAY(73,69,cDesc2,"R","2","001,001") //Imprime Descrição  70
			MSCBSAY(70,69,cDesc3,"R","2","001,001") //Imprime Descrição  66    
			MSCBSAY(62,69,AllTrim(SB1->B1_CODBAR),"R","3","001,002") //Imprime Código
			If mv_par06 == '2'
				MSCBSAY(62,24,"Vedamotors","R","2","001,002") //Imprime Texto
			EndIf
			MSCBSAY(56,69,"Qtd: "+StrZero(Val(mv_par03),5)+" "+cUM,"R","1","001,002") //Imprime Texto		
			If mv_par04 <> 4
				MSCBSAY(52,69,"Date Product","R","1","001,002") //Imprime Texto
			Else
				MSCBSAY(52,69,"Data Producao","R","1","001,002") //Imprime Texto
			Endif
			MSCBSAY(48,69,DTOC(dDataBase),"R","2","001,001") //Imprime Texto
			MSCBSAYBAR(48,51,AllTrim(SB1->B1_CODBAR),"R","E",12,.F.,.T.,,,3,2,.F.) // era 52 monta codigo de barras caixa
		//*************************************************** ETIQUETA DOIS ********************************************************
			If mv_par04 == 4
				MSCBSAY(38,69,"Descricao","R","1","001,002") //Imprime Texto
				MSCBSAY(38,52,"Loc.","R","1","001,002") //Imprime Localização Física (Adicionado por Adriano)
				MSCBSAY(38,33,"Num. O.F.","R","1","001,002") //Imprime Texto            (era 39,40)
			Else
				MSCBSAY(38,69,"Suitable for","R","1","001,002") //Imprime Texto 36/66
				MSCBSAY(38,52,"Loc.","R","1","001,002") //Imprime Localização Física (Adicionado por Adriano)
				MSCBSAY(38,33,"F.O. Number","R","1","001,002") //Imprime Texto        (era 39,40)
			Endif
			MSCBSAY(38,50,cLoc,"R","2","001,001") //Imprime Ordem de Produção (Adicionado por Adriano)
			MSCBSAY(38,22,mv_par02,"R","2","001,001") //Imprime Ordem de Produção              (era 39,22)
			MSCBSAY(34,69,cDesc1,"R","2","001,001") //Imprime Descrição 32
			MSCBSAY(31,69,cDesc2,"R","2","001,001") //Imprime Descrição
			MSCBSAY(28,69,cDesc3,"R","2","001,001") //Imprime Descrição
			MSCBSAY(19,69,AllTrim(SB1->B1_CODBAR),"R","3","001,002") //Imprime Código
			If mv_par06 == '2'
				MSCBSAY(19,24,"Vedamotors","R","2","001,002") //Imprime Texto			
			EndIf
			MSCBSAY(13,69,"Qtd: "+StrZero(Val(mv_par03),5)+" "+cUM,"R","1","001,002") //Imprime Texto
			If mv_par04 <> 4
				MSCBSAY(9,69,"Date Product","R","1","001,002") //Imprime Texto
			Else
				MSCBSAY(9,69,"Data Producao","R","1","001,002") //Imprime Texto
			Endif
			MSCBSAY(5,69,DTOC(dDataBase),"R","2","001,001") //Imprime Texto
			MSCBSAYBAR(5,51,AllTrim(SB1->B1_CODBAR),"R","E",12,.F.,.T.,,,3,2,.F.) //monta codigo de barras caixa
		Endif 
//********************************** FIM DA ETIQUETA - 02 COLUNAS OU CENTAURO **************************************************
	Elseif mv_par06 == '3' //etiquetas FREDERICK 
	    If mv_par09 = '27128' // CLIENTE OREGON
//************************************** Inicio da etiqueta 1 quando padrão oregon************************************************
		MSCBSAY(37,79,AllTrim(SA7->A7_CODCLI),"R","3","001,002") //Imprime Código do Cliente (Amarração Prod. X Cli.)
		MSCBSAY(33,79,AllTrim(SB1->B1_FABRIC),"R","1","001,002") //Imprime Código equivalência ORIGINAL
		MSCBSAY(30,79,AllTrim(SB1->B1_COD),"R","1","001,002") //Imprime Código Athena
		MSCBSAY(27,79,"Suitable For ","R","1","001,002") //Imprime Texto
		MSCBSAY(27,64,cDesc1,"R","2","001,001") //Imprime Descrição
		MSCBSAY(23,79,cDesc2,"R","2","001,001") //Imprime Descrição
		MSCBSAY(20,79,cDesc3,"R","2","001,001") //Imprime Descrição
		MSCBSAY(14,79,"Qty: "+StrZero(Val(mv_par03),5)+" "+cUM,"R","1","001,002") //Imprime Texto   
		MSCBSAY(11,79,"Loc.","R","1","001,002") //Imprime Localização Física (Adicionado por Adriano)
		MSCBSAY(11,67,cLoc,"R","2","001,001") //Imprime Ordem de Produção (Adicionado por Adriano)
		MSCBSAY(8,79,"F.O.Number","R","1","001,002") //Imprime Texto           
		MSCBSAY(8,67,mv_par02,"R","2","001,001") //Imprime Ordem de Produção              
		MSCBSAY(5,79,"Product Date","R","1","001,002") //Imprime Texto
		MSCBSAY(5,63,DTOC(dDataBase),"R","2","001,001") //Imprime Texto
		MSCBSAYBAR(5,45,AllTrim(SA7->A7_CODCLI),"R","E",12,.F.,.T.,,,3,2,.F.) //monta codigo de barras caixa
//***************************************Fim da etiqueta 1 quando padrão oregon*************************************************           
//**************************************Inicio da etiqueta 2 quando padrão oregon************************************************
		MSCBSAY(87,79,AllTrim(SA7->A7_CODCLI),"R","3","001,002") //Imprime Código do Cliente (Amarração Prod. X Cli.)
		MSCBSAY(82,79,AllTrim(SB1->B1_FABRIC),"R","1","001,002") //Imprime Código equivalência ORIGINAL
		MSCBSAY(79,79,AllTrim(SB1->B1_COD),"R","1","001,002") //Imprime Código Athena
		MSCBSAY(75,79,"Suitable For","R","1","001,002") //Imprime Texto
		MSCBSAY(75,64,cDesc1,"R","2","001,001") //Imprime Descrição
		MSCBSAY(72,79,cDesc2,"R","2","001,001") //Imprime Descrição
		MSCBSAY(69,79,cDesc3,"R","2","001,001") //Imprime Descrição
		MSCBSAY(63,79,"Qty: "+StrZero(Val(mv_par03),5)+" "+cUM,"R","1","001,002") //Imprime Texto   
		MSCBSAY(60,79,"Loc.","R","1","001,002") //Imprime Localização Física (Adicionado por Adriano)
		MSCBSAY(60,67,cLoc,"R","2","001,001") //Imprime Ordem de Produção (Adicionado por Adriano)
		MSCBSAY(57,79,"F.O.Number","R","1","001,002") //Imprime Texto           
		MSCBSAY(57,67,mv_par02,"R","2","001,001") //Imprime Ordem de Produção              
		MSCBSAY(54,79,"Product Date","R","1","001,002") //Imprime Texto
		MSCBSAY(54,63,DTOC(dDataBase),"R","2","001,001") //Imprime Texto
		MSCBSAYBAR(54,45,AllTrim(SA7->A7_CODCLI),"R","E",12,.F.,.T.,,,3,2,.F.) //monta codigo de barras caixa
	 else //CLIENTE ROTARY
//**************************************Inicio da etiqueta 1 quando padrão ROTARY************************************************
		MSCBSAY(37,79,AllTrim(SA7->A7_CODCLI),"R","3","001,002") //Imprime Código do Cliente (Amarração Prod. X Cli.)
		MSCBSAY(33,79,AllTrim(SB1->B1_FABRIC),"R","1","001,002") //Imprime Código equivalência ORIGINAL
		MSCBSAY(30,79,AllTrim(SB1->B1_COD),"R","1","001,002") //Imprime Código Athena
		MSCBSAY(27,79,"Suitable For","R","1","001,002") //Imprime Texto
		MSCBSAY(27,59,cDesc1,"R","2","001,001") //Imprime Descrição
		MSCBSAY(23,79,cDesc2,"R","2","001,001") //Imprime Descrição
		MSCBSAY(20,79,cDesc3,"R","2","001,001") //Imprime Descrição
		MSCBSAY(14,79,"Qty: "+StrZero(Val(mv_par03),5)+" "+cUM,"R","1","001,002") //Imprime Texto   
		MSCBSAY(11,79,"Loc.","R","1","001,002") //Imprime Localização Física (Adicionado por Adriano)
		MSCBSAY(11,67,cLoc,"R","2","001,001") //Imprime Ordem de Produção (Adicionado por Adriano)
		MSCBSAY(8,79,"F.O.Number","R","1","001,002") //Imprime Texto           
		MSCBSAY(8,67,mv_par02,"R","2","001,001") //Imprime Ordem de Produção              
		MSCBSAY(5,79,"Product Date","R","1","001,002") //Imprime Texto
		MSCBSAY(5,63,DTOC(dDataBase),"R","2","001,001") //Imprime Texto
		MSCBSAYBAR(5,50,AllTrim(SA7->A7_CODCLI),"R","E",12,.F.,.T.,,,3,2,.F.) //monta codigo de barras caixa
//***************************************Fim da etiqueta 1 quando padrão ROTARY*************************************************           
//**************************************Inicio da etiqueta 2 quando padrão ROTARY************************************************
		MSCBSAY(90,79,AllTrim(SA7->A7_CODCLI),"R","3","001,002") //Imprime Código do Cliente (Amarração Prod. X Cli.)
		MSCBSAY(87,79,AllTrim(SB1->B1_FABRIC),"R","1","001,002") //Imprime Código equivalência ORIGINAL
		MSCBSAY(84,79,AllTrim(SB1->B1_COD),"R","1","001,002") //Imprime Código Athena
		MSCBSAY(80,79,"Suitable For","R","1","001,002") //Imprime Texto
		MSCBSAY(80,59,cDesc1,"R","2","001,001") //Imprime Descrição
		MSCBSAY(78,79,cDesc2,"R","2","001,001") //Imprime Descrição
		MSCBSAY(75,79,cDesc3,"R","2","001,001") //Imprime Descrição
		MSCBSAY(68,79,"Qty: "+StrZero(Val(mv_par03),5)+" "+cUM,"R","1","001,002") //Imprime Texto   
		MSCBSAY(65,79,"Loc.","R","1","001,002") //Imprime Localização Física (Adicionado por Adriano)
		MSCBSAY(65,67,cLoc,"R","2","001,001") //Imprime Ordem de Produção (Adicionado por Adriano)
		MSCBSAY(62,79,"F.O.Number","R","1","001,002") //Imprime Texto           
		MSCBSAY(62,67,mv_par02,"R","2","001,001") //Imprime Ordem de Produção              
		MSCBSAY(59,79,"Product Date","R","1","001,002") //Imprime Texto
		MSCBSAY(59,63,DTOC(dDataBase),"R","2","001,001") //Imprime Texto
		MSCBSAYBAR(59,50,AllTrim(SA7->A7_CODCLI),"R","E",12,.F.,.T.,,,3,2,.F.) //monta codigo de barras caixa
//***************************************Fim da etiqueta 2 quando padrão ROTARY*************************************************          
	   END
    Elseif mv_par06 == '4'   
//*********************************************Inicio impressão etiqueta SAYTO **************************************************
		MSCBSAY(79,69,"Descripcion del Producto","R","1","001,002") //Imprime Texto
		MSCBSAY(79,38,"Loc.","R","1","001,002") //Imprime Localização Física (Adicionado por Adriano)
		MSCBSAY(79,31,cLoc,"R","2","001,001") //Imprime Ordem de Produção (Adicionado por Adriano)
		MSCBSAY(74,69,cDesc1,"R","2","001,001") //Imprime Descrição
		MSCBSAY(71,69,cDesc2,"R","2","001,001") //Imprime Descrição
		MSCBSAY(68,69,cDesc3,"R","2","001,001") //Imprime Descrição
		MSCBSAY(60,69,AllTrim(SB1->B1_CODBAR),"R","3","001,002") //Imprime Código
		MSCBSAY(57,69,"Contenido: "+StrZero(Val(mv_par03),5)+" "+cUM,"R","1","001,002") //Imprime Texto  
		MSCBSAY(57,45,"Dt Prod.","R","1","001,002") //Imprime Texto
		MSCBSAY(57,35,DTOC(dDataBase),"R","2","001,001") //Imprime Texto    
		MSCBSAY(57,20,"Num.O.F.","R","1","001,002") //Imprime Texto            (era 39,40)     
		MSCBSAY(57,10,mv_par02,"R","2","001,001") //Imprime Ordem de Produção              (era 39,22)
		//MSCBSAYBAR(5,47,AllTrim(SB1->B1_CODBAR),"R","E",12,.F.,.T.,,,3,2,.F.) //monta codigo de barras caixa
		MSCBSAY(54,69,"Importador: Importadora SAYTO, S.A. DE C.V. ","R","1","001,002") //Imprime Texto
		MSCBSAY(51,69,"Carretera a La Base Aerea 1002-10 - C.P. 45019","R","1","001,002") //Imprime Texto
		MSCBSAY(48,69,"Col. San Juan de Ocotan - Zapopan, Jal. Mexico","R","1","001,002") //Imprime Texto
		MSCBSAY(45,69,"Hecho en Brasil","R","1","001,002") //Imprime Texto
		MSCBSAY(45,45,"RFC: ISA-691119-E20","R","1","001,002") //Imprime Texto	
//***************************************Fim da etiqueta 1 quando padrão SAYTO*************************************************           
//**************************************Inicio da etiqueta 2 quando padrão SAYTO************************************************

		MSCBSAY(37,69,"Descripcion del Producto","R","1","001,002") //Imprime Texto
		MSCBSAY(37,38,"Loc.","R","1","001,002") //Imprime Localização Física (Adicionado por Adriano)
		MSCBSAY(37,31,cLoc,"R","2","001,001") //Imprime Ordem de Produção (Adicionado por Adriano)
		MSCBSAY(33,69,cDesc1,"R","2","001,001") //Imprime Descrição
		MSCBSAY(30,69,cDesc2,"R","2","001,001") //Imprime Descrição
		MSCBSAY(27,69,cDesc3,"R","2","001,001") //Imprime Descrição
		MSCBSAY(18,69,AllTrim(SB1->B1_CODBAR),"R","3","001,002") //Imprime Código
		MSCBSAY(15,69,"Contenido: "+StrZero(Val(mv_par03),5)+" "+cUM,"R","1","001,002") //Imprime Texto  
		MSCBSAY(15,45,"Dt Prod.","R","1","001,002") //Imprime Texto
		MSCBSAY(15,35,DTOC(dDataBase),"R","2","001,001") //Imprime Texto    
		MSCBSAY(15,20,"Num.O.F.","R","1","001,002") //Imprime Texto            (era 39,40)     
		MSCBSAY(15,10,mv_par02,"R","2","001,001") //Imprime Ordem de Produção              (era 39,22)
		//MSCBSAYBAR(5,47,AllTrim(SB1->B1_CODBAR),"R","E",12,.F.,.T.,,,3,2,.F.) //monta codigo de barras caixa
		MSCBSAY(12,69,"Importador: Importadora SAYTO, S.A. DE C.V. ","R","1","001,002") //Imprime Texto
		MSCBSAY(9,69,"Carretera a La Base Aerea 1002-10 - C.P. 45019","R","1","001,002") //Imprime Texto
		MSCBSAY(6,69,"Col. San Juan de Ocotan - Zapopan, Jal. Mexico","R","1","001,002") //Imprime Texto
		MSCBSAY(3,69,"Hecho en Brasil","R","1","001,002") //Imprime Texto
		MSCBSAY(3,45,"RFC: ISA-691119-E20","R","1","001,002") //Imprime Texto			
	
//**************************************************** Fim da impressão etiqueta SAYTO ********************************************        
	Else                                                  
	
		if MV_PAR12 == 1 // IMPRESSAO 3 COLUNAS PARA GUARNICAO
	//**************************************Inicio da etiqueta 1 quando padrão filtro************************************************
			MSCBSAY(30,38,AllTrim(SB1->B1_COD),"R","2","001,002") //Imprime Código 
			MSCBSAY(27,38,cDesc1,"R","2","001,001") //Imprime Descrição
			MSCBSAY(24,38,cDesc2,"R","2","001,001") //Imprime Descrição 
			MSCBSAY(20,38,"Num.O.F.","R","1","001,002") //Imprime Texto            (era 39,40)     
			MSCBSAY(20,29,mv_par02,"R","2","001,001") //Imprime Ordem de Produção
			MSCBSAY(20,17,cLoc,"R","2","001,001") //Imprime Ordem de Produção (Adicionado por Adriano)  
			MSCBSAY(17,38,"Qtd: "+StrZero(Val(mv_par03),5)+" "+cUM,"R","1","001,002") //Imprime Texto           
			MSCBSAY(14,38,"Data Producao","R","1","001,002") //Imprime Texto
			MSCBSAY(14,20,DTOC(dDataBase),"R","2","001,001") //Imprime Texto    
			MSCBSAYBAR(04,38,AllTrim(SB1->B1_CODBAR),"R","E",8,.F.,.T.,,,3,2,.F.) //monta codigo de barras caixa   
	//***************************************Fim da etiqueta 1 quando padrão filtro*************************************************  
	//**************************************Inicio da etiqueta 2 quando padrão outro************************************************
			MSCBSAY(64,38,AllTrim(SB1->B1_COD),"R","2","001,002") //Imprime Código  
			MSCBSAY(61,38,cDesc1,"R","2","001,001") //Imprime Descrição
			MSCBSAY(58,38,cDesc2,"R","2","001,001") //Imprime Descrição      
			MSCBSAY(54,38,"Num.O.F.","R","1","001,002") //Imprime Texto            (era 39,40)     
			MSCBSAY(54,29,mv_par02,"R","2","001,001") //Imprime Ordem de Produção     
			MSCBSAY(54,17,cLoc,"R","2","001,001") //Imprime Ordem de Produção (Adicionado por Adriano)
			MSCBSAY(51,38,"Qtd: "+StrZero(Val(mv_par03),5)+" "+cUM,"R","1","001,002") //Imprime Texto           
			MSCBSAY(48,38,"Data Producao","R","1","001,002") //Imprime Texto
			MSCBSAY(48,20,DTOC(dDataBase),"R","2","001,001") //Imprime Texto    
			MSCBSAYBAR(38,38,AllTrim(SB1->B1_CODBAR),"R","E",8,.F.,.T.,,,3,2,.F.) //monta codigo de barras caixa 
	//***************************************Fim da etiqueta 2 quando padrão filtro************************************************* 
	//**************************************Inicio da etiqueta 3 quando padrão outro************************************************
			MSCBSAY(98,38,AllTrim(SB1->B1_COD),"R","2","001,002") //Imprime Código 
			MSCBSAY(95,38,cDesc1,"R","2","001,001") //Imprime Descrição
			MSCBSAY(92,38,cDesc2,"R","2","001,001") //Imprime Descrição
			MSCBSAY(89,38,"Num.O.F.","R","1","001,002") //Imprime Texto                
			MSCBSAY(89,29,mv_par02,"R","2","001,001") //Imprime Ordem de Produção 
			MSCBSAY(89,17,cLoc,"R","2","001,001") //Imprime Ordem de Produção (Adicionado por Adriano)
			MSCBSAY(85,38,"Qtd: "+StrZero(Val(mv_par03),5)+" "+cUM,"R","1","001,002") //Imprime Texto           
			MSCBSAY(82,38,"Data Producao","R","1","001,002") //Imprime Texto
			MSCBSAY(82,20,DTOC(dDataBase),"R","2","001,001") //Imprime Texto  
			MSCBSAYBAR(72,38,AllTrim(SB1->B1_CODBAR),"R","E",8,.F.,.T.,,,3,2,.F.) //monta codigo de barras caixa 
	//***************************************Fim da etiqueta 3 quando padrão outro*************************************************          		
	
		  else           
			//IMPRESSÃO PARA MOTOSSERRA	  	
	
	//**************************************Inicio da etiqueta 1 quando padrão outro************************************************      
			MSCBSAY(20,59,AllTrim(SB1->B1_COD),"R","2","001,002") //Imprime Código 
			MSCBSAY(16,59,cDesc1,"R","2","001,001") //Imprime Descrição
			MSCBSAY(22,25,"Qtd: "+StrZero(Val(mv_par03),5)+" "+cUM,"R","1","001,002") //Imprime Texto           
			MSCBSAY(19,25,"Data:","R","1","001,002") //Imprime Texto
			MSCBSAY(19,18,DTOC(dDataBase),"R","1","001,002") //Imprime Texto
			MSCBSAY(05,25,"Made In Brazil","R","1","001,002") //Imprime Texto    
			MSCBSAYBAR(05,59,AllTrim(SB1->B1_CODBAR),"R","E",8,.F.,.T.,,,3,2,.F.) //monta codigo de barras caixa   
	//**************************************Inicio da etiqueta 2 quando padrão outro************************************************
			MSCBSAY(46,59,AllTrim(SB1->B1_COD),"R","2","001,002") //Imprime Código  
			MSCBSAY(42,59,cDesc1,"R","2","001,001") //Imprime Descrição
			MSCBSAY(48,25,"Qtd: "+StrZero(Val(mv_par03),5)+" "+cUM,"R","1","001,002") //Imprime Texto           
			MSCBSAY(45,25,"Data:","R","1","001,002") //Imprime Texto
			MSCBSAY(45,18,DTOC(dDataBase),"R","1","001,002") //Imprime Texto
			MSCBSAY(31,25,"Made In Brazil","R","1","001,002") //Imprime Texto     
			MSCBSAYBAR(31,59,AllTrim(SB1->B1_CODBAR),"R","E",8,.F.,.T.,,,3,2,.F.) //monta codigo de barras caixa 
	//***************************************Fim da etiqueta 2 quando padrão filtro************************************************* 
	//**************************************Inicio da etiqueta 3 quando padrão outro************************************************
			MSCBSAY(71,59,AllTrim(SB1->B1_COD),"R","2","001,002") //Imprime Código 
			MSCBSAY(67,59,cDesc1,"R","2","001,001") //Imprime Descrição
			MSCBSAY(73,25,"Qtd: "+StrZero(Val(mv_par03),5)+" "+cUM,"R","1","001,002") //Imprime Texto           
			MSCBSAY(70,25,"Data:","R","1","001,002") //Imprime Texto
			MSCBSAY(70,18,DTOC(dDataBase),"R","1","001,002") //Imprime Texto
			MSCBSAY(56,25,"Made In Brazil","R","1","001,002") //Imprime Texto   
			MSCBSAYBAR(56,59,AllTrim(SB1->B1_CODBAR),"R","E",8,.F.,.T.,,,3,2,.F.) //monta codigo de barras caixa 
	//***************************************Fim da etiqueta 3 quando padrão outro*************************************************          
			
	//***************************************Fim da etiqueta 1 quando padrão filtro*************************************************  
	
		 Endif//******************************* MV_PAR12 ******************************************
  Endif //******************************************** FIM ETIQUETA ****************************************

Else  // *************************** ZEBRA  - Z105S-6  - PADRAO NORMAL  ****************************************
	If mv_par08 == 1
		If mv_par04 == 3 // Etiqueta Athena (Italiano)
   			MSCBSAY(02,05,"Suitable for","N","B","001,002") //Imprime Texto                                             
			MSCBSAY(25,05,"Loc.","N","B","001,002") //Imprime Localização Física (Adicionado por Adriano)
			MSCBSAY(61,05,"F.O. Number","N","B","001,002") //Imprime Texto
			MSCBSAY(32,05,cLoc,"N","C","001,001") //Imprime Ordem de Produção (Adicionado por Adriano)
			MSCBSAY(78,05,mv_par02,"N","C","001,001") //Imprime Ordem de Produção
			MSCBSAY(02,09,cDesc1,"N","C","001,001") //Imprime descricao
			MSCBSAY(02,14,cDesc2,"N","C","001,001") //Imprime descricao
			MSCBSAY(02,18,cDesc3,"N","C","001,001") //Imprime descricao
			MSCBSAY(02,21,AllTrim(SB1->B1_CODBAR),"N","V","001,002") //Imprime codigo produto
			MSCBSAY(02,33,"Qtd: "+StrZero(Val(mv_par03),5)+ " " +cUM,"N","D","001,002") //Imprime Texto
			MSCBSAY(02,43,"Data Producao","N","B","001,002") //Imprime Texto
			MSCBSAY(02,47,DTOC(dDataBase),"N","C","001,001") //Imprime Texto
			MSCBSAYBAR(29,33,AllTrim(SB1->B1_CODBAR),"N","C",15,.F.,.T.,,,2,1.5,.F.) //monta codigo de barras caixa  
		Else
					//(23=posição inicial, 31 = n da linha, 15 = altura das barras, 2 = largura das barras)       
			If mv_par04 == 4
				MSCBSAY(02,01,"Descricao","N","B","001,002") //Imprime Texto
   				MSCBSAY(25,01,"Loc.","N","B","001,002") //Imprime Localização Física (Adicionado por Adriano)
				MSCBSAY(61,01,"Num. O.F.","N","B","001,002") //Imprime Texto
			Else
				MSCBSAY(02,01,"Suitable for","N","B","001,002") //Imprime Texto                                             
				MSCBSAY(25,01,"Loc.","N","B","001,002") //Imprime Localização Física (Adicionado por Adriano)
				MSCBSAY(61,01,"F.O. Number","N","B","001,002") //Imprime Texto
			Endif
	
				MSCBSAY(32,01,cLoc,"N","C","001,001") //Imprime Ordem de Produção (Adicionado por Adriano)
				MSCBSAY(78,01,mv_par02,"N","C","001,001") //Imprime Ordem de Produção
				MSCBSAY(02,05,cDesc1,"N","C","001,001") //Imprime descricao
				MSCBSAY(02,09,cDesc2,"N","C","001,001") //Imprime descricao
				MSCBSAY(02,13,cDesc3,"N","C","001,001") //Imprime descricao   
				MSCBSAY(02,15,cDesc4,"N","C","001,001") //Imprime descricao
				MSCBSAY(02,19,cDesc5,"N","C","001,001") //Imprime descricao
				MSCBSAY(02,23,cDesc6,"N","C","001,001") //Imprime descricao
				MSCBSAY(02,25,cDesc4,"N","C","001,001") //Imprime descricao   
				MSCBSAY(02,30,AllTrim(SB1->B1_CODBAR),"N","V","001,002") //Imprime codigo produto
				MSCBSAY(02,42,"Qtd:"+StrZero(Val(mv_par03),5)+ " " +cUM,"N","D","001,002") //Imprime Texto

			If mv_par04 <> 4
				MSCBSAY(02,48,"Date Product","N","B","001,002") //Imprime Texto
			Else
				MSCBSAY(02,48,"Data Producao","N","B","001,002") //Imprime Texto
			Endif
				MSCBSAY(02,52,DTOC(dDataBase),"N","C","001,001") //Imprime Texto
				MSCBSAYBAR(29,45,AllTrim(SB1->B1_CODBAR),"N","C",15,.F.,.T.,,,2,1.5,.F.) //monta codigo de barras caixa  
				//(23=posição inicial, 31 = n da linha, 15 = altura das barras, 2 = largura das barras)
		Endif	
	Else //ZEBRA - ROTACIONADO 180 GRAUS     
		If mv_par04 == 3 // Etiqueta Athena (Italiano)
			MSCBSAY(71,41,"Suitable for","I","B","001,002") //Imprime Texto                                             
			MSCBSAY(52,41,"Loc.","I","B","001,002") //Imprime Localização Física (Adicionado por Adriano)
			MSCBSAY(17,41,"F.O. Number","I","B","001,002") //Imprime Texto
			MSCBSAY(42,41,cLoc,"I","C","001,001") //Imprime Ordem de Produção (Adicionado por Adriano)
			MSCBSAY(01,41,mv_par02,"I","C","001,001") //Imprime Ordem de Produção
			MSCBSAY(00,36,cDesc1,"I","C","001,001") //Imprime descricao
			MSCBSAY(00,32,cDesc2,"I","C","001,001") //Imprime descricao
			MSCBSAY(00,28,cDesc3,"I","C","001,001") //Imprime descricao
			MSCBSAY(00,15,AllTrim(SB1->B1_CODBAR),"I","V","001,002") //Imprime codigo produto
			MSCBSAY(06,12,"Qtd: ","I","B","001,002") //Imprime Texto
			MSCBSAY(00,08,StrZero(Val(mv_par03),5)+ " " +cUM,"I","D","001,002") //Imprime Texto
			MSCBSAY(00,04,"Data Producao","I","B","001,002") //Imprime Texto
			MSCBSAY(00,00,DTOC(dDataBase),"I","C","001,001") //Imprime Texto
			MSCBSAYBAR(26,01,AllTrim(SB1->B1_CODBAR),"I","C",15,.F.,.T.,,,2,1.5,.F.) //monta codigo de barras caixa  
		Else
			If mv_par04 <> 3
				MSCBSAY(88,50,"Descricao","I","B","001,002") //Imprime Texto
   				MSCBSAY(72,50,"Loc.","I","B","001,002") //Imprime Localização Física (Adicionado por Adriano)
				MSCBSAY(17,50,"Num. O.F.","I","B","001,002") //Imprime Texto
			Else
				MSCBSAY(88,50,"Suitable for","I","B","001,002") //Imprime Texto                                             
				MSCBSAY(72,50,"Loc.","I","B","001,002") //Imprime Localização Física (Adicionado por Adriano)
				MSCBSAY(17,50,"F.O. Number","I","B","001,002") //Imprime Texto
			Endif
				MSCBSAY(42,50,cLoc,"I","C","001,001") //Imprime Ordem de Produção (Adicionado por Adriano)
				MSCBSAY(02,50,mv_par02,"I","C","001,001") //Imprime Ordem de Produção
				MSCBSAY(02,46,cDesc1,"I","C","001,001") //Imprime descricao
				MSCBSAY(02,42,cDesc2,"I","C","001,001") //Imprime descricao
				MSCBSAY(02,38,cDesc3,"I","C","001,001") //Imprime descricao   
				MSCBSAY(02,36,cDesc4,"I","C","001,001") //Imprime descricao
				MSCBSAY(02,32,cDesc5,"I","C","001,001") //Imprime descricao
				MSCBSAY(02,28,cDesc6,"I","C","001,001") //Imprime descricao
				MSCBSAY(02,24,cDesc4,"I","C","001,001") //Imprime descricao 
				MSCBSAY(02,14,AllTrim(SB1->B1_CODBAR),"I","V","001,002") //Imprime codigo produto
				MSCBSAY(06,08,"Qtd:"+StrZero(Val(mv_par03),5)+ " " +cUM,"I","D","001,002") //Imprime Texto
			If mv_par04 <> 4
				MSCBSAY(02,04,"Date Product","I","B","001,002") //Imprime Texto
			Else
				MSCBSAY(02,04,"Data Producao","I","B","001,002") //Imprime Texto
			Endif
				MSCBSAY(02,00,DTOC(dDataBase),"I","C","001,001") //Imprime Texto
				MSCBSAYBAR(30,00,AllTrim(SB1->B1_CODBAR),"I","C",15,.F.,.T.,,,2,1.5,.F.) //monta codigo de barras caixa  
					//(23=posição inicial, 31 = n da linha, 15 = altura das barras, 2 = largura das barras)
		EndIf
	EndIf
Endif
cResult := MSCBEND()
MemoWrit('VED50C',cResult)

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFun‡„o    ³VALIDPERG º Autor ³ AP5 IDE            º Data ³  16/04/02   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescri‡„o ³ Verifica a existencia das perguntas criando-as caso seja   º±±
±±º          ³ necessario (caso nao existam).                             º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Programa principal                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function ValidPerg

Local _sAlias := Alias()
Local aRegs := {}
Local i,j

dbSelectArea("SX1")
dbSetOrder(1)
cPerg := PADR(cPerg,10)

aAdd(aRegs,{cPerg,"01","Produto"      	,"","","mv_ch1","C",15,0,0,"G","","mv_par01",""           ,"","","","",""            ,"","","","",""        ,"","","","",""         ,"","","","","","","","","SB1"})
aAdd(aRegs,{cPerg,"02","Nr.O.Produção"	,"","","mv_ch2","C",10,0,0,"G","","mv_par02",""           ,"","","","",""            ,"","","","",""        ,"","","","",""         ,"","","","","","","","",""   })
aAdd(aRegs,{cPerg,"03","Quantidade Emb"	,"","","mv_ch3","C",15,0,0,"G","","mv_par03",""           ,"","","","",""            ,"","","","",""        ,"","","","",""         ,"","","","","","","","",""   })
aAdd(aRegs,{cPerg,"04","Imp.Idioma"   	,"","","mv_ch4","N",01,1,0,"C","","mv_par04","Ingles"     ,"","","","","Espanhol"    ,"","","","","Italiano","","","","","Portugues","","","","","","","","",""   })
aAdd(aRegs,{cPerg,"05","Nr. Etiquetas"	,"","","mv_ch5","N",04,0,0,"G","","mv_par05",""           ,"","","","",""            ,"","","","",""        ,"","","","",""         ,"","","","","","","","","ZE"   })
aAdd(aRegs,{cPerg,"06","Modelo Etiq. "	,"","","mv_ch6","C",01,0,0,"C","","mv_par06",""			  ,"","","","","","","","","",""        ,"","","","",""        ,"","","","","","","","",""    })
aAdd(aRegs,{cPerg,"07","Impressora "	,"","","mv_ch7","N",01,0,0,"C","","mv_par07","Prestige 400","","","","","Zebra 112pax3 LH","","","","",""        ,"","","","",""        ,"","","","","","","","",""    })
aAdd(aRegs,{cPerg,"08","Rotação "		,"","","mv_ch8","N",01,0,0,"C","","mv_par08","Normal","","","","","Rotacionado","","","","",""        ,"","","","",""        ,"","","","","","","","",""    })
aAdd(aRegs,{cPerg,"09","Cliente"		,"","","mv_ch9","N",01,0,0,"C","","mv_par09","","","","","","","","","","",""        ,"","","","",""        ,"","","","","","","","",""    })
aAdd(aRegs,{cPerg,"10","Loja Cli. "		,"","","mv_cha","N",01,0,0,"C","","mv_par10","","","","","","","","","","",""        ,"","","","",""        ,"","","","","","","","",""    })


For i:=1 to Len(aRegs)                                                                                                                                                                                                                                                                                            
	If !dbSeek(cPerg+aRegs[i,2])
		RecLock("SX1",.T.)
		For j:=1 to FCount()
			If j <= Len(aRegs[i])
				FieldPut(j,aRegs[i,j])
			Endif
		Next
		MsUnlock()
	Endif
Next

dbSelectArea(_sAlias)

Return
