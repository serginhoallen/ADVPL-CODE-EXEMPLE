#INCLUDE "FONT.CH"
#INCLUDE "protheus.ch"
#INCLUDE "rwmake.ch"
#INCLUDE "msole.ch"
#INCLUDE "TBICONN.ch"
#INCLUDE "TOPCONN.CH"
//#include "MNTA295.ch"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ VED130   º Autor ³ Carlos Eduardo     º Data ³  19/06/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Alteracaode dados do pedido de venda                       º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ MP8                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/  

User Function VED130

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Declaracao de Variaveis                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

Local aSizeAut	 := {}

Private cPerg   := "SC5"

Private aObjects :={},aPosObj  :={}
Private aSize    :=MsAdvSize()
Private aInfo    :={aSize[1],aSize[2],aSize[3],aSize[4],3,3}
AADD(aObjects,{100,020,.T.,.F.,.F.})
AADD(aObjects,{100,100,.T.,.T.,.F.})
aPosObj:=MsObjSize(aInfo,aObjects)
aSizeAut	:= MsAdvSize(,.F.,100)	  

If !Empty(SC5->C5_NOTA)
	Alert("Nao e permitido alterar dados de pedidos de venda ja encerrados.")
	Return
EndIf

// Carrega dados do pedido
cPed := SC5->C5_NUM
cCli := SC5->C5_CLIENTE
cLoja := SC5->C5_LOJACLI
cDesCli := Posicione("SA1", 1, xFilial("SA1")+cCLi+cLoja, "A1_NOME")
cTipoCli := SC5->C5_TIPOCLI
aTipoCli := {"F=Cons.Final","L=Prod.Rural","R=Revendedor","S=Solidario","X=Exportacao/Importacao"}
cVend := SC5->C5_VEND1
cDesVend := Posicione("SA3", 1, xFilial("SA3")+cVend, "A3_NOME")
nComis := SC5->C5_COMIS1
cTransp := SC5->C5_TRANSP
cDesTrans := Posicione("SA4", 1, xFilial("SA4")+cTransp, "A4_NOME")
cRedesp := SC5->C5_REDESP
cDesRedes := Posicione("SA4", 1, xFilial("SA4")+cRedesp, "A4_NOME")
nVlFrete := SC5->C5_FRETE
cTpFrete := SC5->C5_TPFRETE
aTpFrete := {"C=CIF","F=FOB"}
cMsgPad := SC5->C5_MENPAD
cMsgNF := SC5->C5_MENNOTA
cMsgPed := SC5->C5_MENPED 
nPBruto := SC5->C5_PBRUTO  
nPesoL := SC5->C5_PESOL  
nVolume1 := SC5->C5_VOLUME1 
cEspecie1 := SC5->C5_ESPECI1 
cCond	:= SC5->C5_CONDPAG
nDespesa := SC5->C5_DESPESA   
cInvoice:= SC5->C5_INVOICE 
cPO:=SC5->C5_PO

	DEFINE MSDIALOG oDlg TITLE cCadastro FROM 0,0 TO (aSize[4]/15),(aSize[3]/5) OF oMainWnd
	DEFINE FONT oFnt NAME "Arial" Size 10,15 
	@ 005,005 SAY "Pedido: " SIZE 60,10 OF oDlg PIXEL
	@ 005,045 MSGET cPed WHEN .F. SIZE  50,10 OF oDlg PIXEL  
	@ 005,110 SAY "Cliente: "  SIZE 60,10 OF oDlg PIXEL
	@ 005,155 MSGET cCli WHEN .F. SIZE 50,10 OF oDlg PIXEL 
	@ 005,206 MSGET cLoja WHEN .F. SIZE 10,10 OF oDlg PIXEL 
	@ 005,222 MSGET cDesCli WHEN .F. SIZE 164,10 OF oDlg PIXEL 
	@ 020,005 SAY "Tipo Cliente: "  SIZE 100,10 OF oDlg PIXEL
	@ 020,045 MSCOMBOBOX oTipoCli VAR cTipoCli ITEMS aTipoCli Size 60,10 OF oDlg PIXEL 
	@ 020,110 SAY "Vendedor: "  SIZE 60,10 OF oDlg PIXEL
	@ 020,155 MSGET cVend F3 "SA3" VALID fValVend() SIZE 50,10 OF oDlg PIXEL 
	@ 020,206 MSGET cDesVend WHEN .F. SIZE 180,10 OF oDlg PIXEL 
	@ 035,005 SAY "Comissao: " SIZE 60,10 OF oDlg PIXEL   
	@ 110,220 SAY "Despesa: " SIZE 60,10 OF oDlg PIXEL //thagor
	@ 035,045 MSGET nComis PICTURE "@E 99.99" SIZE  50,10 OF oDlg PIXEL  
	@ 035,110 SAY "Transportadora: "  SIZE 60,10 OF oDlg PIXEL
	@ 035,155 MSGET cTransp F3 "SA4" VALID fValTransp("T") SIZE 50,10 OF oDlg PIXEL
	@ 035,206 MSGET cDesTrans WHEN .F. SIZE 180,10 OF oDlg PIXEL  
	@ 050,005 SAY "Frete: " SIZE 60,10 OF oDlg PIXEL
	@ 050,045 MSGET nVlFrete PICTURE "@E 99,999,999.99" SIZE  50,10 OF oDlg PIXEL  
	@ 050,110 SAY "Redespacho: "  SIZE 60,10 OF oDlg PIXEL
	@ 050,155 MSGET cRedesp F3 "SA4" VALID fValTransp("R") SIZE 50,10 OF oDlg PIXEL
	@ 050,206 MSGET cDesRedes WHEN .F. SIZE 180,10 OF oDlg PIXEL  
	@ 065,005 SAY "Tipo Frete: "  SIZE 100,10 OF oDlg PIXEL
	@ 065,045 MSCOMBOBOX oTpFrete VAR cTpFrete ITEMS aTpFrete Size 60,10 OF oDlg PIXEL 
	@ 065,110 SAY "Mens.Pedido: "  SIZE 60,10 OF oDlg PIXEL
	@ 065,155 MSGET cMsgPed SIZE 231,10 OF oDlg PIXEL
	@ 080,110 SAY "Mens.Nota Fiscal: "  SIZE 60,10 OF oDlg PIXEL
	@ 080,155 MSGET cMsgNF SIZE 231,10 OF oDlg PIXEL
	@ 080,005 SAY "Mens.Padrao: " SIZE 60,10 OF oDlg PIXEL
	@ 080,045 MSGET cMsgPad F3 "SM4" VALID fValMsgPad() SIZE  50,10 OF oDlg PIXEL  
	
	@ 095,005 SAY "Peso Bruto: " SIZE 60,10 OF oDlg PIXEL
	@ 095,045 MSGET nPBruto PICTURE "@E 99,999.99" SIZE  50,10 OF oDlg PIXEL  
	@ 095,110 SAY "Peso Liq.: " SIZE 60,10 OF oDlg PIXEL
	@ 095,155 MSGET nPesoL PICTURE "@E 99,999.99" SIZE  50,10 OF oDlg PIXEL  

	@ 095,220 SAY "Cond.Pagto.: " SIZE 60,10 OF oDlg PIXEL
	@ 095,255 MSGET cCond F3 "SE4" VALID ExistCpo("SE4") SIZE 50,10 OF oDlg PIXEL
	
	@ 110,005 SAY "Volume: " SIZE 60,10 OF oDlg PIXEL
	@ 110,045 MSGET nVolume1 PICTURE "@E 99999" SIZE  50,10 OF oDlg PIXEL  
	@ 110,110 SAY "Especie: " SIZE 60,10 OF oDlg PIXEL
	@ 110,155 MSGET cEspecie1 PICTURE SIZE  60,10 OF oDlg PIXEL  
	
	@ 125,005 SAY "Invoice: "  SIZE 60,10 OF oDlg PIXEL
	@ 125,045 MSGET cInvoice F3 "Z29" /*VALID fValTransp("T")*/ SIZE 50,10 OF oDlg PIXEL
	@ 125,110 SAY "PO/Ord. Compra: " SIZE 60,10 OF oDlg PIXEL
	@ 125,155 MSGET cPO PICTURE SIZE  60,10 OF oDlg PIXEL  

	@ 145,005 BUTTON "Ok" SIZE 40,10  OF oDlg PIXEL ACTION fGravar() 
	@ 145,050 BUTTON "Sair" SIZE 40,10 OF oDlg PIXEL ACTION oDlg:End()
 	ACTIVATE DIALOG oDlg CENTERED	

Return

// Validacao de vendedor
Static Function fValVend()
	
	If Empty(cVend)
		cDesVend := ""
		nComis := 0
		Return .T.
	EndIf
	
	dbSelectArea("SA3")    
	dbSetOrder(1)
	dbGoTop()
	If !dbseek(xFilial("SA3")+cVend)
		Alert("Vendedor nao cadastrado")
		Return .F.
	EndIf
	
	cDesVend := SA3->A3_NOME
	nComis := SA3->A3_COMIS
    
Return .T.  

// Validacao de transportadora/redespacho
Static Function fValTransp(cCampo)
	
	If cCampo = "T"
		cCod := cTransp
		cEnt := "Transportador"
	Else
	    cCod := cRedesp        
	    cEnt := "Redespacho"
	EndIf
	
	If Empty(cCod)       
		If cCampo = "T"
			cDesTrans := ""
		Else
		    cDesRedes := ""
		EndIf
		Return .T.
	EndIf
		
	dbSelectArea("SA4")    
	dbSetOrder(1)
	dbGoTop()
	If !dbseek(xFilial("SA4")+cCod)
		Alert(cEnt + " nao cadastrado")
		Return .F.
	EndIf
	
	If cCampo = "T"
		cDesTrans := SA4->A4_NOME
	Else
	    cDesRedes := SA4->A4_NOME
	EndIf
	    
Return .T.  

// Validacao de mensagem padrao
Static Function fValMsgPad()         

	If Empty(cMsgPad)
		Return .T.
	EndIf
	
	dbSelectArea("SM4")    
	dbSetOrder(1)
	dbGoTop()
	If !dbseek(xFilial("SM4")+cMsgPad)
		Alert("Mensagem padrao nao cadastrado")
		Return .F.
	EndIf
	
Return .T.  

//  Gravacao os dados e distribuicao
Static Function fGravar()
    
	RecLock("SC5", .F.)

	SC5->C5_TIPOCLI := cTipoCli
	SC5->C5_VEND1 := cVend
	SC5->C5_COMIS1 := nComis
	SC5->C5_TRANSP := cTransp
	SC5->C5_REDESP := cRedesp
	SC5->C5_FRETE := nVlFrete
	SC5->C5_TPFRETE := cTpFrete
	SC5->C5_MENPAD := cMsgPad
	SC5->C5_MENPED := cMsgPed	
	SC5->C5_MENNOTA := cMsgNF	
	SC5->C5_PBRUTO  := nPBruto
	SC5->C5_PESOL   := nPesoL
	SC5->C5_VOLUME1 := nVolume1
	SC5->C5_ESPECI1 := cEspecie1
	SC5->C5_DESPESA := nDespesa
	SC5->C5_INVOICE := cInvoice
	SC5->C5_PO := cPO

	SC5->C5_CONDPAG := cCond
	
	SC5->(MsUnlock())  
	
	oDlg:End()

Return

