#INCLUDE "RWMAKE.CH"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³  MTA410  º Autor ³Cesar Chena         º Data ³ 24/08/2009  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Apos ter confirmado e validado todo o Pedido de Venda.     º±±
±±º          ³ Permite Validar ou nao toda a Tela do Pedido de Venda.     º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP10 Rust / Resinar                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function MTA410

Local _aArea    := GetArea()
Local _aAreaSC5 := SC5->(GetArea())
Local _aAreaSC6 := SC6->(GetArea())
Local nPos := aScan(aHeader, {|x| Alltrim(Upper(x[2])) == "C6_CF" })
Local _lReturn := .T.
Local cEstado  := GetMv("MV_ESTADO")               
LOCAL cEMPRESA := SM0->M0_CODIGO
LOCAL cFILIAL  := SM0->M0_CODFIL

If M->C5_TIPO$"NCIP" // PEDIDO NORMAL UTILIZA CLIENTE COMPLEMENTO PRECO ICMS E IPI
                                                                                                                                                               3
	cUF := Posicione("SA1",1,xFilial("SA1")+M->C5_CLIENTE+M->C5_LOJACLI,"A1_EST")

Elseif M->C5_TIPO$"DB" // DEV.COMPRAS E UTILIZA FORNECEDOR BENEFICIAMENTO

	cUF := Posicione("SA2",1,xFilial("SA2")+M->C5_CLIENTE+M->C5_LOJACLI,"A2_EST")

Endif

For nLin := 1 to Len(aCols)
	Do Case
		Case cUF=cEstado .and. substr(aCols[nLin][nPos],1,1)>"5" 
			_lReturn := .F.		
		Case cUF!=cEstado .and. cUF!="EX" .and. substr(aCols[nLin][nPos],1,1)!="6"
			_lReturn := .F.
		Case cUF="EX" .and. substr(aCols[nLin][nPos],1,1)!="7"
			_lReturn := .F.
	Endcase
Next nLin

// Caso cliente seja propria empresa emitente e destino
IF cEMPRESA == "01" .AND. cFILIAL == "01"                    // RUST - SP
	If M->C5_CLIENTE="RU0090" .AND. M->C5_LOJACLI="01"
		_lReturn := .T.
	Endif
ElseIF cEMPRESA == "01" .AND. cFILIAL == "02"                 // RUST - BAHIA
	If M->C5_CLIENTE="RU0100" .AND. M->C5_LOJACLI="01"       // 13/06/2012 - george - M->C5_CLIENTE="001332"
		_lReturn := .T.
	Endif
ElseIF cEMPRESA == "02" .AND. cFILIAL == "01"                 // RESINAR
	If M->C5_CLIENTE="001332" .AND. M->C5_LOJACLI="01"       // 13/06/2012 - george - M->C5_CLIENTE="001332"
		_lReturn := .T.
	Endif
Endif

If !_lReturn
	MsgBox("Existem produtos com CFOP divergentes quanto ao estado do cliente/fornecedor! Favor corrigir!","A T E N C A O","ALERT")
Endif
                           
SC5->(RestArea(_aAreaSC5))
SC6->(RestArea(_aAreaSC6))
RestArea(_aArea)

Return(_lReturn)
