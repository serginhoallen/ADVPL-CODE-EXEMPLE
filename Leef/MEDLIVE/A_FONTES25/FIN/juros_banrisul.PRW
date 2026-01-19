#INCLUDE "PROTHEUS.CH"
#include "rwmake.ch" 
#include "topconn.ch" 

/* 
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ 
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ 
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ 
ฑฑบPrograma ณFINA200   บ Autor ณ                      บ Data ณ 02/07/12   บฑฑ 
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ 
ฑฑบDescricao ณ O ponto de entrada FINA200 do CNAB a receber sera executadoบฑฑ 
ฑฑบ          ณapos carregar os dados do arquivo de recepcao bancaria e    บฑฑ 
ฑฑบ          ณsera utilizado para alterar os dados recebidos linha a linhaบฑฑ 
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ 
ฑฑบUso       ณ FINA200 - CNAB a receber ( < aValores> ) --> URET          บฑฑ 
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ 
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ 
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿ 
*/ 


User Function FINA200() 

	Local aArea    := Getarea() 
	Local aAreaSA1 := SA1->( GetArea() )
	
	//Local nValEmis := GetNewPar("MV_ZVLRCBR", 0)
	
	nJuros    	:= ParamIxb[01][09]
	nOutrDesp  	:= ParamIxb[01][11]
	nValCc		:= ParamIxb[01][12]
	nValRec     := ParamIxb[01][08]

	If SEE->EE_CODIGO == "041"
		
		nValrec:= (nValrec + nJuros + nOutrDesp) 
		
	EndIf
	
	dbSelectArea("SA1")
	SA1->( dbSetOrder(1) )
	If SA1->( dbSeek(xFilial("SA1") + SE1->E1_CLIENTE + SE1->E1_LOJA) )
		
		If SE1->( FieldPos("E1_ZTITTAR") ) > 0
			
			If SE1->E1_ZTITTAR .And. nJuros < 0
				                                      
				nJuros += SE1->E1_ACRESC
				
			EndIf
			
			If SE1->E1_ZTITTAR .And. nJuros == 0 .And. nDescont > 0
				
				nDescont -= SE1->E1_ACRESC
				
				If nDescont < 0
					
					nDescont := 0
					
				EndIf
				
			EndIf
			
			If SE1->E1_ZTITTAR .And. /*SEE->EE_CODIGO == "041" .And.*/ nDescont == 0 .And. (nValrec - SE1->E1_VALOR) >= Abs(nJuros - SE1->E1_SDACRES)
				
				nJuros += SE1->E1_ACRESC
				
			EndIf
			
		/*Else
			
			// Mudada a regra, quando o campo na SE1 E1_ZTITTAR estiver verdadeiro, pois o cliente pode ter optado por nใo mais pagar a tarifa
			//Ap๓s cria็ใo do campo E1_ZTITTAR nใo irแ mais entrar aqui, apenas para enquanto nใo estiver atualizado.
			If SA1->( FieldPos("A1_ZCBREMS") ) > 0 .And. SA1->A1_ZCBREMS .And. SE1->E1_ACRESC > 0 .And. nJuros < 0
				
				nJuros += SE1->E1_ACRESC
				
			EndIf*/
			
		EndIf
		
	EndIf
	
	RestArea(aAreaSA1)
	
return

User Function MTARIFA(lVal)
	
	Local aAreaSE1 := SE1->( GetArea() )
	Local xRet
	
	Default lVal := .F.
	
	If lVal
		
		xRet := 0
		
	Else
		
		xRet := .F.
		
	EndIf
	
	dbSelectArea("SE1")
	//E1_FILIAL+E1_CLIENTE+E1_LOJA+E1_PREFIXO+E1_NUM+E1_PARCELA+E1_TIPO
	SE1->( dbSetOrder(2) )
	If SE1->( dbSeek(xFilial("SE1") + SE5->E5_CLIFOR + SE5->E5_LOJA + SE5->E5_PREFIXO + SE5->E5_NUMERO + SE5->E5_PARCELA + SE5->E5_TIPO) )
		
		If SE1->( FieldPos("E1_ZTITTAR") ) > 0
			
			If SE1->E1_ZTITTAR
				
				If lVal
					
					xRet := SE1->E1_ACRESC
					
				Else
					
					xRet := .T.
					
				EndIf
				
			EndIf
			
		Else
			
			If SE1->E1_ACRESC > 0
				
				If lVal
					
					xRet := SE1->E1_ACRESC
					
				Else
					
					xRet := .T.
					
				EndIf
				
			EndIf
			
		EndIf
		
	EndIf
	
	RestArea(aAreaSE1)
	
Return xRet
