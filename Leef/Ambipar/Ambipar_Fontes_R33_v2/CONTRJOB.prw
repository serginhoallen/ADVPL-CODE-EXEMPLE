#INCLUDE "protheus.ch"
#INCLUDE "TBICONN.CH"
#INCLUDE "topconn.ch" 

/*
* Funcao		: CONTRJOB
* Autor			: DANIEL TORNISIELO - B2FINANCE
* Data			: 26/10/2016
* Descrição		: Envia e-mail para os usuários com os documento vencendo e vencidos
*
* Parametros	: n/a
*
* Observacoes	: n/a
*/ 
User Function CONTRJOB()
	Private cMyEmpr := "00"
	Private cMyFil1 := "14141"
	Private lIsBlind	:=	IsBlind() .or. Type("__LocalDriver") == "U"
	
	If	lIsBlind
		Prepare Environment Empresa cMyEmpr Filial cMyFil1

		SetModulo("SIGATMS","TMS")
	
		ConOut("                                       ")
		ConOut("----------- Iniciando o Job -----------")
		ConOut("                                       ")
		ConOut(DtoC(Date()))
		ConOut(Time())
		ConOut("CONTRJOB - Relatório Controle de Documentos")
		
		fRodaRel()
		
		ConOut("                                       ")
		ConOut("----------- Finalizar o Job -----------")
		ConOut("                                       ")
		                                               
		Reset Environment
	Else
		fRodaRel()
	EndIf
Return()

***************************************************************
//+-------------------------------------------
//|Função: fRodaRel
//+-------------------------------------------
STATIC FUNCTION fRodaRel()
	Local cAliasZZ3 := GetNextAlias()
	Local aRel1		:= {}
	Local aRel2		:= {}

	BeginSQL Alias cAliasZZ3
		SELECT
			ZZ3_GRUPO,
			ZZ3_SUBGRU,
			ZZ3_TIPO, 
			ZZ4_DESCRI,
			ZZ5_DESCRI,
			ZZ6_DESCRI,
			ZZ6_DIASAV,
			ZZ3_DOC,
			ZZ3_DTVENC,
			ZZ3_TPEQUI,
			ZZ3_LOCAL,
			ZZ3.R_E_C_N_O_ AS RECNOZZ3
		FROM 
			%TABLE:ZZ3% ZZ3
			INNER JOIN %TABLE:ZZ4% ZZ4 ON ZZ4.%NOTDEL% AND ZZ4_COD = ZZ3_GRUPO
			INNER JOIN %TABLE:ZZ5% ZZ5 ON ZZ5.%NOTDEL% AND ZZ5_COD = ZZ3_SUBGRU
			INNER JOIN %TABLE:ZZ6% ZZ6 ON ZZ6.%NOTDEL% AND ZZ6_COD = ZZ3_TIPO AND ZZ6_SUBGRU = ZZ3_SUBGRU
		ORDER BY ZZ3_DTVENC ASC 
	EndSQL
	
	(cAliasZZ3)->(DbGoTop())
	While (cAliasZZ3)->(!Eof())
		If date() >= StoD((cAliasZZ3)->ZZ3_DTVENC)
			aAdd(aRel1 , { 	iif(U_INIPCDOC(AllTrim(Str((cAliasZZ3)->RECNOZZ3))),"Com Anexo","Sem Anexo"),;
							(cAliasZZ3)->ZZ4_DESCRI,;
							(cAliasZZ3)->ZZ5_DESCRI,;
							(cAliasZZ3)->ZZ6_DESCRI,;
							(cAliasZZ3)->ZZ3_DOC,;
							DtoC(StoD((cAliasZZ3)->ZZ3_DTVENC)),;
							iif((cAliasZZ3)->ZZ3_TPEQUI=='T',"TRAÇÃO",iif((cAliasZZ3)->ZZ3_TPEQUI=='R',"REBOQUE","")),;
							(cAliasZZ3)->ZZ3_LOCAL })
		EndIf
		
		If DateDiffDay(StoD((cAliasZZ3)->ZZ3_DTVENC),date()) <= (cAliasZZ3)->ZZ6_DIASAV .And. date() <= StoD((cAliasZZ3)->ZZ3_DTVENC)
			aAdd(aRel2 , { 		iif(U_INIPCDOC(AllTrim(Str((cAliasZZ3)->RECNOZZ3))),"Com Anexo","Sem Anexo"),;
							(cAliasZZ3)->ZZ4_DESCRI,;
							(cAliasZZ3)->ZZ5_DESCRI,;
							(cAliasZZ3)->ZZ6_DESCRI,;
							(cAliasZZ3)->ZZ3_DOC,;
							DtoC(StoD((cAliasZZ3)->ZZ3_DTVENC)),;
							iif((cAliasZZ3)->ZZ3_TPEQUI=='T',"TRAÇÃO",iif((cAliasZZ3)->ZZ3_TPEQUI=='R',"REBOQUE","")),;
							(cAliasZZ3)->ZZ3_LOCAL })
		EndIf
		
		(cAliasZZ3)->(dbSkip())
	EndDo
	(cAliasZZ3)->(dbCloseArea())                                                                            
	
	//Envia o E-mail do Relatório
	If Len(aRel1) > 0 .Or. Len(aRel2) > 0  
		fEnvMailRel(aRel1,aRel2)
	EndIf
RETURN()

***************************************************************
//+-------------------------------------------
//|Função: fEnvMailRel - Envia E-mail do Relatório
//+------------------------------------------- 
Static Function fEnvMailRel(aRel1,aRel2)
	Local 	cAssunto	:=	""
	Local 	cPara		:=	""
	Local	cCC      	:=	""
	Local	cQuery		:=  ""
	
	cQuery	:=	" Select * "
	cQuery	+=	" From " + RetSqlName("ZEE")
	cQuery	+=	" Where ZEE_ROTINA = 'CONTRJOB' AND D_E_L_E_T_= ' ' AND ZEE_MSBLQL = '2' "
		
	TcQuery ChangeQuery(cQuery) New Alias "EMAIL"
		
	Do while EMAIL->(!Eof())
	   
		cAssunto	:=	Alltrim(EMAIL->ZEE_ASSUNT)
		cPara		:=	Alltrim(EMAIL->ZEE_PARA)
		cCC			:=	Alltrim(EMAIL->ZEE_COPIA)
		
		if	!Empty(cPara) .or. !Empty(cCC)
			U_fEnvMail(cPara,cCC,cAssunto,fGeraHtml(aRel1,aRel2),"")
		endif         
		
		EMAIL->(dbskip())
	enddo
	EMAIL->(dbclosearea())		
Return()
                                                                     
***************************************************************
//+-------------------------------------------
//|Função: fGeraHtml - Gera HTML no pardrão Ambipar
//+------------------------------------------- 
Static Function fGeraHtml(aRel1,aRel2)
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
	cHtml	+=	'    <td class="titulo" align="center"><font size="8" color="#000000">RELATÓRIO CONTROLE DE DOCUMENTOS</font></td>'									 
	cHtml	+=	'  </tr>' 																																		  
 	cHtml	+=	'</table>'
   	
  	cHtml	+=	'<br>' 																																			 
	cHtml	+=	'<table width="100%" border="0" align="left" cellpadding="0" cellspacing="3">' 										     
	cHtml	+=	'  <tr>' 																																		 
	cHtml	+=	'    <td class="titulo" align="left"><font size="4" color="#000000">DOCUMENTOS VENCIDOS:</font></td>'									 
	cHtml	+=	'  </tr>' 																																		  
 	cHtml	+=	'</table>'  
     
   	cHtml	+=	'<br>' 																																		 
	cHtml	+=	'<table width="100%" border="1" align="center" bordercolor="#E5E5E5">' 																				     
	 	 	  
	cHtml	+=	'  <tr bgcolor="#4F81BD">'
	cHtml	+=	'    <td class="titulo"><font size="3">Anexo</font></td>'
	cHtml	+=	'    <td class="titulo"><font size="3">Grupo</font></td>'
	cHtml	+=	'    <td class="titulo"><font size="3">Sub-Grupo</font></td>'
	cHtml	+=	'    <td class="titulo"><font size="3">Tipo</font></td>'
	cHtml	+=	'    <td class="titulo"><font size="3">Documento</font></td>'
	cHtml	+=	'    <td class="titulo"><font size="3">Data Venc.</font></td>'
	cHtml	+=	'    <td class="titulo"><font size="3">Tipo Equipamento</font></td>' 
	cHtml	+=	'    <td class="titulo"><font size="3">Unidade</font></td>' 																											 								 
	cHtml	+=	'  </tr>' 
	
	cCor := "#DCE6F1"
   	For w := 1 to Len(aRel1)
   		cCor := iif(cCor == "#DCE6F1","#B8CCE4","#DCE6F1")
		cHtml +=	'  <tr bgcolor="' + cCor + '">'
		cHtml +=	'    <td class="texto" nowrap><font size="3">' + aRel1[w,01]  + '</font> </td>'
		cHtml +=	'    <td class="texto" nowrap><font size="3">' + aRel1[w,02]  + '</font> </td>'
		cHtml +=	'    <td class="texto" nowrap><font size="3">' + aRel1[w,03]  + '</font> </td>'
		cHtml +=	'    <td class="texto" nowrap><font size="3">' + aRel1[w,04]  + '</font> </td>'
		cHtml +=	'    <td class="texto" nowrap><font size="3">' + aRel1[w,05]  + '</font> </td>'
		cHtml +=	'    <td class="texto" nowrap><font size="3">' + aRel1[w,06]  + '</font> </td>'
		cHtml +=	'    <td class="texto" nowrap><font size="3">' + aRel1[w,07]  + '</font> </td>'
		cHtml +=	'    <td class="texto" nowrap><font size="3">' + aRel1[w,08]  + '</font> </td>'																															 		 
		cHtml +=	'  </tr>' 																																 
	Next w
	 	
	cHtml	+=	'</table>'
	                  
	cHtml	+=	'<br>' 																																			 
	cHtml	+=	'<table width="100%" border="0" align="left" cellpadding="0" cellspacing="3">' 										     
	cHtml	+=	'  <tr>' 																																		 
	cHtml	+=	'    <td class="titulo" align="left"><font size="4" color="#000000">DOCUMENTOS VENCENDO:</font></td>'									 
	cHtml	+=	'  </tr>' 																																		  
 	cHtml	+=	'</table>'  
     
   	cHtml	+=	'<br>' 																																		 
	cHtml	+=	'<table width="100%" border="1" align="center" bordercolor="#E5E5E5">' 																				     
	 	 	  
	cHtml	+=	'  <tr bgcolor="#4F81BD">'
	cHtml	+=	'    <td class="titulo"><font size="3">Anexo</font></td>'
	cHtml	+=	'    <td class="titulo"><font size="3">Grupo</font></td>'
	cHtml	+=	'    <td class="titulo"><font size="3">Sub-Grupo</font></td>'
	cHtml	+=	'    <td class="titulo"><font size="3">Tipo</font></td>'
	cHtml	+=	'    <td class="titulo"><font size="3">Documento</font></td>'
	cHtml	+=	'    <td class="titulo"><font size="3">Data Venc.</font></td>'
	cHtml	+=	'    <td class="titulo"><font size="3">Tipo Equipamento</font></td>' 
	cHtml	+=	'    <td class="titulo"><font size="3">Unidade</font></td>' 																											 								 
	cHtml	+=	'  </tr>' 
	
	cCor := "#DCE6F1"
   	For w := 1 to Len(aRel2)
   		cCor := iif(cCor == "#DCE6F1","#B8CCE4","#DCE6F1")
		cHtml +=	'  <tr bgcolor="' + cCor + '">'
		cHtml +=	'    <td class="texto" nowrap><font size="3">' + aRel2[w,01]  + '</font> </td>'
		cHtml +=	'    <td class="texto" nowrap><font size="3">' + aRel2[w,02]  + '</font> </td>'
		cHtml +=	'    <td class="texto" nowrap><font size="3">' + aRel2[w,03]  + '</font> </td>'
		cHtml +=	'    <td class="texto" nowrap><font size="3">' + aRel2[w,04]  + '</font> </td>'
		cHtml +=	'    <td class="texto" nowrap><font size="3">' + aRel2[w,05]  + '</font> </td>'
		cHtml +=	'    <td class="texto" nowrap><font size="3">' + aRel2[w,06]  + '</font> </td>'
		cHtml +=	'    <td class="texto" nowrap><font size="3">' + aRel2[w,07]  + '</font> </td>'
		cHtml +=	'    <td class="texto" nowrap><font size="3">' + aRel2[w,08]  + '</font> </td>'																															 		 
		cHtml +=	'  </tr>' 																																 
	Next w
	 	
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