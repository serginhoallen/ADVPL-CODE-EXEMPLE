#INCLUDE "protheus.ch"
#INCLUDE "TBICONN.CH"
#INCLUDE "topconn.ch" 

/*
* Funcao		: AMBLEREL
* Autor			: DANIEL TORNISIELO - EXXEMPLO TI
* Data			: 29/05/2015
* Descrição		: Lê arquivo TXT enviado pelo Banco Santander, monta e-mail padrão Ambipar e encaminha para o responsável
*
* Parametros	: n/a
*
* Observacoes	: n/a
*/ 
User Function AMBLEREL()
	Private cMyEmpr := "00"
	Private cMyFil1 := "14141"
	Private lIsBlind	:=	IsBlind() .or. Type("__LocalDriver") == "U"
	
	If	lIsBlind
		Prepare Environment Empresa cMyEmpr Filial cMyFil1

		SetModulo("SIGAFIN","FIN")
	
		ConOut("                                       ")
		ConOut("----------- Iniciando o Job -----------")
		ConOut("                                       ")
		ConOut(DtoC(Date()))
		ConOut(Time())
		ConOut("AMBLEREL - Relatório Banco Santander")
		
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
	Local cPasta 	:= '\SANTANDER\' 
	Local aFiles 	:= {}
	Local nX		:= 0
	Local cNomeArq  := ""
	Local cArquivo  := ""
	Local cLinha 	:= ''
	Local nHdlArq 	:= 0
	Local nTamArq	:= 0
	Local lInicio   := .F.
	Local aLeitura	:= { "" , "" , "" , "" , "" , "" , "" }
	Local aResumo	:= {}
	Local aRel		:= {}
	Local aInfo		:= { "" , "" , "" , "" } 
	
	If !lIsDir(cPasta + "RELATORIO")
		MontaDir(cPasta + "RELATORIO")
	Endif

	aFiles := Directory(cPasta+"*REL.TXT")
		
	For nX := 1 to  Len(aFiles)                                                     
		cNomeArq := AllTrim(aFiles[nX,1])
		cArquivo := cPasta+cNomeArq
		
		nHdlArq := FOPEN(cArquivo,0)
		nTamArq := fseek(nHdlArq,0,2)
		
		aRel 	:= {}
		aResumo := {}
		lOco 	:= .F.
		lInicio	:= .F.
		aInfo	:= { "" , "" , "" , "" }
	
		FT_FUSE(cArquivo)
		FT_FGOTOP()
	
		While (!FT_FEof())
			cLinha := FT_FREADLN() 
			
			aLeitura	:= { "" , "" , "" , "" , "" , "" } 
			
			If  Empty(aInfo[01]) .And. SubStr(cLinha,1,8) == ' AGENCIA' 
				aInfo[01] := AllTrim(cLinha)
			EndIf
			
			If Empty(aInfo[02]) .And. SubStr(cLinha,1,8) == ' CLIENTE'
				aInfo[02] := AllTrim(SubStr(cLinha,01,73))
				aInfo[03] := AllTrim(SubStr(cLinha,74,30))
				aInfo[04] := AllTrim(SubStr(cLinha,105,28))
			EndIf
			
			If SubStr(cLinha,1,11) == ' FORNECEDOR'
				lInicio := .T.
			EndIf
		
			If lInicio			
				If SubStr(cLinha,1,11) != ' FORNECEDOR'
					aLeitura[01] := AllTrim(SubStr(cLinha,002,016)) //CNPJ
					aLeitura[02] := AllTrim(SubStr(cLinha,018,040)) //Fornecedor
					aLeitura[03] := AllTrim(SubStr(cLinha,082,010)) //Data de Vencimento
					aLeitura[04] := AllTrim(SubStr(cLinha,093,010)) //Data de Pagamento
					aLeitura[05] := AllTrim(SubStr(cLinha,104,015)) //Valor
					aLeitura[06] := AllTrim(SubStr(cLinha,120,008)) //Tipo
				EndIf
			EndIf
			
			If SubStr(cLinha,1,17) == ' TOTAL DE ACEITOS'
				aAdd(aResumo, { AllTrim(SubStr(cLinha,001,020)) , AllTrim(SubStr(cLinha,021,007)) , AllTrim(SubStr(cLinha,029,015)) })  
				aAdd(aResumo, { AllTrim(SubStr(cLinha,047,020)) , AllTrim(SubStr(cLinha,068,007)) , AllTrim(SubStr(cLinha,077,015)) })
				aAdd(aResumo, { AllTrim(SubStr(cLinha,094,012)) , AllTrim(SubStr(cLinha,107,007)) , AllTrim(SubStr(cLinha,116,015)) })
				lInicio := .F.
			EndIf
			
			If lOco
				aRel[Len(aRel),07] := AllTrim(SubStr(cLinha,105,26))
				lOco := .F.
			EndIf
			
			If !Empty(aLeitura[01]) .And. SubStr(cLinha,1,17) != ' TOTAL DE ACEITOS'
				aAdd(aRel, { aLeitura[01],aLeitura[02],aLeitura[03],aLeitura[04],aLeitura[05],aLeitura[06], "" })
				lOco := .T.	 
			EndIf
			
			If SubStr(cLinha,1,1) == "1"
				lInicio := .F.
			EndIf
			
	    	FT_FSKIP()
		Enddo

		FT_FUSE()
		fClose(nhdlArq)
	    
		//Gera Excel para conferencia
		//fGeraEx(aRel,aResumo)
		
		//Envia o E-mail do Relatório
		If Len(aRel) > 0 
			fEnvMailRel(cNomeArq,aInfo,aRel,aResumo)
		EndIf
		
		__CopyFile(cArquivo,cPasta + "RELATORIO\" + cNomeArq) 		
		FERASE(cArquivo)
	Next nX	
RETURN()

***************************************************************
//+-------------------------------------------
//|Função: fEnvMailRel - Envia E-mail do Relatório
//+------------------------------------------- 
Static Function fEnvMailRel(cNomeArq,aInfo,aRel,aResumo)
	Local 	cAssunto	:=	""
	Local 	cPara		:=	""
	Local		cCC      :=	""
	
	cQuery	:=	" Select * "
	cQuery	+=	" From " + RetSqlName("ZEE")
	cQuery	+=	" Where ZEE_ROTINA = 'AMBLEREL' AND D_E_L_E_T_= ' ' AND ZEE_MSBLQL = '2' "
		
	TcQuery ChangeQuery(cQuery) New Alias "EMAIL"
		
	Do while EMAIL->(!Eof())
	   
		cAssunto	:=	Alltrim(EMAIL->ZEE_ASSUNT)
		cPara		:=	Alltrim(EMAIL->ZEE_PARA)
		cCC			:=	Alltrim(EMAIL->ZEE_COPIA)
		
		if	!Empty(cPara) .or. !Empty(cCC)
			U_fEnvMail(cPara,cCC,cAssunto,fGeraHtml(cNomeArq,aInfo,aRel,aResumo),"")
			ConOut("Enviado por e-mail para: " + cPara)
			ConOut("Com cópia: " + cCC)
		endif         
		
		EMAIL->(dbskip())
	enddo
	EMAIL->(dbclosearea())		
Return()
                                                                     
***************************************************************
//+-------------------------------------------
//|Função: fGeraHtml - Gera HTML no pardrão Ambipar
//+------------------------------------------- 
Static Function fGeraHtml(cNomeArq,aInfo,aRel,aResumo)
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
	cHtml	+=	'    <td class="titulo" align="center"><font size="8" color="#000000">RELATÓRIO BANCO SANTANDER</font></td>'									 
	cHtml	+=	'  </tr>' 																																		  
 	cHtml	+=	'</table>'
   	
  	cHtml	+=	'<br>' 																																			 
	cHtml	+=	'<table width="100%" border="0" align="left" cellpadding="0" cellspacing="3">' 										     
	cHtml	+=	'  <tr>' 																																		 
	cHtml	+=	'    <td class="titulo" align="left"><font size="4" color="#000000">Nome do Arquivo: ' + AllTrim(cNomeArq) + '</font></td>'									 
	cHtml	+=	'  </tr>' 																																		  
 	cHtml	+=	'</table>'  
    
    //Informações
	cHtml	+=	'<br>' 																																			 
	cHtml	+=	'<table width="100%" border="0" align="left" cellpadding="0" cellspacing="3">' 										     
	cHtml	+=	'  <tr>' 																																		 
	cHtml	+=	'    <td class="titulo" align="left"><font size="4" color="#000000">' + aInfo[1] + '</font></td>'									 
	cHtml	+=	'  </tr>'
	cHtml	+=	'  <tr>' 																																		 
	cHtml	+=	'    <td class="titulo" align="left"><font size="4" color="#000000">' + aInfo[2] + '</font></td>'									 
	cHtml	+=	'  </tr>' 
	cHtml	+=	'  <tr>' 																																		 
	cHtml	+=	'    <td class="titulo" align="left"><font size="4" color="#000000">' + aInfo[3] + '</font></td>'									 
	cHtml	+=	'  </tr>' 
	cHtml	+=	'  <tr>' 																																		 
	cHtml	+=	'    <td class="titulo" align="left"><font size="4" color="#000000">' + aInfo[4] + '</font></td>'									 
	cHtml	+=	'  </tr>'  																																		  
   	cHtml	+=	'</table>'  
     
   	cHtml	+=	'<br>' 																																		 
	cHtml	+=	'<table width="100%" border="1" align="center" bordercolor="#E5E5E5">' 																				     
	 	  
	cHtml	+=	'  <tr bgcolor="#4F81BD">'
	cHtml	+=	'    <td class="titulo"><font size="3">CNPJ</font></td>'
	cHtml	+=	'    <td class="titulo"><font size="3">Fornecedor</font></td>'
	cHtml	+=	'    <td class="titulo"><font size="3">Data de Vencimento</font></td>'
	cHtml	+=	'    <td class="titulo"><font size="3">Data de Pagamento</font></td>'
	cHtml	+=	'    <td class="titulo"><font size="3">Valor</font></td>'
	cHtml	+=	'    <td class="titulo"><font size="3">Tipo</font></td>'
	cHtml	+=	'    <td class="titulo"><font size="3">Ocorrencia</font></td>' 																											 								 
	cHtml	+=	'  </tr>' 
	
	cCor := "#DCE6F1"
   	For w := 1 to Len(aRel)
   		cCor := iif(cCor == "#DCE6F1","#B8CCE4","#DCE6F1")
		cHtml +=	'  <tr bgcolor="' + cCor + '">'
		cHtml +=	'    <td class="texto" nowrap><font size="3">' + TransForm(aRel[w,01],"@r 99.999.999/9999-99")  + '</font> </td>'
		cHtml +=	'    <td class="texto" nowrap><font size="3">' + aRel[w,02]  + '</font> </td>'
		cHtml +=	'    <td class="texto" nowrap><font size="3">' + aRel[w,03]  + '</font> </td>'
		cHtml +=	'    <td class="texto" nowrap><font size="3">' + aRel[w,04]  + '</font> </td>'
		cHtml +=	'    <td class="texto" nowrap><font size="3">' + aRel[w,05]  + '</font> </td>'
		cHtml +=	'    <td class="texto" nowrap><font size="3">' + aRel[w,06]  + '</font> </td>'
		cHtml +=	'    <td class="texto" nowrap><font size="3">' + aRel[w,07]  + '</font> </td>'																															 		 
		cHtml +=	'  </tr>' 																																 
	Next nI
	 	
	cHtml	+=	'</table>'
	
	//Resumo
	cHtml	+=	'<br>'
	cHtml	+=	'<table width="100%" border="0" align="left" cellpadding="0" cellspacing="3">' 										     
	cHtml	+=	'  <tr>' 																																		 
	cHtml	+=	'    	<td>'
	
		cHtml	+=	'<table width="50%" border="1" align="Left" bordercolor="#E5E5E5">' 																				     
	 	cHtml	+=	'  <tr bgcolor="#4F81BD">'
		cHtml	+=	'    <td class="titulo"><font size="3">RESUMO</font></td>'
		cHtml	+=	'    <td class="titulo"><font size="3">QUANTIDADE</font></td>'
		cHtml	+=	'    <td class="titulo"><font size="3">VALOR TOTAL</font></td>'																										 								 
		cHtml	+=	'  </tr>' 
		
		cCor := "#DCE6F1"
	 	For w := 1 to Len(aResumo)
	   	cCor := iif(cCor == "#DCE6F1","#B8CCE4","#DCE6F1")
			cHtml +=	'  <tr bgcolor="' + cCor + '">'
			cHtml +=	'    <td class="texto" nowrap><font size="3">' + aResumo[w,01]  + '</font> </td>'
			cHtml +=	'    <td class="texto" nowrap><font size="3">' + aResumo[w,02]  + '</font> </td>'
			cHtml +=	'    <td class="texto" nowrap><font size="3">' + aResumo[w,03]  + '</font> </td>'																															 		 
			cHtml +=	'  </tr>' 																																 
		Next nI
		 	
		cHtml	+=	'</table>'
																																 
   cHtml	+=	'		</td>'									 
	cHtml	+=	'  </tr>' 																																		  
 	cHtml	+=	'</table> 
    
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