#Include 'Protheus.ch'
#include "apvt100.ch"

User Function DV030SCR()

	Local aArea		:= GetArea()
	Local aAreaSB1 := SB1->(GetArea())
	Local lWmsLote := SuperGetMv('MV_WMSLOTE',.F.,.F.)
	Local cEtiqueta
	Local aTela
	Local cCodPro		:= SDB->DB_PRODUTO 
	Local cLoteOri		:= SDB->DB_LOTECTL
	Local cSubLoteOri	:= SDB->DB_NUMLOTE
	Local nQtdTot		:= SDB->DB_QUANT
	Local nAviso		:= 0
	Local nCodProd		:= 0

	dbselectarea("SD1")
	SD1->(DbSetOrder(1))
	
	dbselectarea("SB1")
	SB1->(DbSetOrder(1))
	SB1->(DBSeek(xFilial("SB1") + cCodPro ))     
	
	   nCodProd := 19-lEN(alltrim(SDB->DB_PRODUTO))
		@ 01,00 VTSay PadR("Pegue o Produto", VTMaxCol())   
		@ 02,00 VTSay alltrim(SDB->DB_PRODUTO)+'-'+alltrim(SubStr(SB1->B1_DESC,01,nCodProd))   
		@ 03,00 VTSay SubStr(SB1->B1_DESC,nCodProd+1,nCodProd+20)   
		@ 04,00 VTSay SubStr(SB1->B1_DESC,nCodProd+22,nCodProd+20) 
		If lWmsLote .And. Rastro(SDB->DB_PRODUTO)	  
			@ 05,00 VTSay PadR("Lote: "+SDB->DB_LOTECTL,VTMaxCol()) 	  
		EndIf
	
	dbselectarea("SB5")
	SB5->(DbSetOrder(1))
	         
	
	if SDB->DB_ATUEST == "N" .and. SDB->DB_ORIGEM == "DCF"
		Private cCodOpe := CBRetOpe()
		If Empty(cCodOpe)
			VTAlert("Operador nao cadastrado","Aviso",.T.,3000) //"Operador nao cadastrado"###"Aviso"
			Return
		EndIf
		
		nAviso := DLVTAviso("DLGV001G",'Deseja efetuar a Divisão de Etiquetas ?', {"Sim","Nao"})
		IF nAviso == 1
			aTela		:= Vtsave()
			
			While .t.
				cEtiqueta := Space(20)
				
				VtClear
				DLVTCabec("Divisao de Etiquetas",.F.,.F.,.T.)
				@ 01,00 VTSay PadR('Produto', VTMaxCol()) //'Pegue o Produto'				
				@ 02,00 VTSay DLGVCOD(cCodPro)
				@ 03,00 VTSay SB1->B1_DESC
				If Rastro(cCodPro)
					@ 04,00 VTSay 'Lote ' + cLoteOri //'Lote '
					//@ 05,00 VTSay cLoteOri
					@ 05,00 VTSay "" //LINHA EM BRANCO
				EndIf
				@ 06,00 VTSay 'Leitura da Etiqueta' //'Leitura da Etiqueta'
				@ 07,00 VTGet cEtiqueta Pict "@!" Valid VldEti(cEtiqueta,nQtdTot)
				VTRead
				If Empty(cEtiqueta)
					Exit
				Endif
			Enddo
			VTRestore(,,,,aTela)
		endif
	endif
	
	RestArea(aArea)
	RestArea(aAreaSB1)
Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±º Funcao   ³ VldEtiq  º Autor ³ Anderson Rodrigues º Data ³  16/09/02   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Validacao da etiqueta                                     	  º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function VldEti(cEtiqueta,nQtdTot)
	Local aTela
	Local aEtiqueta	:= {}
	

	If Empty(cEtiqueta)
		nAviso := DLVTAviso("DV030SCR",'Deseja sair do processo de divisao de etiquetas ?', {"Sim","Nao"})
		IF nAviso == 1
			Return .t.
		elseif nAviso == 2
			Return .f.		
		endif
	EndIf

	aEtiqueta := CBRetEti(cEtiqueta,"01")

	If Empty(aEtiqueta)
		VTBeep(2)
		VTALERT("Etiqueta invalida.","Aviso",.T.,3000,2)
		VTKeyBoard(chr(20))
		Return .f.
	EndIf

//--Valida se a etiqueta já foi consumida por outro processo
	If CB0->CB0_STATUS $ "123"
		VTBeep(2)
		VTALERT("Etiqueta invalida.","Aviso",.T.,3000,2)
		VTKeyBoard(chr(20))
		Return .F.
	EndIf

	If CB0->CB0_CODPRO # SDB->DB_PRODUTO
		VTBeep(2)
		VTALERT("Etiqueta invalida.","Aviso",.T.,3000,2)
		VTKeyBoard(chr(20))
		Return .F.
	Endif
	If SDB->DB_LOCALIZ != CB0->CB0_LOCALI
		VTBeep(2)
		VTALERT("Endereço da etiqueta inválido.","Aviso",.T.,3000,2)
		VTKeyBoard(chr(20))
		Return .F.
	Endif
	If SDB->DB_LOTECTL != CB0->CB0_LOTE
		VTBeep(2)
		VTALERT("Lote da etiqueta inválido.","Aviso",.T.,3000,2)
		VTKeyBoard(chr(20))
		Return .F.
	Endif
	If aEtiqueta[2] == 1
		VTBeep(2)
		VTALERT("Etiqueta com quantidade indivisivel","Aviso",.T.,3000,2)
		VTKeyBoard(chr(20))
		Return .f.
	EndIf

	DbSelectArea("CB0")
	RecLock("CB0",.F.)
	CB0->CB0_STATUS := "1"
	MsUnLock()
	
	MoCao(nQtdTot)

Return .t.



Static Function MoCao(nQtdDB)
	Local aRet 		:= {}
	Local cCodEti	:= ""
	Local cCodEtiDe	:= ""
	Local cCodEtiAte:= ""
	Local nQtdTot	:= CB0->CB0_QTDE
	Local nQtdDiv	:= SB1->B1_QE
	Local nQtdSom	:= 0
	Local dDtVld	:= CB0->CB0_DTVLD
	Local cLoteCtl	:= CB0->CB0_LOTE
	Local cLocal	:= CB0->CB0_LOCAL
	Local cEndDes	:= SDB->DB_ENDDES
	
	While nQtdSom < nQtdTot
			
		nQtdSom += nQtdDiv
		aRet 	:= {}
		
		IF nQtdSom > nQtdDB
			cEndDes := CB0->CB0_LOCALI
		endif
				
		aadd(aRet,SDB->DB_PRODUTO)  //1-codigo do produto
		aadd(aRet,nQtdDiv)      	//2-quantidade
		aadd(aRet,__cUserID)   		//3-codigo do usuario
		aadd(aRet,SDB->DB_DOC)     	//4-nota fiscal de entrada
		aadd(aRet,SDB->DB_SERIE)   	//5-serie da NF de entrada
		aadd(aRet,SDB->DB_CLIFOR)   //6-codigo do fornecedor
		aadd(aRet,SDB->DB_LOJA)    	//7-Loja do fornecedor
		aadd(aRet,"")    			//8-Pedido de compra
		aadd(aRet,cEndDes)  		//9-Localizacao
		aadd(aRet,cLocal)   		//10-Almoxarifado
		
		aadd(aRet,"")        		//11-OP
		aadd(aRet,"")   			//12-Numero de Sequencia
		aadd(aRet,"")     			//13-nota fiscal de SAIDA
		aadd(aRet,"")    			//14-serie da NF de SAIDA
		aadd(aRet,"")   			//15-codigo da etiqueta do cliente
		aadd(aRet,cLoteCtl)  		//16-Lote
		aadd(aRet,"")     			//17-Sub-Lote
		aadd(aRet,dDtVld) 			//18-data de validade
		aadd(aRet,"")        		//19-centro de custo
		aadd(aRet,"")    			//20-Armazem Original
		aadd(aRet,"")   			//21-Codigo do Pallet
		aadd(aRet,"")     			//22-OP para qual o produto foi requisitado
		aadd(aRet,"")   			//23-Numero de Serie
		aadd(aRet,"")    			//24-Origem
		aadd(aRet,"")    			//25-CB0_ITNFE

		// Grava a Etiqueta na CB0
		cCodEti := CBGrvEti("01",aRet,nil)
				
		IF Empty(cCodEtiDe)
			cCodEtiDe := cCodEti
			cCodEtiAte:= cCodEti
		else
			cCodEtiAte := cCodEti
		endif
				
	End
	
	// Dispara a impressao da Etiqueta
	IF !Empty(cCodEtiDe)
		U_FB601ACD(DC5->DC5_CODIMP,cCodEtiDe,cCodEtiAte)
	endif
	
Return


