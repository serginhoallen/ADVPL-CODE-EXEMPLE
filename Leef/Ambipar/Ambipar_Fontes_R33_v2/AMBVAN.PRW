#include "protheus.ch"
                                                                
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ AMBVAN   ºAutor  ³Marcos Quebralha    º Data ³ 07/11/2013  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Funcoes Genericas para utilizacao no CNAB VAN              º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AMBIPAR                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

//Funções usadas para o cnab da VAN

User Function ContaFav()

_cConta:= ""
_Ret   :=""

If SEA->EA_MODELO$"01,03,41"     //Credito em Conta,Doc,Ted

    If Empty(SA2->A2_BANCO)
        _cMens :="O Fornecedor: "+SA2->A2_COD+" do Titulo "+SE2->E2_PREFIXO+SE2->E2_NUM+SE2->E2_PARCELA+" não possui banco cadastrado. O arquivo nao será gerado corretamente."
	    Msgalert(_cMens,"ATENCAO")
    EndIf

    If Empty(SA2->A2_AGENCIA)
        _cMens :="O Fornecedor: "+SA2->A2_COD+" do Titulo "+SE2->E2_PREFIXO+SE2->E2_NUM+SE2->E2_PARCELA+" não possui agencia cadastrada. O arquivo nao será gerado corretamente."
	    Msgalert(_cMens,"ATENCAO")
    EndIf

    If Empty(SA2->A2_NUMCON)
        _cMens :="O Fornecedor: "+SA2->A2_COD+" do Titulo "+SE2->E2_PREFIXO+SE2->E2_NUM+SE2->E2_PARCELA+" não possui conta cadastrada. O arquivo nao será gerado corretamente."
	    Msgalert(_cMens,"ATENCAO")
    EndIf

    If Empty(SA2->A2_DGCTA)
        _cMens :="O Fornecedor: "+SA2->A2_COD+" do Titulo "+SE2->E2_PREFIXO+SE2->E2_NUM+SE2->E2_PARCELA+" não possui o digito da conta cadastrada. O arquivo nao será gerado corretamente."
	    Msgalert(_cMens,"ATENCAO")
    EndIf

    If SEA->EA_MODELO == "41"
        If SE2->E2_VALOR < 5000
           _cMens :="O Fornecedor: "+SA2->A2_COD+" do Titulo "+SE2->E2_PREFIXO+SE2->E2_NUM+SE2->E2_PARCELA+" possui valor menor que R$ 5.000,00. Para geração de bordero do tipo (TED), o valor deve ser maior que R$ 5.000,00. O arquivo nao será gerado corretamente."
		   Msgalert(_cMens,"ATENCAO")
        EndIF
    EndIf

EndIf

If SEA->EA_MODELO$"30,31"
    _ret:=substr(SE2->E2_CODBAR,1,3)
    If Empty(_ret)  
	    _cMens :="O Fornecedor: "+SA2->A2_COD+" do Titulo "+SE2->E2_PREFIXO+SE2->E2_NUM+SE2->E2_PARCELA+" esta sem codigo de barras. O arquivo nao será gerado corretamente"
    	Msgalert(_cMens,"ATENCAO")
    EndIf 
EndIf
                        
Return(STRZERO(VAL(SA2->A2_NUMCON),12))                                                                                                                                                                                                                                 

************************************************************************
USER FUNCTION VANBAR()

IF EMPTY(SE2->E2_CODBAR)
   ALERT("Titulo: "+se2->e2_prefixo+se2->e2_num+" Sem Codigo de Barras!!!")
ENDIF

If Len(Alltrim(SE2->E2_CODBAR)) < 44
   cCampo := Substr(SE2->E2_CODBAR,1,4)+Substr(SE2->E2_CODBAR,33,1)+Substr(SE2->E2_CODBAR,34,5)+Substr(SE2->E2_CODBAR,5,5)+Substr(SE2->E2_CODBAR,11,10)+Substr(SE2->E2_CODBAR,22,10)
Else
   cCampo := Substr(SE2->E2_CODBAR,1,44)
EndIf

Return(cCampo)     
                      
//Converte a linha digitável no código de barras
USER FUNCTION CONVBAR()

local i := 0
local nMult := 2
local nModulo := 0    
local cstr:=""
local ccampo:=""
//TITULOS CONCESSIONARIAS

If Empty(M->E2_LINDIGI)
	Return(Space(Len(SE2->E2_CODBAR)))
EndIf

IF LEN(ALLTRIM(M->E2_LINDIGI)) == 48 .AND. SUBSTR(M->E2_LINDIGI,1,1) == "8"

 IF SUBSTR(M->E2_CODBAR,1,2) == "  "   
    CODBAR1 := SUBSTR(M->E2_LINDIGI,1,11) 
    CODBAR2 := SUBSTR(M->E2_LINDIGI,13,11) 
    CODBAR3 := SUBSTR(M->E2_LINDIGI,25,11) 
    CODBAR4 := SUBSTR(M->E2_LINDIGI,37,11) 
   
    cstr := CODBAR1+CODBAR2+CODBAR3+CODBAR4

    
 ELSE
    Cstr := M->E2_CODBAR
    ALERT("Apague o codigo de barras e confirme.")
   
 ENDIF

 RETURN(Cstr) 

ENDIF


//TITULOS BANCOS

wlindigi:= m->e2_lindigi

IF LEN(ALLTRIM(M->E2_LINDIGI)) <> 47
    IF LEN(ALLTRIM(M->E2_LINDIGI)) == 33  //titulos sem valor impresso
       IF MSGYESNO("Preecher valor com zeros ?")
          wlindigi:= alltrim(m->e2_lindigi) + "00000000000000"
          m->e2_lindigi:=wlindigi
       else
         ALERT("Quantidade de digitos invalida, verifique!!")
         RETURN(Space(Len(SE2->E2_CODBAR)))
       endif
    ELSE
      ALERT("Quantidade de digitos invalida, verifique!!")
      RETURN(Space(Len(SE2->E2_CODBAR)))
    ENDIF
ENDIF   

//IF SUBSTR(m->E2_CODBAR,1,2) == "  "   
    CODBAR1 := SUBSTR(WLINDIGI,1,4) 
    CODBAR2 := SUBSTR(WLINDIGI,33,15) 
    CODBAR3 := SUBSTR(WLINDIGI,5,5) 
    CODBAR4 := SUBSTR(WLINDIGI,11,10) 
    CODBAR5 := SUBSTR(WLINDIGI,22,10)
    ccampo := CODBAR1+CODBAR2+CODBAR3+CODBAR4+CODBAR5
    cDigito := SUBSTR(ccampo,5, 1)

    cStr    := SUBSTR(ccampo,1, 4)+ ;
              SUBSTR(ccampo,6,39)

   /*/
   ¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
   ¦¦+-----------------------------------------------------------------------+¦¦
   ¦¦¦Descriçào ¦ Calculo do modulo 11 sugerido pelo ITAU. Esta funcao       ¦¦¦
   ¦¦¦          ¦ somente e utilizada como validacao do campo E2_CODBAR.     ¦¦¦
   ¦¦¦          ¦ Verifica o codigo de barras grafico (Atraves de leitor)    ¦¦¦
   ¦¦+-----------------------------------------------------------------------+¦¦
   ¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
   /*/



   cStr := AllTrim(cStr)

   if Len(cStr) < 43
      Help(" ", 1, "FALTADG")
      Return(Space(Len(SE2->E2_CODBAR)))        // incluido pelo assistente de conversao do AP5 IDE em 19/11/99
   Endif

   For i := Len(cStr) to 1 Step -1

        cChar := Substr(cStr,i,1)
        if isAlpha(cChar)
                Help(" ", 1, "ONLYNUM")
                Return(Space(Len(SE2->E2_CODBAR)))        // incluido pelo assistente de conversao do AP5 IDE em 19/11/99
        endif        
        nModulo := nModulo + Val(cChar)*nMult
        nMult:= if(nMult==9,2,nMult+1)

   Next        
   nRest := 11 - (nModulo % 11)
   nRest := if(nRest==10 .or. nRest==11,1,nRest)  

   cStr    := SUBSTR(ccampo,1, 4)+ strzero(nrest,1) + ;
              SUBSTR(ccampo,6,39)

    
//ELSE
//    Cstr := M->E2_CODBAR
//    ALERT("Apague o codigo de barras e confirme.")
    
//ENDIF
 
RETURN(Cstr) 

USER FUNCTION VERSEG(MODBOR)

IF MODBOR == "A"
   If Posicione("SEA",1,XFILIAL("SEA")+MV_PAR01,"EA_MODELO") $ "01,03,05,10,41,43"
      Return(.T.)
    Else 
      Return(.F.)
    EndIf  
ENDIF                                                                                                                                                                                                                                

IF MODBOR == "J"
   If Posicione("SEA",1,XFILIAL("SEA")+MV_PAR01,"EA_MODELO") $ "30,31"
      Return(.T.)
    Else 
      Return(.F.)
    EndIf
ENDIF                                                                                                                                                                                                                                


IF MODBOR == "B"
   If Posicione("SEA",1,XFILIAL("SEA")+MV_PAR01,"EA_MODELO") $ "03,10,41,43"
      Return(.T.)
    Else 
      Return(.F.)
    EndIf
ENDIF                                                                                                                                                                                                                                

Return(.T.)

//Calculo do modulo 11 para o bradesco
USER FUNCTION BRAMOD11()
       
_cNossoNum := Right(SA6->A6_CARTEIR,2) + Substr(SE1->E1_NUMBCO,2,11)                   

nSoma1 := val(subs(_cNossoNum,1,1))*2
nSoma2 := val(subs(_cNossoNum,2,1))*7
nSoma3 := val(subs(_cNossoNum,3,1))*6
nSoma4 := val(subs(_cNossoNum,4,1))*5
nSoma5 := val(subs(_cNossoNum,5,1))*4
nSoma6 := val(subs(_cNossoNum,6,1))*3
nSoma7 := val(subs(_cNossoNum,7,1))*2
nSoma8 := val(subs(_cNossoNum,8,1))*7
nSoma9 := val(subs(_cNossoNum,9,1))*6
nSomaA := val(subs(_cNossoNum,10,1))*5
nSomaB := val(subs(_cNossoNum,11,1))*4
nSomaC := val(subs(_cNossoNum,12,1))*3
nSomaD := val(subs(_cNossoNum,13,1))*2

cDigito := mod((nSoma1+nSoma2+nSoma3+nSoma4+nSoma5+nSoma6+nSoma7+nSoma8+nSoma9+nSomaA+nSomaB+nSomaC+nSomaD),11)

nCont := iif(cDigito == 1, "P", iif(cDigito == 0 , "0", strzero(11-cDigito,1)))

Return nCont

//Retorna o valor liquido do titulo
User Function ValLiq()

Local aAreaSE1 := SE1->(GetArea())

_nValor  := 0             
nIrRet  	:= 0
nCsllRet := 0
nPisRet 	:= 0
nCofRet 	:= 0
nInssRet := 0 

DbSelectArea("SE1")
dBSetOrder(1)
_cChave :=SE1->E1_FILIAL+SE1->E1_PREFIXO+SE1->E1_NUM+SE1->E1_PARCELA+SE1->E1_TIPO+SE1->E1_CLIENTE+SE1->E1_LOJA
_nValTit:=SE1->E1_SALDO

_nValTit := Round(NoRound(xMoeda(_nValTit,SE1->E1_MOEDA,1,,3,SE1->E1_TXMOEDA),3),2)
DbSeek(_cChave)
While !Eof() .AND. XFILIAL("SE1")+SE1->E1_PREFIXO+SE1->E1_NUM+SE1->E1_PARCELA+SE1->E1_TIPO+SE1->E1_CLIENTE+SE1->E1_LOJA == _cChave
		If AllTrim(SE1->E1_TIPO) $ SuperGetMv("ES_TPE1LIQ",,"NF/FT")
	    _nValor += SumAbatRec(SE1->E1_PREFIXO,SE1->E1_NUM,SE1->E1_PARCELA,SE1->E1_MOEDA,"V",SE1->E1_BAIXA,,@nIrRet,@nCsllRet,@nPisRet,@nCofRet,@nInssRet)
      ENDIF
     DbSkip()
EnDDo     
          
_nValor:=_nValTit-_nValor

RestArea(aAreaSE1)

reclock("SE1",.F.)
SE1->E1_ZVALBOL := _nValor
SE1->(MsUnLock())   


IF SA6->A6_COD $ "237/341" 
   Return(STRZERO((_nvalor*100),13))                                                                                                                                                                                                                             
ELSE
   Return(STRZERO((_nvalor*100),15))                                                                                                                                                                                                                             
EndIf




//Retorna a mora diaria do titulo
User Function Valjur()
                                                                               
	/*Local aAreaSE1 := SE1->(GetArea())

	_nValor  := 0             
	nIrRet  	:= 0
	nCsllRet := 0
	nPisRet 	:= 0
	nCofRet 	:= 0
	nInssRet := 0 

	DbSelectArea("SE1")    
	dBSetOrder(1)
	_cChave :=SE1->E1_FILIAL+SE1->E1_PREFIXO+SE1->E1_NUM+SE1->E1_PARCELA+SE1->E1_TIPO+SE1->E1_CLIENTE+SE1->E1_LOJA
	_nValTit:=SE1->E1_SALDO
	DbSeek(_cChave)

	While !Eof() .AND. XFILIAL("SE1")+SE1->E1_PREFIXO+SE1->E1_NUM+SE1->E1_PARCELA+SE1->E1_TIPO+SE1->E1_CLIENTE+SE1->E1_LOJA == _cChave
	//		If 'NF' $ SE1->E1_TIPO
	If AllTrim(SE1->E1_TIPO) $ SuperGetMv("ES_TPE1LIQ",,"NF/FT")
	_nValor += SumAbatRec(SE1->E1_PREFIXO,SE1->E1_NUM,SE1->E1_PARCELA,SE1->E1_MOEDA,"V",SE1->E1_BAIXA,,@nIrRet,@nCsllRet,@nPisRet,@nCofRet,@nInssRet)
	ENDIF
	DbSkip()
	EnDDo     

	_nValor:=(_nValTit-_nValor)*0.0012

	RestArea(aAreaSE1)
	*/

reclock("SE1",.F.)
SE1->E1_ZVALJUR := (Round(SE1->E1_ZVALBOL * (SEE->EE_ZTXVDIA / 100),2))
SE1->(MsUnLock())

IF SA6->A6_COD == "237" 
   Return(STRZERO(SE1->E1_ZVALJUR * 100,13))
   //Return(STRZERO((_nvalor*100),13))                                                                                                                                                                                                                             
ELSE
   Return(STRZERO(SE1->E1_ZVALJUR * 100,15))
  // Return(STRZERO((_nvalor*100),15))                                                                                                                                                                                                                             
EndIf




     
/// VALOR DO DOCUMENTO  DO CODIGO DE BARRA DA POSICAO 06 - 19, NO ARQUIVO E
/// DA POSICAO 190 - 204, QUANDO NAO FOR CODIGO DE BARRA VAI O VALOR DO SE2
User Function Pagval()

SetPrvt("_VALOR,")

_VALOR :=Replicate("0",15)

IF SUBSTR(SE2->E2_CODBAR,1,3) == "   "

    _VALOR   :=  STRZERO((SE2->E2_SALDO*100),15,0)

Else

    _VALOR  :=  "0" + SUBSTR(SE2->E2_CODBAR,6,14)

Endif

Return(_VALOR)

////  PROGRAMA PARA SELECIONAR O ANO DO NOSSO NUMERO DO NUMERO CNAB QUANDO NAO
////  NAO TIVER TEM QUE SER COLOCADO "00"
User Function Pagano()

SetPrvt("_RETANO,")

IF SUBS(SE2->E2_CODBAR,01,3) != "237"
   _RETANO := "000"
Else
   _RETANO := "0" + SUBS(SE2->E2_CODBAR,26,2)
EndIf

Return(_RETANO)

/////  PROGRAMA PARA INDICAR A MODALIDADE DO PAGAMENTO
/////  CNAB BRADESCO A PAGAR (PAGFOR) - POSICOES (264-265)
User Function Pagmod()

SetPrvt("_CMODEL,")

_cModel := SEA->EA_MODELO

If _cModel == "30"
	_cModel := "31"
ElseIf _cModel == "41"
	_cModel := "08"
EndIf

Return(_cModel)


//// RETORNA O NOSSO NUMERO QUANDO COM VALOR NO E2_CODBAR, E ZEROS QUANDO NAO
//// TEM VALOR POSICAO ( 142 - 150 )
User Function Pagnos()

SetPrvt("_RETNOS,")

IF SUBS(SE2->E2_CODBAR,01,3) != "237"
    _RETNOS := "000000000"
Else
    _RETNOS := SUBS(SE2->E2_CODBAR,28,9)
EndIf


Return(_RETNOS)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³Pagacta   ºAutor  ³Experfite           º Data ³  03/27/14   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ PROGRAMA PARA SEPARAR A C/C DO CODIGO DE BARRA             º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AMBIPAR                                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function Pagacta()

/////  PROGRAMA PARA SEPARAR A C/C DO CODIGO DE BARRA
/////  CNAB BRADESCO A PAGAR (PAGFOR) - POSICOES (105-119)

SetPrvt("_CTACED,_RETDIG,_DIG1,_DIG2,_DIG3,_DIG4,_NPOSDV")
SetPrvt("_DIG5,_DIG6,_DIG7,_MULT,_RESUL,_RESTO")
SetPrvt("_DIGITO,_CMENS")

/////  PROGRAMA PARA SEPARAR A C/C DO CODIGO DE BARRA
/////  CNAB BRADESCO A PAGAR (PAGFOR) - POSICOES (105-119)

_CtaCed := "0000000000000  "
_cBanco := SUBSTR(SE2->E2_CODBAR,1,3)
Do Case
   Case _cBanco == "237"	// BRADESCO

    _CtaCed  :=  STRZERO(VAL(SUBSTR(SE2->E2_CODBAR,37,7)),13,0)
    
    _RETDIG := " "
    _DIG1   := SUBSTR(SE2->E2_CODBAR,37,1)
    _DIG2   := SUBSTR(SE2->E2_CODBAR,38,1)
    _DIG3   := SUBSTR(SE2->E2_CODBAR,39,1)
    _DIG4   := SUBSTR(SE2->E2_CODBAR,40,1)
    _DIG5   := SUBSTR(SE2->E2_CODBAR,41,1)
    _DIG6   := SUBSTR(SE2->E2_CODBAR,42,1)
    _DIG7   := SUBSTR(SE2->E2_CODBAR,43,1)
    
    _MULT   := (VAL(_DIG1)*2) +  (VAL(_DIG2)*7) +  (VAL(_DIG3)*6) +   (VAL(_DIG4)*5) +  (VAL(_DIG5)*4) +  (VAL(_DIG6)*3)  + (VAL(_DIG7)*2)
    _RESUL  := INT(_MULT /11 )
    _RESTO  := INT(_MULT % 11)
    _DIGITO := STRZERO((11 - _RESTO),1,0)

    _RETDIG := IF( _resto == 0,"0",IF(_resto == 1,"P",_DIGITO))

    _CtaCed := StrZero(Val(_CtaCed),13) + Padr(_RETDIG,2)
   
	Case SEA->EA_MODELO $ "01;03;41"
	//msgalert(SA2->A2_DGCTA, "msg")           
	_CtaCed := STRZERO(VAL(SA2->A2_NUMCON),13) + Padr(SA2->A2_DGCTA,2)

EndCase

Return(_CtaCed)

/////  PROGRAMA GRAVAR AS INFORMACOES COMPLEMENTARES
/////  CNAB BRADESCO A PAGAR (PAGFOR) - POSICOES (374-413)

User Function Pagdoc()

SetPrvt("_Doc,_Mod,")

_Mod := U_PagMod()                

DO CASE
   CASE _Mod == "03" .OR. _Mod == "07" .OR. _Mod == "08"
        _Doc := IIF(ALLTRIM(SA2->A2_CGC)==SM0->M0_CGC,"D","C")+"000000"+"01"+"01"+SPACE(29)
   CASE _Mod == "31"
        _Doc := SUBSTR(SE2->E2_CODBAR,20,25)+SUBSTR(SE2->E2_CODBAR,5,1)+SUBSTR(SE2->E2_CODBAR,4,1)+SPACE(13)
   OTHERWISE
        _Doc := SPACE(40)
ENDCASE

Return(_Doc)
          

//--  PROGRAMA PARA SEPARAR O BANCO DO CODIGO DE BARRAS
//--  CNAB BRADESCO A PAGAR (PAGFOR) - POSICOES (96-98)
User Function Pagban()

SetPrvt("_BANCO,")

IF SUBSTR(SE2->E2_CODBAR,1,3) == "   "
   _BANCO := SUBSTR(SA2->A2_BANCO,1,3)
ELSE
   _BANCO := SUBSTR(SE2->E2_CODBAR,1,3)
ENDIF

Return(_BANCO)

//-- PROGRAMA PARA SEPARAR A AGENCIA DO CODIGO DE BARRA
//-- CNAB BRADESCO A PAGAR (PAGFOR) - POSICOES (99-104)
User Function Pagagen()

SetPrvt("_AGENCIA,_RETDIG,_DIG1,_DIG2,_DIG3,_DIG4")
SetPrvt("_MULT,_RESUL,_RESTO,_DIGITO,")

_Agencia := "000000"
_cBanco := SUBSTR(SE2->E2_CODBAR,1,3)

Do Case 

   Case _cBanco == "237"	// BRADESCO
      _Agencia  :=  "0" + SUBSTR(SE2->E2_CODBAR,20,4)

      _RETDIG := " "
      _DIG1   := SUBSTR(SE2->E2_CODBAR,20,1)
      _DIG2   := SUBSTR(SE2->E2_CODBAR,21,1)
      _DIG3   := SUBSTR(SE2->E2_CODBAR,22,1)
      _DIG4   := SUBSTR(SE2->E2_CODBAR,23,1)

      _MULT   := (VAL(_DIG1)*5) +  (VAL(_DIG2)*4) +  (VAL(_DIG3)*3) +   (VAL(_DIG4)*2)
      _RESUL  := INT(_MULT /11 )
      _RESTO  := INT(_MULT % 11)
      _DIGITO := 11 - _RESTO

      _RETDIG := IF( _RESTO == 0,"0",IF(_RESTO == 1,"0",ALLTRIM(STR(_DIGITO))))

      _Agencia:= _Agencia + _RETDIG

   Case SEA->EA_MODELO $ "01;03;41"   
         
        IF SA2->A2_DGAGE == " "
        		_Agencia := STRZERO(VAL(ALLTRIM(SA2->A2_AGENCIA)),5,0)
        ELSE
            _Agencia := STRZERO(VAL(ALLTRIM(SA2->A2_AGENCIA) + ALLTRIM(SA2->A2_DGAGE)),6,0) 
        END IF 
   	  
EndCase

Return(_Agencia)

////  PROGRAMA PARA SELECIONAR A CARTEIRA NO CODIGO DE BARRAS QUANDO
////  NAO TIVER TEM QUE SER COLOCADO "00"
User Function Pagcar()

SetPrvt("_RETCAR,")

IF SUBS(SE2->E2_CODBAR,01,3) != "237"
   _Retcar := "000"
Else
   _Retcar := "0" + SUBS(SE2->E2_CODBAR,24,2)
EndIf

Return(_Retcar)  

////  PROGRAMA PARA PREENCHER O CPF E O CNPJ NA MODALIDADE TED

User Function Pagcgc()

SetPrvt("_CGC,")

IF SA2->A2_TIPO=="J"
   _CGC := STRZERO(VAL(SA2->A2_CGC),15)
Else
   _CGC := SUBSTR(SA2->A2_CGC,1,9)+"0000"+SUBSTR(SA2->A2_CGC,10,2)
EndIf

Return(_CGC)



//// PROGRAMA PARA CALCULAR O VENCIMENTO QUANDO A MODALIDADE DO PAGAMENTO FOR DOC, TED OU CRÉDITO EM CONTA.

User Function VENCTO()

SetPrvt("_Vencto,")

IF SEA->EA_MODELO $ "01;03;41" .AND. SE2->E2_VENCREA < DDATABASE
	_Vencto := DtoS(DDATABASE)
Else
	_Vencto := DtoS(SE2->E2_VENCREA)
Endif

Return(_Vencto)


/*/{Protheus.doc} TxtProtesto
@author wanderson.torrezan
@since 03/04/2019

@return cRet, Retorna o texto para envio ao boleto ou space(60)
/*/
User Function TxtProtesto()
	local cRet := ''

	if ALLTRIM(SEE->EE_DIASPRT) == '' 
		cRet := space(60)
	else
		cRet := "PROTESTO EM " + ALLTRIM(SEE->EE_DIASPRT) + " DIAS" 
	endif

return(cRet)
