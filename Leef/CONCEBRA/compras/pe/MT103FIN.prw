
//----------------------------------------------------------------------
/*/{Protheus.Doc} MT103FIN()

Programa para validar o vencimento das parcelas geradas no documento
de entrada.

@author Diego Bueno
@since 24/08/2016
@version P11 R8

/*/
//----------------------------------------------------------------------
#Include "PROTHEUS.CH"   

User Function MT103FIN()

Local aLocHead := PARAMIXB[1]      // aHeader do getdados apresentado no folter Financeiro.
Local aLocCols := PARAMIXB[2]      // aCols do getdados apresentado no folter Financeiro.
Local lLocRet  := PARAMIXB[3]      // Flag de validaces anteriores padroes do sistema.
Local lMt103Fin:= GetMv("MV_XMT103F",,.T.)
Local nDiasPror:= GetMv("MV_XDIAVEN",,5)
Local nPosIR	:= 0
Local nPosPIS	:= 0
Local nPosCofins:= 0
Local nPosCsll	:= 0  
Local nPosParcela := 0  
Local _nParcelas := Len(aLocCols)

IF lMt103Fin

	nPosIR   :=  ascan(aLocHead,{|x|Alltrim(x[2])=="E2_IRRF"})
	nPosPIS  :=  ascan(aLocHead,{|x|Alltrim(x[2])=="E2_PIS"})
	nPosCofins  :=  ascan(aLocHead,{|x|Alltrim(x[2])=="E2_COFINS"})
	nPosCsll  :=  ascan(aLocHead,{|x|Alltrim(x[2])=="E2_CSLL"})     
	nPosParcela :=  ascan(aLocHead,{|x|Alltrim(x[2])=="E2_PARCELA"})

	if nPosIR > 0 .And. nPosPIS > 0 .And. nPosCofins > 0 .And. nPosCsll > 0 .And. nPosParcela > 0

		For nI := 1 to Len(aLocCols) 
		
			if aLocCols[nI,nPosIR] > 0  
			
				if cDirf <> '1'   					
				 	MsgInfo("Há retenção retenção de IR na parcela " + AllTrim(aLocCols[nI,nPosParcela]) + chr(13) + chr(10) +"Informe para gerar DIRF.","Gerar DIRF")
				 	lLocRet := .F.
				 	EXIT
				Endif
				
				if Empty(cCodRet) 			
				 	MsgInfo("Há retenção de IR na parcela " + AllTrim(aLocCols[nI,nPosParcela]) + chr(13) + chr(10) +"Informe o codigo o Cd.Retenção  da DIRF.","Cod.Retenção DIRF")
				 	lLocRet := .F.
				 	EXIT
				Endif										
			
			endif			
			
			if aLocCols[nI,nPosPIS] > 0  
			
				if cDirf <> '1'   					
				 	MsgInfo("Há retenção de PIS na parcela " + AllTrim(aLocCols[nI,nPosParcela]) + chr(13) + chr(10) +"Informe para gerar DIRF.","Gerar DIRF")
				 	lLocRet := .F.
				 	EXIT
				Endif
				
				if Empty(cCodRet) 			
				 	MsgInfo("Há retenção de PIS na parcela " + AllTrim(aLocCols[nI,nPosParcela]) + chr(13) + chr(10) +"Informe o codigo o Cd.Retenção da DIRF.","Cod.Retenção DIRF")
				 	lLocRet := .F.
				 	EXIT
				Endif										
			
			endif			
			
			if aLocCols[nI,nPosCofins] > 0 
			
				if cDirf <> '1'   					
				 	MsgInfo("Há retenção de Cofins na parcela " + AllTrim(aLocCols[nI,nPosParcela]) + chr(13) + chr(10) +"Informe para gerar DIRF.","Gerar DIRF")
				 	lLocRet := .F.
				 	EXIT
				Endif
				
				if Empty(cCodRet) 				
				 	MsgInfo("Há retenção de Cofins na parcela " + AllTrim(aLocCols[nI,nPosParcela]) + chr(13) + chr(10) +"Informe o codigo o Cd.Retenção da DIRF.","Cod.Retenção DIRF")
				 	lLocRet := .F.
				 	EXIT
				Endif										
			
			endif			
			
			if aLocCols[nI,nPosCsll] > 0    
			
				if cDirf <> '1'   					
				 	MsgInfo("Há retenção de CSLL na parcela " + AllTrim(aLocCols[nI,nPosParcela]) + chr(13) + chr(10) +"Informe para gerar DIRF.","Gerar DIRF")
				 	lLocRet := .F.
				 	EXIT
				Endif
				
				if Empty(cCodRet) 				
				 	MsgInfo("Há retenção de CSLL na parcela " + AllTrim(aLocCols[nI,nPosParcela]) + chr(13) + chr(10) +"Informe o codigo o Cd.Retenção da DIRF.","Cod.Retenção DIRF")
				 	lLocRet := .F.
				 	EXIT
				Endif										
			
			endif
		Next

	endif
	
	/** Valida se a data de primeira parcela eh maior que MV_XDIAVEN */ 
	For nI := 1 to _nParcelas
		If aLocCols[nI][2] < (ddatabase + nDiasPror) - 1
			MsgInfo('O vencimento da primeira parcela deve ser maior que ' + DtoC(ddatabase + nDiasPror) ,"TITULO JA VENCIDO")
			lLocRet := .F.
		EndIf
	Next nI			

Endif

Return(lLocRet)