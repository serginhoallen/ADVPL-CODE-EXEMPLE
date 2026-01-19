#include "rwmake.ch"

User Function VED50E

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

Local cCliente	 := Space(6)
Local cLoja   	 := Space(2)
Local cTransp 	 := Space(6)
Local cNome 	 := Space(60)
Local cEnd		 := Space(37)
Local cBairro	 := Space(30)
Local cMun     	 := Space(30)
Local cEst     	 := Space(2)
Local cCep		 := Space(8)
Local cTel		 := Space(15)
Local cNomeTrans := Space(50)

Local cDesc1 := Space(30)
Local cDesc2 := Space(30)
Local cDesc3 := Space(30)
Local cDesc4 := Space(30)
Local cDesc5 := Space(30)
Local cDesc6 := Space(30)


Local cUM     := Space(2)
Local cLoc     := Space(15) 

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
If mv_par07 = 1
	MSCBPRINTER("ALLEGRO",_cPorta,Nil,) //Seta tipo de impressora
EndIf
If mv_par07 = 2
	MSCBPRINTER("Z105S-6",_cPorta,Nil,) //Seta tipo de impressora
EndIf
If mv_par07 = 3
	MSCBPRINTER("ALLEGRO",_cPorta,Nil,) //Seta tipo de impressora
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
		cLoc		:= SubStr(SB1->B1_LOCFIS,1,15)  
	

	cDesc1 := ALLTRIM(cDesc1)+space(44-len(alltrim(cDesc1)))+"."
	cDesc2 := ALLTRIM(cDesc2)+space(44-len(alltrim(cDesc2)))+"."
	cDesc3 := ALLTRIM(cDesc3)+space(44-len(alltrim(cDesc3)))+"."
Endif
/*****************************************/   
/* Adicionado por Adriano para Inclusáo FILTRO*/
If mv_par06 == 5
		cDesc1 := SubStr(SB1->B1_APLIC,1,20)
		cDesc2 := SubStr(SB1->B1_APLIC,21,40)
		cDesc3 := SubStr(SB1->B1_APLIC,41,60)
		cLoc		:= SubStr(SB1->B1_LOCFIS,1,15)  
	

	cDesc1 := ALLTRIM(cDesc1)+space(20-len(alltrim(cDesc1)))+"."
	cDesc2 := ALLTRIM(cDesc2)+space(20-len(alltrim(cDesc2)))+"."
	cDesc3 := ALLTRIM(cDesc3)+space(20-len(alltrim(cDesc3)))+"."
Endif
/*****************************************/
if mv_par07 == 3 //****** ARGOX

//**argox
dbSelectArea("SC5")
dbSetOrder(1)
dbGoTop()
If dbSeek(xFilial("SC5")+mv_par11,.T.)
	cCliente := SC5->C5_CLIENTE  
	cLoja	 := SC5->C5_LOJACLI 
	cTransp	 := SC5->C5_TRANSP
Endif
  If mv_par06 == 1 //Modelo de Etiqueta = Normal
	dbSelectArea("SA1")
	dbSetOrder(1)
	dbGoTop()
		If dbSeek(xFilial("SA1")+cCliente+cLoja,.T.)
	   		cNome  := SubStr(SA1->A1_NOME,1,60)
			//Endereço
			If SA1->A1_ENDENT = '' 
	   			cEnd   := SubStr(SA1->A1_END,1,37)  
			else
				cEnd   := SubStr(SA1->A1_ENDENT,1,37)
	   		endif 
	   		//Bairro
	   		If SA1->A1_BAIRENT = '' 
	   			cBairro   := SubStr(SA1->A1_BAIRRO,1,30)  
			else
				cBairro   := SubStr(SA1->A1_BAIRENT,1,30)
	   		endif   
	   		// Municipio
	   		If SA1->A1_MUNENT = '' 
	   			cMun   := SubStr(SA1->A1_MUN,1,30)  
			else
				cMun   := SubStr(SA1->A1_MUNENT,1,30)
	   		endif   
	   		// Estado
	   		If SA1->A1_ESTENT = '' 
	   			cEst   := SubStr(SA1->A1_EST,1,2)  
			else
				cEst   := SubStr(SA1->A1_ESTENT,1,2)
	   		endif 
	   		// CEP
	   		If SA1->A1_CEPENT = '' 
	   			cCep   := SubStr(SA1->A1_CEP,1,5) + "-" +  SubStr(SA1->A1_CEP,6,3)
			else
				cCep   := SubStr(SA1->A1_CEPENT,1,5) + "-" +  SubStr(SA1->A1_CEPENT,6,3)
	   		endif
	   		// TEL
	   		If SA1->A1_TELENT = '' 
	   			cTel   := SubStr(SA1->A1_TEL,1,15)  
			else
				cTel   := SubStr(SA1->A1_TELENT,1,15)
	   		endif
	    Endif
	dbSelectArea("SA4")
	dbSetOrder(1)
	dbGoTop()
		If dbSeek(xFilial("SA4")+cTransp,.T.)
	   		cNomeTrans  := SubStr(SA4->A4_NOME,1,50)
		Endif		
	
	cNome 		:= ALLTRIM(cNome)+space(60-len(alltrim(cNome)))+"."
	cEnd 		:= ALLTRIM(cEnd)+space(37-len(alltrim(cEnd)))+"."
	cBairro 	:= ALLTRIM(cBairro)+space(30-len(alltrim(cBairro)))+"." 
	cMun   		:= ALLTRIM(cMun)+space(30-len(alltrim(cMun)))+"."
	cEst   		:= ALLTRIM(cEst)+space(2-len(alltrim(cEst)))+"."
	cCep   		:= ALLTRIM(cCep)+space(8-len(alltrim(cCep)))+"."
	cTel 		:= ALLTRIM(cTel)+space(15-len(alltrim(cTel)))+"."
	cNomeTrans 	:= ALLTRIM(cNomeTrans)+space(50-len(alltrim(cNomeTrans)))+"."
  Endif


	If mv_par06 == 1 //INICIO ETIQUETA Normal
			If mv_par04 == 4
				MSCBSAY(120,99,"VEDAMOTORS IND. E COM. DE JUNTAS LTDA",	"R","3","001,002") 
				MSCBSAY(100,99,"Destinatario:",							"R","1","001,002")
				MSCBSAY(090,99,cNome,									"R","3","001,002") 
	   			MSCBSAY(080,99,"Endereço: "+" "+cEnd,					"R","1","001,002")
	   			MSCBSAY(070,99,"Bairro: "+" "+cBairro,					"R","1","001,002") 
	   			MSCBSAY(060,99,"Cidade: "+" "+cMun,						"R","1","001,002") 
	   			MSCBSAY(050,99,"CEP: "+" "+cCep,						"R","2","001,002") 
	   			MSCBSAY(040,99,"Fone: "+" "+cTel,						"R","1","001,002") 
	   			MSCBSAY(030,99,"Transportadora: "+" "+cTransp,			"R","1","001,002") 
	   			MSCBSAY(020,99,cNomeTrans,								"R","3","001,002")  
	   			MSCBSAYBAR(05,50,AllTrim(mv_par11),"R","E",12,.F.,.T.,,,3,2,.F.) //monta codigo de barras caixa     			
	   			MSCBSAY(05,99,(mv_par11),"R","3","001,002")     				   			   	   			  
			Else
				MSCBSAY(04,50,"VEDAMOTORS","R","3","001,002") 
				MSCBSAY(15,50,"Addressee","R","1","001,002")
				MSCBSAY(20,50,cNome,"R","3","001,001") 
	   			MSCBSAY(47,50,"Address: "+" "+cEnd,"R","1","001,002")
	   			//MSCBSAY(50,50,"Bairro: "+" "+cBairro,"N","1","001,002") 
	   			MSCBSAY(53,50,"City: "+" "+cMun,"R","1","001,002") 
	   			MSCBSAY(56,50,"ZIP Code: "+" "+cCep,"R","1","001,002") 
	   			MSCBSAY(59,50,"Phone: "+" "+cTel,"R","1","001,002") 
	   			MSCBSAY(62,50,"hauler: "+" "+cTransp,"R","1","001,002") 
	   			MSCBSAY(65,50,cNomeTrans,"R","3","001,002")  
	   			MSCBSAYBAR(20,01,AllTrim(mv_par11),"R","E",12,.F.,.T.,,,3,2,.F.) //monta codigo de barras caixa  
	   			MSCBSAY(80,50,(mv_par11),"R","3","001,002")      
	
			Endif
    Endif


//**argox

else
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
		MSCBSAY(40,05,"Vedamotors","N","2","001,002") //Imprime Texto
		MSCBSAY(04,11,"Qtd: "+StrZero(Val(mv_par03),5)+" "+cUM,"N","1","001,002") //Imprime Texto
		If mv_par04 <> 4
			MSCBSAY(04,05,"Date Product","N","1","001,002") //Imprime Texto
		Else
			MSCBSAY(04,05,"Data Producao","N","1","001,002") //Imprime Texto
		Endif
		MSCBSAY(04,01,DTOC(dDataBase),"N","2","001,001") //Imprime Texto
		MSCBSAYBAR(20,01,AllTrim(SB1->B1_CODBAR),"N","E",12,.F.,.T.,,,3,2,.F.) //monta codigo de barras caixa
		
	Else 
		If mv_par06 == 2
		
		//um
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
			MSCBSAY(70,30,"Vedamotors","R","2","001,002") //Imprime Texto
			MSCBSAY(64,76,"Qtd: "+StrZero(Val(mv_par03),5)+" "+cUM,"R","1","001,002") //Imprime Texto
			If mv_par04 <> 4
				MSCBSAY(60,76,"Date Product","R","1","001,002") //Imprime Texto
			Else
				MSCBSAY(60,76,"Data Producao","R","1","001,002") //Imprime Texto
			Endif
			MSCBSAY(55,76,DTOC(dDataBase),"R","2","001,001") //Imprime Texto
			MSCBSAYBAR(55,57,AllTrim(SB1->B1_CODBAR),"R","E",12,.F.,.T.,,,3,2,.F.) //monta codigo de barras caixa
		Endif		                                                                     
		//********************* fim etiqueta 3 idiomas
			//dois            ]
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
			MSCBSAY(19,20,"Vedamotors","R","2","001,002") //Imprime Texto			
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
				MSCBSAY(16,30,"Vedamotors","R","2","001,002") //Imprime Texto			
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
//		EndIf
	Else
	  if mv_par06 == 3   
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
    Else           
	    if mv_par06 == 4   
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
//**************************************Inicio da etiqueta 1 quando padrão filtro************************************************
		MSCBSAY(31,40,AllTrim(SB1->B1_COD),"R","2","001,002") //Imprime Código 
		MSCBSAY(27,40,cDesc1,"R","2","001,001") //Imprime Descrição
		MSCBSAY(24,40,cDesc2,"R","2","001,001") //Imprime Descrição 
		MSCBSAY(20,40,"Num.O.F.","R","1","001,002") //Imprime Texto            (era 39,40)     
		MSCBSAY(20,29,mv_par02,"R","2","001,001") //Imprime Ordem de Produção
		MSCBSAY(20,17,cLoc,"R","2","001,001") //Imprime Ordem de Produção (Adicionado por Adriano)  
		MSCBSAY(17,40,"Qtd: "+StrZero(Val(mv_par03),5)+" "+cUM,"R","1","001,002") //Imprime Texto           
		MSCBSAY(14,40,"Data Producao","R","1","001,002") //Imprime Texto
		MSCBSAY(14,20,DTOC(dDataBase),"R","2","001,001") //Imprime Texto    
		MSCBSAYBAR(04,40,AllTrim(SB1->B1_CODBAR),"R","E",8,.F.,.T.,,,3,2,.F.) //monta codigo de barras caixa   
//***************************************Fim da etiqueta 1 quando padrão filtro*************************************************  
//**************************************Inicio da etiqueta 2 quando padrão outro************************************************
		MSCBSAY(64,40,AllTrim(SB1->B1_COD),"R","2","001,002") //Imprime Código  
		MSCBSAY(61,40,cDesc1,"R","2","001,001") //Imprime Descrição
		MSCBSAY(58,40,cDesc2,"R","2","001,001") //Imprime Descrição      
		MSCBSAY(54,40,"Num.O.F.","R","1","001,002") //Imprime Texto            (era 39,40)     
		MSCBSAY(54,29,mv_par02,"R","2","001,001") //Imprime Ordem de Produção     
		MSCBSAY(54,17,cLoc,"R","2","001,001") //Imprime Ordem de Produção (Adicionado por Adriano)
		MSCBSAY(51,40,"Qtd: "+StrZero(Val(mv_par03),5)+" "+cUM,"R","1","001,002") //Imprime Texto           
		MSCBSAY(48,40,"Data Producao","R","1","001,002") //Imprime Texto
		MSCBSAY(48,20,DTOC(dDataBase),"R","2","001,001") //Imprime Texto    
		MSCBSAYBAR(38,40,AllTrim(SB1->B1_CODBAR),"R","E",8,.F.,.T.,,,3,2,.F.) //monta codigo de barras caixa 
//***************************************Fim da etiqueta 2 quando padrão filtro************************************************* 
//**************************************Inicio da etiqueta 3 quando padrão outro************************************************
		MSCBSAY(98,40,AllTrim(SB1->B1_COD),"R","2","001,002") //Imprime Código 
		MSCBSAY(95,40,cDesc1,"R","2","001,001") //Imprime Descrição
		MSCBSAY(92,40,cDesc2,"R","2","001,001") //Imprime Descrição
		MSCBSAY(89,40,"Num.O.F.","R","1","001,002") //Imprime Texto                
		MSCBSAY(89,29,mv_par02,"R","2","001,001") //Imprime Ordem de Produção 
		MSCBSAY(89,17,cLoc,"R","2","001,001") //Imprime Ordem de Produção (Adicionado por Adriano)
		MSCBSAY(85,40,"Qtd: "+StrZero(Val(mv_par03),5)+" "+cUM,"R","1","001,002") //Imprime Texto           
		MSCBSAY(82,40,"Data Producao","R","1","001,002") //Imprime Texto
		MSCBSAY(82,20,DTOC(dDataBase),"R","2","001,001") //Imprime Texto  
		MSCBSAYBAR(72,40,AllTrim(SB1->B1_CODBAR),"R","E",8,.F.,.T.,,,3,2,.F.) //monta codigo de barras caixa 
//***************************************Fim da etiqueta 3 quando padrão outro*************************************************          
					Endif                                                                                           
    	         Endif
         Endif 
	Endif //FIM ETIQUETA
Else  // ZEBRA  - Z105S-6  - PADRAO NORMAL        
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
ENDIF //ARGOX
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