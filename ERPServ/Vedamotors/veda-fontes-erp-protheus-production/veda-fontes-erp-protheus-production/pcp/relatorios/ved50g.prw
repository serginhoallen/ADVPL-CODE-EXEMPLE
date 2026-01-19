#include "rwmake.ch"

User Function VED50G //teste

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³VED50G º Autor ³ 			             º Data ³  02/02/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Impressao de Etiqueta de codigo para identificacao de 	  º±±
±±º almoxarifado / recebimento.											  º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Sigafat                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Declaracao de variaveis                                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

Private cPerg  := "VED50G"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica as perguntas selecionadas                                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ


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


_cPorta := "LPT1:9600,n,8,1"
MSCBPRINTER("ARGOX",_cPorta,Nil,) //Seta tipo de impressora	
MSCBCHKSTATUS(.F.)

// *** SETANDO PRODUTO PARA O PARAMETRO MV_PAR02
cProduto := ""
DbSelectArea("SC2")
DbSetOrder(1)
if DbSeek(xFilial("SC2")+MV_PAR01)
	cProduto := SC2->C2_PRODUTO
endif
// ********************************************

nCont := 1

While nCont <= MV_PAR03

 				
    	MSCBBEGIN(1,4) //Inicio da Imagem da Etiqueta
		
		DbSelectArea("SB1")
		DbSetOrder(1)		
		
		if DbSeek(xFilial("SB1")+cProduto) 		
 			//1ª ETIQUETA
 			MSCBSAY(98,56,"MATERIAL IDONEO"					,"R","4","001,001")
 			MSCBSAY(94,77,"OP: " + MV_PAR01			,"R","2","001,001") //Imprime Código 
			MSCBSAY(94,40,"Loc. Fis. " + SB1->B1_LOCFIS		,"R","2","001,001") //Imprime Descrição
			
			
			MSCBSAY(90,77,substr(SB1->B1_DESC,1,50)			,"R","2","001,001") //Imprime Descrição
			MSCBSAY(86,77,substr(SB1->B1_DESC,51,100)		,"R","2","001,001") //Imprime Descrição			
			
			MSCBSAY(077,077,cProduto,						"R","3","002,002")
			MSCBSAY(070,022,"QTD:" + MV_PAR02				,"R","4","001,001") //Imprime Descrição
			MSCBSAY(064,022,DTOC(dDataBase)					,"R","4","001,001") //Imprime Texto							

			MSCBSAYBAR(062, 077,AllTrim(cProduto),			"R","E",12,.F.,.T.,,,4,2,.F.) //monta codigo de barras caixa
			MSCBSAY(057,77,"( )__________ ( )__________ ( )__________ ( )__________","R","2","001,001")
						
			//2ª ETIQUETA
 			MSCBSAY(45,56,"MATERIAL IDONEO"					,"R","4","001,001")
 			MSCBSAY(41,77,"OP: " + MV_PAR01			,"R","2","001,001") //Imprime Código 
			MSCBSAY(41,40,"Loc. Fis. " + SB1->B1_LOCFIS		,"R","2","001,001") //Imprime Descrição		
			
			MSCBSAY(37,77,substr(SB1->B1_DESC,1,50)			,"R","2","001,001") //Imprime Descrição
			MSCBSAY(33,77,substr(SB1->B1_DESC,51,100)		,"R","2","001,001") //Imprime Descrição			
			
			MSCBSAY(024,077,cProduto,						"R","3","002,002")
			MSCBSAY(017,022,"QTD:" + MV_PAR02				,"R","4","001,001") //Imprime Descrição
			MSCBSAY(011,022,DTOC(dDataBase)					,"R","4","001,001") //Imprime Texto											
			
			MSCBSAYBAR(009, 075,AllTrim(cProduto),			"R","E",12,.F.,.T.,,,4,2,.F.) //monta codigo de barras caixa
			MSCBSAY(004,77,"( )__________ ( )__________ ( )__________ ( )__________","R","2","001,001")
        endif   			


cResult := MSCBEND()
MemoWrit('VED50G',cResult)

nCont++

End //while

Return