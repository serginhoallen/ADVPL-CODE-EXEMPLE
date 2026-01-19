#Include 'Protheus.ch'

/*
* Funcao			: AMBALTPE
* Autor				: DANIEL TORNISIELO - EXXEMPLO TI
* Data				: 25/05/2016
* Descrição			: Alteração personalizado.
*
* Parametros		: n/a
*
* Observacoes		: n/a 
*/  
USER FUNCTION AMBALTPE() 
	Local 	oDlgAP     :=  NIL
    
    Local 	oSay1		:= 	NIL
    Local 	oCombo1		:= 	NIL
    Local 	nCombo1		:= 	1
    Local 	aItens1		:=	{ "Selecione", "S=Sim" , "N=Nao" }
    Local 	nOpcao1		:=	0
    
    Local 	oSay2		:= 	NIL                        
    Local 	oCombo2		:= 	NIL
    Local 	nCombo2		:= 	1
    Local 	aItens2		:=	{ "1=Preventiva" , "2=Inadimplente" , "3=Comercial" , "4=Protesto/Serasa" , "5=Terceirizada" , "6=Juridico"  }
    Local 	nOpcao2		:=	0
    
    Local 	nOpcAP		:= 	0
    Local 	aButtons	:= 	{}
    Local 	oNo			:=  LoadBitmap(GetResources() , "LBNO")
	Local 	oOk	    	:= 	LoadBitmap(GetResources() , "LBOK")
	Local 	lRet		:=  .T.	
    
    nCombo1 := iif(SE1->E1_ZZRECOB=='S',2,iif(SE1->E1_ZZRECOB=='N',3,1))
    nCombo2 := val(SE1->E1_ZZRCCON)
    
   	DEFINE DIALOG oDlgAP TITLE "Regua de Cobrança" FROM 000,000 To 200,400 Of oMainWnd PIXEL  
		
		@ 038,005 SAY oSay1 PROMPT "Reg.Cob.Cont:" SIZE 040, 007 OF oDlgAP COLORS 0, 16777215 PIXEL 
		@ 035,045 ComboBox oCombo1 Var nCombo1 Items aItens1 Size 050,050 Pixel
		
		@ 058,005 SAY oSay2 PROMPT "Regua Cobran:" SIZE 040, 007 OF oDlgAP COLORS 0, 16777215 PIXEL 
		@ 055,045 ComboBox oCombo2 Var nCombo2 Items aItens2 Size 100,050 Pixel
		
	ACTIVATE DIALOG oDlgAP CENTERED ON INIT EnchoiceBar(oDlgAP,{|| nOpcAP:=1, nOpcao1 := oCombo1:nAt, nOpcao2 := oCombo2:nAt, oDlgAP:End() },{|| nOpcAP:=0, oDlgAP:End() } , , aButtons)

    If nOpcAP == 1
    	If nOpcao1 != 3 .And. SE1->E1_ZZRCCON != AllTrim(Str(nOpcao2)) 
    		Alert('Não é possível manipular a Régua de Cobrança com o campo: Reg.Cob.Cont configurado diferente de Não.')
    		lRet := .F.
    	EndIf
    	
    	If nOpcao1 == 1
    		Alert('Selecione a opção Sim ou Não no campo: Reg.Cob.Cont')
    		Return()	 		    
    	EndIf    
    
		RecLock("SE1", .F.)
			If nOpcao1 != 1
	 			SE1->E1_ZZRECOB := iif(nOpcao1==2,'S',iif(nOpcao1==3,'N',''))
			EndIf
			
			If lRet
				SE1->E1_ZZRCCON	:= AllTrim(Str(nOpcao2)) 
			EndIf
		SE1->(MsUnlock())
	EndIf
RETURN()