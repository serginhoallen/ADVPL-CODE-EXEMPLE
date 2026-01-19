#Include 'Protheus.ch'

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³TM250COND ºAutor  ³ Experfite          º Data ³  10/12/13   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Permite alterar a condição de pagamento no momento da li-  º±±
±±º          ³ beração do contrato de carreteiro                          º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AMBIPAR                                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function TM250COND()

Local   cCondPag := SA2->A2_COND
Local   nOpcao   := 0
Private _cCond   := cCondPag
Private _cDescri := Posicione('SE4',1,xFilial('SE4')+cCondPag,'E4_DESCRI')

If 'TMSA251' $ FunName()
	DEFINE MSDIALOG oDlg FROM 00,00 TO 090,350 PIXEL TITLE 'Condição Pagto '+AllTrim(SA2->A2_NREDUZ)
	
	@ 011,005 SAY Posicione( 'SX3',2,'A2_COND','X3_TITULO') SIZE 100,15 COLOR CLR_HBLUE PIXEL
	@ 010,045 MSGET _cCond   F3 "SE4" PICTURE  PesqPict("SA2","A2_COND") SIZE 6,9 VALID ValidCond() PIXEL
	@ 010,075 MSGET _cDescri WHEN .F. SIZE 95,9 PIXEL
	
	DEFINE SBUTTON FROM 30,115 TYPE 1 OF oDlg ENABLE ACTION (nOpcao := 1,oDlg:End())
	DEFINE SBUTTON FROM 30,145 TYPE 2 OF oDlg ENABLE ACTION (nOpcao := 0,oDlg:End())     
	
	ACTIVATE MSDIALOG oDlg CENTERED
	
	If nOpcao == 1
		cCondPag := _cCond 
		RecLock('SA2',.F.)
		SA2->A2_COND := cCondPag
		MsUnLock()
	EndIf
EndIf	

Return cCondPag    


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Validação da digitação da condição de pagamento³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Static Function ValidCond()

Local aAreaSE4 := SE4->(GetArea())

_cDescri := ''

SE4->(dbSetOrder(1))
If SE4->(dbSeek(xFilial('SE4')+_cCond))
	_cDescri := SE4->E4_DESCRI
Else
	Help('REGNOIS',,'')
EndIf

RestArea(aAreaSE4)	
		
Return _cDescri
