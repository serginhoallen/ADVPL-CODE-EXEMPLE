#include "rwmake.ch"
#DEFINE cEof chr(13) + chr(10)
user Function F200DB1
//MsgStop("Entro no PE F200DB1 !" + SE1->E1_NUMBCO + " " + SE1->E1_NUM)
// PONTO DE ENTRADA ACIONADO QUANDO EXISTE VALOR NA VARIAVEL GLOBAL  - nDesPes
AjDt237()
AjDt001()
return

user Function F200DB2       
//MsgStop("Entro no PE F200DB2 !" + SE1->E1_NUMBCO + " " + SE1->E1_NUM)
// PONTO DE ENTRADA ACIONADO QUANDO EXISTE VALOR NA VARIAVEL GLOBAL  - nOutrDesp  
AjDt237()
AjDt001()
return

User Function F200TIT
// MsgStop("Entro no PE F200TIT !" + SE1->E1_NUMBCO + " " + SE1->E1_NUM)
Return


user Function F200VAR
// PONTO DE ENTRADA ACIONADO NA LEITURA DA LINHA DO ARQUIVO CNAB
Local _aArea   := GetArea()
Local _aValores     := ParamIxb[01]
Local _nparametros  := Pcount()

U_zArrToTxt(_aValores, .T., "G:\BACKUP\F200VAR_aValores.TXT")
//MsgStop("Gravou _aValores !" + SE1->E1_NUMBCO + " " + SE1->E1_NUM)

/*
Data da Baixa       dBaixa
Data de Vencimento  dDtVc  
Data do Credito     dDataCred 
Juros               nJuros  
Linha Inteira       xBuffer  
Motivo da Baixa     cMotBan 
Multa               nMulta  
Nosso Número        cNsNum  
Número do Título    cNumTit
Ocorrência          cOcorr 
Outras Despesas     nOutrDesp  
Tipo do Título      cTipo  
Valor da Despesa    nDespes  
Valor do Abatimento nValRec  
Valor do Credito    nValCred  
Valor do Desconto   nAbatim  
cNumTit, dBaixa, cTipo, cNsNum, nDespes, nDescont, nAbatim, nValRec, nJuros, nMulta, nOutrDesp, nValCc, dDataCred, cOcorr, cMotBan, xBuffer,dDtVc 
*/

if SE1->E1_PORTADO = "237"
  if _aValores[14] = "28" 
     nOutrDesp := (val(substr(_aValores[16],189,13))/100)
     nDespes := _aValores[5] 
  endif
endif
if SE1->E1_PORTADO = "041"
	// POSICAO 14 do _aValores é a Ocorrência 
	// 06 Liquidação Normal
	// 07 Liquidação Parcial
	// 14 ALTERACAO DE VENCIMENTO 
	// 15 Liquidação em Cartorio
	// 42 ALTERACAO TITULO - TAXAS DE MANUTENCAO
	
    nValRec := nValRec + nJuros
//	if _aValores[14] = "06" .or. _aValores[14] = "07" 
//	    nValRec := nValRec + nJuros
//	endif
	if _aValores[14] = "42"
	    nDescont := (val(substr(_aValores[16],189,13))/100)
	endif
	if _aValores[14] = "15"
	    nDescont := (val(substr(_aValores[16],189,13))/100)
//		MsgStop("Entro no PE F200VAR !" + cNumTit + cEof +;
//		"nValRec = " + Transform(nValRec,"@E 999,999.99") + cEof +;
//		"nJuros  = " + Transform(nJuros,"@E 999,999.99") + cEof +;
//		"nAbatim = " + Transform(nAbatim,"@E 999,999.99") + cEof +;
//		"nDespes = " + Transform(nDespes,"@E 999,999.99") + cEof +;
//		"nOutrDesp = " + Transform(nOutrDesp,"@E 999,999.99") + cEof +;
//		"nMulta = " + Transform(nMulta,"@E 999,999.99") + cEof +;
//		"nDescont = " + Transform(nDescont,"@E 999,999.99"))
  	endif
endif
// Para acertar a questão da tarifa, para os títulos da rotina API Itaú. Mauro - Solutio. 14/08/2019.
DbSelectArea("SE1")
DbSetOrder(16)
If DbSeek(xFilial("SE1")+cNumTit)
	If SE1->E1_PORTADO = "341"
		DbSelectArea("ZE9")
	    DbSetOrder(1) //ZE9_FILIAL + ZE9_PREFIX +  ZE9_NUM + ZE9_PARCEL
	    DbSeek(xFilial("ZE9") + SE1->E1_PREFIXO + SE1->E1_NUM + SE1->E1_PARCELA)
	    If (Found())
	        dbSelectArea("ZE9")
	        Do While (!ZE9->(EOF()) .and. ZE9->ZE9_PREFIX + ZE9->ZE9_NUM + ZE9->ZE9_PARCEL == SE1->E1_PREFIXO + SE1->E1_NUM + SE1->E1_PARCELA )
	            If (Alltrim(ZE9->ZE9_OCORRE) == "01")
	            	nValRec := nValRec + nDespes
	            	Exit
	            EndIf
	            ZE9->(DbSkip())
	        Enddo
	    EndIf
	    DbCloseArea("ZE9")		
	EndIf
EndIf

DbSelectArea(_aArea)

Return()



Static Function AjDt237
// FUNCAO DE USUARIO CHAMADO PARA AJUSTE DE DATAS NO EXTRATO BANCARIO NO BANCO 237
if SE5->E5_BANCO = "237"
  RECLOCK("SE5",.F.)
  NDIA:= Lastday(DaySum(SE5->E5_DTDISPO,1),3) 
  SE5->E5_DTDISPO := NDIA
  MSUNLOCK()
endif
return

Static Function AjDt001
// FUNCAO DE USUARIO CHAMADO PARA AJUSTE DE DATAS NO EXTRATO BANCARIO NO BANCO 237
if SE5->E5_BANCO = "001"
//  MsgStop("Entro AjDt001 ! bco: " + SE5->E5_BANCO + " ocor:" + cOcorr )
  if  cOcorr = "24"   // AJUSTE DE SUSTAR PROTESTO.
    RECLOCK("SE5",.F.)
    NDIA:= Lastday(DaySum(SE5->E5_DTDISPO,1),3) 
//    SE5->E5_DTDISPO := NDIA    // bloq 01/09/16  nao houve problemas.
    MSUNLOCK()
  endif  
endif
return
