
#include "rwmake.ch"

User Function VED50F //teste

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED50F บ Autor ณ 			             บ Data ณ  02/02/08   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Impressao de Etiqueta de codigo para identificacao de 	  บฑฑ
ฑฑบ almoxarifado / recebimento.											  บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Sigafat                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Declaracao de variaveis                                                 ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู

Private cPerg  := "VED50F"

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Verifica as perguntas selecionadas                                      ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู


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

If mv_par05 = 1 //ETIQUETA normal
	_cPorta := "LPT2:9600,n,8,1"
	//_cPorta := "LPT2"
ElseIf(mv_par05 = 2) //ETIQUETA duas colunas
	_cPorta := "LPT1:9600,n,8,1"
	//_cPorta := "LPT1"
EndIf

MSCBPRINTER("ARGOX",_cPorta,Nil,) //Seta tipo de impressora	
MSCBCHKSTATUS(.F.)

nCont := 1

While nCont <= MV_PAR10

If mv_par05 = 1 //ETIQUETA 1 COLUNA      
		
	MSCBBEGIN(1,4) //Inicio da Imagem da Etiqueta
	//Buscando dados para impressใo
	DbSelectArea("SB1")
	DbSetOrder(1) 
//Etiqueta Grande Almox

	if DbSeek(xFilial("SB1")+MV_PAR01)		
     //thagor
 			MSCBSAY(93,125,"MATERIAL IDONEO"					,"R","3","002,002")
 			MSCBSAY(88,196,"Fornecedor: " + MV_PAR06			,"R","3","001,002") //Imprime C๓digo 
			MSCBSAY(27,70,"Data: " + dtoc(MV_PAR11)			,"R","3","002,002") //Imprime Data
			MSCBSAY(45,105,"Loc. Fis. " + SB1->B1_LOCFIS		,"R","3","002,002") //Imprime Descri็ใo
			
			
			MSCBSAY(35,196,substr(SB1->B1_DESC,1,50)			,"R","5","001,001") //Imprime Descri็ใo
			MSCBSAY(27,196,substr(SB1->B1_DESC,51,100)		,"R","5","001,001") //Imprime Descri็ใo			
			
			MSCBSAY(52,190,MV_PAR01,						"R","5","004,005") //CODIGO DO PRODUTO
			MSCBSAY(003,70,"Lote:" + MV_PAR08				,"R","5","002,003") //Imprime Descri็ใo							
                                                                   
			MSCBSAYBAR(10,125,AllTrim(mv_par01),			"R","E",10,.F.,.T.,,,4,2,.F.) //monta codigo de barras caixa
			MSCBSAY(003,196,"Qtd: " + MV_PAR07,				"R","5","002,003")
			MSCBSAY(003,125,"Controlador: " + MV_PAR09,		"R","5","001,001") 
		
			
			
			
			
			
	 //		MSCBSAY(90,75,substr(SB1->B1_DESC,1,50)			,"R","5","001,001") //Imprime Descri็ใo
	//		MSCBSAY(90,80,substr(SB1->B1_DESC,51,100)		,"R","5","001,001") //Imprime Descri็ใo			
			
		  //	MSCBSAY(080,075,MV_PAR01,						"R","5","001,002")
		 //	MSCBSAY(080,035,"Lote:" + MV_PAR08				,"R","5","001,002") //Imprime Descri็ใo							

		 //	MSCBSAYBAR(065, 075,AllTrim(mv_par01),			"R","E",12,.F.,.T.,,,4,2,.F.) //monta codigo de barras caixa
		//	MSCBSAY(060,75,"Qtd: " + MV_PAR07,				"R","5","001,001")
		 //  MSCBSAY(060,40,"Controlador: " + MV_PAR09,		"R","5","001,001") //Usuario Almoxorifado responsavel			
	
	
//
//material 1
//	if DbSeek(xFilial("SB1")+MV_PAR01)
//		MSCBSAY(075,197,MV_PAR01,									"R","6","003,003")
//		MSCBSAY(065,197,substr(SB1->B1_DESC,1,70),					"R","3","001,002") 
//		MSCBSAY(055,197,substr(SB1->B1_DESC,71,100),				"R","3","001,002")
//		MSCBSAY(055,110,"Loc.Fis." + MV_PAR02 ,						"R","3","001,002") 		
//		MSCBSAYBAR(055,050,AllTrim(mv_par01),"R","E",12,.F.,.T.,,,4,2,.F.) //monta codigo de barras caixa
//	endif
	
		//material 2
//	if DbSeek(xFilial("SB1")+MV_PAR03)  
//		MSCBSAY(027,197,MV_PAR03,									"R","6","003,003")
//		MSCBSAY(017,197,substr(SB1->B1_DESC,1,70),					"R","3","001,002") 
//		MSCBSAY(007,197,substr(SB1->B1_DESC,71,100),				"R","3","001,002")
//		MSCBSAY(007,110,"Loc.Fis." + MV_PAR04 ,						"R","3","001,002") 		
//		MSCBSAYBAR(007,050,AllTrim(mv_par03),"R","E",12,.F.,.T.,,,4,2,.F.) //monta codigo de barras caixa

	endif
 else 
 //ETIQUETA 2 COLUNAS
 		 				
		MSCBBEGIN(1,4) //Inicio da Imagem da Etiqueta
		
		DbSelectArea("SB1")
		DbSetOrder(1)		
		
		if DbSeek(xFilial("SB1")+MV_PAR01) 		
 			//1ช ETIQUETA
 			MSCBSAY(100,55,"MATERIAL IDONEO"					,"R","4","001,001")
 			MSCBSAY(95,75,"Fornecedor: " + MV_PAR06			,"R","2","001,001") //Imprime C๓digo 
			MSCBSAY(95,40,"Loc. Fis. " + SB1->B1_LOCFIS		,"R","2","001,001") //Imprime Descri็ใo
			
			
			MSCBSAY(90,75,substr(SB1->B1_DESC,1,50)			,"R","2","001,001") //Imprime Descri็ใo
			MSCBSAY(90,80,substr(SB1->B1_DESC,51,100)		,"R","2","001,001") //Imprime Descri็ใo			
			
			MSCBSAY(080,075,MV_PAR01,						"R","3","001,002")
			MSCBSAY(080,035,"Lote:" + MV_PAR08				,"R","2","001,002") //Imprime Descri็ใo							
            MSCBSAY(070,035,"Data: " + dtoc(MV_PAR11)		,"R","2","001,002") //Imprime Data
			MSCBSAYBAR(065, 075,AllTrim(mv_par01),			"R","E",12,.F.,.T.,,,4,2,.F.) //monta codigo de barras caixa
			MSCBSAY(060,75,"Qtd: " + MV_PAR07,				"R","3","001,001")
			MSCBSAY(060,40,"Controlador: " + MV_PAR09,		"R","2","001,001")			
						
			//2ช ETIQUETA
 			MSCBSAY(45,55,"MATERIAL IDONEO"					,"R","4","001,001")
 			MSCBSAY(40,75,"Fornecedor: " + MV_PAR06			,"R","2","001,001") //Imprime C๓digo 
			MSCBSAY(40,40,"Loc. Fis. " + SB1->B1_LOCFIS		,"R","2","001,001") //Imprime Descri็ใo		
			
			MSCBSAY(35,75,substr(SB1->B1_DESC,1,50)			,"R","2","001,001") //Imprime Descri็ใo
			MSCBSAY(35,80,substr(SB1->B1_DESC,51,100)		,"R","2","001,001") //Imprime Descri็ใo			
			
			MSCBSAY(025,075,MV_PAR01,						"R","3","001,002")
			MSCBSAY(025,035,"Lote:" + MV_PAR08				,"R","2","001,002") //Imprime Descri็ใo										
			MSCBSAY(015,035,"Data: " + dtoc(MV_PAR11)		,"R","2","001,002") //Imprime Data
			MSCBSAYBAR(010, 075,AllTrim(mv_par01),			"R","E",12,.F.,.T.,,,4,2,.F.) //monta codigo de barras caixa
			MSCBSAY(005,75,"Qtd: " + MV_PAR07,				"R","3","001,001")
			MSCBSAY(005,40,"Controlador: " + MV_PAR09,		"R","2","001,001")			
        endif   			
Endif                 

cResult := MSCBEND()
MemoWrit('VED50F',cResult)

nCont++

End //while
Return