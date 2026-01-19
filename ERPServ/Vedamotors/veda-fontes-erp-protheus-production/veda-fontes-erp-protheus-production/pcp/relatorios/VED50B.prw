#include "rwmake.ch"

User Function VED50B

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³VED50B º Autor ³ Adriano               º Data ³  13/05/03   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Impressao de Etiqueta de codigo de barras                  º±±
±±º          ³ IMPRESSORA ZEBRA                                           º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Sigafat                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Declaracao de variaveis                                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

Private cPerg  := "VED50B"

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


//******* VERIFICANDO SE EXISTE AMARRAÇÃO CASO MODELO DE ETIQUETA SEJA 3(OREGON)
If (mv_par06 == 3)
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
If mv_par07 == 1
	MSCBPRINTER("ALLEGRO",_cPorta,Nil,) //Seta tipo de impressora
EndIf
If mv_par07 == 2
	MSCBPRINTER("Z105S-6",_cPorta,Nil,) //Seta tipo de impressora
EndIf
MSCBCHKSTATUS(.F.)
MSCBBEGIN(mv_par05,4) //Inicio da Imagem da Etiqueta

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
/* Adicionado por Adriano para Inclusáo oregon*/

If mv_par06 == 3
	dbSelectArea("SA7")
	dbSetOrder(1)
	dbGoTop()
	If dbSeek(xFilial("SA7")+mv_par09+mv_par10+mv_par01,.T.)
		cDesc1 := SubStr(SA7->A7_DESCCLI,1,44)
		cDesc2 := SubStr(SA7->A7_DESCCLI,45,44)
		cDesc3 := SubStr(SA7->A7_DESCCLI,90,44)
	Endif
	cDesc1 := ALLTRIM(cDesc1)+space(44-len(alltrim(cDesc1)))+"."
	cDesc2 := ALLTRIM(cDesc2)+space(44-len(alltrim(cDesc2)))+"."
	cDesc3 := ALLTRIM(cDesc3)+space(44-len(alltrim(cDesc3)))+"."
Endif
/*****************************************/   
/* Adicionado por Adriano para Inclusáo SAYTO*/
If mv_par06 == 4
	cDesc1 := SubStr(SB1->B1_DESESP,1,44)
	cDesc2 := SubStr(SB1->B1_DESESP,45,44)
	cDesc3 := SubStr(SB1->B1_DESESP,90,44)
	cLoc   := SubStr(SB1->B1_LOCFIS,1,15)  
	cDesc1 := ALLTRIM(cDesc1)+space(44-len(alltrim(cDesc1)))+"."
	cDesc2 := ALLTRIM(cDesc2)+space(44-len(alltrim(cDesc2)))+"."
	cDesc3 := ALLTRIM(cDesc3)+space(44-len(alltrim(cDesc3)))+"."
Endif
/*****************************************/   
/* Adicionado por Adriano para Inclusáo OUTRO*/
If mv_par06 == 5
	cDesc1 := SubStr(SB1->B1_DESC,1,40)
	cDesc2 := SubStr(SB1->B1_DESC,41,40)
	cDesc3 := SubStr(SB1->B1_DESC,81,40)
	cLoc		:= SubStr(SB1->B1_LOCFIS,1,15)  
	cDesc1 := ALLTRIM(cDesc1)+space(40-len(alltrim(cDesc1)))+"."
	cDesc2 := ALLTRIM(cDesc2)+space(40-len(alltrim(cDesc2)))+"."
	cDesc3 := ALLTRIM(cDesc3)+space(40-len(alltrim(cDesc3)))+"."
Endif
/*****************************************/
//**********************************************************************************************************//
If mv_par07 == 1 // Alegro - prestige 400
	If mv_par06 == 1 //INICIO ETIQUETA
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
		If mv_par09 <> '34769' //======= ETIQUETA SABÓ - TONI - 31/09/08 ===========
			MSCBSAY(40,05,"Vedamotors","N","2","001,002") //Imprime Texto
	  	EndIf
		MSCBSAY(04,11,"Qtd: "+StrZero(Val(mv_par03),5)+" "+cUM,"N","1","001,002") //Imprime Texto
		If mv_par04 <> 4
			MSCBSAY(04,05,"Date Product","N","1","001,002") //Imprime Texto
		Else
			MSCBSAY(04,05,"Data Producao","N","1","001,002") //Imprime Texto
		Endif
		MSCBSAY(04,01,DTOC(dDataBase),"N","2","001,001") //Imprime Texto
		MSCBSAYBAR(20,01,AllTrim(SB1->B1_CODBAR),"N","E",12,.F.,.T.,,,3,2,.F.) //monta codigo de barras caixa
	ElseIf mv_par06 == 2
		//************ UM *****************
		If mv_par04 <> 5
			If mv_par04 <> 4
				MSCBSAY(98,66,"Suitable for","R","1","001,002") //Imprime Texto  
				MSCBSAY(98,53,"Loc.","R","1","001,002") //Imprime Localização Física (Adicionado por Adriano)
				MSCBSAY(98,28,"F.O. Number","R","1","001,002") //Imprime Texto
			Else
				MSCBSAY(98,66,"Descricao","R","1","001,002") //Imprime Texto 
		  		MSCBSAY(98,53,"Loc.","R","1","001,002") //Imprime Localização Física (Adicionado por Adriano)
				MSCBSAY(98,28,"Num. O.F.","R","1","001,002") //Imprime Texto
			Endif
			MSCBSAY(98,48,cLoc,"R","2","001,001") //Imprime Ordem de Produção (Adicionado por Adriano)
			MSCBSAY(98,16,mv_par02,"R","2","001,001") //Imprime Ordem de Produção
			MSCBSAY(94,66,cDesc1,"R","2","001,001") //Imprime Descrição
			MSCBSAY(90,66,cDesc2,"R","2","001,001") //Imprime Descrição
			MSCBSAY(86,66,cDesc3,"R","2","001,001") //Imprime Descrição      
			MSCBSAY(82,66,cDesc4,"N","2","001,001") //Imprime descricao         
	   		MSCBSAY(78,66,cDesc5,"N","2","001,001") //Imprime descricao         
			MSCBSAY(74,66,cDesc6,"N","2","001,001") //Imprime descricao         
   			MSCBSAY(70,66,cDesc4,"N","2","001,001") //Imprime descricao
			MSCBSAY(62,66,AllTrim(SB1->B1_CODBAR),"R","3","001,002") //Imprime Código
	 		MSCBSAY(62,20,"Vedamotors","R","2","001,002") //Imprime Texto
		 	MSCBSAY(56,66,"Qtd: "+StrZero(Val(mv_par03),5)+" "+cUM,"R","1","001,002") //Imprime Texto
			If mv_par04 <> 4
				MSCBSAY(52,66,"Date Product","R","1","001,002") //Imprime Texto
			Else
				MSCBSAY(52,66,"Data Producao","R","1","001,002") //Imprime Texto
			Endif
			MSCBSAY(48,66,DTOC(dDataBase),"R","2","001,001") //Imprime Texto
			MSCBSAYBAR(48,47,AllTrim(SB1->B1_CODBAR),"R","E",12,.F.,.T.,,,3,2,.F.) //monta codigo de barras caixa
		Else                                                                                                   
		//*************** inicio etiqueta 3 idiomas *******************
			MSCBSAY(100,76,"Suitable for","R","1","001,002") //Imprime Texto  
			MSCBSAY(100,63,"Loc.","R","1","001,002") //Imprime Localização Física (Adicionado por Adriano)
			MSCBSAY(100,35,"OF N.","R","1","001,002") //Imprime Texto
			MSCBSAY(100,58,cLoc,"R","2","001,001") //Imprime Ordem de Produção (Adicionado por Adriano)
			MSCBSAY(100,20,mv_par02,"R","2","001,001") //Imprime Ordem de Produção
			MSCBSAY(96,76,cDesc1,"R","2","001,001") //Imprime Descrição Português 1
			MSCBSAY(92,76,cDesc2,"R","2","001,001") //Imprime Descrição Português 2
			MSCBSAY(88,76,cDesc3,"R","2","001,001") //Imprime Descrição Espanhol 1
			MSCBSAY(87,76,cDesc4,"R","2","001,001") //Imprime Descrição Espanhol 2
			MSCBSAY(83,76,cDesc5,"R","2","001,001") //Imprime Descrição Inglês 1
			MSCBSAY(79,76,cDesc6,"R","2","001,001") //Imprime Descrição Inglês 2
			MSCBSAY(78,76,cDesc4,"R","2","001,001") //Imprime Descrição Espanhol 2
			MSCBSAY(70,76,AllTrim(SB1->B1_CODBAR),"R","3","001,002") //Imprime Código
			If mv_par09 <> '34769' //======= ETIQUETA SABÓ - TONI - 31/09/08 ===========
		   		MSCBSAY(70,30,"Vedamotors","R","2","001,002") //Imprime Texto
		 	endif
			MSCBSAY(64,76,"Qtd: "+StrZero(Val(mv_par03),5)+" "+cUM,"R","1","001,002") //Imprime Texto
			If mv_par04 <> 4
				MSCBSAY(60,76,"Date Product","R","1","001,002") //Imprime Texto
			Else
				MSCBSAY(60,76,"Data Producao","R","1","001,002") //Imprime Texto
			Endif
			MSCBSAY(55,76,DTOC(dDataBase),"R","2","001,001") //Imprime Texto
			MSCBSAYBAR(55,57,AllTrim(SB1->B1_CODBAR),"R","E",12,.F.,.T.,,,3,2,.F.) //monta codigo de barras caixa
		Endif		                                                                     
		//********************* fim etiqueta 3 idiomas ***********
		//********************* DOIS *****************************
		If mv_par04 <> 5
			If mv_par04 <> 4
				MSCBSAY(39,66,"Suitable for","R","1","001,002") //Imprime Texto
				MSCBSAY(39,53,"Loc.","R","1","001,002") //Imprime Localização Física (Adicionado por Adriano)
				MSCBSAY(39,28,"F.O. Number","R","1","001,002") //Imprime Texto        (era 39,40)
			Else
				MSCBSAY(39,66,"Descricao","R","1","001,002") //Imprime Texto
				MSCBSAY(39,53,"Loc.","R","1","001,002") //Imprime Localização Física (Adicionado por Adriano)
				MSCBSAY(39,28,"Num. O.F.","R","1","001,002") //Imprime Texto            (era 39,40)
			Endif
			MSCBSAY(39,48,cLoc,"R","2","001,001") //Imprime Ordem de Produção (Adicionado por Adriano)
			MSCBSAY(39,16,mv_par02,"R","2","001,001") //Imprime Ordem de Produção              (era 39,22)
			MSCBSAY(35,66,cDesc1,"R","2","001,001") //Imprime Descrição
			MSCBSAY(31,66,cDesc2,"R","2","001,001") //Imprime Descrição
			MSCBSAY(27,66,cDesc3,"R","2","001,001") //Imprime Descrição
			MSCBSAY(19,66,AllTrim(SB1->B1_CODBAR),"R","3","001,002") //Imprime Código  
			If mv_par09 <> '34769' //======= ETIQUETA SABÓ - TONI - 31/09/08 ===========
				MSCBSAY(19,20,"Vedamotors","R","2","001,002") //Imprime Texto			
			endif
			MSCBSAY(13,66,"Qtd: "+StrZero(Val(mv_par03),5)+" "+cUM,"R","1","001,002") //Imprime Texto
			If mv_par04 <> 4
				MSCBSAY(9,66,"Date Product","R","1","001,002") //Imprime Texto
			Else
				MSCBSAY(9,66,"Data Producao","R","1","001,002") //Imprime Texto
			Endif
			MSCBSAY(5,66,DTOC(dDataBase),"R","2","001,001") //Imprime Texto
			MSCBSAYBAR(5,47,AllTrim(SB1->B1_CODBAR),"R","E",12,.F.,.T.,,,3,2,.F.) //monta codigo de barras caixa
    	Else
    	//*************** inicio etiqueta 3 idiomas
   			MSCBSAY(48,76,"Suitable for","R","1","001,002") //Imprime Texto
			MSCBSAY(48,63,"Loc.","R","1","001,002") //Imprime Localização Física (Adicionado por Adriano)
			MSCBSAY(48,35,"O.F.N.","R","1","001,002") //Imprime Texto        (era 39,40)                                   
			MSCBSAY(48,58,cLoc,"R","2","001,001") //Imprime Ordem de Produção (Adicionado por Adriano)
			MSCBSAY(48,20,mv_par02,"R","2","001,001") //Imprime Ordem de Produção              (era 39,22)
			MSCBSAY(44,76,cDesc1,"R","2","001,001") //Imprime Descrição
			MSCBSAY(40,76,cDesc2,"R","2","001,001") //Imprime Descrição
			MSCBSAY(36,76,cDesc3,"R","2","001,001") //Imprime Descrição
			MSCBSAY(35,76,cDesc4,"R","2","001,001") //Imprime Descrição
			MSCBSAY(31,76,cDesc5,"R","2","001,001") //Imprime Descrição
			MSCBSAY(27,76,cDesc6,"R","2","001,001") //Imprime Descrição    
			MSCBSAY(26,76,cDesc4,"R","2","001,001") //Imprime Descrição
			MSCBSAY(16,76,AllTrim(SB1->B1_CODBAR),"R","3","001,002") //Imprime Código
			If mv_par09 <> '34769' //======= ETIQUETA SABÓ - TONI - 31/09/08 ===========
				MSCBSAY(16,30,"Vedamotors","R","2","001,002") //Imprime Texto			
			endif
			MSCBSAY(10,76,"Qtd: "+StrZero(Val(mv_par03),5)+" "+cUM,"R","1","001,002") //Imprime Texto
			If mv_par04 <> 4
				MSCBSAY(6,76,"Date Product","R","1","001,002") //Imprime Texto
			Else
				MSCBSAY(6,76,"Data Producao","R","1","001,002") //Imprime Texto
			Endif
			MSCBSAY(3,76,DTOC(dDataBase),"R","2","001,001") //Imprime Texto
			MSCBSAYBAR(2,57,AllTrim(SB1->B1_CODBAR),"R","E",12,.F.,.T.,,,3,2,.F.) //monta codigo de barras caixa
		Endif
		//************ fim etiqueta 3 idiomas *****************************
	Elseif mv_par06 == 3   
		//**************************************Inicio da etiqueta 1 quando padrão oregon************************************************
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
   		//***************************************Fim da etiqueta 1 quando padrão oregon*************************************************           
		//**************************************Inicio da etiqueta 2 quando padrão oregon************************************************
		MSCBSAY(87,79,AllTrim(SA7->A7_CODCLI),"R","3","001,002") //Imprime Código do Cliente (Amarração Prod. X Cli.)
		MSCBSAY(84,79,AllTrim(SB1->B1_FABRIC),"R","1","001,002") //Imprime Código equivalência ORIGINAL
		MSCBSAY(81,79,AllTrim(SB1->B1_COD),"R","1","001,002") //Imprime Código Athena
		MSCBSAY(77,79,"Suitable For","R","1","001,002") //Imprime Texto
		MSCBSAY(77,59,cDesc1,"R","2","001,001") //Imprime Descrição
		MSCBSAY(74,79,cDesc2,"R","2","001,001") //Imprime Descrição
		MSCBSAY(71,79,cDesc3,"R","2","001,001") //Imprime Descrição
		MSCBSAY(65,79,"Qty: "+StrZero(Val(mv_par03),5)+" "+cUM,"R","1","001,002") //Imprime Texto   
		MSCBSAY(62,79,"Loc.","R","1","001,002") //Imprime Localização Física (Adicionado por Adriano)
		MSCBSAY(62,67,cLoc,"R","2","001,001") //Imprime Ordem de Produção (Adicionado por Adriano)
		MSCBSAY(59,79,"F.O.Number","R","1","001,002") //Imprime Texto           
		MSCBSAY(59,67,mv_par02,"R","2","001,001") //Imprime Ordem de Produção              
		MSCBSAY(56,79,"Product Date","R","1","001,002") //Imprime Texto
		MSCBSAY(56,63,DTOC(dDataBase),"R","2","001,001") //Imprime Texto
		MSCBSAYBAR(56,50,AllTrim(SA7->A7_CODCLI),"R","E",12,.F.,.T.,,,3,2,.F.) //monta codigo de barras caixa
   		//***************************************Fim da etiqueta 2 quando padrão oregon*************************************************          
    Elseif mv_par06 == 4   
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
  		//**************************************Inicio da etiqueta 1 quando padrão outro************************************************
		MSCBSAY(21,65,AllTrim(SB1->B1_COD),"R","2","001,002") //Imprime Código
		MSCBSAY(17,65,cDesc1,"R","2","001,001") //Imprime Descrição
		MSCBSAY(14,65,cDesc2,"R","2","001,001") //Imprime Descrição
		MSCBSAY(11,65,cDesc3,"R","2","001,001") //Imprime Descrição
		MSCBSAY(7,65,"Qtd: "+StrZero(Val(mv_par03),5)+" "+cUM,"R","1","001,002") //Imprime Texto           
		MSCBSAY(4,65,"Data Producao","R","1","001,002") //Imprime Texto
		MSCBSAY(4,33,DTOC(dDataBase),"R","2","001,001") //Imprime Texto
		//***************************************Fim da etiqueta 1 quando padrão outro*************************************************  
		//**************************************Inicio da etiqueta 2 quando padrão outro************************************************
		MSCBSAY(50,65,AllTrim(SB1->B1_COD),"R","2","001,002") //Imprime Código
		MSCBSAY(47,65,cDesc1,"R","2","001,001") //Imprime Descrição
		MSCBSAY(44,65,cDesc2,"R","2","001,001") //Imprime Descrição
		MSCBSAY(41,65,cDesc3,"R","2","001,001") //Imprime Descrição
		MSCBSAY(37,65,"Qtd: "+StrZero(Val(mv_par03),5)+" "+cUM,"R","1","001,002") //Imprime Texto           
		MSCBSAY(34,65,"Data Producao","R","1","001,002") //Imprime Texto
		MSCBSAY(34,33,DTOC(dDataBase),"R","2","001,001") //Imprime Texto
		//***************************************Fim da etiqueta 2 quando padrão outro************************************************* 
		//**************************************Inicio da etiqueta 3 quando padrão outro************************************************
		MSCBSAY(80,65,AllTrim(SB1->B1_COD),"R","2","001,002") //Imprime Código
		MSCBSAY(77,65,cDesc1,"R","2","001,001") //Imprime Descrição
		MSCBSAY(74,65,cDesc2,"R","2","001,001") //Imprime Descrição
		MSCBSAY(71,65,cDesc3,"R","2","001,001") //Imprime Descrição
		MSCBSAY(67,65,"Qtd: "+StrZero(Val(mv_par03),5)+" "+cUM,"R","1","001,002") //Imprime Texto           
		MSCBSAY(64,65,"Data Producao","R","1","001,002") //Imprime Texto
		MSCBSAY(64,33,DTOC(dDataBase),"R","2","001,001") //Imprime Texto
  		//***************************************Fim da etiqueta 3 quando padrão outro*************************************************          
	Endif                                                                                           
	//******************************************** FIM ETIQUETA ***********************************************************

//**************************************************   ZEBRA  - Z105S-6 ********************************************************
Else 

//************************************************** CLIENTE SABO ******************************************************
	If mv_par09 = '34769' 
 		If mv_par04 == 5 // Etiqueta 03 idiomas
			MSCBSAY(15,02,"Suitable for","N","B","001,002") //Imprime Texto                                             
			MSCBSAY(38,02,"Loc.","N","B","001,002") //Imprime Localização Física (Adicionado por Adriano)
			MSCBSAY(60,02,"F.O. Number","N","B","001,002") //Imprime Texto
			MSCBSAY(45,02,cLoc,"N","C","001,001") //Imprime Ordem de Produção (Adicionado por Adriano)
			MSCBSAY(79,02,mv_par02,"N","C","001,001") //Imprime Ordem de Produção
			MSCBSAY(15,07,cDesc1,"N","C","001,001") //Imprime descricao
			MSCBSAY(15,11,cDesc2,"N","C","001,001") //Imprime descricao
			MSCBSAY(15,15,cDesc3,"N","C","001,001") //Imprime descricao
			MSCBSAY(15,19,cDesc5,"N","C","001,001") //Imprime descricao
			//MSCBSAY(12,23,cDesc6,"N","C","001,001") //Imprime descricao
			MSCBSAY(15,23,AllTrim(SB1->B1_CODBAR),"N","V","001,001") //Imprime codigo produto
			MSCBSAY(15,36,"Qtd: "+StrZero(Val(mv_par03),5)+ " " +cUM,"N","D","001,002") //Imprime Texto
			MSCBSAY(15,40,"Data Producao","N","B","001,002") //Imprime Texto
			MSCBSAY(15,45,DTOC(dDataBase),"N","C","001,001") //Imprime Texto
			MSCBSAYBAR(60,26,AllTrim(SB1->B1_CODBAR),"N","C",15,.F.,.T.,,,2,1.5,.F.) //monta codigo de barras caixa	
		endif  
//************************************************** FIM CLIENTE SABO ***************************************************

//************************************************** CLIENTE CYCLE ******************************************************
	ElseIf mv_par09 = '35059' 
	 	If mv_par08 == 1																	//Etiqueta PADRAO NORMAL
			MSCBSAY(05,02,"DESCRIPCION","N","B","001,002")									//Imprime Texto
			MSCBSAY(28,02,"LOC.","N","B","001,002")											//Imprime localização
			MSCBSAY(63,02,"O.F. NUMBER","N","B","001,002")									//Imprime Texto
			MSCBSAY(35,02,cLoc,"N","C","001,001")											//Imprime Localização
			MSCBSAY(82,02,mv_par02,"N","C","001,001")										//Imprime Ordem de Produção
			MSCBSAY(05,06,cDesc1,"N","C","001,001")											//Imprime descricao PT
			MSCBSAY(05,10,cDesc2,"N","C","001,001")											//Imprime descricao ESP
			MSCBSAY(05,14,cDesc3,"N","C","001,001")											//Imprime descricao ING
			MSCBSAY(05,18,cDesc5,"N","C","001,001")											//Imprime APLICAÇÃO
			MSCBSAY(05,20,AllTrim(SB1->B1_CODBAR),"N","V","001,001") 						//Imprime codigo produto
			MSCBSAY(05,33,"QTD: "+StrZero(Val(mv_par03),5)+ " " +cUM,"N","D","001,002")		//Imprime QTDE
			MSCBSAY(05,37,"DT PROD","N","B","001,002")										//Imprime Texto
			MSCBSAY(05,40,DTOC(dDataBase),"N","C","001,001")								//Imprime data producao
			MSCBSAYBAR(40,32,AllTrim(SB1->B1_CODBAR),"N","C",15,.F.,.T.,,,2,1.5,.F.)		//monta codigo de barras caixa
			MSCBSAY(05,45,"IMPORTADO POR","N","B","001,001")								//Imprime Texto	
			MSCBSAY(05,49,"CYCLE DE VENEZUELA C.A.","N","B","001,001")						//Imprime Texto
			MSCBSAY(05,53,"RIF J-30576101-9","N","B","001,001")								//Imprime Texto
			MSCBSAY(60,53,"www.cycle.com.ve","N","B","001,001")								//Imprime Texto
		ElseIf  mv_par08 == 2																//Etiqueta PADRAO NORMAL
	//************************************ ETIQUETA ROTACIONADA **********************************************
	//		*******col-lin
			MSCBSAY(91,53,"DESCRIPCION","I","B","001,002")									//Imprime Texto
			MSCBSAY(76,53,"LOC.","I","B","001,002")											//Imprime localização
			MSCBSAY(30,53,"O.F. NUMBER","I","B","001,002")									//Imprime Texto
			MSCBSAY(64,52,cLoc,"I","C","001,001")											//Imprime LOCALIZAÇÃO
			MSCBSAY(6,52,mv_par02,"I","C","001,001")										//Imprime Ordem de Produção
			MSCBSAY(2,48,cDesc1,"I","C","001,001")											//Imprime descricao PT
			MSCBSAY(2,44,cDesc2,"I","C","001,001")											//Imprime descricao ESP
			MSCBSAY(2,40,cDesc3,"I","C","001,001")											//Imprime descricao ING
			MSCBSAY(2,36,cDesc5,"I","C","001,001")											//Imprime APLICAÇÃO
			MSCBSAY(33,24,AllTrim(SB1->B1_CODBAR),"I","V","001,001")						//Imprime codigo produto
			MSCBSAY(78,21,"QTD: "+StrZero(Val(mv_par03),5)+ " " +cUM,"I","D","001,002")		//Imprime QTDE
			MSCBSAY(85,18,"DT PROD","I","B","001,002")										//Imprime Texto
			MSCBSAY(88,14,DTOC(dDataBase),"I","C","001,001")								//Imprime data producao
			MSCBSAYBAR(10,9,AllTrim(SB1->B1_CODBAR),"I","C",15,.F.,.T.,,,2,1.5,.F.)			//monta codigo de barras caixa
			MSCBSAY(85,10,"IMPORTADO POR","I","B","001,001")								//Imprime Texto	
			MSCBSAY(70,6,"CYCLE DE VENEZUELA C.A.","I","B","001,001")						//Imprime Texto
			MSCBSAY(80,2,"RIF J-30576101-9","I","B","001,001")								//Imprime Texto
			MSCBSAY(26,2,"www.cycle.com.ve","I","B","001,001")								//Imprime Texto		
		endif  
//************************************************ FIM CLIENTE CYCLE **************************************************
	
	Else // ******************* CLIENTE NÃO ESPECIFICADO  *****************************
		If mv_par08 == 1  //- PADRAO NORMAL  
	 		If mv_par04 == 3 // Etiqueta Athena (Italiano)
				MSCBSAY(05,03,"Suitable for","N","B","001,002") //Imprime Texto                                             
				MSCBSAY(28,03,"Loc.","N","B","001,002") //Imprime Localização Física (Adicionado por Adriano)
				MSCBSAY(55,03,"F.O. Number","N","B","001,002") //Imprime Texto
				MSCBSAY(33,03,cLoc,"N","C","001,001") //Imprime Ordem de Produção (Adicionado por Adriano)
				MSCBSAY(73,03,mv_par02,"N","C","001,001") //Imprime Ordem de Produção
				MSCBSAY(05,07,cDesc1,"N","C","001,001") //Imprime descricao
				MSCBSAY(05,11,cDesc2,"N","C","001,001") //Imprime descricao
				MSCBSAY(05,15,cDesc3,"N","C","001,001") //Imprime descricao
				MSCBSAY(05,18,AllTrim(SB1->B1_CODBAR),"N","V","001,002") //Imprime codigo produto
				MSCBSAY(05,30,"Qtd: "+StrZero(Val(mv_par03),5)+ " " +cUM,"N","D","001,002") //Imprime Texto
				MSCBSAY(05,40,"Data Producao","N","B","001,002") //Imprime Texto
				MSCBSAY(05,44,DTOC(dDataBase),"N","C","001,001") //Imprime Texto
				MSCBSAYBAR(32,30,AllTrim(SB1->B1_CODBAR),"N","C",15,.F.,.T.,,,2,1.5,.F.) //monta codigo de barras caixa  
			endif
			If mv_par04 == 4
				MSCBSAY(02,01,"Descricao","N","B","001,002") //Imprime Texto
				MSCBSAY(25,01,"Loc.","N","B","001,002") //Imprime Localização Física (Adicionado por Adriano)
				MSCBSAY(61,01,"Num. O.F.","N","B","001,002") //Imprime Texto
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
				MSCBSAY(02,48,"Data Producao","N","B","001,002") //Imprime Texto
				MSCBSAY(02,52,DTOC(dDataBase),"N","C","001,001") //Imprime Texto
				MSCBSAYBAR(29,45,AllTrim(SB1->B1_CODBAR),"N","C",15,.F.,.T.,,,2,1.5,.F.) //monta codigo de barras caixa 
			endif 
			If mv_par04 == 5
				MSCBSAY(02,01,"Suitable for","N","B","001,002") //Imprime Texto                                             
				MSCBSAY(25,01,"Loc.","N","B","001,002") //Imprime Localização Física (Adicionado por Adriano)
				MSCBSAY(61,01,"F.O. Number","N","B","001,002") //Imprime Texto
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
				MSCBSAY(02,48,"Date Product","N","B","001,002") //Imprime Texto
				MSCBSAY(02,52,DTOC(dDataBase),"N","C","001,001") //Imprime Texto
				MSCBSAYBAR(29,45,AllTrim(SB1->B1_CODBAR),"N","C",15,.F.,.T.,,,2,1.5,.F.) //monta codigo de barras caixa
			Endif	
		Else //************************************* ZEBRA - ROTACIONADO 180 GRAUS ************************************************    
			If mv_par04 == 3 // Etiqueta Athena (Italiano)
				MSCBSAY(76,46,"Suitable for","I","B","001,002") //Imprime Texto                                             
				MSCBSAY(63,46,"Loc.","I","B","001,002") //Imprime Localização Física (Adicionado por Adriano)
				MSCBSAY(28,46,"F.O. Number","I","B","001,002") //Imprime Texto
				MSCBSAY(58,46,cLoc,"I","C","001,001") //Imprime Ordem de Produção (Adicionado por Adriano)
				MSCBSAY(05,46,mv_par02,"I","C","001,001") //Imprime Ordem de Produção
				MSCBSAY(04,42,cDesc1,"I","C","001,001") //Imprime descricao
				MSCBSAY(04,38,cDesc2,"I","C","001,001") //Imprime descricao
				MSCBSAY(04,34,cDesc3,"I","C","001,001") //Imprime descricao
				MSCBSAY(25,20,AllTrim(SB1->B1_CODBAR),"I","V","001,002") //Imprime codigo produto
				MSCBSAY(85,17,"Qtd: ","I","D","001,002") //Imprime Texto
				MSCBSAY(68,17,StrZero(Val(mv_par03),5)+ " " +cUM,"I","D","001,002") //Imprime Texto
				MSCBSAY(74,09,"Data Producao","I","B","001,002") //Imprime Texto
				MSCBSAY(77,04,DTOC(dDataBase),"I","C","001,001") //Imprime Texto
				MSCBSAYBAR(08,06,AllTrim(SB1->B1_CODBAR),"I","C",15,.F.,.T.,,,2,1.5,.F.) //monta codigo de barras caixa  
			Else
				If mv_par04 <> 3
					MSCBSAY(93,50,"Descricao","I","B","001,002") //Imprime Texto
   					MSCBSAY(75,50,"Loc.","I","B","001,002") //Imprime Localização Física (Adicionado por Adriano)
					MSCBSAY(33,50,"Num. O.F.","I","B","001,002") //Imprime Texto
				Else
					MSCBSAY(93,50,"Suitable for","I","B","001,002") //Imprime Texto                                             
					MSCBSAY(75,50,"Loc.","I","B","001,002") //Imprime Localização Física (Adicionado por Adriano)
					MSCBSAY(33,50,"F.O. Number","I","B","001,002") //Imprime Texto
				Endif
				MSCBSAY(50,50,cLoc,"I","C","001,001") //Imprime Ordem de Produção (Adicionado por Adriano)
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
				MSCBSAYBAR(38,00,AllTrim(SB1->B1_CODBAR),"I","C",15,.F.,.T.,,,2,1.5,.F.) //monta codigo de barras caixa  
				//(23=posição inicial, 31 = n da linha, 15 = altura das barras, 2 = largura das barras)
			EndIf
		EndIf
	EndIf
EndIf
cResult := MSCBEND()
MemoWrit('VED50B',cResult)

Return

/*/
/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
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
aAdd(aRegs,{cPerg,"05","Nr. Etiquetas"	,"","","mv_ch5","N",04,0,0,"G","","mv_par05",""           ,"","","","",""            ,"","","","",""        ,"","","","",""         ,"","","","","","","","",""   })
aAdd(aRegs,{cPerg,"06","Modelo Etiq. "	,"","","mv_ch6","N",01,0,0,"C","","mv_par06","1 Coluna"   ,"","","","","2 Coluna"    ,"","","","","Oregon"    ,"","","","","SAYTO"         ,"","","","","","","","",""   })
aAdd(aRegs,{cPerg,"07","Impressora "	,"","","mv_ch7","N",01,0,0,"C","","mv_par07","Prestige 400","","","","","Zebra 112pax3 LH","","","","",""        ,"","","","",""        ,"","","","","","","","",""    })
aAdd(aRegs,{cPerg,"08","Rotação "	,"","","mv_ch8","N",01,0,0,"C","","mv_par08","Normal","","","","","Rotacionado","","","","",""        ,"","","","",""        ,"","","","","","","","",""    })
aAdd(aRegs,{cPerg,"09","Cliente"	,"","","mv_ch9","N",01,0,0,"C","","mv_par09","","","","","","","","","","",""        ,"","","","",""        ,"","","","","","","","",""    })
aAdd(aRegs,{cPerg,"10","Loja Cli. "	,"","","mv_cha","N",01,0,0,"C","","mv_par10","","","","","","","","","","",""        ,"","","","",""        ,"","","","","","","","",""    })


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
