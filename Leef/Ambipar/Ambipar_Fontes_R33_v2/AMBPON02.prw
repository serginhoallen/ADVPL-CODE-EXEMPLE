#INCLUDE "rwmake.ch"
#INCLUDE "protheus.ch"
#INCLUDE "topconn.ch"
#INCLUDE "TBICONN.CH  

/*
* Funcao			: AMBPON02
* Autor			: DANIEL TORNISIELO - EXXEMPLO TI
* Data			: 22/03/2016
* Descrição		: Envia e-mail com o Relatório de Entradas na Portaria
*
* Parametros	: n/a
*
* Observacoes	: n/a
*/ 
User Function AMBPON02()
	Private lIsBlind	:=	IsBlind() .or. Type("__LocalDriver") == "U"
	
	If	lIsBlind
		Prepare Environment Empresa "00" Filial "02020"

		SetModulo("SIGAPON","PON")
	
		ConOut("                                       ")
		ConOut("----------- Iniciando o Job -----------")
		ConOut("                                       ")
		ConOut(DtoC(Date()))
		ConOut(Time())
		ConOut("AMBPON02 - Relatório de Entradas na Portaria")
		
		fRoda()
		
		ConOut("                                       ")
		ConOut("----------- Finalizar o Job -----------")
		ConOut("                                       ")
		                                               
		Reset Environment
	EndIf
Return() 

***************************************************************
//+-------------------------------------------
//|Função: fRoda
//+-------------------------------------------
STATIC FUNCTION fRoda()
	Local cAssunto	:=	""
	Local cPara		:=	""
	Local	cCC      	:=	""

	Private aArray		:= {}
	Private aGroup		:= {}
	Private cDataAtu	:= DtoS(date())

	fCarga()
	
	If Len(aArray) > 0
		Conout("Numero de registros selecionados: "+StrZero(Len(aArray),6))
	Else
		Conout("Nenhum registro encontrado.")
		Return()
	EndIf
   
	//Envia o E-mail
	cQuery	:=	" Select * "
	cQuery	+=	" From " + RetSqlName("ZEE")
	cQuery	+=	" Where ZEE_ROTINA = 'AMBPON02' AND D_E_L_E_T_= ' ' AND ZEE_MSBLQL = '2' "
		
	TcQuery ChangeQuery(cQuery) New Alias "EMAIL"
		
	Do while EMAIL->(!Eof())
	   
		cAssunto	:=	Alltrim(EMAIL->ZEE_ASSUNT)
		cPara		:=	Alltrim(EMAIL->ZEE_PARA) 
		cCC		:=	Alltrim(EMAIL->ZEE_COPIA)
			
		if	!Empty(cPara) .or. !Empty(cCC)
			U_fEnvMail(cPara,cCC,cAssunto,fGeraHtml(),'')
		endif         
			
		EMAIL->(dbskip())
	enddo
	EMAIL->(dbclosearea())	
RETURN() 
      
***************************************************************
//+-------------------------------------------
//|Função: fCarga - Carrega o Array principal com os registros
//+------------------------------------------- 
STATIC FUNCTION fCarga()
	Local cQuery		:= ""
	Local nHnd			:= 0
	Local nI 			:=	0
	Local nPos			:= 0
	
	If U_AMBCONCA(@nHnd)
	    
		cQuery  := "SELECT           		"
		cQuery  += "		NU_CREDENCIAL, "
		cQuery  += "		NU_MATRICULA,  "
		cQuery  += "		NM_PESSOA,     "
		cQuery  += "		NM_ESTRUTURA,  "
		cQuery  += "		DT_REQUISICAO, "
		cQuery  += "		CONVERT(varchar,DT_REQUISICAO,8) AS HORAENT "
		cQuery  += "FROM                   									"
		cQuery  += "		log_acesso     									"
		cQuery  += "WHERE                  									"
		cQuery  += "		NU_DATA_REQUISICAO = '"+ cDataAtu +"' AND " 
		cQuery  += "		((NU_EQUIPAMENTO = '1' AND TP_SENTIDO_CONSULTA = '2') OR (NU_EQUIPAMENTO = '2' AND TP_SENTIDO_CONSULTA = '1')) AND "
		cQuery  += "		TP_EVENTO = '1'                     		" 
	
		dbUseArea(.T., "TOPCONN", TCGenQry(,,cQuery), "SQL", .F., .T.)
		
		SQL->(DbGoTop())
		While SQL->(!Eof())
			
			aAdd(aArray, {	DtoC(SQL->DT_REQUISICAO),;
								SQL->HORAENT,;
								AllTrim(Str(SQL->NU_CREDENCIAL)),;
								AllTrim(Str(SQL->NU_MATRICULA)),;
								AllTrim(SQL->NM_PESSOA),;
								AllTrim(SQL->NM_ESTRUTURA) }) 
	
			SQL->(dbSkip())
		EndDo
		SQL->(dbCloseArea())
			
		TcUnLink(nHnd)	
	EndIf
	
	For nI := 1 To Len(aArray)
		If SubStr(aArray[nI,05],1,9) == 'VISITANTE' 
			aArray[nI,05] := fGetDado(aArray[nI,03],cDataAtu,1)
			aArray[nI,06] := fGetDado(aArray[nI,03],cDataAtu,2)
		EndIf
	Next nI
		
	For nI := 1 To Len(aArray)
		nPos := aScan(aGroup, {|x| x[01] == AllTrim(aArray[nI,06]) })
		If nPos == 0  
			aAdd(aGroup, { AllTrim(aArray[nI,06]), 1 }) 
		Else
			aGroup[nPos,02] += 1
		EndIf
	Next nI
		 
	aGroup := aSort( aGroup ,,, { |x,y| x[01] < y[01] } )	
RETURN()
  
***************************************************************
//+-------------------------------------------
//|Função: fGetDado - Pega os dados do Visistante
//+------------------------------------------- 
Static Function fGetDado(cCred,cDtApo,nOp)
	Local cRet := ''
   Local cAliasVis := GetNextAlias()
   
   BeginSQL Alias cAliasVis
   	SELECT TOP 1 
   		PW_NOMFULL,
   		PY_NOMEMP
   	FROM
   		%table:SPY% SPY
   		INNER JOIN %table:SPW% SPW ON SPW.%NOTDEL% AND SPW.PW_VISITA = SPY.PY_VISITA AND SPW.PW_FILIAL = SPY.PY_FILIAL
   	WHERE
   		SPY.%NOTDEL% AND
   		SPY.PY_CRACHA = %Exp:cCred% AND
   		SPY.PY_DTVISIT = %Exp:cDtApo%
   EndSQL

	If (cAliasVis)->(!Eof()) .And. (cAliasVis)->(!Bof())
		If nOp == 1
			cRet := AllTrim((cAliasVis)->PW_NOMFULL)
		ElseIf nOp == 2
			cRet := AllTrim((cAliasVis)->PY_NOMEMP)
		EndIf			
	EndIf
	(cAliasVis)->(dbCloseArea())                               
Return(cRet)
                                                                     
***************************************************************
//+-------------------------------------------
//|Função: fGeraHtml - Gera HTML no pardrão Ambipar
//+------------------------------------------- 
Static Function fGeraHtml()
	Local cHtml		:= ""
	Local w			:= 0
   	Local cCor		:= ""  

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
	cHtml	+=	'    <td class="titulo" align="center"><font size="5" color="#000000">RELATÓRIO DE PASSAGENS NA PORTARIA (ENTRADAS) - ' + DtoC(StoD(cDataAtu)) + '</font></td>'									 	
	cHtml	+=	'  </tr>' 																																		  
 	cHtml	+=	'</table>' 
   
	cHtml	+=	'<br>' 																																		 
	cHtml	+=	'<table width="100%" border="1" align="center" bordercolor="#E5E5E5">' 																				     
		
	//#4F81BD - Título
	//#B8CCE4 - Cor Sim
	//#DCE6F1 - Cor Não
			 	  
	cHtml	+=	'  <tr bgcolor="#4F81BD">'
	cHtml	+=	'    <td class="titulo" nowrap="nowrap"><font size="3">Data</font></td>' 
	cHtml	+=	'    <td class="titulo" nowrap="nowrap"><font size="3">Hora</font></td>'
	cHtml	+=	'    <td class="titulo" nowrap="nowrap"><font size="3">Cracha</font></td>'
	cHtml	+=	'    <td class="titulo" nowrap="nowrap"><font size="3">Matrícula</font></td>'
	cHtml	+=	'    <td class="titulo" nowrap="nowrap"><font size="3">Colaborador/Visitante</font></td>'
	cHtml	+=	'    <td class="titulo" nowrap="nowrap"><font size="3">Empresa/Departamento</font></td>'
	cHtml	+=	'  </tr>' 
		
	cCor := "#DCE6F1"
	For w := 1 to Len(aArray)
		cCor := iif(cCor == "#DCE6F1","#B8CCE4","#DCE6F1") 
		cCorFont := "#000000" //Preto
			
		cHtml +=	'  <tr bgcolor="' + cCor + '">'
		cHtml +=	'    <td class="texto" nowrap="nowrap"><font size="3" color="'+ cCorFont +'">' + aArray[w,01]  + '</font> </td>'
		cHtml +=	'    <td class="texto" nowrap="nowrap"><font size="3" color="'+ cCorFont +'">' + aArray[w,02]  + '</font> </td>'
		cHtml +=	'    <td class="texto" nowrap="nowrap"><font size="3" color="'+ cCorFont +'">' + aArray[w,03]  + '</font> </td>'
		cHtml +=	'    <td class="texto" nowrap="nowrap"><font size="3" color="'+ cCorFont +'">' + aArray[w,04]  + '</font> </td>'
		cHtml +=	'    <td class="texto" nowrap="nowrap"><font size="3" color="'+ cCorFont +'">' + aArray[w,05]  + '</font> </td>'
		cHtml +=	'    <td class="texto" nowrap="nowrap"><font size="3" color="'+ cCorFont +'">' + aArray[w,06]  + '</font> </td>'
		cHtml +=	'  </tr>' 																																 		
	Next w
		
	cHtml	+=	'  <tr bgcolor="#4F81BD">'
	cHtml	+=	'    <td class="titulo" nowrap="nowrap" align="left" colspan="5"><font size="3">TOTAL DE PASSAGENS: '+ Alltrim(Str(Len(aArray))) +'</font></td>'
	cHtml +=	'  </tr>' 
	cHtml	+=	'</table>'
	
	cHtml	+=	'<br>'																																		 
	cHtml	+=	'<table width="50%" border="1" align="left" bordercolor="#E5E5E5">' 																				     
	cHtml	+=	'  <tr bgcolor="#4F81BD">'
	cHtml	+=	'    <td class="titulo" nowrap="nowrap" align="center" colspan="2"><font size="3">SINTÉTICO</font></td>'
	cHtml +=	'  </tr>'	  
	cHtml	+=	'  <tr bgcolor="#4F81BD">'
	cHtml	+=	'    <td class="titulo" nowrap="nowrap"><font size="3">Empresa/Departamento</font></td>'
	cHtml	+=	'    <td class="titulo" nowrap="nowrap"><font size="3">Quantidade</font></td>'
	cHtml	+=	'  </tr>' 
		
	cCor := "#DCE6F1"
	For w := 1 to Len(aGroup)
		cCor := iif(cCor == "#DCE6F1","#B8CCE4","#DCE6F1") 
		cCorFont := "#000000" //Preto
			
		cHtml +=	'  <tr bgcolor="' + cCor + '">'
		cHtml +=	'    <td class="texto" nowrap="nowrap"><font size="3" color="'+ cCorFont +'">' + aGroup[w,01]  + '</font> </td>'
		cHtml +=	'    <td class="texto" nowrap="nowrap"><font size="3" color="'+ cCorFont +'" align="right">' + AllTrim(Str(aGroup[w,02]))  + '</font> </td>'
		cHtml +=	'  </tr>' 																																 		
	Next w
	
	cHtml	+=	'</table>'	            
		 	
	&& Rodapé
	cHtml	+=	'<br><br>'
	cHtml	+=	'<table width="100%" border="1" align="center" cellpadding="0" cellspacing="0" bordercolor="#E5E5E5" bgcolor="#F7F7F7" >' 	 
	cHtml	+=	'  <tr>' 																																		 
	cHtml	+=	'    <td width="100%" bordercolor="#FFFFFF"><div align="right" class="texto-layer">WorkFlow @ Grupo Ambipar</div></td>' 	 
	cHtml	+=	'  </tr>' 																																		 
	cHtml	+=	'</table>' 																																		 
	cHtml	+=	'</body>' 																																		 
	cHtml	+=	'</html>' 		
Return(cHtml)