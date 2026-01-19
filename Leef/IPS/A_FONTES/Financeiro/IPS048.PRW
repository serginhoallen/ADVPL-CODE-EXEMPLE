#Include "RwMake.ch"
#INCLUDE "MSOLE.CH"
#include "TOPCONN.ch"
#define DESLOC_ETQ 1400
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ MATR710  ³ Autor ³ Paulo Boschetti       ³ Data ³ 13.05.92 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Etiquetas para os volumes                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ MATR710(void)                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ ATUALIZACOES SOFRIDAS DESDE A CONSTRUCAO INICIAL.                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ PROGRAMADOR  ³ DATA   ³ BOPS ³  MOTIVO DA ALTERACAO                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
// Adaptada para a petroquimikca do sul


user Function IPS048()

PRIVATE nLinha        := 0 // Contador
PRIVATE oDlg		    := NIL
//PRIVATE oWord			:= NIL
PRIVATE nX			:= 0
PRIVATE cAcessaSE1    := &( " { || " + ChkRH( "IPS048" , "SA1" , "1" ) + " } " )
Private	 cPerg		:= PADR("IPS048",10)
Private nSaldo       :=0
Pergunte(cPerg,.F.)

@ 096,042 TO 323,505 DIALOG oDlg TITLE "Etiqueta(s) de Clientes(s)"
@ 008,010 TO 084,222
@ 018,020 SAY ""
@ 030,020 SAY ""
@ 095,042 BMPBUTTON TYPE 5 					   ACTION Pergunte(cPerg,.T.)
@ 095,072 BUTTON "Imprime"          SIZE 55,13 ACTION fimp(1)
@ 095,187 BMPBUTTON TYPE 2 ACTION Close(oDlg)
ACTIVATE MSDIALOG oDlg Centered

Return( NIL )

Static Function fImp()


oFont1 :=     TFont():New("Arial Black"      	  ,09,08,,.F.,,,,,.F.)
oFont2 :=     TFont():New("Arial Black"      	  ,09,10,,.T.,,,,,.F.)
oFont3 :=     TFont():New("Arial Black"		      ,09,10,,.T.,,,,,.F.)
oFont4 := 	  TFont():New("Arial Black"      	  ,09,12,,.T.,,,,,.F.)
oFont5 := 	  TFont():New("Arial Black"      	  ,09,18,,.T.,,,,,.F.)
oFont6 := 	  TFont():New("Arial Black"      	  ,09,06,,.T.,,,,,.F.)
oFont7 := 	  TFont():New("Arial Black"           ,09,07,,.T.,,,,,.F.)
oFont8 := 	  TFont():New("Arial Balck"           ,09,08,,.T.,,,,,.F.)
oFont9 := 	  TFont():New("Times New Roman"       ,09,14,,.T.,,,,,.F.)
oFont10 := 	  TFont():New("Times New Roman"       ,09,10,,.T.,,,,,.F.)
oPrn:=TMSPrinter():New()

oprn:startpage()

PRIVATE CbTxt
PRIVATE titulo := "Etiquetas cadastro de Clientes"
PRIVATE cDesc1 := "Este programa   ira emitir as etiquetas"
PRIVATE cDesc2 := "para cfe. cadastro de clientes."
PRIVATE cDesc3 := ""
PRIVATE nTipo, nOrdem
PRIVATE CbCont,cabec1,cabec2
PRIVATE tamanho:= "M"
PRIVATE limite := 80
PRIVATE lContinua := .T.
PRIVATE nVolume := 0
PRIVATE nVolumex:= 0
PRIVATE nVol1   :=0
PRIVATE aEtiq[4,2]
PRIVATE nEtiqueta := 1
PRIVATE nEtiqTot:=0
PRIVATE nEtiqNum:=0  // total de etiquetas
PRIVATE nFolha:=1  //controle das folhas
PRIVATE G := 1
PRIVATE I := 1
PRIVATE J := 1
PRIVATE aOrd      := {  "Etiqueta" }	//" Etiqueta - 36 X 81mm  4 colunas "
PRIVATE aImp      := 0
PRIVATE nEstaOk   := 0
PRIVATE nContCol  := 1
PRIVATE cPedi     := ""
PRIVATE cX
PRIVATE cIndex
PRIVATE lRet      := .F.
PRIVATE cCadastro := "Etiquetas de clientes"
PRIVATE _n_Lin:= 0

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Definicao do cabecalho e tipo de impressao do relatorio      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cbtxt    := SPACE(10)
cbcont   := 0
li       := 073
col      := 30
m_pag    := 1

titulo := "ETIQUETAS PARA CLIENTES"
cabec1 := ""
cabec2 := ""

nTipo  := 18

nOrdem := 1


IF Mv_Par04 == 1 ////Parametros Acima ---- O Usuario digitou os Codigo de Clientes que serao impressos
	
	// Os 2 primeiro parametro possuem somente 34 caracteres e o 3º parametro possui 27 Caracteres
	// 000000,000000,000000,000000,000000
	// 1234567890123456789012345678901234
	
	cClientes := ''
	For _nCl := 1 To 3
		
		_cParam           := 'MV_PAR'+PADL(ALLTRIM(STR(_nCl,2,0)),2,'0')
		_cString_original := &_cParam
		
		IF !Empty(_cString_original)
			IF _nCl > 1 //Do 2º parametro em diante
				cClientes += ","
			EndIF
			cClientes += "'" + SubStr(_cString_original, 1, 6)+"'"
			IF !Empty(SubStr(_cString_original, 8, 6))
				cClientes += ",'" + SubStr(_cString_original,8,6)+"'"
				IF !Empty(SubStr(_cString_original,15, 6))
					cClientes += ",'"+ SubStr(_cString_original,15, 6)+"'"
					IF !Empty(SubStr(_cString_original,22, 6))
						cClientes += ",'"+substr(_cString_original,22, 6)+"'"
						IF !Empty(SubStr(_cString_original,29,6)) .And. _nCl < 3 //Ultimo Parametro cabem 4 Clientes
							cClientes += ",'"+substr(_cString_original,29, 6)+"'"
						EndIF
					EndIF
				EndIF
			EndIF
		EndIF
	Next
	
	// Esta rotina devera criar a String cClientes da seguinte forma '000001','000002','000003','000004'
	
	DbSelectArea("SA1")
	nRec_SA1 := Recno()
	
	cQuery := "SELECT *,R_E_C_N_O_ AS REGISTRO FROM " + RetSQLName('SA1') +" WHERE A1_FILIAL= '"+ xFilial('SA1') +"' AND "
	cQuery += " A1_COD IN ( "+cClientes+" ) AND (D_E_L_E_T_ <> '*')"
	
	DbUseArea(.T.,'TOPCONN', TCGenQry(,,cQuery),'T01', .F., .T.)
	
	// Caso o usuario queira informar aLGUMA Letra no inicio da Etiqueta
	If !EMPTY(MV_PAR08)
		PRIVATE aEtiq[5,2]
	Else
		PRIVATE aEtiq[4,2]
	Endif
	
	DbSelectArea("T01")
	DbGotop()
	ProcRegua(RecCount())
	While !Eof()
		
		IncProc()
		
		
		If nEtiqNum < Mv_par07 .and. nFolha = 1
			nEtiqueta :=0
			For nEtiNum= 1 TO  (MV_Par07)
				nEtiqNum++
				nEtiqueta++
				iF nEtiqueta = 2	// somente se passar das 2 primeiras etiquetas ou seja a primeira fila
					nEtiqTot++
					nEtiqueta:=0
					if nEtiqTot> 1		// Conta linha so se ja imprimiu as primeira fila
						
						If !Empty(Mv_par08)
							Li:=li +300
						Else
							Li:=li +240
							
						Endif
					Endif
				Endif
			Next
			nEtiqTot:= nEtiqTot - 1
			nEtiqueta:=1
		Endif
		
		
		
		
		IF (nEtiqueta=1 .and.mv_par07= 0) .or. (nEtiqNum =1 .and.Mv_par07> 0).or. (nEtiqNum = 3 .and. Mv_par07> 0).or.(nEtiqNum = 5 .and. Mv_par07> 0).or.( nEtiqNum = 7.and. Mv_par07> 0).or. ( nEtiqNum = 9.and. Mv_par07> 0);
			.or.(nEtiqNum = 11.and. Mv_par07> 0).or.( nEtiqNum = 13.and. Mv_par07> 0).or. ( nEtiqNum = 15.and. Mv_par07> 0).or. (nEtiqNum =17 .and. mv_par07>0);
			.or.(nEtiqNum = 19.and. Mv_par07> 0).or.(nFolha >1 .and. nEtiqueta =1)
			
			If !empty(Mv_par08)
				if nEtiqueta = 2
					aEtiq[1,nEtiqueta] :=""
					aEtiq[2,nEtiqueta] :=""
					aEtiq[3,nEtiqueta] :=""
					aEtiq[4,nEtiqueta] :=""
					aEtiq[5,nEtiqueta] :=""
					nEtiqueta:=1
					nEtiqtot:=nEtiqTot + 1
				Endif
				
				aEtiq[1,nEtiqueta] :=MV_PAR08
				aEtiq[2,nEtiqueta] :=T01->A1_NOME
				aEtiq[3,nEtiqueta] :=T01->A1_END
				aEtiq[4,nEtiqueta] :=T01->A1_MUN + "-" +SA1->A1_est
				aEtiq[5,nEtiqueta] :=T01->A1_CEP
				nEtiqNum++
			Else
				if nEtiqueta = 2
					aEtiq[1,nEtiqueta] :=""
					aEtiq[2,nEtiqueta] :=""
					aEtiq[3,nEtiqueta] :=""
					aEtiq[4,nEtiqueta] :=""
					
					nEtiqueta:=1
					
					nEtiqtot:=nEtiqTot + 1
					
				Endif
				
				
				aEtiq[1,nEtiqueta] :=T01->A1_NOME
				aEtiq[2,nEtiqueta] :=T01->A1_END
				aEtiq[3,nEtiqueta] :=T01->A1_MUN + "-" +SA1->A1_est
				aEtiq[4,nEtiqueta] :=T01->A1_CEP
				nEtiqNum++
			Endif
		Elseif (nEtiqueta == 2 .and.mv_par07 = 0).or.(nEtiqNum =2 .and.Mv_par07> 0).or. (nEtiqNum = 4 .and. Mv_par07> 0).or.(nEtiqNum = 6 .and. Mv_par07> 0).or.( nEtiqNum = 8.and. Mv_par07> 0).or. ( nEtiqNum = 10.and. Mv_par07> 0);
			.or.(nEtiqNum = 12 .and. Mv_par07> 0).or.( nEtiqNum = 14.and. Mv_par07> 0).or. ( nEtiqNum = 16.and. Mv_par07> 0).or. (nEtiqNum = 18.and. Mv_par07> 0) .or.(nEtiqNum = 20.and. Mv_par07> 0).or. (nFolha > 1 .and. nEtiqueta =2)
			
			If !empty(Mv_par08)
				if nEtiqueta = 1
					aEtiq[1,nEtiqueta] :=""
					aEtiq[2,nEtiqueta] :=""
					aEtiq[3,nEtiqueta] :=""
					aEtiq[4,nEtiqueta] :=""
					aEtiq[5,nEtiqueta] :=""
					
					nEtiqueta:=2
				ENdif
				
				aEtiq[1,nEtiqueta] :=MV_PAR08
				aEtiq[2,nEtiqueta] :=T01->A1_NOME
				aEtiq[3,nEtiqueta] :=T01->A1_END
				aEtiq[4,nEtiqueta] :=T01->A1_MUN + "-" +SA1->A1_est
				aEtiq[5,nEtiqueta] :=T01->A1_CEP
				
			Else
				if nEtiqueta = 1
					aEtiq[1,nEtiqueta] :=""
					aEtiq[2,nEtiqueta] :=""
					aEtiq[3,nEtiqueta] :=""
					aEtiq[4,nEtiqueta] :=""
					
					
					nEtiqueta:=2
				Endif
				
				aEtiq[1,nEtiqueta] :=T01->A1_NOME
				aEtiq[2,nEtiqueta] :=T01->A1_END
				aEtiq[3,nEtiqueta] :=T01->A1_MUN + "-" +SA1->A1_est
				aEtiq[4,nEtiqueta] :=T01->A1_CEP
				
			Endif
			nEtiqueta:=1
			nEtiqtot:=nEtiqTot + 1
			nEtiqNum++
			
			If !empty(mv_par08)
				For I:= 1 TO 5
					For J:=1 TO 2
						If I = 2
							oprn:Say(li,col,aEtiq[i,j] ,oFont3,100)
						Else
							oprn:Say(li,col,aEtiq[i,j] ,oFont8,100)
						Endif
						//@Li , COL  Psay aEtiq[I,J]
						COL += DESLOC_ETQ
					Next j
					Li:=li +60
					COL := 30
				Next I
				For I:= 1 TO 5
					For J:=1 TO 2
						aEtiq[I,J] := ""
					NEXT J
				NEXT I
				Li:=li + 60
				nEtiqueta:=0
			Else
				
				For I:= 1 TO 4
					For J:=1 TO 2
						If I = 1
							oprn:Say(li,col,aEtiq[i,j] ,oFont3,100)
						Else
							oprn:Say(li,col,aEtiq[i,j] ,oFont8,100)
						Endif
						//@Li , COL  Psay aEtiq[I,J]
						COL += DESLOC_ETQ
					Next j
					Li:=li +60
					COL := 30
				Next I
				For I:= 1 TO 4
					For J:=1 TO 2
						aEtiq[I,J] := ""
					NEXT J
				NEXT I
				Li:=li + 60
				nEtiqueta:=0
				If nEtiqTot = 10
					oprn:endpage()
					oprn:startpage()
					nEtiqTot:=1
					li:=060
					nFolha++
				Endif
				
				
				
			Endif
			
		Endif
		
		
		
		DbSelectArea("T01")
		DbSkip()
		nEtiqueta++
	EndDO
	T01->(DbCloseArea())
	
Else
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Analisa o parametro mv_par04                                 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	dbSelectArea("SA1")
	If mv_par04 == 1
		cIndex := CriaTrab(nil,.f.)
		IndRegua("SA1",cIndex,"A1_COD+A1_LOJA",,,"Selecionando Registros..." )
	Else
		dbSetOrder(3)
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Acesso nota fiscal informada pelo usuario                    ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea("SA1")
	DbSetorder(1)
	dbSeek(xFilial("SA1")+mv_par05,.F.)
	
	///SetRegua(RecCount())		// Total de Elementos da regua
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Faz manualmente porque nao chama a funcao Cabec()                 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	//@ 0,0 Psay AvalImp(Limite)
	
	// Caso o usuario queira informar aLGUMA Letra no inicio da Etiqueta
	If !EMPTY(MV_PAR08)
		PRIVATE aEtiq[5,2]
	Else
		PRIVATE aEtiq[4,2]
	Endif
	
	While !eof() .and. lContinua .And. xFilial()==A1_FILIAL .And. A1_COD <= mv_par06
		//IncRegua()
		
		IF lEnd
			@PROW()+5,001 Psay "CANCELADO PELO OPERADOR"
			lContinua := .F.
			EXIT
		Endif
		
		If nEtiqNum < Mv_par07 .and. nFolha = 1
			nEtiqueta :=0
			For nEtiNum= 1 TO  (MV_Par07)
				nEtiqNum++
				nEtiqueta++
				iF nEtiqueta = 2	// somente se passar das 2 primeiras etiquetas ou seja a primeira fila
					nEtiqTot++
					nEtiqueta:=0
					if nEtiqTot> 1		// Conta linha so se ja imprimiu as primeira fila
						
						If !Empty(Mv_par08)
							Li:=li +300
						Else
							Li:=li +240
							
						Endif
					Endif
				Endif
			Next
			nEtiqTot:= nEtiqTot - 1
			nEtiqueta:=1
		Endif
		
		
		
		
		IF (nEtiqueta=1 .and.mv_par07= 0) .or. (nEtiqNum =1 .and.Mv_par07> 0).or. (nEtiqNum = 3 .and. Mv_par07> 0).or.(nEtiqNum = 5 .and. Mv_par07> 0).or.( nEtiqNum = 7.and. Mv_par07> 0).or. ( nEtiqNum = 9.and. Mv_par07> 0);
			.or.(nEtiqNum = 11.and. Mv_par07> 0).or.( nEtiqNum = 13.and. Mv_par07> 0).or. ( nEtiqNum = 15.and. Mv_par07> 0).or. (nEtiqNum =17 .and. mv_par07>0);
			.or.(nEtiqNum = 19.and. Mv_par07> 0).or.(nFolha >1 .and. nEtiqueta =1)
			
			If !empty(Mv_par08)
				if nEtiqueta = 2
					aEtiq[1,nEtiqueta] :=""
					aEtiq[2,nEtiqueta] :=""
					aEtiq[3,nEtiqueta] :=""
					aEtiq[4,nEtiqueta] :=""
					aEtiq[5,nEtiqueta] :=""
					nEtiqueta:=1
					nEtiqtot:=nEtiqTot + 1
				Endif
				
				aEtiq[1,nEtiqueta] :=MV_PAR08
				aEtiq[2,nEtiqueta] :=SA1->A1_NOME
				aEtiq[3,nEtiqueta] :=SA1->A1_END
				aEtiq[4,nEtiqueta] :=SA1->A1_MUN + "-" +SA1->A1_est
				aEtiq[5,nEtiqueta] :=SA1->A1_CEP
				nEtiqNum++
			Else
				if nEtiqueta = 2
					aEtiq[1,nEtiqueta] :=""
					aEtiq[2,nEtiqueta] :=""
					aEtiq[3,nEtiqueta] :=""
					aEtiq[4,nEtiqueta] :=""
					nEtiqueta:=1
					nEtiqtot:=nEtiqTot + 1
				Endif
				
				
				aEtiq[1,nEtiqueta] :=SA1->A1_NOME
				aEtiq[2,nEtiqueta] :=SA1->A1_END
				aEtiq[3,nEtiqueta] :=SA1->A1_MUN + "-" +SA1->A1_est
				aEtiq[4,nEtiqueta] :=SA1->A1_CEP
				nEtiqNum++
			Endif
		Elseif (nEtiqueta == 2 .and.mv_par07 = 0).or.(nEtiqNum =2 .and.Mv_par07> 0).or. (nEtiqNum = 4 .and. Mv_par07> 0).or.(nEtiqNum = 6 .and. Mv_par07> 0).or.( nEtiqNum = 8.and. Mv_par07> 0).or. ( nEtiqNum = 10.and. Mv_par07> 0);
			.or.(nEtiqNum = 12 .and. Mv_par07> 0).or.( nEtiqNum = 14.and. Mv_par07> 0).or. ( nEtiqNum = 16.and. Mv_par07> 0).or. (nEtiqNum = 18.and. Mv_par07> 0) .or.(nEtiqNum = 20.and. Mv_par07> 0).or. (nFolha > 1 .and. nEtiqueta =2)
			
			If !empty(Mv_par08)
				if nEtiqueta = 1
					aEtiq[1,nEtiqueta] :=""
					aEtiq[2,nEtiqueta] :=""
					aEtiq[3,nEtiqueta] :=""
					aEtiq[4,nEtiqueta] :=""
					aEtiq[5,nEtiqueta] :=""
					
					nEtiqueta:=2
				ENdif
				
				aEtiq[1,nEtiqueta] :=MV_PAR08
				aEtiq[2,nEtiqueta] :=SA1->A1_NOME
				aEtiq[3,nEtiqueta] :=SA1->A1_END
				aEtiq[4,nEtiqueta] :=SA1->A1_MUN + "-" +SA1->A1_est
				aEtiq[5,nEtiqueta] :=SA1->A1_CEP
				
			Else
				if nEtiqueta = 1
					aEtiq[1,nEtiqueta] :=""
					aEtiq[2,nEtiqueta] :=""
					aEtiq[3,nEtiqueta] :=""
					aEtiq[4,nEtiqueta] :=""
					
					
					nEtiqueta:=2
				Endif
				
				aEtiq[1,nEtiqueta] :=SA1->A1_NOME
				aEtiq[2,nEtiqueta] :=SA1->A1_END
				aEtiq[3,nEtiqueta] :=SA1->A1_MUN + "-" +SA1->A1_est
				aEtiq[4,nEtiqueta] :=SA1->A1_CEP
				
			Endif
			nEtiqueta:=1
			nEtiqtot:=nEtiqTot + 1
			nEtiqNum++
			
			If !empty(mv_par08)
				For I:= 1 TO 5
					For J:=1 TO 2
						If I = 2
							oprn:Say(li,col,aEtiq[i,j] ,oFont3,100)
						Else
							oprn:Say(li,col,aEtiq[i,j] ,oFont8,100)
						Endif
						//@Li , COL  Psay aEtiq[I,J]
						COL += DESLOC_ETQ
					Next j
					Li:=li +60
					COL := 30
				Next I
				For I:= 1 TO 5
					For J:=1 TO 2
						aEtiq[I,J] := ""
					NEXT J
				NEXT I
				Li:=li + 60
				nEtiqueta:=0
				If nEtiqTot = 10
					oprn:endpage()
					oprn:startpage()
					nEtiqTot:=1
					li:=060
					nFolha++
				Endif
				
			Else
				
				For I:= 1 TO 4
					For J:=1 TO 2
						If I = 1
							oprn:Say(li,col,aEtiq[i,j] ,oFont3,100)
						Else
							oprn:Say(li,col,aEtiq[i,j] ,oFont8,100)
						Endif
						//@Li , COL  Psay aEtiq[I,J]
						COL += DESLOC_ETQ
					Next j
					Li:=li +60
					COL := 30
				Next I
				For I:= 1 TO 4
					For J:=1 TO 2
						aEtiq[I,J] := ""
					NEXT J
				NEXT I
				Li:=li + 60
				nEtiqueta:=0
				If nEtiqTot = 10
					oprn:endpage()
					oprn:startpage()
					nEtiqTot:=1
					li:=060
					nFolha++
				Endif
				
				
				
			Endif
			
		Endif
		
		
		
		
		dbSelectArea("SA1")
		dbSkip()
		nEtiqueta++
	End
	
Endif


If nOrdem == 1
	
	If !Empty(MV_Par08)
		For I:= 1 TO 5
			For J:=1 TO 2
				If !EMPTY(aEtiq[I,J])
					If I = 1
						oprn:Say(li,col,aEtiq[i,j] ,oFont3,100)
					Else
						oprn:Say(li,col,aEtiq[i,j] ,oFont8,100)
					endif
					//@Li , COL  Psay aEtiq[I,J]
					COL += DESLOC_ETQ
				EndIf
			NEXT J
			Li:=li+60
			COL :=30
		Next I
	Else
		For I:= 1 TO 4
			For J:=1 TO 2
				If !EMPTY(aEtiq[I,J])
					If I = 1
						oprn:Say(li,col,aEtiq[i,j] ,oFont3,100)
					Else
						oprn:Say(li,col,aEtiq[i,j] ,oFont8,100)
					endif
					//@Li , COL  Psay aEtiq[I,J]
					COL += DESLOC_ETQ
				EndIf
			NEXT J
			Li:=li+60
			COL :=30
		Next I
	Endif
EndIf
oprn:endpage()
oprn:PREVIEW()
//oprn:setup()  //IMPRIME
oprn:end()
//Ms_Flush()

Setprc(0,0)
Return
