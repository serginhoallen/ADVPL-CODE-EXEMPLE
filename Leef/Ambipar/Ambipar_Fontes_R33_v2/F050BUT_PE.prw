#include 'topconn.ch' 
#include 'protheus.ch' 

/*
* Funcao		: F050BUT 
* Autor			: DANIEL TORNISIELO - EXXEMPLO TI
* Data			: 25/08/2014
* Descrição		: Ponto de Entrada para incluir botões na Ações Relacionadas do Contas a Pagar
*
* Parametros	: n/a
*
* Observacoes	: n/a
*/   
                        
User Function F050BUT()
	Local aButtons := {}
	
	If !INCLUI
		AAdd(aButtons,{ 'NOTE', {|| fAuditor() },'Auditoria','Auditoria' } )
	EndIf
Return(aButtons)

***************************************************************
//+-------------------------------------------
//|Função: fAuditor - Auditoria
//+-------------------------------------------
STATIC FUNCTION fAuditor() 
    Local cAliasApr := GetNextAlias()
    Local oRet		:=	NIL
	Local oDlgApr	:=	NIL
	Local oFont     :=	NIL 
	Local oMenu     :=	NIL
	Local nOpc		:=	0 
	Local nMenu		:=	0 
	Local aRet		:=	{}
	Local lTodos	:=	.F.
	Local oNo		:=  LoadBitmap(GetResources() , "LBNO")
	Local oOk	    := 	LoadBitmap(GetResources() , "LBOK")
	Local bNo		:=	{ || oDlgApr:End() , nOpc := 0 } 
	Local bOk		:=	{ || oDlgApr:End() , nOpc := 1 }
	Local aStatus	:= 	{}
	Local cIncPC	:= 	''
	
	Local oSay1		:=	NIL
	Local oGet1     :=	NIL
	Local oSay2		:=	NIL
	Local oGet2     :=	NIL
	Local oSay3		:=	NIL
	Local oGet3     :=	NIL
	Local oSay4		:=	NIL
	Local oGet4     :=	NIL
	Local oSay5		:=	NIL
	Local oGet5     :=	NIL
	Local oSay6		:=	NIL
	Local oGet6     :=	NIL 
	Local oSay7		:=	NIL
	Local oGet7     :=	NIL
	Local oSay8		:=	NIL
	Local oGet8     :=	NIL
	Local oSay9		:=	NIL
	Local cDtHrAp	:=	''
	Local cDtHrCan	:=	'' 
                          
	aAdd(aStatus , {01,"Bloqueado (aguardando outros niveis)"})
	aAdd(aStatus , {02,"Aguardando Liberacao do usuario"})
	aAdd(aStatus , {03,"Documento Liberado pelo usuario"})
	aAdd(aStatus , {04,"Documento Bloqueado pelo usuario"})
	aAdd(aStatus , {05,"Documento Liberado por outro usuario"})

	BeginSQL Alias cAliasApr
		SELECT
			CR_NUM, 
			CR_NIVEL,
			CR_USERLIB,
			CR_STATUS,
			CR_DATALIB,
			IsNull(Cast(Cast(CR_OBS As VarBinary)as VarChar(250)),'') AS CR_OBS,
			MAX(SC7.R_E_C_N_O_) AS RECNOSC7
		FROM
			%table:SE2% SE2 
			INNER JOIN %table:SD1% SD1 ON 
						SD1.%notdel% AND 
						SD1.D1_DOC = SE2.E2_NUM AND
						SD1.D1_SERIE = SE2.E2_PREFIXO AND
						SD1.D1_FORNECE = SE2.E2_FORNECE AND
						SD1.D1_LOJA = SE2.E2_LOJA AND
						SD1.D1_FILIAL = SE2.E2_FILIAL
			INNER JOIN %table:SCR% SCR ON
						SCR.%notdel% AND
						SCR.CR_FILIAL = SD1.D1_FILIAL AND 
						SCR.CR_NUM = SD1.D1_PEDIDO AND
						SCR.CR_TIPO = 'PC'
			INNER JOIN %table:SC7% SC7 ON
						SC7.%notdel% AND
						SC7.C7_FILIAL = SD1.D1_FILIAL AND 
						SC7.C7_NUM = SD1.D1_PEDIDO 
		WHERE
			SE2.%notdel% AND
			SE2.E2_FILIAL = %Exp:SE2->E2_FILIAL% AND
			SE2.E2_NUM = %Exp:SE2->E2_NUM% AND
			SE2.E2_PREFIXO = %Exp:SE2->E2_PREFIXO% AND	
			SE2.E2_FORNECE = %Exp:SE2->E2_FORNECE% AND
			SE2.E2_LOJA = %Exp:SE2->E2_LOJA%
		GROUP BY
			CR_NUM, 
			CR_NIVEL,
			CR_USERLIB,
			CR_STATUS,
			CR_DATALIB
		ORDER BY 
			CR_NIVEL ASC
	EndSQL
	
	While (cAliasApr)->(!Eof())
		SC7->(dbgoto((cAliasApr)->RECNOSC7))
		cIncPC := FWLEUSERLG("SC7->C7_USERLGI",1)
		aAdd(aRet , { (cAliasApr)->CR_NUM , cIncPC , (cAliasApr)->CR_NIVEL , UsrRetName((cAliasApr)->CR_USERLIB) , aStatus[Val((cAliasApr)->CR_STATUS),02] , DtoC(StoD((cAliasApr)->CR_DATALIB)) , (cAliasApr)->CR_OBS }) 
		(cAliasApr)->(dbSkip())
   	EndDo
   	(cAliasApr)->(dbCloseArea())
	
	Define Font oFont  Name "Tahoma" Size 0,-11 Bold	

	Setapilha()  		
	Define MsDialog oDlgApr Title "Auditoria" From 000,000 To 400,800 Of oMainWnd Pixel
	
		@ 003, 003 SAY oSay1 PROMPT "Usuário Inclusão NF" SIZE 060, 007 OF oDlgApr COLORS 0, 16777215 PIXEL 
		@ 011, 003 MSGET oGet1 VAR FWLEUSERLG("SE2->E2_USERLGI",1) SIZE 120, 010 OF oDlgApr WHEN {|| .F. } PICTURE "@!" COLORS 0, 16777215 PIXEL 
		@ 003, 150 SAY oSay2 PROMPT "Data Inclusão" SIZE 060, 007 OF oDlgApr COLORS 0, 16777215 PIXEL 
		@ 011, 150 MSGET oGet2 VAR FWLEUSERLG("SE2->E2_USERLGI",2) SIZE 050, 010 OF oDlgApr WHEN {|| .F. } PICTURE "@!" COLORS 0, 16777215 PIXEL 
		
		@ 033, 003 SAY oSay3 PROMPT "Usuário Última Alteração Conta a Pagar" SIZE 110, 007 OF oDlgApr COLORS 0, 16777215 PIXEL 
		@ 041, 003 MSGET oGet3 VAR FWLEUSERLG("SE2->E2_USERLGA",1) SIZE 120, 010 OF oDlgApr WHEN {|| .F. } PICTURE "@!" COLORS 0, 16777215 PIXEL 
		@ 033, 150 SAY oSay4 PROMPT "Data Última Alteração" SIZE 060, 007 OF oDlgApr COLORS 0, 16777215 PIXEL 
		@ 041, 150 MSGET oGet4 VAR FWLEUSERLG("SE2->E2_USERLGA",2) SIZE 050, 010 OF oDlgApr WHEN {|| .F. } PICTURE "@!" COLORS 0, 16777215 PIXEL 
        
		@ 063, 003 SAY oSay9 PROMPT "Aprovação PC" SIZE 060, 007 OF oDlgApr COLORS 0, 16777215 PIXEL
		oRet := TcBrowse():New(071,003,397,105,,,,oDlgApr,,,,,,,,,,,,.f.,,.t.,,.f.,,,,)
 		
 		oRet:AddColumn( TcColumn():New( "Num. PC"			,{ || aRet[oRet:nAt,01]  				}	, "@!"	,,,"LEFT"	,050,.f.,.f.,,,,.f.,) ) 				
		oRet:AddColumn( TcColumn():New( "Usuário Inc. PC"	,{ || aRet[oRet:nAt,02]  				}	, "@!"	,,,"LEFT"	,080,.f.,.f.,,,,.f.,) )     						
		oRet:AddColumn( TcColumn():New( "Nivel"  			,{ || aRet[oRet:nAt,03]  				}	, "@!"	,,,"LEFT"	,020,.f.,.f.,,,,.f.,) )
		oRet:AddColumn( TcColumn():New( "Usuário Aprov."  	,{ || aRet[oRet:nAt,04]  				}	, "@!"	,,,"LEFT"	,080,.f.,.f.,,,,.f.,) )
		oRet:AddColumn( TcColumn():New( "Status"  			,{ || aRet[oRet:nAt,05]  				}	, "@!"	,,,"LEFT"	,080,.f.,.f.,,,,.f.,) )
		oRet:AddColumn( TcColumn():New( "Dt. Liberação" 	,{ || aRet[oRet:nAt,06]  				}	, "@!"	,,,"LEFT"	,040,.f.,.f.,,,,.f.,) ) 
		oRet:AddColumn( TcColumn():New( "Observação" 		,{ || aRet[oRet:nAt,07]  				}	, "@!"	,,,"LEFT"	,150,.f.,.f.,,,,.f.,) )   						

		oRet:SetArray(aRet)              			

	Activate MsDialog oDlgApr On Init EnchoiceBar(oDlgApr,bOk,bNo) Centered
	Setapilha()			
Return()