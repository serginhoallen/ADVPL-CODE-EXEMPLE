#Include "Protheus.ch"
#Define CRLF ( chr(13)+chr(10) )

//Qtde de Caracters para Quebra de linha
#Define P_nTamLi90 90
#Define P_nTamLi80 80
#Define P_nTamLi70 70
#Define P_nTamLi60 60
#Define P_nTamLi50 50
#Define P_nTamLi40 45
#Define P_nTamLi30 30
#Define P_nTamLi20 20
#Define P_nTamLi10 10
#Define P_nTamLi05 5

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Original  ³ SRER020  ³ Autor ³ Jeferson dambros      ³ Data ³Outubro/10³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Fonte     ³ CPZR010  ³ Autor ³ Expedito Mendonca Jr  ³ Data ³ Nov/2015 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Impressao das etiquetas                   			  	  ³±±
±±³			 ³ 															  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ SEM PARAMETROS                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Especifico SR Engenharia					                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ Motivo da Alteracao                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³                                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function CPZR010()

Local aArea    := GetArea()

Private oPrt
Private nLin
Private nlinBox
Private nLinPlus := 50 //Variaveis auxiliares para adaptar
Private nColPlus := 50 //a margem esquerda a impressora


oFont9   := TFont():New("Courier New", 09, 09,.T.,.F., 5,.T., 5, .T., .F.)
oFont9n  := TFont():New("Courier New", 09, 09,.T.,.T., 5,.T., 5, .T., .F.)
oFont12  := TFont():New("Courier New", 09, 12,.T.,.F., 5,.T., 5, .T., .F.)
oFont12n := TFont():New("Courier New", 09, 12,.T.,.T., 5,.T., 5, .T., .F.)
oFont14	 := TFont():New("Courier New", 09, 14,.T.,.F., 5,.T., 5, .T., .F.)
oFont14n := TFont():New("Courier New", 09, 14,.T.,.T., 5,.T., 5, .T., .F.)
oFont16n := TFont():New("Courier New", 09, 16,.T.,.T., 5,.T., 5, .T., .F.)
oFont20n := TFont():New("Courier New", 09, 20,.T.,.T., 5,.T., 5, .T., .F.)
oFont24n := TFont():New("Courier New", 09, 24,.T.,.T., 5,.T., 5, .T., .F.)

oFont4An  := TFont():New("Arial", 09, 04,.T.,.T., 5,.T., 5, .T., .F.)
oFont6An  := TFont():New("Arial", 09, 06,.T.,.T., 5,.T., 5, .T., .F.)
oFont8An  := TFont():New("Arial", 09, 08,.T.,.T., 5,.T., 5, .T., .F.)
oFont14An := TFont():New("Arial", 09, 14,.T.,.T., 5,.T., 5, .T., .F.)
oFont16An := TFont():New("Arial", 09, 16,.T.,.T., 5,.T., 5, .T., .F.)

oPrt:= TMSPrinter():New()
oPrt:SetPortrait()


Processa( {|| ImpEtiq() },'Impressao da Etiqueta.', "Aguarde....." )
             
oFont4An:End()
oFont6An:End()
oFont8An:End()
oFont9:End()
oFont9n:End()
oFont12:End()
oFont12n:End()
oFont14:End()
oFont14n:End()
oFont16n:End()
oFont20n:End()
oFont24n:End()

oPrt:End()

RestArea(aArea)

Return ( NIL )


/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ ImpEtiq  ³ Autor ³ Expedito Mendonca Jr  ³ Data ³ Nov/2015 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Programa principal para impressao das etiquetas            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
*/
Static Function ImpEtiq()

Local nA, nB, nC
Local cTexto	:= ""
Local aDados	:= {}
Local aSecao	:= {}
Local cSecao	:= {}
Local aSubSecao	:= {}
Local cQuery	:= ""
Local cSecaoOBS	:= ""

/*ÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³	INICIO DA IMPRESSAO DOS DADOS										 ³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ*/

dbSelectArea("SZ1")
ProcRegua(Reccount())

// Posiciona o cadastro de clientes
dbSelectArea("SA1")
dbSetOrder(1)       // A1_FILIAL+A1_COD+A1_LOJA
dbSeek( xFilial("SA1") + SZ1->Z1_CODCLI + SZ1->Z1_LOJA , .F. )
    
//Impressão do cabeçalho
oPrt:StartPage() //Inicio da Pagina
nLin := 50

// Le os itens da radiografia industrial (SZ2)
dbSelectArea("SZ2")     // Z2_FILIAL+Z2_NOTE+Z2_NUM+Z2_ITEM
dbSetOrder(1)
dbSeek( xFilial("SZ2") + SZ1->Z1_NOTE + SZ1->Z1_NUM , .F. )   
nQtdLinImp := 1			// Quantidade de linhas impressas      
nColImp := 1
Do While SZ2->Z2_FILIAL+SZ2->Z2_NOTE+SZ2->Z2_NUM == xFilial("SZ2") + SZ1->Z1_NOTE + SZ1->Z1_NUM .and. !Eof() 

	If SZ2->Z2_ETIQU == "1"       
	         
		// Pula a pagina       
		If nQtdLinImp > 14  
			oPrt:EndPage()
			oPrt:StartPage() //Inicio da Pagina
			nLin := 50
			nQtdLinImp := 1
		Endif
		
		// Salva a linha inicial
		nLinIni := nLin
		
		// Imprime as linhas da primeira coluna      
		
		// Logotipo
		nLinBox := nLin + 60
		oPrt:Box( nLinPlus + nLin, nColPlus + 0050, nLinPlus + nLinBox, nColPlus + 320 )
		oPrt:SayBitmap( nLinPlus + nLin + 005, nColPlus + 0120, "lgrl"+cEmpAnt+".bmp", 100,050 )	                    
	
		// Obra
		nLin += 60
		nLinBox := nLin + 75
		oPrt:Box( nLinPlus + nLin, nColPlus + 0050, nLinPlus + nlinBox, nColPlus + 320 )
		oPrt:Say( nLinPlus + nLin+5, nColPlus + 0060, "OBRA:", oFont6An )		        		
		oPrt:Say( nLinPlus + nLin+25, nColPlus + 0060,	Substr(SZ1->Z1_OBRA,1,20), oFont6An )
		oPrt:Say( nLinPlus + nLin+45, nColPlus + 0060,	Substr(SZ1->Z1_OBRA,21), oFont6An )		
	               
	    // Material              
		nLin += 75
		nLinBox := nLin + 45
		oPrt:Box( nLinPlus + nLin, nColPlus + 0050, nLinPlus + nlinBox, nColPlus + 320 )
		oPrt:Say( nLinPlus + nLin+5, nColPlus + 0060, "MATERIAL:", oFont6An )		        		
		oPrt:Say( nLinPlus + nLin+25, nColPlus + 0060,	POSICIONE("SZ5",1,XFILIAL("SZ5")+SZ2->Z2_MATER,"Z5_DESCR") , oFont6An )
		        
		// Filme
		nLin += 45
		nLinBox := nLin + 45
		oPrt:Box( nLinPlus + nLin, nColPlus + 0050, nLinPlus + nlinBox, nColPlus + 320 )     
		oPrt:Say( nLinPlus + nLin+5, nColPlus + 0060, "FILME:", oFont6An )		        		
		oPrt:Say( nLinPlus + nLin+5, nColPlus + 00145, SZ2->Z2_NUMFILM , oFont8An )
			
		// Volta para a linha inicial
		nLin := nLinIni   
		
		// Imprime as linhas da segunda coluna	              
		
		// Cliente             		
		nLinBox := nLin + 45
		oPrt:Box( nLinPlus + nLin, nColPlus + 0320, nLinPlus + nlinBox, nColPlus + 900 )
		oPrt:Say( nLinPlus + nLin+5, nColPlus + 0330, "CLIENTE:", oFont6An )		        		
		oPrt:Say( nLinPlus + nLin+25, nColPlus + 0330,	SA1->A1_NOME, oFont6An )
	             
		// Equipamento
		nLin += 45
		nLinBox := nLin + 45
		oPrt:Box( nLinPlus + nLin, nColPlus + 0320, nLinPlus + nlinBox, nColPlus + 900 )
		oPrt:Say( nLinPlus + nLin+5, nColPlus + 0330, "EQUIP:", oFont6An )		        		
		oPrt:Say( nLinPlus + nLin+5, nColPlus + 0400,	SZ2->Z2_PECEQU , oFont8An )
	                  
	    // Diametro   
		nLin += 45
		nLinBox := nLin + 45
		oPrt:Box( nLinPlus + nLin, nColPlus + 0320, nLinPlus + nlinBox, nColPlus + 550 )
		oPrt:Say( nLinPlus + nLin+5, nColPlus + 0330, "DIAM:", oFont6An )		        		
		oPrt:Say( nLinPlus + nLin+5, nColPlus + 0400,	SZ2->Z2_DIAM , oFont8An )	
		
		// Espessura
		oPrt:Box( nLinPlus + nLin, nColPlus + 0550, nLinPlus + nlinBox, nColPlus + 710 ) 
		oPrt:Say( nLinPlus + nLin+5, nColPlus + 0560, "ESP:", oFont6An )		        		
		oPrt:Say( nLinPlus + nLin+5, nColPlus + 0610,	SZ2->Z2_ESPES , oFont8An )		
		   
		// Soldador
		oPrt:Box( nLinPlus + nLin, nColPlus + 0710, nLinPlus + nlinBox + 90, nColPlus + 900 )	
		oPrt:Say( nLinPlus + nLin+5, nColPlus + 0720, "SOLD:", oFont6An )		        		
		oPrt:Say( nLinPlus + nLin+25, nColPlus + 0720,	SZ2->Z2_SOLDA1 , oFont6An )	 
		oPrt:Say( nLinPlus + nLin+45, nColPlus + 0720,	SZ2->Z2_SOLDA2 , oFont6An )				
	    
		// Junta
		nLin += 45
		nLinBox := nLin + 45
		oPrt:Box( nLinPlus + nLin, nColPlus + 0320, nLinPlus + nlinBox, nColPlus + 550 ) 
		oPrt:Say( nLinPlus + nLin+5, nColPlus + 0330, "JUNTA:" , oFont6An )		        		
		oPrt:Say( nLinPlus + nLin+5, nColPlus + 0410,	SZ2->Z2_JUNTA , oFont8An )		
		                  
		// Posicao
		oPrt:Box( nLinPlus + nLin, nColPlus + 0550, nLinPlus + nlinBox, nColPlus + 710 )    
		oPrt:Say( nLinPlus + nLin+5, nColPlus + 0560, "POSICAO:" , oFont6An )		        		
		oPrt:Say( nLinPlus + nLin+25, nColPlus + 0560,	SZ2->Z2_POSIC , oFont6An )		
		                           
		// Local                   
		nLin += 45
		nLinBox := nLin + 45
		oPrt:Box( nLinPlus + nLin, nColPlus + 0320, nLinPlus + nlinBox, nColPlus + 550 )  
		oPrt:Say( nLinPlus + nLin+2, nColPlus + 0330, "LOCAL:" , oFont6An )		        		
		oPrt:Say( nLinPlus + nLin+20, nColPlus + 0330,	SZ1->Z1_MUN , oFont6An )		
		                                                         
		// Data
		oPrt:Box( nLinPlus + nLin, nColPlus + 0550, nLinPlus + nlinBox, nColPlus + 710 )         
		oPrt:Say( nLinPlus + nLin+2, nColPlus + 0560, "DATA:" , oFont6An )		        		
		oPrt:Say( nLinPlus + nLin+20, nColPlus + 0560,	DTOC(SZ1->Z1_DATA) , oFont6An )		
		
		If nColImp == 1
			// Volta para a linha inicial
			nLin := nLinIni
			nColPlus := 980
			nColImp := 2	// Vai imprimir a coluna 2
		Else	   
			nLin += 55
			nColPlus := 50
			nColImp := 1 
			nQtdLinImp++			
		Endif	     
			
	Endif	
		
	dbSkip()
Enddo                                    

// Imprimi o Rodape
oPrt:EndPage()		//Fim da pagina

// Visualiza antes de imprimir
oPrt:Preview()

Return( Nil )
