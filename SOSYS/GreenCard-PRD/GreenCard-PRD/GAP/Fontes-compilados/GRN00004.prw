#INCLUDE "Protheus.ch"


/*/{Protheus.doc} GRN00004
	
	Retorna os dados do boleto

	@type function
    @author TOTVS
    @since 18/06/2022
    @version 1.0
/*/
User Function GRN00004(nOpc, cCarteira, cBanco, cAgencia, cDvAg, cNConta, cDvCta, cNossoNum, dDtVecto, nValor)

Local aArea := GetArea()
Local cRet	:= ""

Default nOpc 		:= 0 
Default cCarteira	:= ""
Default cBanco		:= "" 
Default cAgencia	:= ""
Default cDvAg		:= "" 
Default cNConta		:= ""
Default cDvCta		:= "" 
Default cNossoNum	:= "" 
Default dDtVecto	:= ctod('') 
Default nValor		:= 0

If nOpc == 1//Retorna o codigo de barras
	cRet := GetBarra(cCarteira, cBanco, cAgencia, cDvAg, cNConta, cDvCta, cNossoNum, dDtVecto, nValor)
ElseIf nOpc == 2//Retorna o codigo de barras digitavel
	cRet := GetCBDig(cCarteira, cBanco, cAgencia, cDvAg, cNConta, cDvCta, cNossoNum, dDtVecto, nValor)
EndIf

RestArea(aArea)
Return cRet 

/*/{Protheus.doc} GetBarra
	
	Codigo de barras do boleto

	@type function
    @author TOTVS
    @since 18/06/2022
    @version 1.0
/*/
Static Function GetBarra(cCarteira, cBanco, cAgencia, cDvAg, cNConta, cDvCta, cNossoNum, dDtVecto, nValor)

Local cCpoLivre	:= ""//Campo livre 25 caracteres
Local cRet		:= ""
Local cCBSDac	:= ""//Codigo de barras sem o dac
Local cFatVcto	:= StrZero(dDtVecto - CToD("07/10/97"),4)
Local cValor	:= u_F591CnVl(nValor)//StrZero(Val(StrTran(Str(nValor),".","")),10)
Local cDac		:= ""

Default cCarteira	:= ""
Default cBanco		:= "" 
Default cAgencia	:= ""
Default cDvAg		:= "" 
Default cNConta		:= ""
Default cDvCta		:= "" 
Default cNossoNum	:= ""
Default dDtVecto	:= CTOD('') 
Default nValor		:= 0

If Alltrim(cBanco) $ "341"  
	
	//Preenchimento do campo livre de 25 caracteres do codigo de barras
	cCpoLivre := GetNosNum(cCarteira, cBanco, Alltrim(cAgencia), Alltrim(cDvAg), Alltrim(cNConta), Alltrim(cDvCta), cNossoNum)
	
	cCBSDac += Alltrim(cBanco)		//Banco do beneficiario
	cCBSDac += "9"					//Codigo da moeda
	cCBSDac += cFatVcto				//Fator de vencimento
	cCBSDac += cValor				//Valor do boleto
	cCBSDac += cCpoLivre			//Campo livre 25 digitos
    
    cDac := GtDacM11(cCBSDac)		//DAC
    
    //Codigo de barras a ser retornado
	cRet += Alltrim(cBanco)		//Banco do beneficiario
	cRet += "9"					//Codigo da moeda
	cRet += cDac				//DAC
	cRet += cFatVcto			//Fator de vencimento
	cRet += cValor				//Valor do boleto
	cRet += cCpoLivre			//Campo livre 25 digitos 

ElseIf Alltrim(cBanco) $ "237"  
	
	//Preenchimento do campo livre de 25 caracteres do codigo de barras
	cCpoLivre := GetNosNum(cCarteira, cBanco, Alltrim(cAgencia), Alltrim(cDvAg), Alltrim(cNConta), Alltrim(cDvCta), cNossoNum)
	
	cCBSDac += Alltrim(cBanco)		//Banco do beneficiario
	cCBSDac += "9"					//Codigo da moeda
	cCBSDac += cFatVcto				//Fator de vencimento
	cCBSDac += cValor				//Valor do boleto
	cCBSDac += cCpoLivre			//Campo livre 25 digitos
    
    cDac := GtDacM11(cCBSDac)		//DAC
    
    //Codigo de barras a ser retornado
	cRet += Alltrim(cBanco)		//Banco do beneficiario
	cRet += "9"					//Codigo da moeda
	cRet += cDac				//DAC
	cRet += cFatVcto			//Fator de vencimento
	cRet += cValor				//Valor do boleto
	cRet += cCpoLivre			//Campo livre 25 digitos 

	
EndIf

Return cRet

/*/{Protheus.doc} GetNosNum
	
	Composição do nosso numero

	@type function
    @author TOTVS
    @since 18/06/2022
    @version 1.0
/*/

Static Function GetNosNum(cCarteira,cBanco, cAgencia, cDvAg, cNConta, cDvConta, cNossoNum)

Local aArea := GetArea()
Local cRet	:= "" 

Default cCarteira	:= ""
Default cBanco 		:= "" 
Default cAgencia    := ""
Default cDvAg		:= ""
Default cNConta		:= ""
Default cDvConta	:= ""
Default cNossoNum	:= ""

If Alltrim(cBanco) $ "341"
	
	cRet += StrZero(Val(cCarteira)	,3)
	cRet += StrZero(Val(cNossoNum)	,8)		//Nosso numero
	cRet += GtDVM10(StrZero(Val(cAgencia)	,4)	+ StrZero(Val(cNConta)	,5) + StrZero(Val(cCarteira)	,3) + StrZero(Val(cNossoNum)	,8) )	
	cRet += StrZero(Val(cAgencia)	,4)		//Agencia
	cRet += StrZero(Val(cNConta)	,5)		//Numero da conta corrente
	cRet += StrZero(Val(cDvConta)	,1)		//DV Conta
	cRet += "000"//Cobrança registrada
ElseIf Alltrim(cBanco) $ "237"
	
	cRet += StrZero(Val(cAgencia)	,4)		//Agencia
	cRet += StrZero(Val(cCarteira)	,2)		//Carteira
	cRet += StrZero(Val(cNossoNum)	,11)	//Nosso numero
	cRet += StrZero(Val(cNConta)	,7)		//Conta
	cRet += "0"//Cobrança registrada

EndIf 

RestArea(aArea)
Return cRet       

/*/{Protheus.doc} GetCBDig
	
	Retorna o codigo de barras digitavel

	@type function
    @author TOTVS
    @since 18/06/2022
    @version 1.0
/*/
Static Function GetCBDig(cCarteira, cBanco, cAgencia, cDvAg, cNConta, cDvCta, cNossoNum, dDtVecto, nValor)

Local cRet		:= ""
Local cBloco1	:= ""//Codigo de barras sem o dac
Local cBloco2	:= ""//Codigo de barras sem o dac
Local cBloco3	:= ""//Codigo de barras sem o dac
Local cBloco4	:= ""//Codigo de barras sem o dac
Local cDV1		:= ""//Digito verificador 1
Local cDV2		:= ""//Digito verificador 2
Local cDV3		:= ""//Digito verificador 3
Local cCpoLivre := ""
Local cDac		:= ""
Local cDacAux	:= ""
Local cFatVcto	:= StrZero(dDtVecto - CToD("07/10/97"),4)
Local cValor	:= u_F591CnVl(nValor)//StrZero(Val(StrTran(Str(nValor),".","")),10)

Default cCarteira	:= ""
Default cBanco		:= "" 
Default cAgencia	:= ""
Default cDvAg		:= ""
Default cNConta		:= "" 
Default cDvCta		:= ""
Default cNossoNum	:= "" 
Default dDtVecto	:= ctod('') 
Default nValor		:= 0

If Alltrim(cBanco) $ "341"  

	cBloco1 := cBanco//Codigo do banco
	cBloco1 += "9"//Moeda
	cBloco1 += StrZero(Val(cCarteira),3)
	cBloco1 += SubStr(cNossoNum,1,2)
	cDV1	:= GtDVM10(cBloco1)
	cBloco1 := SubStr(cBloco1,1,5)+"."+SubStr(cBloco1,6,Len(cBloco1))+cDV1+" "
	
	cBloco2 := SubStr(cNossoNum,3,Len(cNossoNum))
	cBloco2 += GtDVM10(StrZero(Val(cAgencia)	,4)	+ StrZero(Val(cNConta)	,5) + StrZero(Val(cCarteira)	,3) + StrZero(Val(cNossoNum)	,8) )	
	cBloco2 += SubStr(cAgencia,1,3)
	cDV2	+= GtDVM10(cBloco2)
	cBloco2 := SubStr(cBloco2,1,5)+"."+SubStr(cBloco2,6,Len(cBloco2))+cDV2+" "
	

	cBloco3 := SubStr(cAgencia,4,Len(cAgencia))
	cBloco3 += StrZero(Val(cNConta)	,5)+StrZero(Val(cDvCta)	,1)
	cBloco3 += "000"
	cDV3	+= GtDVM10(cBloco3)
	cBloco3 := SubStr(cBloco3,1,5)+"."+SubStr(cBloco3,6,Len(cBloco3))+cDV3+" "

	//Calculo da DAC
	cCpoLivre := GetNosNum(cCarteira, cBanco, Alltrim(cAgencia), Alltrim(cDvAg), Alltrim(cNConta), Alltrim(cDvCta), cNossoNum)
	cDacAux += Alltrim(cBanco)		//Banco do beneficiario
	cDacAux += "9"					//Codigo da moeda
	cDacAux += cFatVcto				//Fator de vencimento
	cDacAux += cValor				//Valor do boleto
	cDacAux += cCpoLivre			//Campo livre 25 digitos
    cDac := GtDacM11(cDacAux)		//DAC	

	cBloco4 += cDac+" "
	cBloco4 += cFatVcto
	cBloco4 += cValor
   
	cRet := cBloco1+cBloco2+cBloco3+cBloco4

ElseIf Alltrim(cBanco) $ "237"  

	cCpoLivre := GetNosNum(cCarteira, cBanco, Alltrim(cAgencia), Alltrim(cDvAg), Alltrim(cNConta), Alltrim(cDvCta), cNossoNum)

	cBloco1 := cBanco//Codigo do banco
	cBloco1 += "9"//Moeda
	cBloco1 += SubStr(cCpoLivre,1,5)
	cDV1	:= GtDVM10(cBloco1)
	cBloco1 := SubStr(cBloco1,1,5)+"."+SubStr(cBloco1,6,Len(cBloco1))+cDV1+" "
	
	cBloco2 := SubStr(cCpoLivre,6,10)
	cBloco2 += GtDVM10(cBloco2)	
	cBloco2 := SubStr(cBloco2,1,5)+"."+SubStr(cBloco2,6,Len(cBloco2))+cDV2+" "
	

	cBloco3 := SubStr(cCpoLivre,16,10)
	cBloco3 += GtDVM10(cBloco3)	
	cBloco3 := SubStr(cBloco3,1,5)+"."+SubStr(cBloco3,6,Len(cBloco3))+cDV2+" "

	//Calculo da DAC
	cCpoLivre := GetNosNum(cCarteira, cBanco, Alltrim(cAgencia), Alltrim(cDvAg), Alltrim(cNConta), Alltrim(cDvCta), cNossoNum)
	cDacAux += Alltrim(cBanco)		//Banco do beneficiario
	cDacAux += "9"					//Codigo da moeda
	cDacAux += cFatVcto				//Fator de vencimento
	cDacAux += cValor				//Valor do boleto
	cDacAux += cCpoLivre			//Campo livre 25 digitos
    cDac := GtDacM11(cDacAux)		//DAC	

	cBloco4 += cDac+" "
	cBloco4 += cFatVcto
	cBloco4 += cValor
   
	cRet := cBloco1+cBloco2+cBloco3+cBloco4


EndIf

Return cRet


/*/{Protheus.doc} GtDacM11
	
	Retorna o dac do codigo de barras

	@type function
    @author TOTVS
    @since 18/06/2022
    @version 1.0
/*/
Static Function GtDacM11(cCB)

Local aArea 	:= GetArea()
Local cRet		:= ""
Local nX		:= 0
Local nSomaFat  := 0
Local nContrFt	:= 2    

Default cCB	:= ""

For nX := Len(cCB) To 1 Step -1  
   If nContrFt > 9
		nContrFt := 2
   EndIf
   
   nSomaFat += Val(SubStr(cCB, nX,1))*nContrFt
   ++nContrFt  			
Next nX

nSomaFat := 11-Mod(nSomaFat,11)

If nSomaFat == 0 .Or. nSomaFat == 1  .Or. nSomaFat == 10 .Or. nSomaFat == 11
	cRet := "1"
Else 
	cRet := Alltrim(Str(nSomaFat))
EndIf
RestArea(aArea)
Return cRet 

/*/{Protheus.doc} GtDVM10
	
	Retorna o dv do codigo de barras digitavel

	@type function
    @author TOTVS
    @since 18/06/2022
    @version 1.0
/*/
Static Function GtDVM10(cCB)

Local aArea 	:= GetArea()
Local cRet		:= ""
Local nX		:= 0
Local nSomaFat  := 0
Local nContrFt	:= 2
Local cSomaAux	:= ""    

Default cCB	:= ""

For nX := Len(cCB) To 1 Step -1  
   If nContrFt > 2
		nContrFt := 1
   EndIf
   
   cSomaAux += Alltrim(Str(Val(SubStr(cCB, nX,1))*nContrFt))
   ++nContrFt  			
Next nX  
               

For nX := 1 To Len(cSomaAux)
   nSomaFat += Val(SubStr(cSomaAux, nX,1))
Next nX

If Mod(nSomaFat,10) == 0
	cRet := "0"
Else 
	nSomaFat := 10-Mod(nSomaFat,10)
	cRet 	 := Alltrim(Str(nSomaFat))
EndIf             

RestArea(aArea)
Return cRet 

     
/*/{Protheus.doc} F591CnVl
	
	Conversão de valores

	@type function
    @author TOTVS
    @since 18/06/2022
    @version 1.0
/*/
User Function F591CnVl(nValor, nQtdDig)

Local cRet		:= ""
Local cValAux	:= ""

Default nQtdDig := 10

cValAux := Transform(nValor, X3PICTURE("E1_VALOR"))
cValAux := StrTran(cValAux,".","")
cValAux := StrTran(cValAux,",","")
cRet	:= StrZero(Val(cValAux),nQtdDig)

Return cRet  


/*/{Protheus.doc} F591NNUM
	
	Retorno do nosso numero

	@type function
    @author TOTVS
    @since 18/06/2022
    @version 1.0
/*/
User Function F591NNUM()

Local cNumero := ""
Local nTam := 9//TamSx3("EE_FAXATU")[1]

// Enquanto nao conseguir criar o semaforo, indica que outro usuario
// esta tentando gerar o nosso numero.
cNumero := StrZero(Val(SEE->EE_FAXATU),nTam)

While !MayIUseCode( SEE->(EE_FILIAL+EE_CODIGO+EE_AGENCIA+EE_CONTA+EE_SUBCTA))  //verifica se esta na memoria, sendo usado
	cNumero := Soma1(cNumero)										// busca o proximo numero disponivel 
EndDo

If Empty(SE1->E1_NUMBCO)
	
	RecLock("SE1",.F.)
	SE1->E1_NUMBCO := cNumero 
	SE1->( MsUnlock( ) )
	
	RecLock("SEE",.F.)
	SEE->EE_FAXATU := Soma1(cNumero, nTam)
	SEE->( MsUnlock() )
	
EndIf	

Leave1Code(SEE->(EE_FILIAL+EE_CODIGO+EE_AGENCIA+EE_CONTA+EE_SUBCTA))
DbSelectArea("SE1")

	       
Return(SE1->E1_NUMBCO)
                          


/*/{Protheus.doc} F591VDES
	
	Tratamento do valor do desconto e decrescimo

	@type function
    @author TOTVS
    @since 18/06/2022
    @version 1.0
/*/
User Function F591VDES()  
Local cRet		:= ""
Local cValAux	:= ""
Local nValAux	:= 0

IF SE1->E1_DESCFIN != 0 .OR. SE1->E1_DECRESC != 0
	
	If SE1->E1_DECRESC != 0
		nValAux := SE1->E1_DECRESC
	EndIf                                             
	
	If SE1->E1_DESCFIN != 0
		nValAux := SE1->((E1_VALOR+E1_ACRESC)-E1_DECRESC) * (SE1->E1_DESCFIN/100)
	EndIf
	
	 
	cValAux	:= Transform(ROUND( nValAux ,2 ), X3PICTURE("E1_VALOR"))
	cValAux	:= StrTran(cValAux,".","")
	cValAux	:= StrTran(cValAux,",","")
Else
	cValAux	:= "0"
EndIf

cRet := STRZERO(Val(cValAux) ,13)    
                                   
Return cRet  
  


/*/{Protheus.doc} F591VTIT
	
	Retorna o valor do titulo considerando o acrescimo e decrescimo

	@type function
    @author TOTVS
    @since 18/06/2022
    @version 1.0
/*/
User Function F591VTIT() 

Local cRet	:= ""

cRet := STRZERO(INT(NOROUND(SE1->(E1_SALDO+E1_ACRESC-E1_DECRESC)*100)),13)

Return cRet


/*/{Protheus.doc} DvNN237
	
	Retorna o digito verificador do noso numero do bradesco utilizando Modulo 11 base 7

	@type function
    @author TOTVS
    @since 21/09/2022
    @version 1.0
/*/
User Function DvNN237(cCarteira, cNossoNum) //Modulo 11 com base 7

LOCAL L, D, P 	:= 0
Local cData		:= ""

Default cCarteira	:= ""
Default cNossoNum 	:= ""

cData := Alltrim(cCarteira)+Alltrim(cNossoNum)

L := Len(cdata)
D := 0
P := 1
DV:= " "

While L > 0
	P := P + 1
	D := D + (Val(SubStr(cData, L, 1)) * P)
	If P = 7   //Volta para o inicio, ou seja comeca a multiplicar por 2,3,4...
		P := 1
	End
	L := L - 1
End

_nResto := mod(D,11)  //Resto da Divisao
D := 11 - _nResto
DV:=STR(D)

If _nResto == 0
	DV := "0"
End
If _nResto == 1
	DV := "P"
End

Return Alltrim(DV)



/*/{Protheus.doc} DvNN341
	
	Retorna o digito verificador do noso numero do itau o utilizando Modulo 10

	@type function
    @author TOTVS
    @since 21/09/2022
    @version 1.0
/*/
User Function DvNN341(cAgencia, cNConta, cCarteira, cNossoNum)

Local cRet := ""

Default cAgencia 	:= "" 
Default cNConta		:= "" 
Default cCarteira	:= "" 
Default cNossoNum	:= ""

cRet := GtDVM10(StrZero(Val(cAgencia)	,4)	+ StrZero(Val(cNConta)	,5) + StrZero(Val(cCarteira)	,3) + StrZero(Val(cNossoNum)	,8) )	

Return cRet

/*/{Protheus.doc} DVCNB341
	
	Retorna o digito verificador do nosso numero na rotina de CNAB (Será utilizado no CNAB)

	@type function
    @author TOTVS
    @since 21/09/2022
    @version 1.0
/*/
User Function DVCNB341()
Return U_DvNN341(SEE->EE_AGENCIA, SEE->EE_CONTA, SEE->EE_CODCART, SE1->E1_NUMBCO)
