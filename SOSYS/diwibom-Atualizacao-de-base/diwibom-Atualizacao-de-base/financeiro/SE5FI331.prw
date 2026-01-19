#include "rwmake.ch"
//#include "protheus.ch"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³NOVO7     ºAutor  ³Microsiga           º Data ³  10/09/14   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
user function SE5FI331()
	local _aArea  := GetArea()
	


	if SE5->E5_TIPO == "NF " //No P12 está posicionando no primeiro registro, no NF
		U_ZDTELAIND("COMPE")
	endif
	
	restarea(_aArea)
	
return

//TELA DE APRESENTACAO PARA DIGITAR INFORMACOES
User function ZDTELAIND(_cORI)

	 cComboBox1 := "01"
	
	_cTipo		:= SPACE(2) //Tabela Z1     //NF/DEP/TRANS
	_cOrigem 	:= SPACE(30) //NF ORIGEM
	_dDataPag	:= dDatabase//SE1->E1_BAIXA
	_cPessoa	:= SPACE(1)//POSICIONE("SA1",1,XFILIAL("SA1")+SE1->E1_CLIENTE+SE1->E1_LOJA,"A1_PESSOA")
	_cCNPJ		:= SPACE(14)
	_cBanco		:= SPACE(20)
	_cAgencia	:= SPACE(20)
	_cConta		:= SPACE(20)
	_cIndeni    := space(6)
	_nSaldo     := 0
	Private aItensC1:= {"01=DESCONTO NOTA FISCAL DE VENDA",;
	 					"02=DESCONTO NO BOLETO BANCARIO",;
	 					"03=DEPOSITO BANCARIO",;
	 					"04=PGTO NO BOLETO DO CLIENTE",;
	 					"05=COMPENSACAO EM NOTA FISCAL DE VENDA"}
	
	

	
	if !Empty(SE1->E1_CODINDE) // marcou indenizacao
	
		
		_cIndeni := SE1->E1_CODINDE
		
		//Busca o saldo - 20170221
		DbSelectArea("SZB")
		If DbSeek(xFilial("SZB")+_cIndeni)
			_nSaldo := SZB->ZB_SALDO - SE5->E5_VALOR 
		Else
			_nSaldo := 0
		Endif
	
		_y := 10
	
		@ 200,001 TO 500,650 DIALOG oDlg2 TITLE "Dados Pag Indeniz Cliente"
		@ _y     	,010 SAY "Cod. Indenização" 
		@ _y     	,055 Get _cIndeni size 40,50 Picture "@!" F3 "SZB" 
		@ _y + 10   ,010 Say "Tipo"
		@ _y + 10   ,055 COMBOBOX cComboBox1 ITEMS aItensC1 SIZE 130, 010
		@ _y + 20 	,010 SAY "Pessoa F/J" 
		@ _y + 20	,055 GET _cPessoa Picture "@!" size 30,50  
		@ _y + 30	,010 SAY "CNPJ/CPF" 
		@ _y + 30	,055 Get _cCNPJ size 120,50 Picture "@!"  
		@ _y + 40   ,010 SAY "Banco" 
		@ _y + 40	,055 Get _cBanco size 100,50 Picture "@!" 
		@ _y + 50	,010 SAY "Agencia" 
		@ _y + 50	,055 Get _cAgencia size 120,50 Picture "@!" 
		@ _y + 60	,010 SAY "Conta"
		@ _y + 60	,055 Get _cConta size 100,50 Picture "@!" 
		@ _y + 70	,010 SAY "Nota Fiscal"
		@ _y + 70	,055 Get _cOrigem size 100,50 Picture "@!" 
		@ _y + 80	,010 SAY "Saldo Inde."
		@ _y + 80	,055 Get _nSaldo size 60,50 Picture "@E 999,999,999.99" 
		@ 130,215 BUTTON "_Ok"        SIZE 040,015 ACTION U_ZDIN_ok(_cORI) 
		@ 130,265 BUTTON "_Cancela"	SIZE 040,015 ACTION Close(oDlg2) 
		ACTIVATE DIALOG oDlg2 CENTERED
	
	Endif
return

//----------------------------------------------------------------------------
//definir onde serao gravas as informacoes
User Function ZDIN_ok(_cORI)
	
	If !Empty(_cIndeni)
		
		/*if _cORI == "BAIXA"
			reclock("SE5",.F.)
		Endif*/
		reclock("SE5",.F.)
		SE5->E5_INDTIPO	:= _cTipo
		SE5->E5_INDPAG	:= _dDataPag
		SE5->E5_INDPESS	:= _cPessoa
		SE5->E5_INDCNPJ	:= _cCNPJ
		SE5->E5_INDBCO	:= _cBanco
		SE5->E5_INDAGE	:= _cAgencia
		SE5->E5_INDCTA	:= _cConta
		SE5->E5_INDENIZ := _cIndeni
		msunlock("SE5")
	/*	if _cORI == "BAIXA"
			msunlock("SE5")
		Endif*/
		
		
		// grava na tabela SZD para ser enviada para o Palm
		DbSelectArea("SZB")
		If DbSeek(xFilial("SZB")+_cIndeni)
			
			//_cNotasInd := SZB->ZB_NOTA
			RecLock("SZB",.F.)
				SZB->ZB_TIPO    := _cTipo // Janete irá definir como ficará o tipo 
				SZB->ZB_SALDO   := _nSaldo //0
				If _nSaldo > 0
					SZB->ZB_SITUA   := "11"
				Else
					SZB->ZB_SITUA   := "12"
				Endif
				SZB->ZB_NOTA    := _cOrigem
				//SZB->ZB_VLRLIBE += SE5->E5_VALOR
			MsUnlock()
			_cNotasInd := SZB->ZB_NOTA
			
			U_AltSituaInd(SZB->ZB_CODIGO, SZB->ZB_SITUA )
			
			DbSelectArea("SZD")
			_aAreaSZD:=SZD->(GetArea())
			RecLock("SZD",.T.)
			SZD->ZD_FILIAL  := xFilial("SZD")
			SZD->ZD_CODIGO  := _cIndeni
			SZD->ZD_CLIENTE := SE5->E5_CLIFOR
			SZD->ZD_LOJA    := SE5->E5_LOJA
			SZD->ZD_NOMCLI  := FBuscaCpo("SA1",1,xFilial("SA1")+SE5->E5_CLIFOR+SE5->E5_LOJA, "A1_NOME")
			SZD->ZD_DATA    := SE5->E5_DATA
			SZD->ZD_DTPGIND := dDatabase
			SZD->ZD_VALOR   := SE5->E5_VALOR
			SZD->ZD_TIPO    := cComboBox1//"03"
			SZD->ZD_NUMNF   := _cNotasInd
			SZD->ZD_TIPOPES := _cPessoa            //Tipo Pessoa (F/J)
			SZD->ZD_CPF     := _cCNPJ              //CPF
			SZD->ZD_AGENCIA := _cAgencia           //Agencia
			SZD->ZD_CONTA   := _cConta
			SZD->ZD_BCO     := _cBanco   // Nome do Banco 20141209
			RestArea(_aAreaSZD)
			MsUnlock("SZD")
			
	
		Endif		
	Endif
	
	Close(oDlg2)
	
	
return .t.

