#INCLUDE "RWMAKE.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "TOPCONN.ch"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao	 ³ SPUEIDP  ³ Autor ³ Josue Valente      ³ Data ³ 10/ABR/2013 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Impressao de Etiquetas de Estoque - Eltron                  ±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ SCHALTER LTDA            								  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
User Function SPUEIDP()
Local cString:= ""
Local wnRel  := ""
Local cPerg	 := "SPUEIDP   "
Local titulo := "Etiquetas"
Local cDesc1 := "Imprime Etiquetas de Estoque"
Local cDesc2 :=""
Local cDesc3 :=""

Private aReturn := { "Zebrado", 1, "Administração", 1, 2, 1, "",1 }
Private nomeprog:="SPUEIDP"
Private nLastKey := 0

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis utilizadas para Impressao do Cabecalho e Rodape ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Cbtxt 	:= ""
cbcont	:= 0
li 		:= 0
m_pag 	:= 1

AjustSX1()

If Pergunte(cPerg,.T.)
	RptStatus({|lEnd| SIMEST()},Titulo)
EndiF

Return 

Static Function SIMEST()
Local nx := 0            
Local cPorta := "LPT1" 
Local cfornc := ""
Local cDesc  := ""       
Local cRev   := ""         
Local cEnd   := "" 
Local nCont  := 1    
Local cVol   := ""   
Local nVol   := 0
Local uUm    := ""

DbSelectArea("SB1")
dbSetOrder(1)
If DbSeek (xFilial("SB1") + MV_PAR01)

	Do While !Eof() .and. SB1->B1_COD >= MV_PAR01 .and. SB1->B1_COD <= MV_PAR02 .and. xFilial("SB1") == SB1->B1_FILIAL

		MSCBPRINTER("ELTRON",cPorta,,95,.f.,,,,) 
		MSCBCHKStatus(.T.)

	//	MSCBLOADGRF("SIGA.PCX")

		MSCBBEGIN(1,6,95)                            
	//	MSCBGRAFIC(04,02,"SIGA")                   

		MSCBBOX(10,30,90,95,2)
	//	MSCBBOX(10,30,90,100,2)

	//	MSCBLineH(30,06,71,2) 
	//	MSCBLineH(05,12,71,2) 
	//	MSCBLineH(05,18,71,2) 
	//	MSCBLineV(30,1,1.3,90) //Monta Linha Vertical
		MSCBSAY(15,35,"SCHALTER - Identificação de Produtos","N","2","1,2") 

		MSCBSAYBAR(30,45, AllTrim(SB1->B1_COD) ,'N','1',15,.T.,.F.,,,2,2,,,,)

		MSCBSAY(15,65,"PRODUTO: ", "N", "2", "1,2") 
		MSCBSAY(30,65,AllTrim(SB1->B1_COD), "N", "2", "2,2") 
		MSCBSAY(15,75,SubStr(SB1->B1_DESC,1,40),"N","2","1,2")
		MSCBSAY(15,80,SubStr(SB1->B1_DESC,41,20),"N","2","1,2")
	
		MSCBEND()

		MSCBCLOSEPRINTER()

		dbSkip()

	EndDo
	
Endif

Return


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³Ajuste das perguntas
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
Static Function AjustSX1()

	Local aArea	    := GetArea()
	Local aRegs		:= {}
	Local i
	Local cPerg	 := "SPUEIDP   "

	AAdd(aRegs,{"01","Do Produto  ?","mv_ch1","C",15,0,0,"G","mv_par01","","",""})
	AAdd(aRegs,{"02","Ate Produto ?","mv_ch2","D",15,0,0,"G","mv_par02","","",""})
	//AAdd(aRegs,{"03","Volume   ?","mv_ch3","C",7,0,0,"G","mv_par03","","",""})
	//AAdd(aRegs,{"04","Fornec.  ?","mv_ch4","C",6,0,0,"G","mv_par04","","",""}) 
	//AAdd(aRegs,{"05","Loja     ?","mv_ch5","C",2,0,0,"G","mv_par05","","",""})
	//AAdd(aRegs,{"06","Produto  ?","mv_ch6","C",15,0,0,"G","mv_par06","","",""})   
	//AAdd(aRegs,{"07","Armazem  ?","mv_ch7","C",2,0,0,"G","mv_par07","","",""})
	//AAdd(aRegs,{"08","Revisao  ?","mv_ch8","C",3,0,0,"G","mv_par08","","",""})
	//AAdd(aRegs,{"09","Qtde     ?","mv_ch9","N",5,0,0,"G","mv_par09","","",""})
	//AAdd(aRegs,{"10","Impr. Ate  ?","mv_ch10","N",3,0,0,"G","mv_par10","","",""})  
	//AAdd(aRegs,{"11","Exibir End. ?","mv_ch11","N",1,0,0,"C","mv_par11","Sim","Nao",""})

	dbSelectArea("SX1")
	dbSetOrder(1)

	For i:=1 to Len(aRegs)

		dbSeek(cPerg+aRegs[i][1])

		If !Found() .or. aRegs[i][2]<> Rtrim(X1_PERGUNT)
			RecLock("SX1",!Found())
			SX1->X1_GRUPO   := cPerg
			SX1->X1_ORDEM   := aRegs[i][01]
			SX1->X1_PERGUNT := aRegs[i][02]
			SX1->X1_VARIAVL := aRegs[i][03]
			SX1->X1_TIPO    := aRegs[i][04]
			SX1->X1_TAMANHO := aRegs[i][05]
			SX1->X1_DECIMAL := aRegs[i][06]
			SX1->X1_PRESEL  := aRegs[i][07]
			SX1->X1_GSC     := aRegs[i][08]
			SX1->X1_VAR01   := aRegs[i][09]
			SX1->X1_DEF01   := aRegs[i][10]
			SX1->X1_DEF02   := aRegs[i][11]
			SX1->X1_DEF03   := aRegs[i][12]
			MsUnlock()
		Endif
	Next

	RestArea(aArea)

Return