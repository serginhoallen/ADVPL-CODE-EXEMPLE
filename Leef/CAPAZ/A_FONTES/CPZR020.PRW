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
±±³Fonte     ³ CPZR020  ³ Autor ³ Carlos Rodrigo Borba  ³ Data ³ Dez/2015 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Impressao das capas                      			  	  ³±±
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
User Function CPZR020()

Local aArea    := GetArea()

Private oPrt
Private nLin
Private nlinBox
Private nLinPlus := 00 //Variaveis auxiliares para adaptar
Private nColPlus := 670 //a margem esquerda a impressora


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


Processa( {|| ImpCapa() },'Impressao da Capa.', "Aguarde....." )
             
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
±±³Fun‡„o    ³ ImpEtiq  ³ Autor ³ Carlos Rodrigo Borba  ³ Data ³ Dez/2015 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Programa principal para impressao das capas                ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
*/
Static Function ImpCapa()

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
    
// Le os itens da radiografia industrial (SZ2)
dbSelectArea("SZ2")     // Z2_FILIAL+Z2_NOTE+Z2_NUM+Z2_ITEM
dbSetOrder(1)
dbSeek( xFilial("SZ2") + SZ1->Z1_NOTE + SZ1->Z1_NUM , .F. )
Do While SZ2->Z2_FILIAL+SZ2->Z2_NOTE+SZ2->Z2_NUM == xFilial("SZ2") + SZ1->Z1_NOTE + SZ1->Z1_NUM .and. !Eof()
  
	If SZ2->Z2_CAPA == "1"                   
	
		//Impressão do cabeçalho
		oPrt:StartPage() //Inicio da Pagina
		nLin := 10
							
		// Salva a linha inicial
		nLinIni := nLin
		
		// Imprime as linhas da primeira coluna      
		
		// Logotipo
		nLinBox := nLin + 200
		oPrt:Box( nLinPlus + nLin, nColPlus + 0050, nLinPlus + nlinBox, nColPlus + 700 )
		oPrt:SayBitmap( nLinPlus + nLin + 020, nColPlus + 0230, "lgrl"+cEmpAnt+".bmp", 300,150 )
	                  
		// Cliente
		nLin += 200
		nLinBox := nLin + 100
		oPrt:Box( nLinPlus + nLin, nColPlus + 0050, nLinPlus + nlinBox, nColPlus + 1000 )
		oPrt:Say( nLinPlus + nLin+5, nColPlus + 0060, "Cliente:", oFont8An )		        		
		oPrt:Say( nLinPlus + nLin+45, nColPlus + 0060,	SA1->A1_NOME, oFont8An ) 
	
		//Equipamento   
		nLin += 200
		nLinBox := nLin + 100
		oPrt:Box( nLinPlus + nLin, nColPlus + 050, nLinPlus + nlinBox, nColPlus + 1000 )
		oPrt:Say( nLinPlus + nLin+5, nColPlus + 060, "Equip.:", oFont8An )		        		
		oPrt:Say( nLinPlus + nLin+45, nColPlus + 060,	SZ2->Z2_PECEQU , oFont8An )
			                                    
		// Material              
		nLin += 200
		nLinBox := nLin + 100
		oPrt:Box( nLinPlus + nLin, nColPlus + 0050, nLinPlus + nlinBox, nColPlus + 400 )
		oPrt:Say( nLinPlus + nLin+5, nColPlus + 0060, "Material:", oFont8An )		        		
		oPrt:Say( nLinPlus + nLin+45, nColPlus + 0060,	POSICIONE("SZ5",1,XFILIAL("SZ5")+SZ2->Z2_MATER,"Z5_DESCR") , oFont8An )
			        
		// Filme
		nLin += 100
		nLinBox := nLin + 100
		oPrt:Box( nLinPlus + nLin, nColPlus + 0400, nLinPlus + nlinBox, nColPlus + 600 )     
		oPrt:Say( nLinPlus + nLin+5, nColPlus + 0410, "Filme:", oFont8An )		        		
		oPrt:Say( nLinPlus + nLin+45, nColPlus + 0410, SZ2->Z2_NUMFILM , oFont8An )
		  
		// Processo de Soldagem
		nLin += 100
		nLinBox := nLin + 100
		oPrt:Box( nLinPlus + nLin, nColPlus + 050, nLinPlus + nlinBox, nColPlus + 400 )     
		oPrt:Say( nLinPlus + nLin+5, nColPlus + 060, "Process. Sold.:", oFont8An )		        		
		oPrt:Say( nLinPlus + nLin+45, nColPlus + 060, SZ2->Z2_DESCSOL , oFont8An )
		
		// Tech Radiologia
		nLin += 100
		nLinBox := nLin + 150
		oPrt:Box( nLinPlus + nLin, nColPlus + 050, nLinPlus + nlinBox, nColPlus + 400 )     
		oPrt:Say( nLinPlus + nLin+5, nColPlus + 060, "Tech. Radiog.:", oFont8An )		        		
		oPrt:Say( nLinPlus + nLin+65, nColPlus + 060, SZ2->Z2_DESCTEC , oFont8An )
		 
		// Descontinuidade
		nLin += 150
		nLinBox := nLin + 100
		oPrt:Box( nLinPlus + nLin, nColPlus + 050, nLinPlus + nlinBox, nColPlus + 1000 )
		oPrt:Say( nLinPlus + nLin+25, nColPlus + 0400, "DESCONTINUIDADE", oFont8An )		        		
		
	   // Descricao Descontinuidade 1
		nLin += 100
		nLinBox := nLin + 200
		oPrt:Box( nLinPlus + nLin, nColPlus + 050, nLinPlus + nlinBox, nColPlus + 500 )     
		oPrt:Say( nLinPlus + nLin+5, nColPlus + 060, "(  ) Trinca Logitudinal", oFont8An )		        		
		oPrt:Say( nLinPlus + nLin+35, nColPlus + 060, "(  ) Trinca Transversal", oFont8An )
		oPrt:Say( nLinPlus + nLin+65, nColPlus + 060, "(  ) Falta de Fusão", oFont8An )
		oPrt:Say( nLinPlus + nLin+95, nColPlus + 060, "(  ) Falta de Penetração", oFont8An )
		oPrt:Say( nLinPlus + nLin+125, nColPlus + 060, "(  ) Excesso de Penetração", oFont8An )
		oPrt:Say( nLinPlus + nLin+155, nColPlus + 060, "(  ) Porosidade", oFont8An )
		
		// Descricao Descontinuidade 2
		nLinBox := nLin + 200
		oPrt:Box( nLinPlus + nLin, nColPlus + 500, nLinPlus + nlinBox, nColPlus + 1000 )     
		oPrt:Say( nLinPlus + nLin+5, nColPlus + 510, "(  ) Inclusão de Escória", oFont8An )		        		
		oPrt:Say( nLinPlus + nLin+35, nColPlus + 510, "(  ) Inclusão Metálica", oFont8An )
		oPrt:Say( nLinPlus + nLin+65, nColPlus + 510, "(  ) Concavidade Interna", oFont8An )
		oPrt:Say( nLinPlus + nLin+95, nColPlus + 510, "(  ) Cavidade Alongada", oFont8An )
		oPrt:Say( nLinPlus + nLin+125, nColPlus + 510, "(  ) Mordedura Interna", oFont8An )
		oPrt:Say( nLinPlus + nLin+155, nColPlus + 510, "(  ) Mordedura Externa", oFont8An )
		
		// Observacao
		nLin += 200
		nLinBox := nLin + 100
		oPrt:Box( nLinPlus + nLin, nColPlus + 050, nLinPlus + nlinBox, nColPlus + 1000 )
		oPrt:Say( nLinPlus + nLin+15, nColPlus + 060, "OBS", oFont8An )
		oPrt:Say( nLinPlus + nLin+45, nColPlus + 060, SZ1->Z1_OBS , oFont8An )
		
		// Resultado
		nLin += 100
		nLinBox := nLin + 100
		oPrt:Box( nLinPlus + nLin, nColPlus + 050, nLinPlus + nlinBox, nColPlus + 1000 )
		oPrt:Say( nLinPlus + nLin+5, nColPlus + 0440, "RESULTADO", oFont8An )
		oPrt:Say( nLinPlus + nLin+45, nColPlus + 200, "(  ) Aprovado", oFont8An )		        		
		oPrt:Say( nLinPlus + nLin+45, nColPlus + 750, "(  ) Reprovado", oFont8An )
		
		// Assinatura Inspetor
		nLin += 100
		nLinBox := nLin + 150
		oPrt:Box( nLinPlus + nLin, nColPlus + 050, nLinPlus + nlinBox, nColPlus + 500 )
		oPrt:Say( nLinPlus + nLin+105, nColPlus + 0170, "Assinatura Inspetor", oFont8An )
		
		// Assinatura Operador
	    nLinBox := nLin + 150
		oPrt:Box( nLinPlus + nLin, nColPlus + 0500, nLinPlus + nlinBox, nColPlus + 1000 )
		oPrt:Say( nLinPlus + nLin+105, nColPlus + 0630, "Assinatura Operador", oFont8An )
					
		// Volta para a linha inicial
		nLin := nLinIni   
		
		// Imprime as linhas da segunda coluna	              
		
		// Data
		//nLin += 100
		nLinBox := nLin + 100
		oPrt:Box( nLinPlus + nLin, nColPlus + 0700, nLinPlus + nlinBox, nColPlus + 1000 )         
		oPrt:Say( nLinPlus + nLin+5, nColPlus + 0710, "Data:" , oFont8An )		        		
		oPrt:Say( nLinPlus + nLin+45, nColPlus + 0710,	DTOC(SZ1->Z1_DATA) , oFont8An )	
		
		// Numero Relatorio
		nLin += 100
		nLinBox := nLin + 100
		oPrt:Box( nLinPlus + nLin, nColPlus + 0700, nLinPlus + nlinBox, nColPlus + 1000 )
		oPrt:Say( nLinPlus + nLin+5, nColPlus + 0710, "Relatório:", oFont8An )		        		
		oPrt:Say( nLinPlus + nLin+45, nColPlus + 0710,	SZ1->Z1_NUMRELA , oFont8An )
		
		//Obra   
		nLin += 200
		nLinBox := nLin + 100
		oPrt:Box( nLinPlus + nLin, nColPlus + 050, nLinPlus + nlinBox, nColPlus + 1000 )
		oPrt:Say( nLinPlus + nLin+5, nColPlus + 060, "Obra:", oFont8An )		        		
		oPrt:Say( nLinPlus + nLin+45, nColPlus + 060,	SZ1->Z1_OBRA , oFont8An )
		
		//Norma   
		nLin += 200
		nLinBox := nLin + 100
		oPrt:Box( nLinPlus + nLin, nColPlus + 050, nLinPlus + nlinBox, nColPlus + 1000 )
		oPrt:Say( nLinPlus + nLin+5, nColPlus + 060, "Norma Ref.:", oFont8An )		        		
		oPrt:Say( nLinPlus + nLin+45, nColPlus + 060,	POSICIONE("SZ4",1,XFILIAL("SZ4")+SZ1->Z1_NORESP,"Z4_DESCR") , oFont8An )
		
		//Diametro   
		nLin += 100
		nLinBox := nLin + 100
		oPrt:Box( nLinPlus + nLin, nColPlus + 0400, nLinPlus + nlinBox, nColPlus + 600 )
		oPrt:Say( nLinPlus + nLin+5, nColPlus + 0410, "Diâmetro:", oFont8An )		        		
		oPrt:Say( nLinPlus + nLin+45, nColPlus + 0410,	SZ2->Z2_DIAM , oFont8An )	
		   
		//Espessura   
		oPrt:Box( nLinPlus + nLin, nColPlus + 0600, nLinPlus + nlinBox, nColPlus + 1000 ) 
		oPrt:Say( nLinPlus + nLin+5, nColPlus + 0610, "ESP:", oFont8An )		        		
		oPrt:Say( nLinPlus + nLin+45, nColPlus + 0610,	SZ2->Z2_ESPES , oFont8An )
		 
		// Junta
		nLin += 100
		nLinBox := nLin + 100
		oPrt:Box( nLinPlus + nLin, nColPlus + 050, nLinPlus + nlinBox, nColPlus + 400 ) 
		oPrt:Say( nLinPlus + nLin+5, nColPlus + 060, "Junta:" , oFont8An )		        		
		oPrt:Say( nLinPlus + nLin+45, nColPlus + 060,	SZ2->Z2_JUNTA , oFont8An )		
		                  
		// Posicao
		nLinBox := nLin + 100
		oPrt:Box( nLinPlus + nLin, nColPlus + 0600, nLinPlus + nlinBox, nColPlus + 1000 )    
		oPrt:Say( nLinPlus + nLin+5, nColPlus + 0610, "Posição:" , oFont8An )		        		
		oPrt:Say( nLinPlus + nLin+45, nColPlus + 0610,	SZ2->Z2_POSIC , oFont8An )
		
		// Posicao Soldagem
		nLin += 100
		nLinBox := nLin + 100
		oPrt:Box( nLinPlus + nLin, nColPlus + 400, nLinPlus + nlinBox, nColPlus + 600 ) 
		oPrt:Say( nLinPlus + nLin+5, nColPlus + 0410, "Pos. Sold.:" , oFont8An )		        		
		oPrt:Say( nLinPlus + nLin+45, nColPlus + 0410,	SZ2->Z2_POSSOLD , oFont8An )		
		                  
		// Chanfro
		oPrt:Box( nLinPlus + nLin, nColPlus + 0600, nLinPlus + nlinBox, nColPlus + 800 )    
		oPrt:Say( nLinPlus + nLin+5, nColPlus + 0610, "Chanfro:" , oFont8An )		        		
		oPrt:Say( nLinPlus + nLin+45, nColPlus + 0610,	SZ2->Z2_DESCHAN , oFont8An )
		
		// Operador
		oPrt:Box( nLinPlus + nLin, nColPlus + 0800, nLinPlus + nlinBox, nColPlus + 1000 )    
		oPrt:Say( nLinPlus + nLin+5, nColPlus + 0810, "Operador:" , oFont8An )		        		
		oPrt:Say( nLinPlus + nLin+45, nColPlus + 0810,	SZ2->Z2_NUMOPER , oFont8An )
		
		// Soldador
		nLin += 100
		oPrt:Box( nLinPlus + nLin, nColPlus + 0400, nLinPlus + nlinBox + 150, nColPlus + 1000 )	
		oPrt:Say( nLinPlus + nLin+5, nColPlus + 0600, "Soldadores:", oFont8An )
		
		// Raiz
		nLin += 50
		oPrt:Box( nLinPlus + nLin, nColPlus + 0400, nLinPlus + nlinBox + 150, nColPlus + 0700 )	
		oPrt:Say( nLinPlus + nLin+5, nColPlus + 0410, "Raiz:", oFont8An )
		oPrt:Say( nLinPlus + nLin+45, nColPlus + 0410, SZ2->Z2_SOLDA1 , oFont8An )
		
		// Encchim
		oPrt:Box( nLinPlus + nLin, nColPlus + 0700, nLinPlus + nlinBox + 150, nColPlus + 1000 )	
		oPrt:Say( nLinPlus + nLin+5, nColPlus + 0710, "Enchim/Acabam.:", oFont8An )
		oPrt:Say( nLinPlus + nLin+45, nColPlus + 0710, SZ2->Z2_SOLDA2 , oFont8An )
			
		nLin += 900	        
		
		// Imprimi o Rodape
		oPrt:EndPage()		//Fim da pagina
						 
	Endif
	
	dbSkip()
Enddo                                    

// Visualiza antes de imprimir
oPrt:Preview()

Return( Nil )
