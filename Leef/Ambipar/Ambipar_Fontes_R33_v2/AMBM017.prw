#INCLUDE "rwmake.ch"
#include "tbiconn.ch"
#include "topconn.ch"
#Include 'Protheus.ch'

/*
* Funcao			: AMBM017
* Autor			: DANIEL TORNISIELO - EXXEMPLO TI
* Data			: 04/05/2015
* Descrição		: Gera Planilha em Excel e encaminha por e-mail. Fornecedores
*
* Parametros	: n/a
*
* Observacoes	: n/a
*/                                                                                
USER FUNCTION AMBM017()
 	Private lIsBlind	:=	IsBlind() .or. Type("__LocalDriver") == "U"
	
	If	lIsBlind
		Prepare Environment Empresa '00' Filial '14141'

		SetModulo("SIGAFIN","FIN")
	
		ConOut("                                       ")
		ConOut("----------- Iniciando o Job -----------")
		ConOut("                                       ")
		ConOut(DtoC(Date()))
		ConOut(Time())
		ConOut("AMBM017")
		
		fRoda17()
		
		ConOut("                                       ")
		ConOut("----------- Finalizar o Job -----------")
		ConOut("                                       ")
		                                               
		Reset Environment
	Else
		Processa( { || CursorWait() , fRoda17() , CursorArrow() } )
	EndIf
Return()

***************************************************************
//+-------------------------------------------
//|Função: fRoda 
//+------------------------------------------- 
STATIC FUNCTION fRoda17()     
	Local cAlias 	:= GetNextAlias()
	Local cMyPath 	:= ""
	Local cArqTxt 	:= ""
	Local nHdl    	:= 0
	Local cEOL    	:= ""
	Local cCpoAux	:= ""
	Local nCount	:= 0
	Local cLin    := ""
	Local cCpo    := ""
	Local nTamLin := 398
	Local cQuery	:= ""
	Local cAssunto	:=	""
	Local cPara		:=	""
	Local	cCC      := ""
	
	cMyPath := GetSrvProfString("StartPath","")+"\mailspool\"
	cArqTxt := cMyPath+"Fornecedores.csv"
	nHdl    := fCreate(cArqTxt)
	cEOL    := "CHR(13)+CHR(10)"
	If Empty(cEOL)
		cEOL := CHR(13)+CHR(10)
	Else
		cEOL := Trim(cEOL)
		cEOL := &cEOL
	Endif
	
	If nHdl == -1
		Conout("Atencao!  "+"O arquivo de nome "+cArqTxt+" nao pode ser executado! Verifique os parametros.")
		Return
	Endif
	
	cLin := Space(nTamLin)+cEOL // Variavel para criacao da linha do registros para gravacao

	cCpo := Alltrim(RetTitle("A2_FILIAL"))+";"
	cCpo += Alltrim(RetTitle("A2_COD"))+";"
	cCpo += Alltrim(RetTitle("A2_LOJA"))+";"
	cCpo += Alltrim(RetTitle("A2_NOME"))+";"
	cCpo += Alltrim(RetTitle("A2_CGC"))
	
	cLin := Stuff(cLin,01,Len(cCpo),cCpo)

	If fWrite(nHdl,cLin,Len(cLin)) != Len(cLin)
		Conout("Atencao!  "+"Ocorreu um erro na gravacao do arquivo: "+cArqTxt)
		Return
	Endif
	
	BeginSQL Alias cAlias
		SELECT TOP 20 
			A2_FILIAL,
			A2_COD,
			A2_LOJA,
			A2_NOME,
			A2_CGC
		FROM
			%TABLE:SA2% SA2
		WHERE 
			SA2.%NOTDEL% 
		ORDER BY 
			SA2.R_E_C_N_O_ DESC
	EndSQL
	
	(cAlias)->(DbGoTop())
	Count To nCount
	(cAlias)->(DbGoTop())
	
	ProcRegua(nCount)
	
	While (cAlias)->(!Eof())
        
 		If !lIsBlind		
			IncProc('Acumulando Dados...')
		EndIf
         
	    cLin := Space(nTamLin)+cEOL // Variavel para criacao da linha do registros para gravacao
		
		cCpo := Alltrim((cAlias)->A2_FILIAL)+";"
		cCpo += Alltrim((cAlias)->A2_COD)+";"
		cCpo += Alltrim((cAlias)->A2_LOJA)+";"
		cCpo += Alltrim((cAlias)->A2_NOME)+";"
		cCpo += Alltrim((cAlias)->A2_CGC)+";"
		
		cLin := Stuff(cLin,01,Len(cCpo),cCpo)
		
		If fWrite(nHdl,cLin,Len(cLin)) != Len(cLin)
			Conout("Atencao!  "+"Ocorreu um erro na gravacao do arquivo: "+cArqTxt)
			Exit
		Endif
    
    	(cAlias)->(dbSkip())
	EndDo
	(cAlias)->(dbCloseArea())
	
	fClose(nHdl)
	
	//Envia o E-mail
	cQuery	:=	" Select * "
	cQuery	+=	" From " + RetSqlName("ZEE")
	cQuery	+=	" Where ZEE_ROTINA = 'AMBM017' AND D_E_L_E_T_= ' ' AND ZEE_MSBLQL = '2' "
		
	TcQuery ChangeQuery(cQuery) New Alias "EMAIL"
		
	Do while EMAIL->(!Eof())
	   
		cAssunto	:=	Alltrim(EMAIL->ZEE_ASSUNT)
		cPara		:=	Alltrim(EMAIL->ZEE_PARA)
		cCC		:=	Alltrim(EMAIL->ZEE_COPIA)
			
		if	!Empty(cPara) .or. !Empty(cCC)
			U_fEnvMail(cPara,cCC,cAssunto,fGeraHtml(),cArqTxt)
		endif         
			
		EMAIL->(dbskip())
	enddo
	EMAIL->(dbclosearea())
RETURN()

***************************************************************
//+-------------------------------------------
//|Função: fGeraHtml 
//+------------------------------------------- 
Static Function fGeraHtml()
	Local cHtml		:= 	""

	&& Cabeçalho
	cHtml	:=	'<html>' 																																		 
	cHtml	+=	'<title>.:: Totvs Protheus 11 - Relatório ::.</title>' 																	 
	cHtml	+=	'<style>' 																																		 
	cHtml	+=	'.TarjaTopoCor {' 																															 
	cHtml	+=	'	text-decoration: none;height: 6px; background-color: #6699CC' 																 
	cHtml	+=	'}' 																																				 
	cHtml	+=	'.texto-layer {' 																																 
	cHtml	+=	'	font-family: Verdana, Arial, Helvetica, sans-serif; font-size: 9px; color: #000000; text-decoration: none' 	 
	cHtml	+=	'}' 																																				 
	cHtml	+=	'.titulo {' 																																	 
	cHtml	+=	'	font-family: Arial, Helvetica, sans-serif; font-size: 16px; color: #FFFFFF; text-decoration: none; font-weight: bold;' 						 
	cHtml	+=	'}' 																																				 
	cHtml	+=	'.texto {' 																																		 
	cHtml	+=	'	font-family: Arial, Helvetica, sans-serif; font-size: 12px; color: #333333; text-decoration: none; font-weight: normal;' 					 
	cHtml	+=	'}' 																																				 
	cHtml	+=	'</style>' 																																		 
	cHtml	+=	'<head>' 																																		 
	cHtml	+=	'  <title>Relatório</title>' 																									 
	cHtml	+=	'  <meta http-equiv="Content-Type" content="text/html; charset=iso-8859-1">' 												 
	cHtml	+=	'</head>' 																																		 
	cHtml	+=	'<body>' 																																		 
	cHtml	+=	'<table border="0" cellpadding="0" cellspacing="0" width="100%">' 															 
	cHtml	+=	'  <tbody>' 																																	 
	cHtml	+=	'    <tr>' 																																		 
	cHtml	+=	'      <td>'																																	 
	cHtml	+=	'      <img style="width: 151px; height: 38px;" src="http://www.grupoambipar.com.br/images/logo-ambipar.png" border="0"></td>'					 
	cHtml	+=	'      </td>'																																	 
	cHtml	+=	'    </tr>' 																																	 
	cHtml	+=	'  </tbody>' 																																	 
	cHtml	+=	'</table>' 																																		 
	cHtml	+=	'<table width="100%" border="0" cellpadding="0" cellspacing="0" height="10">' 											 
	cHtml	+=	'  <tr>' 																																		 
	cHtml	+=	'    <td height="1" class="TarjaTopoCor" colspan="3">' 																			 
	cHtml	+=	'  </tr>' 																																		 
	cHtml	+=	'</table>' 																																		 
   
   cHtml	+=	'<br>' 																																			 
	cHtml	+=	'<table width="100%" border="0" align="center" cellpadding="0" cellspacing="3">' 										     
	cHtml	+=	'  <tr>' 																																		 
	cHtml	+=	'    <td class="titulo" align="left"><font size="4" color="#000000">Segue o Relatório de Fornecedores.</font></td>'									 
	cHtml	+=	'  </tr>' 																																		  
   cHtml	+=	'</table>' 																																		 
    
	&& Rodapé
	cHtml	+=	'<br>'
	cHtml	+=	'<table width="100%" border="1" align="center" cellpadding="0" cellspacing="0" bordercolor="#E5E5E5" bgcolor="#F7F7F7" >' 	 
	cHtml	+=	'  <tr>' 																																		 
	cHtml	+=	'    <td width="100%" bordercolor="#FFFFFF"><div align="right" class="texto-layer">WorkFlow @ Grupo Ambipar</div></td>' 	 
	cHtml	+=	'  </tr>' 																																		 
	cHtml	+=	'</table>' 																																		 
	cHtml	+=	'</body>' 																																		 
	cHtml	+=	'</html>' 		
Return(cHtml)
