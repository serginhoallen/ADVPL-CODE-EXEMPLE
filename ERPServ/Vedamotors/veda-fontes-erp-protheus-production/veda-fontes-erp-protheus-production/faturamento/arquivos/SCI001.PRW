#include "rwmake.ch"

User Function SCI001

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³SCI001 º Autor ³ Alexandre F de Camargoº Data ³  08-09-04   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Exportacao de Dados SCI Versao 3.06 - 30/08/2000           º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Campo criado para SCI - E1_SCI - Caracter - 01.            º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

SetPrvt("CSAVCUR6,CSAVROW6,CSAVCOL6,CSAVCOR6,CSAVSCR6,ACRA,lend")
SetPrvt("ANT,MV_PAR01,MV_PAR02,MV_PAR03,MV_PAR04,NOPC")
SetPrvt("CARQ,NHDLARQ,CESPACO,CESPFIM,CA1TIPO,CCGC")
SetPrvt("CVALPAG,CCENPAG,CDTPAG,CE1TIPO,CVALINT,CVALCEN")
SetPrvt("CDTEMIS,CDTVENC,CLINHA,CCGC,CRAZAO,CFANT,CNATEND")
SetPrvt("CEND,CCIDADE,CUF,CCEP,CDDDTEL,CTEL,CDDDFAX,CFAX,CEMAIL,CCLIDES,aStru")

aCRA      := { "Confirma" , "Redigita" , "Abandona" }
aNT       := { "Nao Gerados" , "Todos" }

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Mostra Mensagem do Programa                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

cMsg := "Este Programa ira gerar o arquivo Texto(.TXT) de Clientes " + chr(13)
cMsg := cMsg + "para o SCI - Atencao!! Clientes que nao tiverem CGC ou CPF" + chr(13)
cMsg := cMsg + "nao serao enviados !!" + chr(13)

If MsgBox(cMsg,"Geracao de Arquivo Texto","YESNO")
	Processa({|| FazProg() },"Geracao de Arquivo Texto")
Endif
Return

Static Function FazProg()

mv_par01:=ddatabase
mv_par02:="C:/SCI"+Strzero(Day(dDataBase),2)+Strzero(Month(dDataBase),2)+".TXT"
mv_par03:= Space(1)
mv_par04:= 0
mv_par05:=ddatabase
mv_par06:=ddatabase

nOpcAux	:= 0

@ 146,42 TO 430,430 DIALOG oBOTAO TITLE " Geracao Arquivo "

@ 10,05 say "Data Envio            " SIZE 100,10
@ 25,05 say "Contas a Receber      " SIZE 100,10
@ 40,05 say "Quer Negativar?(S/N)  " SIZE 100,10
@ 55,05 say "Dias Atraso a Tolerar " SIZE 100,10
@ 70,05 say "Emissao de: " 			 SIZE 100,10
@ 85,05 say "Emissao ate: " 	     SIZE 100,10

@ 10,60 Get mv_par01 Size 40,10
@ 25,60 Get mv_par02 PICTURE "@K!" Size 100,10
@ 40,60 Get mv_par03 PICTURE "@K!" VALID mv_par03 $ "SN" Size 10,10
@ 55,60 Get mv_par04 PICTURE "@E 999" Size 10,10
@ 70,60 Get mv_par05 Size 40,10
@ 85,60 Get mv_par06 Size 40,10 

@ 10,160 BMPBUTTON TYPE 1 ACTION (nOpcAux:=1,Close(oBOTAO)) //Processa({|| OkBotao()},"Gerando Arquivo de Clientes ...")
@ 30,160 BMPBUTTON TYPE 2 ACTION (nOpcAux:=0,Close(oBOTAO))

ACTIVATE DIALOG oBOTAO CENTERED

If nOpcAux==1
	Processa({|lEnd| OkBotao()},"Gerando Arquivo de Clientes ...")
Endif

Return

Static Function OkBotao

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Gera Arquivo de Contas a Receber                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

If !Empty(mv_par02)
	
	cArq:=alltrim(mv_par02)
	
	If File(cArq)
		ferase(cArq)
	Endif
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Criacao do arquivo texto informado.                          ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	nHdl	:= fCreate(cArq)
	cEOL    := "CHR(13)+CHR(10)"
	If Empty(cEOL)
		cEOL := CHR(13)+CHR(10)
	Else
		cEOL := Trim(cEOL)
		cEOL := &cEOL
	Endif
	
	If nHdl == -1
		MsgAlert("O arquivo de nome "+AllTrim(cArq)+" nao pode ser executado! Verifique os parametros.","Atencao!")
		Return
	Endif
	
	nTamLin :=0
	cLin := ''
	cCpo := ''
	
	
	dbSelectArea("SA1")
	dbsetorder(3)//FILIAL+CGC
	dbgotop()
	ProcRegua(Reccount())
//	While !Eof() .and. SA1->A1_FILIAL == xFilial("SA1")
	While !Eof()
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Movimenta a Regua de processamento  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		
		Incproc("Nome: "+SA1->A1_NREDUZ)		
		
		If Empty(SA1->A1_CGC)
			dbSelectArea("SA1")
			dbSkip()
			Loop
		Endif 		               
		
		If Empty(SA1->A1_PRICOM)
			dbSelectArea("SA1")
			dbSkip()
			Loop
		Endif 				
		
		If Len(Alltrim(SA1->A1_CGC)) == 14
			cA1Tipo := "J"      
			cCGC    := SA1->A1_CGC
			cFant   := Subs(SA1->A1_NREDUZ + Space(35),1,55)
		Else
			cA1Tipo := "F"
			cRG     := Space(20)
			cOrgEmi := Space(4)
			cCGC    := Substr(SA1->A1_CGC,1,11)
		Endif
		
		cRazao   := Subs(SA1->A1_NOME + Space(15),1,55)
		cNatEnd  := Space(1)
		cEnd     := Subs(SA1->A1_END + Space(30),1,70)
		cCidade  := Subs(SA1->A1_MUN + Space(15),1,30)
		cUF      := SA1->A1_EST
		cCEP     := SA1->A1_CEP
		cDDDTel  := Space(4)
		cTel     := Space(10)
		cDDDFax  := Space(4)
		cFax     := Space(10)
		cEmail   := Subs(SA1->A1_EMAIL + Space(20),1,50)
		cCliDes  := strzero(month(SA1->A1_PRICOM),2) + strzero(year(SA1->A1_PRICOM),4)
		
		dbSelectArea("SE1")
		DbSetOrder(2)
		dbseek(xFilial("SE1")+SA1->A1_COD+SA1->A1_LOJA,.t.)
		While !Eof() .and. SE1->E1_FILIAL == xFilial("SE1") ;
			.and. SA1->A1_COD  == SE1->E1_CLIENTE;
			.and. SA1->A1_LOJA == SE1->E1_LOJA
						
			If !Empty(SE1->E1_FATURA)
		    	SE1->(DbSkip())
				Loop
			EndIf
			
			If !Empty(SE1->E1_STATUS=="A") .AND.(!EMPTY(SE1->E1_BAIXA))
		    	SE1->(DbSkip())
				Loop
			EndIf    
			
			If !Empty(SE1->E1_STATUS=="B") .AND.(SE1->E1_VALLIQ == 0)
		    	SE1->(DbSkip())
				Loop
			EndIf    
			
			If SE1->E1_TIPO $ "NCC"
				SE1->(DbSkip())
				Loop
			EndIf 
			
			If DTOS(SE1->E1_EMISSAO) < DTOS(mv_par05)  .OR. DTOS(SE1->E1_EMISSAO) > DTOS(mv_par06)
		    	SE1->(DbSkip())
				Loop
			EndIf   
			
			If DTOS(SA1->A1_PRICOM) > DTOS(SE1->E1_EMISSAO)
		    	SE1->(DbSkip())
				Loop
			EndIf
			
			If DTOS(SE1->E1_EMISSAO) > DTOS(SE1->E1_VENCREA)
		    	SE1->(DbSkip())
				Loop
			EndIf			
			
			If cA1Tipo == "J" .or. cA1Tipo == "U"
				nTamLin := 387
				cLin := Space(nTamLin)+cEOL // Variavel para criacao da linha do registros para gravacao
			Else
				nTamLin := 354
				cLin := Space(nTamLin)+cEOL // Variavel para criacao da linha do registros para gravacao
			Endif
			
			cValpag := Space(11)
			cCenpag := Space(02)
			cDtPag  := Space(08)
			
			If !Empty(SE1->E1_BAIXA) .and. SE1->E1_SALDO == 0.00
				cValpag := Str(Int(SE1->E1_VALLIQ),11)
				cCenpag := Substr(Alltrim(str(((SE1->E1_VALLIQ) - Int(SE1->E1_VALLIQ)))),3,2)
				
				If Empty(cCenpag)
					cCenpag := "00"
				Elseif Len(cCenpag) == 1
					cCenpag = cCenpag + "0"
				Endif
				
				cDtPag  := Strzero(Day(SE1->E1_BAIXA),2) + Strzero(Month(SE1->E1_BAIXA),2) + Strzero(Year(SE1->E1_BAIXA),4)
				
				If (SE1->E1_BAIXA-SE1->E1_VENCREA) > mv_par04 .and. mv_par03 == "S" //Se esta fora do limite toleravel de atrasos
					cA1Tipo := iif(cA1Tipo=="J","U",iif(cA1Tipo=="F","I",cA1Tipo))
				Endif
			Endif
			
			If SE1->E1_TIPO $ "CH /DP /FT /NF "
				cE1Tipo := Substr(SE1->E1_TIPO,1,1)
			Else
				cE1Tipo := "O"
			Endif
			cValInt := Str(Int(SE1->E1_VALOR),11)
			cValCen := Substr(Alltrim(Str(((SE1->E1_VALOR) - Int(SE1->E1_VALOR)))),3,2)
			
			If Empty(cValCen)
				cValCen := "00"
			Elseif Len(cValCen) == 1
				cValCen = cValCen + "0"
			Endif
			
			If DTOS(SE1->E1_EMISSAO) == DTOS(SE1->E1_VENCREA)
				cDtEmis := Space(08)
			Else	
				cDtEmis := Strzero(Day(SE1->E1_EMISSAO),2) + Strzero(Month(SE1->E1_EMISSAO),2) + Strzero(Year(SE1->E1_EMISSAO),4)
			EndIf	
			
			cDtVenc := Strzero(Day(SE1->E1_VENCREA),2) + Strzero(Month(SE1->E1_VENCREA),2) + Strzero(Year(SE1->E1_VENCREA),4)
			
			If cA1Tipo == "J" .OR. cA1Tipo == "U"
				cLinha := cA1Tipo+cCGC+cRazao+cFant+cNatEnd+cEnd+cCidade+cUF+cCEP+cDDDTel+cTel+;
				cDDDFax+cFax+cEmail+cCliDes+se1->e1_prefixo+se1->e1_num+se1->e1_parcela+;
				Substr(se1->e1_tipo,1,2)+cE1Tipo+"R$  "+cValInt+cValCen+cValpag+cCenpag+;
				cDtEmis+cDtVenc+cDtPag
				cLin := Stuff(cLin,01,387,cLinha)
				If fWrite(nHdl,cLin,Len(cLin)) != Len(cLin)
					If !MsgAlert("Ocorreu um erro na gravacao do arquivo. Continua?","Atencao!")
						Exit
					Endif
				Endif
			Else
				cLinha := cA1Tipo+cCGC+cRG+cOrgEmi+cRazao+cNatEnd+cEnd+cCidade+cUF+cCEP+cDDDTel+cTel+;
				cDDDFax+cFax+cEmail+cCliDes+se1->e1_prefixo+se1->e1_num+se1->e1_parcela+;
				Substr(se1->e1_tipo,1,2)+cE1Tipo+"R$  "+cValInt+cValCen+cValpag+cCenpag+;
				cDtEmis+cDtVenc+cDtPag
				cLin := Stuff(cLin,01,354,cLinha)
				If fWrite(nHdl,cLin,Len(cLin)) != Len(cLin)
					If !MsgAlert("Ocorreu um erro na gravacao do arquivo. Continua?","Atencao!")
						Exit
					Endif
				Endif
			Endif
			
			dbSelectArea("SE1")
			dbSkip()
		End
		dbSelectArea("SA1")
		dbskip()
	End
Endif

//Close(oBOTAO)
fClose(nHdl)
Set Filter To
Return
