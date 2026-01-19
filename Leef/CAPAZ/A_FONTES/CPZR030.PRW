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
±±³Fonte     ³ CPZR030  ³ Autor ³ Carlos Rodrigo Borba  ³ Data ³ Jan/2016 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Impressao do Relatorio                     			  	  ³±±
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
User Function CPZR030()

Local aArea    := GetArea()

Private oPrt
Private nLin
Private nlinBox
Private nLinPlus := 50 //Variaveis auxiliares para adaptar
Private nColPlus := 50 //a margem esquerda a impressora           
Private nLinIni      
Private nTotFolhas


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
oFont7An  := TFont():New("Arial", 09, 07,.T.,.T., 5,.T., 5, .T., .F.)
oFont8An  := TFont():New("Arial", 09, 08,.T.,.T., 5,.T., 5, .T., .F.)
oFont14An := TFont():New("Arial", 09, 14,.T.,.T., 5,.T., 5, .T., .F.)
oFont16An := TFont():New("Arial", 09, 16,.T.,.T., 5,.T., 5, .T., .F.)

oPrt:= TMSPrinter():New()   
oPrt:SetLandscape()
                      

nTotFolhas := ImpRelat(.F.)

Processa( {|| ImpRelat(.T.) },'Impressao do Relatório.', "Aguarde....." )
             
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
±±³Fun‡„o    ³ ImpRelat ³ Autor ³ Carlos Rodrigo Borba  ³ Data ³ Jan/2016 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Programa principal para impressao das capas                ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
*/
Static Function ImpRelat(lImprime)

Local nA, nB, nC
Local cTexto	:= ""
Local aDados	:= {}
Local aSecao	:= {}
Local cSecao	:= {}
Local aSubSecao	:= {}
Local cQuery	:= ""
Local cSecaoOBS	:= ""      

Private nPagina := 0

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ IMPRESSAO DOS DADOS													³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("SZ1")
ProcRegua(Reccount())

// Posiciona o cadastro de clientes
dbSelectArea("SA1")
dbSetOrder(1)       // A1_FILIAL+A1_COD+A1_LOJA
dbSeek( xFilial("SA1") + SZ1->Z1_CODCLI + SZ1->Z1_LOJA , .F. )  
   
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Imprime o cabecalho do relatorio (Logotipo, titulo, data e pagina)	³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ  
C030Cabec(lImprime)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Imprime demais dados do cabecalho do relatorio						³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
// Cliente
nLin += 100
If lImprime
	nLinBox := nLin + 100
	oPrt:Box( nLinPlus + nLin, nColPlus + 0010, nLinPlus + nlinBox, nColPlus + 1100 )
	oPrt:Say( nLinPlus + nLin+5, nColPlus + 020, "Cliente/Client:", oFont8An )		        		
	oPrt:Say( nLinPlus + nLin+45, nColPlus + 020,	SA1->A1_NOME, oFont8An ) 	
	     
	//Obra   
	oPrt:Box( nLinPlus + nLin, nColPlus + 1100, nLinPlus + nlinBox, nColPlus + 2150 )
	oPrt:Say( nLinPlus + nLin+5, nColPlus + 1110, "Projeto/Project:", oFont8An )		        		
	oPrt:Say( nLinPlus + nLin+45, nColPlus + 1110,	SZ1->Z1_OBRA , oFont8An )
	
	//Fabricante
	oPrt:Box( nLinPlus + nLin, nColPlus + 2150, nLinPlus + nlinBox, nColPlus + 3200 )
	oPrt:Say( nLinPlus + nLin+5, nColPlus + 2160, "Fabricante/ Manufacturer:", oFont8An )		        		
	oPrt:Say( nLinPlus + nLin+45, nColPlus + 2160,	SZ1->Z1_FABRIC , oFont8An ) 
Endif	
	
//Local   
nLin += 100  
If lImprime
	nLinBox := nLin + 100
	oPrt:Box( nLinPlus + nLin, nColPlus + 010, nLinPlus + nlinBox, nColPlus + 1100 )
	oPrt:Say( nLinPlus + nLin+5, nColPlus + 020, "Local/Place:", oFont8An )		        		
	oPrt:Say( nLinPlus + nLin+45, nColPlus + 020,	SZ1->Z1_MUN , oFont8An )     
		
	//Equipamento   
	oPrt:Box( nLinPlus + nLin, nColPlus + 1100, nLinPlus + nlinBox, nColPlus + 2150 )
	oPrt:Say( nLinPlus + nLin+5, nColPlus + 1110, "Equipamento/Equipment:", oFont8An )		        		
	oPrt:Say( nLinPlus + nLin+45, nColPlus + 1110,	SZ1->Z1_EQUIP , oFont8An )	
	
	//Procedimento   
	oPrt:Box( nLinPlus + nLin, nColPlus + 2150, nLinPlus + nlinBox, nColPlus + 3200 )
	oPrt:Say( nLinPlus + nLin+5, nColPlus + 2160, "Procedimento/Procedure:", oFont8An )		        		
	oPrt:Say( nLinPlus + nLin+45, nColPlus + 2160,	SZ1->Z1_DESCPRO , oFont8An ) 
Endif	
	
//Norma   
nLin += 100
If lImprime
	nLinBox := nLin + 100
	oPrt:Box( nLinPlus + nLin, nColPlus + 010, nLinPlus + nlinBox, nColPlus + 1100 )
	oPrt:Say( nLinPlus + nLin+5, nColPlus + 020, "Norma de Referência/Reference code:", oFont8An )		        		
	oPrt:Say( nLinPlus + nLin+45, nColPlus + 020,	POSICIONE("SZ4",1,XFILIAL("SZ4")+SZ1->Z1_NORESP,"Z4_DESCR") , oFont8An )
		
	//Radiacao   
	oPrt:Box( nLinPlus + nLin, nColPlus + 1100, nLinPlus + nlinBox, nColPlus + 2150 )
	oPrt:Say( nLinPlus + nLin+5, nColPlus + 1110, "Radiação/Radiation:", oFont8An )		        		
	oPrt:Say( nLinPlus + nLin+45, nColPlus + 1110,	u_RetCbox("Z1_TIPRAD",Alltrim(SZ1->Z1_TIPRAD)) , oFont8An )
		
	//Chanfro
	dbSelectArea("SZ2")     // Z2_FILIAL+Z2_NOTE+Z2_NUM+Z2_ITEM
	dbSetOrder(1)
	dbSeek( xFilial("SZ2") + SZ1->Z1_NOTE + SZ1->Z1_NUM , .F. )   
	oPrt:Box( nLinPlus + nLin, nColPlus + 2150, nLinPlus + nlinBox, nColPlus + 3200 )
	oPrt:Say( nLinPlus + nLin+5, nColPlus + 2160, "Chanfro/Bevel Type:", oFont8An )		        		
	oPrt:Say( nLinPlus + nLin+45, nColPlus + 2160,	SZ2->Z2_DESCHAN , oFont8An )    
Endif	
	
//Irradiador   
nLin += 100
If lImprime
	nLinBox := nLin + 100
	oPrt:Box( nLinPlus + nLin, nColPlus + 010, nLinPlus + nlinBox, nColPlus + 0640 )
	oPrt:Say( nLinPlus + nLin+5, nColPlus + 020, "Irradiador/Gamma box:", oFont8An )		        		
	oPrt:Say( nLinPlus + nLin+45, nColPlus + 020,	SZ1->Z1_IRRADI , oFont8An )
	
	//Numero Fonte   
	oPrt:Box( nLinPlus + nLin, nColPlus + 0640, nLinPlus + nlinBox, nColPlus + 1280 )
	oPrt:Say( nLinPlus + nLin+5, nColPlus + 0650, "Fonte nº/Source nº:", oFont8An )		        		
	oPrt:Say( nLinPlus + nLin+45, nColPlus + 0650,	SZ1->Z1_NUMFONT , oFont8An )
		
	//Atividade   
	oPrt:Box( nLinPlus + nLin, nColPlus + 1280, nLinPlus + nlinBox, nColPlus + 1920 )
	oPrt:Say( nLinPlus + nLin+5, nColPlus + 1290, "Atividade/Activity:", oFont8An )		        		
	oPrt:Say( nLinPlus + nLin+45, nColPlus + 1290,	SZ1->Z1_ATIVI , oFont8An )
		
	//Foco   
	oPrt:Box( nLinPlus + nLin, nColPlus + 1920, nLinPlus + nlinBox, nColPlus + 2560 )
	oPrt:Say( nLinPlus + nLin+5, nColPlus + 1930, "Foco/Focus size:", oFont8An )		        		
	oPrt:Say( nLinPlus + nLin+45, nColPlus + 1930,	SZ1->Z1_DIMFON , oFont8An )
		
	//Isotope   
	oPrt:Box( nLinPlus + nLin, nColPlus + 2560, nLinPlus + nlinBox, nColPlus + 3200 )
	oPrt:Say( nLinPlus + nLin+5, nColPlus + 2570, "Isótopo/Isotope:", oFont8An )		        		
	oPrt:Say( nLinPlus + nLin+45, nColPlus + 2570,	u_RetCbox("Z1_FONTE",Alltrim(SZ1->Z1_FONTE)) , oFont8An )  
Endif	
	
//Equipamento Raio X   
nLin += 100   
If lImprime
	nLinBox := nLin + 100
	oPrt:Box( nLinPlus + nLin, nColPlus + 010, nLinPlus + nlinBox, nColPlus + 0560 )
	oPrt:Say( nLinPlus + nLin+5, nColPlus + 020, "Equip. Raio X/X Ray Equip:", oFont8An )		        		
	oPrt:Say( nLinPlus + nLin+45, nColPlus + 020,	SZ1->Z1_MARCA , oFont8An )
	
	//Modelo   
	oPrt:Box( nLinPlus + nLin, nColPlus + 0560, nLinPlus + nlinBox, nColPlus + 1120 )
	oPrt:Say( nLinPlus + nLin+5, nColPlus + 0570, "Modelo/Model:", oFont8An )		        		
	oPrt:Say( nLinPlus + nLin+45, nColPlus + 0570,	SZ1->Z1_MODELO , oFont8An )
		
	//RX Foco   
	oPrt:Box( nLinPlus + nLin, nColPlus + 1120, nLinPlus + nlinBox, nColPlus + 1680 )
	oPrt:Say( nLinPlus + nLin+5, nColPlus + 1130, "RX Foco/Focus size:", oFont8An )		        		
	oPrt:Say( nLinPlus + nLin+45, nColPlus + 1130,	SZ1->Z1_DIMFOC , oFont8An )
		
	//KV   
	oPrt:Box( nLinPlus + nLin, nColPlus + 1680, nLinPlus + nlinBox, nColPlus + 1880 )
	oPrt:Say( nLinPlus + nLin+5, nColPlus + 1690, "KV:", oFont8An )		        		
	oPrt:Say( nLinPlus + nLin+45, nColPlus + 1690,	SZ1->Z1_KV , oFont8An )
		
	//mA   
	oPrt:Box( nLinPlus + nLin, nColPlus + 1880, nLinPlus + nlinBox, nColPlus + 2080 )
	oPrt:Say( nLinPlus + nLin+5, nColPlus + 1890, "mA:", oFont8An )		        		
	oPrt:Say( nLinPlus + nLin+45, nColPlus + 1890,	SZ1->Z1_MA , oFont8An )
		
	//Estagio   
	oPrt:Box( nLinPlus + nLin, nColPlus + 2080, nLinPlus + nlinBox, nColPlus + 2720 )
	oPrt:Say( nLinPlus + nLin+5, nColPlus + 2090, "Estagio do Ensaio:", oFont8An )		        		
	oPrt:Say( nLinPlus + nLin+45, nColPlus + 2090,	u_RetCbox("Z1_ESTAGIO",Alltrim(SZ1->Z1_ESTAGIO)) , oFont8An )
		
	//Cond. Superficial   
	oPrt:Box( nLinPlus + nLin, nColPlus + 2720, nLinPlus + nlinBox, nColPlus + 3200 )
	oPrt:Say( nLinPlus + nLin+5, nColPlus + 2730, "Cond. Superficial:", oFont8An )		        		
	oPrt:Say( nLinPlus + nLin+45, nColPlus + 2730,	SZ1->Z1_CODICAO , oFont8An )
Endif
	
//Ecran Dianteiro   
nLin += 100
If lImprime
	nLinBox := nLin + 100
	oPrt:Box( nLinPlus + nLin, nColPlus + 010, nLinPlus + nlinBox, nColPlus + 1100 )
	oPrt:Say( nLinPlus + nLin+5, nColPlus + 020, "Ecran Diant./Front Screen:", oFont8An )		        		
	oPrt:Say( nLinPlus + nLin+45, nColPlus + 020,	SZ1->Z1_ECRADI , oFont8An )
	
	//Ecran Traseiro   
	oPrt:Box( nLinPlus + nLin, nColPlus + 1100, nLinPlus + nlinBox, nColPlus + 2150 )
	oPrt:Say( nLinPlus + nLin+5, nColPlus + 1110, "Ecran Tras./ Back Screen:", oFont8An )		        		
	oPrt:Say( nLinPlus + nLin+45, nColPlus + 1110,	SZ1->Z1_ECRATR , oFont8An )
		
	//Densidade   
	oPrt:Box( nLinPlus + nLin, nColPlus + 2150, nLinPlus + nlinBox, nColPlus + 3200 )
	oPrt:Say( nLinPlus + nLin+5, nColPlus + 2160, "Densidade/Density:", oFont8An )		        		
	oPrt:Say( nLinPlus + nLin+45, nColPlus + 2160,	u_RetCbox("Z1_DENSID",Alltrim(SZ1->Z1_DENSID)) , oFont8An )
Endif
	
//Filme   
nLin += 100
If lImprime
	nLinBox := nLin + 100
	oPrt:Box( nLinPlus + nLin, nColPlus + 010, nLinPlus + nlinBox, nColPlus + 0800 )
	oPrt:Say( nLinPlus + nLin+5, nColPlus + 020, "Filme/Film:", oFont8An )		        		
	oPrt:Say( nLinPlus + nLin+45, nColPlus + 020,	POSICIONE("SZC",1,XFILIAL("SZC")+SZ1->Z1_CODFILM,"ZC_DESCFIL") , oFont8An )
	
	//Tempo Exposicao   
	oPrt:Box( nLinPlus + nLin, nColPlus + 0800, nLinPlus + nlinBox, nColPlus + 1600 )
	oPrt:Say( nLinPlus + nLin+5, nColPlus + 0810, "Tempo Exp./Exp. Time:", oFont8An )		        		
	oPrt:Say( nLinPlus + nLin+45, nColPlus + 0810,	"N/A" , oFont8An )
		
	//Temperatura de Revelacao   
	oPrt:Box( nLinPlus + nLin, nColPlus + 1600, nLinPlus + nlinBox, nColPlus + 2400 )
	oPrt:Say( nLinPlus + nLin+5, nColPlus + 1610, "Temper. revelação./Bath temper.:", oFont8An )		        		
	oPrt:Say( nLinPlus + nLin+45, nColPlus + 1610,	SZ1->Z1_TEMPER , oFont8An )
		
	//Tempo de Revelacao   
	oPrt:Box( nLinPlus + nLin, nColPlus + 2400, nLinPlus + nlinBox, nColPlus + 3200 )
	oPrt:Say( nLinPlus + nLin+5, nColPlus + 2410, "Tempo revelação/Development time.:", oFont8An )		        		
	oPrt:Say( nLinPlus + nLin+45, nColPlus + 2410,	SZ1->Z1_TEMPOR , oFont8An )
Endif
	
//Ria   
nLin += 100
If lImprime
	nLinBox := nLin + 100
	oPrt:Box( nLinPlus + nLin, nColPlus + 010, nLinPlus + nlinBox, nColPlus + 1100 )
	oPrt:Say( nLinPlus + nLin+5, nColPlus + 020, "RIA/OIR:", oFont8An )		        		
	oPrt:Say( nLinPlus + nLin+45, nColPlus + 020,	SZ1->Z1_RIA , oFont8An )
	
	//Operador
	oPrt:Box( nLinPlus + nLin, nColPlus + 1100, nLinPlus + nlinBox, nColPlus + 2150 )
	oPrt:Say( nLinPlus + nLin+5, nColPlus + 1110, "Operador/Operator:", oFont8An )		        		
	oPrt:Say( nLinPlus + nLin+45, nColPlus + 1110,	SZ1->Z1_OPERAD , oFont8An )
		
	//Auxiliar
	oPrt:Box( nLinPlus + nLin, nColPlus + 2150, nLinPlus + nlinBox, nColPlus + 3200 )
	oPrt:Say( nLinPlus + nLin+5, nColPlus + 2160, "Auxiliar/Radiographer Trainee:", oFont8An )		        		
	oPrt:Say( nLinPlus + nLin+45, nColPlus + 2160,	SZ1->Z1_AUXILI , oFont8An )    
Endif
	
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Imprime o cabecalho dos itens do relatorio (Filme, equipto, posicao, junta, etc...) ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
C030CabItens(lImprime)    
nLin += 50

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Imprime os itens do relatorio (Filme, equipto, posicao, junta, etc...)              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("SZ2")     // Z2_FILIAL+Z2_NOTE+Z2_NUM+Z2_ITEM
dbSetOrder(1)
dbSeek( xFilial("SZ2") + SZ1->Z1_NOTE + SZ1->Z1_NUM , .F. )
Do While SZ2->Z2_FILIAL+SZ2->Z2_NOTE+SZ2->Z2_NUM == xFilial("SZ2") + SZ1->Z1_NOTE + SZ1->Z1_NUM .and. !Eof() 

	If SZ2->Z2_REL == "1"    

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Imprime o cabecalho principal e o cabecalho dos itens do relatorio                  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If nLin > 2200    
			If lImprime
				oPrt:EndPage()	  
			Endif	
			C030Cabec(lImprime)
			C030CabItens(lImprime)
			nLin += 50
		Endif
		
		// Numero do filme
		nLin += 50
		If lImprime
			nLinBox := nLin + 050
			oPrt:Box( nLinPlus + nLin, nColPlus + 010, nLinPlus + nlinBox, nColPlus + 0100 )
			oPrt:Say( nLinPlus + nLin+5, nColPlus + 020, SZ2->Z2_NUMFILM, oFont8An )
				              
			// Equipamento/Desenho	
			nLinBox := nLin + 050
			oPrt:Box( nLinPlus + nLin, nColPlus + 0100, nLinPlus + nlinBox, nColPlus + 0600 )
			oPrt:Say( nLinPlus + nLin+5, nColPlus + 0110, SZ2->Z2_PECEQU , oFont6An )
				
			// Item Posicao
			nLinBox := nLin + 050
			oPrt:Box( nLinPlus + nLin, nColPlus + 0600, nLinPlus + nlinBox, nColPlus + 0720 )
			oPrt:Say( nLinPlus + nLin+5, nColPlus + 0605, SZ2->Z2_POSIC , oFont8An )
				
			// Item Junta
			nLinBox := nLin + 050
			oPrt:Box( nLinPlus + nLin, nColPlus + 0720, nLinPlus + nlinBox, nColPlus + 0880 )
			oPrt:Say( nLinPlus + nLin+5, nColPlus + 0725, SZ2->Z2_JUNTA , oFont7An )
				
			//Item Diametro   
			nLinBox := nLin + 050
			oPrt:Box( nLinPlus + nLin, nColPlus + 0880, nLinPlus + nlinBox, nColPlus + 0990 )        		
			oPrt:Say( nLinPlus + nLin+5, nColPlus + 0890,	SZ2->Z2_DIAM , oFont8An )
				
			// Item Espessura
			nLinBox := nLin + 050
			oPrt:Box( nLinPlus + nLin, nColPlus + 0990, nLinPlus + nlinBox, nColPlus + 1150 )
			oPrt:Say( nLinPlus + nLin+5, nColPlus + 1010, SZ2->Z2_ESPES , oFont8An )
				
			// Item Soldador Raiz
			nLinBox := nLin + 050
			oPrt:Box( nLinPlus + nLin, nColPlus + 1150, nLinPlus + nlinBox, nColPlus + 1375 )
			oPrt:Say( nLinPlus + nLin+5, nColPlus + 1160, Left(SZ2->Z2_SOLDA1,14) , oFont8An )
				
			// Item Soldador Ench.
			nLinBox := nLin + 050
			oPrt:Box( nLinPlus + nLin, nColPlus + 1375, nLinPlus + nlinBox, nColPlus + 1600 )
			oPrt:Say( nLinPlus + nLin+5, nColPlus + 1385, Left(SZ2->Z2_SOLDA2,14) , oFont8An )
				
			// Item Laudo
			nLinBox := nLin + 050
			oPrt:Box( nLinPlus + nLin, nColPlus + 1600, nLinPlus + nlinBox, nColPlus + 1700 )
			oPrt:Say( nLinPlus + nLin+5, nColPlus + 1630, SZ2->Z2_LAUDO , oFont8An ) 
				
			// Item Defeito
			nLinBox := nLin + 050
			oPrt:Box( nLinPlus + nLin, nColPlus + 1700, nLinPlus + nlinBox, nColPlus + 1810 )
			oPrt:Say( nLinPlus + nLin+5, nColPlus + 1705, SZ2->Z2_DEFEIT , oFont7An )
				
			// Item IQI
			nLinBox := nLin + 050
			oPrt:Box( nLinPlus + nLin, nColPlus + 1810, nLinPlus + nlinBox, nColPlus + 2010 )
			oPrt:Say( nLinPlus + nLin+5, nColPlus + 1820, SZ2->Z2_DESCIQI , oFont7An )
				
			// Item Processo de Soldagem
			nLinBox := nLin + 050
			oPrt:Box( nLinPlus + nLin, nColPlus + 2010, nLinPlus + nlinBox, nColPlus + 2210 )
			oPrt:Say( nLinPlus + nLin+5, nColPlus + 2020, SZ2->Z2_DESCSOL , oFont8An )
				
			// Item Posicao de Soldagem
			nLinBox := nLin + 050
			oPrt:Box( nLinPlus + nLin, nColPlus + 2210, nLinPlus + nlinBox, nColPlus + 2340 )
			oPrt:Say( nLinPlus + nLin+5, nColPlus + 2240, SZ2->Z2_POSSOLD , oFont8An )
				
			// Item Tecnica de Radiologia
			nLinBox := nLin + 050
			oPrt:Box( nLinPlus + nLin, nColPlus + 2340, nLinPlus + nlinBox, nColPlus + 2540 )
			oPrt:Say( nLinPlus + nLin+5, nColPlus + 2350, SZ2->Z2_DESCTEC , oFont8An )
				
			// Item DDF
			nLinBox := nLin + 050
			oPrt:Box( nLinPlus + nLin, nColPlus + 2540, nLinPlus + nlinBox, nColPlus + 2690 )
			oPrt:Say( nLinPlus + nLin+5, nColPlus + 2550, SZ2->Z2_CODDFF , oFont8An )
				
			// Item Metal Base
			nLinBox := nLin + 050
			oPrt:Box( nLinPlus + nLin, nColPlus + 2690, nLinPlus + nlinBox, nColPlus + 2890 )
			oPrt:Say( nLinPlus + nLin+5, nColPlus + 2700, POSICIONE("SZ5",1,XFILIAL("SZ5")+SZ2->Z2_MATER,"Z5_DESCR") , oFont6An )
				
			// Item Penumbra
			nLinBox := nLin + 050
			oPrt:Box( nLinPlus + nLin, nColPlus + 2890, nLinPlus + nlinBox, nColPlus + 3010 )
			oPrt:Say( nLinPlus + nLin+5, nColPlus + 2900, SZ2->Z2_PENUMBR , oFont8An )
				
			// Item Tamanho Filme
			nLinBox := nLin + 050
			oPrt:Box( nLinPlus + nLin, nColPlus + 3010, nLinPlus + nlinBox, nColPlus + 3200 )
			oPrt:Say( nLinPlus + nLin+5, nColPlus + 3090, SZ2->Z2_TAMFIL , oFont8An )   
			
		Endif	
			
	Endif	    
			
	dbSelectArea("SZ2")
	dbSkip()
		
Enddo   

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Imprime o rodape do relatorio                                     	³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If nLin > 1600
	If lImprime  
		oPrt:EndPage()
	Endif	
	C030Cabec(lImprime)
	nLin += 50
Endif
C030Rodape(lImprime)   
                
If lImprime
	// Fim da pagina
	oPrt:EndPage()
	// Visualiza antes de imprimir
	oPrt:Preview()
Endif	
Return nPagina


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³C030Cabec ³ Autor ³ TOTVS RS              ³ Data ³ Mar/2016 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Impressao do cabecalho                      			  	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Especifico Capaz     					                  ³±±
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
Static Function C030Cabec(lImprime)  

//Impressão do cabeçalho         
If lImprime
	oPrt:StartPage() //Inicio da Pagina
Endif	
nLin := 50

// Salva a linha inicial
nLinIni := nLin

// Incrementa a pagina
nPagina++

// Logotipo
nLinBox := nLin + 200 
If lImprime
	oPrt:Box( nLinPlus + nLin, nColPlus + 0010, nLinPlus + nlinBox, nColPlus + 500 )
	oPrt:SayBitmap( nLinPlus + nLin + 020, nColPlus + 0100, "lgrl"+cEmpAnt+".bmp", 340,170 )
	                     
	// Titulo Relatorio
	oPrt:Box( nLinPlus + nLin, nColPlus + 0500, nLinPlus + nlinBox, nColPlus + 2600 )         
	oPrt:Say( nLinPlus + nLin+35, nColPlus + 1080, "RELATÓRIO DE ENSAIO RADIOGRÁFICO" , oFont14An )
	oPrt:Say( nLinPlus + nLin+95, nColPlus + 1140, "RADIOGRAPHIC TESTING REPORT" , oFont14An )		        		
	
	// Numero Relatorio
	nLinBox := nLin + 100
	oPrt:Box( nLinPlus + nLin, nColPlus + 2600, nLinPlus + nlinBox, nColPlus + 3200 )         
	oPrt:Say( nLinPlus + nLin+5, nColPlus + 2610, "Relatório Nº:" , oFont8An )		        		
	oPrt:Say( nLinPlus + nLin+45, nColPlus + 2610,	"Report Nº:"+ SZ1->Z1_NUMRELA , oFont8An )
Endif
	
// Data
nLin += 100
If lImprime
	nLinBox := nLin + 100
	oPrt:Box( nLinPlus + nLin, nColPlus + 2600, nLinPlus + nlinBox, nColPlus + 2900 )
	oPrt:Say( nLinPlus + nLin+5, nColPlus + 2610, "Data:", oFont8An )		        		
	oPrt:Say( nLinPlus + nLin+45, nColPlus + 2610,	"Date:"+ DTOC(SZ1->Z1_DATA) , oFont8An )
		
	// Folha
	nLinBox := nLin + 100
	oPrt:Box( nLinPlus + nLin, nColPlus + 2900, nLinPlus + nlinBox, nColPlus + 3200 )
	oPrt:Say( nLinPlus + nLin+5, nColPlus + 2910, "Folha:", oFont8An )      		
	oPrt:Say( nLinPlus + nLin+45, nColPlus + 2910, "Sheet: " + Strzero(nPagina,3) + "/" + Strzero(nTotFolhas,3) , oFont8An )
Endif	
	
Return NIL


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³C030CabIte³ Autor ³ TOTVS RS              ³ Data ³ Mar/2016 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Impressao do cabecalho dos itens                           ³±±
±±³          ³ (Filme, equipto, posicao, junta, etc...)         	  	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Especifico Capaz     					                  ³±±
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
Static Function C030CabItens(lImprime)

// Cabecalho Filme Numero   
nLin += 100
If lImprime
	nLinBox := nLin + 100
	oPrt:Box( nLinPlus + nLin, nColPlus + 010, nLinPlus + nlinBox, nColPlus + 0100 )
	oPrt:Say( nLinPlus + nLin+5, nColPlus + 020, "Film", oFont8An )
	oPrt:Say( nLinPlus + nLin+45, nColPlus + 023, "Nº", oFont8An )
	
	// Equipamento/Desenho
	oPrt:Box( nLinPlus + nLin, nColPlus + 0100, nLinPlus + nlinBox, nColPlus + 0600 )
	oPrt:Say( nLinPlus + nLin+5, nColPlus + 0200, "Equipamento/Desenho", oFont8An )		        		
	oPrt:Say( nLinPlus + nLin+45, nColPlus + 0210,	"Equipament./Drawing", oFont8An )
	
	// Cabecalho Posicao
	oPrt:Box( nLinPlus + nLin, nColPlus + 0600, nLinPlus + nlinBox, nColPlus + 0720 )
	oPrt:Say( nLinPlus + nLin+5, nColPlus + 0605, "Posição", oFont8An )		        		
	oPrt:Say( nLinPlus + nLin+45, nColPlus + 0605,	"Position", oFont8An )
		                                                                      
	// Cabecalho Junta
	nLinBox := nLin + 100
	oPrt:Box( nLinPlus + nLin, nColPlus + 0720, nLinPlus + nlinBox, nColPlus + 0880 )
	oPrt:Say( nLinPlus + nLin+5, nColPlus + 0725, "Junta", oFont8An )		        		
	oPrt:Say( nLinPlus + nLin+45, nColPlus + 0725,	"Joint", oFont8An )
		
	// Cabecalho Diametro
	oPrt:Box( nLinPlus + nLin, nColPlus + 0880, nLinPlus + nlinBox, nColPlus + 0990 )
	oPrt:Say( nLinPlus + nLin+5, nColPlus + 0890, "Ø", oFont8An )		        		
	oPrt:Say( nLinPlus + nLin+45, nColPlus + 0890,	"(mm)", oFont8An )
		
	// Cabecalho Espessura
	oPrt:Box( nLinPlus + nLin, nColPlus + 0990, nLinPlus + nlinBox, nColPlus + 1150 )
	oPrt:Say( nLinPlus + nLin+5, nColPlus + 1000, "Esp.(mm)", oFont8An )		        		
	oPrt:Say( nLinPlus + nLin+45, nColPlus + 1000,	"Thick(mm)", oFont8An )
		
	// Cabecalho Soldador
	oPrt:Box( nLinPlus + nLin, nColPlus + 1150, nLinPlus + nlinBox, nColPlus + 1600 )
	oPrt:Say( nLinPlus + nLin+5, nColPlus + 1160, "Soldadores/Welders", oFont8An )		        		
	oPrt:Say( nLinPlus + nLin+45, nColPlus + 1160,	"Raiz Root", oFont8An )
	oPrt:Say( nLinPlus + nLin+45, nColPlus + 1385,	"Ench./Fill.", oFont8An )
			
	// Cabecalho Laudo
	oPrt:Box( nLinPlus + nLin, nColPlus + 1600, nLinPlus + nlinBox, nColPlus + 1700 )
	oPrt:Say( nLinPlus + nLin+5, nColPlus + 1610, "Laudo", oFont8An )		        		
	oPrt:Say( nLinPlus + nLin+45, nColPlus + 1610,	"Result", oFont8An )
		
	// Cabecalho Defeito
	oPrt:Box( nLinPlus + nLin, nColPlus + 1700, nLinPlus + nlinBox, nColPlus + 1810 )
	oPrt:Say( nLinPlus + nLin+5, nColPlus + 1710, "Defeito", oFont8An )		        		
	oPrt:Say( nLinPlus + nLin+45, nColPlus + 1710,	"Defect", oFont8An )
		
	// Cabecalho IQI
	oPrt:Box( nLinPlus + nLin, nColPlus + 1810, nLinPlus + nlinBox, nColPlus + 2010 )
	oPrt:Say( nLinPlus + nLin+5, nColPlus + 1820, "IQI", oFont8An )
		
	// Cabecalho Processo de Soldagem
	oPrt:Box( nLinPlus + nLin, nColPlus + 2010, nLinPlus + nlinBox, nColPlus + 2210 )
	oPrt:Say( nLinPlus + nLin+5, nColPlus + 2020, "Proc.Sold.", oFont8An )		        		
	oPrt:Say( nLinPlus + nLin+45, nColPlus + 2020,	"Weld. Proc.", oFont8An )		        		
	    
	// Cabecalho Posicao de Soldagem
	oPrt:Box( nLinPlus + nLin, nColPlus + 2210, nLinPlus + nlinBox, nColPlus + 2340 )
	oPrt:Say( nLinPlus + nLin+5, nColPlus + 2215, "Pos.Sold", oFont8An )		        		
	oPrt:Say( nLinPlus + nLin+45, nColPlus + 2215,	"Pos.Weld", oFont8An )
	
	// Cabecalho Tecnica de Radiologia
	oPrt:Box( nLinPlus + nLin, nColPlus + 2340, nLinPlus + nlinBox, nColPlus + 2540 )
	oPrt:Say( nLinPlus + nLin+5, nColPlus + 2350, "Téc. Rad.", oFont8An )		        		
	oPrt:Say( nLinPlus + nLin+45, nColPlus + 2350,	"Rad. Tech", oFont8An )
		
	// Cabecalho DDF
	oPrt:Box( nLinPlus + nLin, nColPlus + 2540, nLinPlus + nlinBox, nColPlus + 2690 )
	oPrt:Say( nLinPlus + nLin+5, nColPlus + 2550, "DFF(mm)", oFont8An )		        		
	oPrt:Say( nLinPlus + nLin+45, nColPlus + 2550,	"FFD", oFont8An )
		
	// Cabecalho Metal Base
	oPrt:Box( nLinPlus + nLin, nColPlus + 2690, nLinPlus + nlinBox, nColPlus + 2890 )
	oPrt:Say( nLinPlus + nLin+5, nColPlus + 2700, "Metal Base", oFont8An )		        		
	oPrt:Say( nLinPlus + nLin+45, nColPlus + 2700,	"Base Metal", oFont8An )
		
	// Cabecalho Penumbra
	oPrt:Box( nLinPlus + nLin, nColPlus + 2890, nLinPlus + nlinBox, nColPlus + 3010 )
	oPrt:Say( nLinPlus + nLin+5, nColPlus + 2900, "Pen.", oFont8An )		        		
	oPrt:Say( nLinPlus + nLin+45, nColPlus + 2900,	"Geom.", oFont8An )
		
	// Cabecalho Tamanho Filme
	oPrt:Box( nLinPlus + nLin, nColPlus + 3010, nLinPlus + nlinBox, nColPlus + 3200 )
	oPrt:Say( nLinPlus + nLin+5, nColPlus + 3020, "Tam. Filme", oFont8An )		        		
	oPrt:Say( nLinPlus + nLin+45, nColPlus + 3020,	"Film Size", oFont8An )       
Endif
	
Return NIL


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³C030Rodape³ Autor ³ TOTVS RS              ³ Data ³ Mar/2016 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Impressao do rodape do relatorio	        			  	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Especifico Capaz     					                  ³±±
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
Static Function C030Rodape(lImprime)                                  

// Titulo Legenda Tecnica Radiografica   
nLin += 100                      
If lImprime
	nLinBox := nLin + 100
	oPrt:Box( nLinPlus + nLin, nColPlus + 010, nLinPlus + nlinBox, nColPlus + 1050 )
	oPrt:Say( nLinPlus + nLin+40, nColPlus + 200, "Técnica radiográfica/Radiographic technique", oFont8An )
	
	// Titulo Tamanho do Filme   
	oPrt:Box( nLinPlus + nLin, nColPlus + 1050, nLinPlus + nlinBox, nColPlus + 1450 )
	oPrt:Say( nLinPlus + nLin+40, nColPlus + 1100, "Tamanho filme/Film size", oFont8An )
	
	// Titulo Defeitos   
	oPrt:Box( nLinPlus + nLin, nColPlus + 1450, nLinPlus + nlinBox, nColPlus + 2750 )
	oPrt:Say( nLinPlus + nLin+40, nColPlus + 1950, "Defeitos/Defects", oFont8An )
		
	// Titulo Resultado 
	oPrt:Box( nLinPlus + nLin, nColPlus + 2750, nLinPlus + nlinBox, nColPlus + 3200 )
	oPrt:Say( nLinPlus + nLin+40, nColPlus + 2850, "Resultados/Results", oFont8An )
Endif
	
//Descricao Legenda Tecnica Radiografica	
nLin += 100
If lImprime
	nLinBox := nLin + 200
	oPrt:Box( nLinPlus + nLin, nColPlus + 010, nLinPlus + nlinBox, nColPlus + 1050 )
	oPrt:Say( nLinPlus + nLin+15, nColPlus + 020, "PS-VS: Parede Simples Vista Simples / SW-SV: Single Wall - Single View", oFont8An )
	oPrt:Say( nLinPlus + nLin+45, nColPlus + 020, "PD-VS: Parede Dupla Vista Simples / DW-SV: Double Wall - Single View", oFont8An )
	oPrt:Say( nLinPlus + nLin+75, nColPlus + 020, "PD-VD Parede Dupla Vista Dupla / DW-DV: Double Wall - Double View", oFont8An )
	oPrt:Say( nLinPlus + nLin+105, nColPlus + 020, "PVP: Vista Panorâmica / PV: Panoramic View", oFont8An )
	oPrt:Say( nLinPlus + nLin+135, nColPlus + 020, "VS:Vista Simples / SV: Single view", oFont8An )
	 
	//Descricao Tamanho do Filme	
	oPrt:Box( nLinPlus + nLin, nColPlus + 1050, nLinPlus + nlinBox, nColPlus + 1450 )
	oPrt:Say( nLinPlus + nLin+15, nColPlus + 1060, "A - 3 ½ X 8 ½ ", oFont8An )
	oPrt:Say( nLinPlus + nLin+45, nColPlus + 1060, "B -  3 ½ X 17 ", oFont8An )
	oPrt:Say( nLinPlus + nLin+75, nColPlus + 1060, "C - 4 ½ X 8 ½ ", oFont8An )
	oPrt:Say( nLinPlus + nLin+105, nColPlus + 1060, "D - 4 ½ X 17 ", oFont8An )
	oPrt:Say( nLinPlus + nLin+135, nColPlus + 1060, "E - 14 X 17 ", oFont8An )
		
	//Descricao Defeitos 1	
	oPrt:Box( nLinPlus + nLin, nColPlus + 1450, nLinPlus + nlinBox, nColPlus + 2050 )
	oPrt:Say( nLinPlus + nLin+15, nColPlus + 1460, "TL- Trinca longitudinal/Longitudinal crack", oFont8An )
	oPrt:Say( nLinPlus + nLin+45, nColPlus + 1460, "IE-  Inclusão de escória/Slag inclusion", oFont8An )
	oPrt:Say( nLinPlus + nLin+75, nColPlus + 1460, "TT- Trinca transversal/Transversal crack", oFont8An )
	oPrt:Say( nLinPlus + nLin+105, nColPlus + 1460, "IM- Inclusão metálica/ Metallic inclusion", oFont8An )
	oPrt:Say( nLinPlus + nLin+135, nColPlus + 1460, "FP- Falta de penet./Lack of penetration", oFont8An )
	oPrt:Say( nLinPlus + nLin+165, nColPlus + 1460, "CI-  Concavidade/Internal Concavity", oFont8An )
		
	//Descricao Defeitos 2	
	oPrt:Box( nLinPlus + nLin, nColPlus + 2050, nLinPlus + nlinBox, nColPlus + 2750 )
	oPrt:Say( nLinPlus + nLin+15, nColPlus + 2060, "FF -  Falta de fusão/Lack Fusion", oFont8An )
	oPrt:Say( nLinPlus + nLin+45, nColPlus + 2060, "CA -Cavidade alongada/Elongated Cavity", oFont8An )
	oPrt:Say( nLinPlus + nLin+75, nColPlus + 2060, "EP - Penent. excessiva/Excess. Penetration", oFont8An )
	oPrt:Say( nLinPlus + nLin+105, nColPlus + 2060, "MI -  Mordedura interna/Internal Undercut", oFont8An )
	oPrt:Say( nLinPlus + nLin+135, nColPlus + 2060, "PO - Porosidade/Porosity", oFont8An )
	oPrt:Say( nLinPlus + nLin+165, nColPlus + 2060, "ME -  External undercut/Mordedura externa", oFont8An )
		
	//Descricao Resultado	
	oPrt:Box( nLinPlus + nLin, nColPlus + 2750, nLinPlus + nlinBox, nColPlus + 3200 )
	oPrt:Say( nLinPlus + nLin+15, nColPlus + 2760, "A - Aprovado/Aproved", oFont8An )
	oPrt:Say( nLinPlus + nLin+45, nColPlus + 2760, "R - Reprovado/Rejected", oFont8An )
	oPrt:Say( nLinPlus + nLin+75, nColPlus + 2760, "RE - Repetir/To repeat", oFont8An )
	oPrt:Say( nLinPlus + nLin+105, nColPlus + 2760, "EC - Ensaio complementar/", oFont8An )
	oPrt:Say( nLinPlus + nLin+135, nColPlus + 2760, "Complementary examination", oFont8An )
Endif
	
// Assinatura Inspetor   
nLin += 200 
If lImprime
	nLinBox := nLin + 100
	oPrt:Box( nLinPlus + nLin, nColPlus + 010, nLinPlus + nlinBox, nColPlus + 1100 )
	oPrt:Say( nLinPlus + nLin+40, nColPlus + 0230, "INSPETOR CAPAZ/CAPAZ INSPECTOR", oFont8An )
	
	// Assinatura Supervisor   
	oPrt:Box( nLinPlus + nLin, nColPlus + 1100, nLinPlus + nlinBox, nColPlus + 2150 )
	oPrt:Say( nLinPlus + nLin+40, nColPlus + 1500, "SUPERVISOR", oFont8An )
		
	// Assinatura Fiscalizacao   
	oPrt:Box( nLinPlus + nLin, nColPlus + 2150, nLinPlus + nlinBox, nColPlus + 3200 )
	oPrt:Say( nLinPlus + nLin+40, nColPlus + 2450, "FISCALIZAÇÃO/FISCALIZATION", oFont8An )
Endif
	
//Campo Assinatura Inspetor	
nLin += 100
If lImprime
	nLinBox := nLin + 200
	oPrt:Box( nLinPlus + nLin, nColPlus + 010, nLinPlus + nlinBox, nColPlus + 1100 )
	
	//Campo Assinatura Supervisor	
	nLinBox := nLin + 200
	oPrt:Box( nLinPlus + nLin, nColPlus + 1100, nLinPlus + nlinBox, nColPlus + 2150 )
			
	//Campo Assinatura Fiscalizacao	
	nLinBox := nLin + 200
	oPrt:Box( nLinPlus + nLin, nColPlus + 2150, nLinPlus + nlinBox, nColPlus + 3200 )
Endif
	
Return NIL