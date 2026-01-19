#include 'protheus.ch'
#include 'parmtype.ch'

/*/{Protheus.doc} COMAZ005
Envia e-mails de pedidos de compra no formato de aprovaÁ„o

@description - Envia pedidos de compra pendentes de aprovaÁ„o por aprovador e filial
@description - TambÈm permite enviar e-mail para outro destinat·rio com uma mensagem
@description - Rotina adaptada da COMAZ001 para que processe manualmente somente o usu·rio logado

@author 	Wanderson Torrezan	
@since 		15/08/2017

@obs		AtualizaÁ„o 2021.07.26. Eurai Rapelli - #71413 - wTMH Ambipar Relatorio de Pedidos pendentes nao traz dados da Filial 02061
/*/
user function COMAZ005(lIsBlind, cFilPC, cNumPC, cEmailP, cMensagem, cAssunt)
	Local 	cAlias 		:= 	GetNextAlias()
	Local 	cAliasCT	:= 	GetNextAlias()
	Local	aArray		:=	{}
	Local 	nCount 		:= 	0
	Local 	nPos	 	:= 	0
	Local	cFilPed		:= 	" 1 = 1 "
	Local 	nI		 	:= 	0
	Local	cEmail 		:= 	""
	Local	cCopia 		:= 	SuperGetMV("ZZ_CCCOMA1",,"")
	Local	cAprov 		:= 	""
	Local	cFilName 	:= 	"" 	
	Local	cHTML		:= 	""
	Local	cAssunto	:=	""	
	Local	cFrom		:=	""
	Local	cFromName	:=	""
	Local	cNivelCtr   :=  SuperGetMV("ZZ_NVCOMA1",,"00")
	Local	cUsuaLoga	:=	RetCodUsr()

	Private aSM0 		:= 	{}               
	
	Default lIsBlind	:=	.F.
	Default	cAssunt 	:= 	""
	Default cMensagem	:=	"RelatÛrio emitido apenas para este usu·rio atravÈs de rotina manual disparada pelo prÛprio usu·rio."
	
	//teste
	//DEFAULT cNumPC := '000948'  
	//DEFAULT cFilPC := '02020'

	If !Empty(cNumPC)
		cFilPed := " CR_FILIAL='" + cFilPC + "' AND CR_NUM='" + cNumPC + "' "
	EndIf

	cFilPed := '%'+cFilPed+'%'    
	
	BeginSQL Alias cAlias
		SELECT DISTINCT 
			C7_ITEM,
			C7_ZZGRUPO,
			C7_PRODUTO,
			C7_DESCRI,
			C7_UM,
			C7_QUANT,
			C7_PRECO,
			C7_TOTAL,
			C7_VALFRE,
			C7_OBS,
			C7_FILIAL,
			C7_NUM,
			A2_NOME,
			A2_CGC,
			SCR.CR_USER,
			C7_EMISSAO,
			(SELECT TOP 1 CR_DATALIB  FROM  %TABLE:SCR% SCR
			WHERE SCR.%NOTDEL% AND CR_FILIAL = SC7.C7_FILIAL AND CR_TIPO IN ('PC','IP') AND CR_NUM = SC7.C7_NUM AND CR_LIBAPRO <> ''
			ORDER BY CR_NIVEL DESC) AS ULT_LIBER
		FROM 
			%TABLE:SC7% SC7
			INNER JOIN %TABLE:SA2% SA2 ON SA2.%NOTDEL% AND SA2.A2_COD = SC7.C7_FORNECE AND SA2.A2_LOJA = SC7.C7_LOJA AND SA2.A2_FILIAL = SUBSTRING(SC7.C7_FILIAL,1,2)
			INNER JOIN %TABLE:SCR% SCR ON SCR.%NOTDEL% AND SCR.CR_NUM = SC7.C7_NUM AND SCR.CR_FILIAL = SC7.C7_FILIAL 
		WHERE
			SC7.%NOTDEL% AND
			SCR.CR_TIPO IN ('PC','IP') AND 
			SCR.CR_STATUS = '02' AND
			SC7.C7_RESIDUO <> 'S' AND 
			SCR.CR_USER = %EXP:cUsuaLoga% AND
			
			%EXP:cFilPed%	
		ORDER BY 
			CR_USER,
			C7_FILIAL,
			C7_NUM,
			C7_ITEM ASC
	EndSQL

	(cAlias)->(DbGoTop())
	Count To nCount
	(cAlias)->(DbGoTop())
	
	if nCount = 0
		MsgAlert( 'Nenhum registro encontrado', 'COMAZ005' )
	    return(aArray)
	endif

	If !lIsBlind
		ProcRegua(nCount)
	EndIf

	While (cAlias)->(!Eof())
		If !lIsBlind
			IncProc('Acumulando Dados...')
		EndIf   

		nPos := aScan(aArray,{|x| x[1]+x[2] == (cAlias)->CR_USER + (cAlias)->C7_FILIAL })

		If nPos == 0
			aAdd(aArray , { 	(cAlias)->CR_USER , (cAlias)->C7_FILIAL , { } })	
			nPos := Len(aArray)
		EndIf

		BeginSQL Alias cAliasCT
			SELECT 
				Cast(Cast(CR_OBS As VarBinary(500)) as VarChar(500)) AS CONTROL  
			FROM  
				%TABLE:SCR% SCRCT
			WHERE 
				SCRCT.%NOTDEL% AND 
				CR_FILIAL = %EXP:(cAlias)->C7_FILIAL% AND 
				CR_TIPO IN ('PC','IP') AND 
				CR_NUM = %EXP:(cAlias)->C7_NUM% AND 
				CR_NIVEL = %EXP:cNivelCtr% AND 
				CR_OBS <> ''
		EndSQL	
			
		aAdd(aArray[nPos,03] , {	(cAlias)->C7_NUM,;
									(cAlias)->A2_NOME,;
									(cAlias)->A2_CGC,;
									(cAlias)->C7_ITEM,;
									(cAlias)->C7_PRODUTO,;
									(cAlias)->C7_DESCRI,;
									(cAlias)->C7_UM,;
									(cAlias)->C7_QUANT,;
									(cAlias)->C7_PRECO,;
									(cAlias)->C7_TOTAL,;
									(cAlias)->C7_OBS,;
									DtoC(StoD((cAlias)->C7_EMISSAO)),;
									(cAlias)->C7_VALFRE,;
									(cAlias)->C7_ZZGRUPO,;
									StoD((cAlias)->ULT_LIBER),;
									(cAliasCT)->CONTROL})
		(cAliasCT)->(dbCloseArea())

		(cAlias)->(dbSkip())
	EndDo
	
	(cAlias)->(dbCloseArea())
	

	For nI := 1 To Len(aArray)
		cFilName := aArray[nI,02] + " - " + fRetSM0(SM0->M0_CODIGO,aArray[nI,02],2) 
		cAprov 	:= fGetInfoU(aArray[nI,01],04)

		cEmail 	:= fGetInfoU(aArray[nI,01],14)
		If !Empty(cEmail) 
			cAssunto := 'Pedidos de Compras Pendentes - Filial: ' + cFilName
		Else
			cEmail	:= cCopia
			cAssunto := '(E-MAIL DO USUARIO NAO ENCONTRADO) Pedidos de Compras Pendentes - Filial: ' + cFilName
		EndIf

		If !Empty(cEmailP)
			cEmail 		:= cEmailP
			cFrom 		:= fGetInfoU(RetCodUsr(),14)
			cFromName 	:= fGetInfoU(RetCodUsr(),04)
		EndIf

		If !Empty(cAssunt)
			cAssunto := cAssunt
		EndIf
		// cEmail	:= 'eurai.rapelli@logithink.it'
		
		cHTML := fGeraHtml(aArray[nI,03],cFilName,cAprov,cMensagem,cFromName,cFrom)                                                           

        U_AmbEmail(cFrom,cEmail,cCopia,'',cHtml,cAssunto,Nil)
                
	Next nI
		                     	
return(aArray)


//+-------------------------------------------
//|FunÁ„o: fGeraHtml - Gera HTML no pardr„o Ambipar
//+------------------------------------------- 
Static Function fGeraHtml(aDados,cFilName,cAprov,cMensagem,cFromName,cFrom)
	Local cHtml			:= ""
	Local w				:= 0
	Local cCor			:= ""
	Local nTPC 			:= 0
	Local nTGeral 		:= 0   
	Local cChave		:= ''
	Local nI			:= 0
	Local cCorFont		:= ""   
	Local dEmissao		
	Local dUltApro	
	LocalnDias			:=	0
	LocalcCorApro		:=	""
	LocalnDiasAprov		:=	0

	&& CabeÁalho 
	cHtml	:=	'<html>' 																																		 
	cHtml	+=	'<title>.:: Totvs Protheus 12 - RelatÛrio ::.</title>' 																	 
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
	cHtml	+=	'  <title>RelatÛrio</title>' 																									 
	cHtml	+=	'  <meta http-equiv="Content-Type" content="text/html; charset=iso-8859-1">' 												 
	cHtml	+=	'</head>' 																																		 
	cHtml	+=	'<body>' 																																		 
	cHtml	+=	'<table border="0" cellpadding="0" cellspacing="0" width="100%">' 															 
	cHtml	+=	'  <tbody>' 																																	 
	cHtml	+=	'    <tr>' 																																		 
	cHtml	+=	'      <td>'																																	 
	cHtml	+=	'      				 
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
	cHtml	+=	'    <td> <img src="http://grupoambipar.com.br/assinaturapadrao/img/Ambipar.png" border="0"></td>'																																	 	
	cHtml	+=	'    <td class="titulo" align="center"><font size="5" color="#000000">PEDIDOS DE COMPRAS PENDENTES DE APROVA«√O</font></td>'									 
	cHtml	+=	'  </tr>' 																																		  
	cHtml	+=	'</table>' 

	cHtml	+=	'<br><br>' 																																			 
	cHtml	+=	'<table width="100%" border="0" align="center" cellpadding="0" cellspacing="3">' 										     
	cHtml	+=	'  <tr>' 																																		 
	cHtml	+=	'    <td class="titulo" align="left"><font size="3" color="#000000">Filial: '+ cFilName +'</font></td>'									 
	cHtml	+=	'  </tr>'
	cHtml	+=	'  <tr>' 																																		 
	cHtml	+=	'    <td class="titulo" align="left"><font size="3" color="#000000">Aprovador: '+ cAprov +'</font></td>'									 
	cHtml	+=	'  </tr>'  																																		  
	if cFromName != '' 
		cHtml	+=	'  <tr>'
		cHtml	+=	'    <td class="titulo" align="left"><font size="3" style="background:#faff7a;" color="#000000">e-mail enviado por: '+ cFromName +'</font></td>'									 
		cHtml	+=	'  </tr>'  																																		  
		cHtml	+=	'  <tr>'
		cHtml	+=	'    <td class="titulo" align="left"><font size="3" style="background:#faff7a;" color="#000000">Resposta serguir· para: '+ cFrom +'</font></td>'									 
		cHtml	+=	'  </tr>'  																																		  
		cHtml	+=	'</table>'
	endif 

	If !Empty(cMensagem)
		cHtml	+=	'<br><br>'
		cHtml	+=	'<table width="100%" border="0" align="center" cellpadding="0" cellspacing="3">' 										     
		cHtml	+=	'  <tr>' 																																		 
		cHtml	+=	'    <td class="titulo" align="left"><font size="3" color="#000000">Mensagem: '+ cMensagem +'</font></td>'									 
		cHtml	+=	'  </tr>'
		cHtml	+=	'</table>' 
	EndIf


	//#4F81BD - TÕùtulo
	//#B8CCE4 - Cor Sim
	//#DCE6F1 - Cor N√o
	cCorFont := "#000000" 

	For w := 1 to Len(aDados) 

		dEmissao := CtoD(aDados[w,12])		
		dUltApro := aDados[w,15]	
		nDias := Date() - (If(Empty(dUltApro),dEmissao,dUltApro))
		
		//nDias := Date() - dEmissao
		//nDiasAprov := Date() - (If(Empty(dUltApro),dEmissao,dUltApro))

		If nDias <= 1
			cCorApro := "#4F81BD"
		ElseIf nDias == 2
			cCorApro := "#FEF65B"
		ElseIf nDias >= 3
			cCorApro := "#FF0000"
		EndIf

		If w == 1 
			cChave := aDados[w,01]

			cHtml	+=	'<br>' 																																		 
			cHtml	+=	'<table width="100%" border="1" align="center" bordercolor="#E5E5E5">'

			cHtml	+=	'  <tr bgcolor="' + cCorApro + '">'
			cHtml	+=	'    <td class="titulo" colspan="10"><font size="3">Pedido: ' + aDados[w,01] + ' - Emiss„o: ' + aDados[w,12] + ' - Fornecedor: ' + AllTrim(aDados[w,02]) + ' (' + AllTrim(aDados[w,03]) + ') - Aguardando aprovaÁ„o h· ' + AllTrim(Str(nDias)) + ' dia(s)</font></td>'
			cHtml	+=	'  </tr>'  
			cHtml	+=	'  <tr>'
			cHtml	+=	'    <td class="titulo" colspan="10"><font size="3" color="'+ cCorFont +'">Obs. Controladoria: ' + aDados[w,16] + '</font></td>'			
			cHtml	+=	'  </tr>'  
			cHtml	+=	'  <tr bgcolor="#4F81BD">'
			cHtml	+=	'    <td class="titulo"><font size="3">Item</font></td>'
			cHtml	+=	'    <td class="titulo"><font size="3">Grupo</font></td>'
			cHtml	+=	'    <td class="titulo"><font size="3">Produto</font></td>'
			cHtml	+=	'    <td class="titulo"><font size="3">DescriÁ„o</font></td>'
			cHtml	+=	'    <td class="titulo"><font size="3">Unidade</font></td>'
			cHtml	+=	'    <td class="titulo"><font size="3">Quantidade</font></td>'
			cHtml	+=	'    <td class="titulo"><font size="3">Valor Unit·rio</font></td>'
			cHtml	+=	'    <td class="titulo"><font size="3">Valor Total</font></td>' 
			cHtml	+=	'    <td class="titulo"><font size="3">Frete</font></td>'
			cHtml	+=	'    <td class="titulo"><font size="3">ObservaÁ„o</font></td>'
			cHtml	+=	'  </tr>'
		EndIf

		If cChave != aDados[w,01]
			If w > 1
				cHtml +=	'  <tr>'
				cHtml +=	'    <td class="texto" colspan="7"><strong><font size="2" color="'+ cCorFont +'">TOTAL</font></strong></td>'
				cHtml +=	'    <td class="texto" align="right"><strong><font size="2" color="'+ cCorFont +'">' + Transform(nTPC,PesqPict("SC7",'C7_TOTAL'))  + '</font></strong></td>'
				cHtml +=	'    <td class="texto"><font size="2" color="'+ cCorFont +'">&nbsp;</font> </td>'
				cHtml +=	'    <td class="texto"><font size="2" color="'+ cCorFont +'">&nbsp;</font> </td>'
				cHtml +=	'  </tr>' 	
				cHtml +=	'</table>'

				nTPC := 0	
			EndIf

			cHtml	+=	'<br>' 																																		 
			cHtml	+=	'<table width="100%" border="1" align="center" bordercolor="#E5E5E5">'
			cHtml	+=	'  <tr bgcolor="' + cCorApro + '">'
			cHtml	+=	'    <td class="titulo" colspan="10"><font size="3">Pedido: ' + aDados[w,01] + ' - Emiss„o: ' + aDados[w,12] + ' - Fornecedor: ' + AllTrim(aDados[w,02]) + ' (' + AllTrim(aDados[w,03]) + ') - Aguardando aprovaÁ„o h· ' + AllTrim(Str(nDias)) + ' dia(s)</font></td>'
			cHtml	+=	'  </tr>'  
			cHtml	+=	'  <tr>'
			cHtml	+=	'    <td class="titulo" colspan="10"><font size="3" color="'+ cCorFont +'">Obs. Controladoria: ' + aDados[w,16] + '</font></td>'			
			cHtml	+=	'  </tr>'  
			cHtml	+=	'  <tr bgcolor="#4F81BD">'
			cHtml	+=	'    <td class="titulo"><font size="3">Item</font></td>'
			cHtml	+=	'    <td class="titulo"><font size="3">Grupo</font></td>'
			cHtml	+=	'    <td class="titulo"><font size="3">Produto</font></td>'
			cHtml	+=	'    <td class="titulo"><font size="3">DescriÁ„o</font></td>'
			cHtml	+=	'    <td class="titulo"><font size="3">Unidade</font></td>'
			cHtml	+=	'    <td class="titulo"><font size="3">Quantidade</font></td>'
			cHtml	+=	'    <td class="titulo"><font size="3">Valor Unit·rio</font></td>'
			cHtml	+=	'    <td class="titulo"><font size="3">Valor Total</font></td>'
			cHtml	+=	'    <td class="titulo"><font size="3">Frete</font></td>'
			cHtml	+=	'    <td class="titulo"><font size="3">ObservaÁ„o</font></td>'
			cHtml	+=	'  </tr>'
		EndIf

		cHtml +=	'  <tr>'
		cHtml +=	'    <td class="texto"><font size="2" color="'+ cCorFont +'">' + aDados[w,04]  + '</font> </td>'
		cHtml +=	'    <td class="texto"><font size="2" color="'+ cCorFont +'">' + aDados[w,14]  + '</font> </td>'
		cHtml +=	'    <td class="texto"><font size="2" color="'+ cCorFont +'">' + aDados[w,05]  + '</font> </td>'
		cHtml +=	'    <td class="texto"><font size="2" color="'+ cCorFont +'">' + aDados[w,06]  + '</font> </td>'
		cHtml +=	'    <td class="texto"><font size="2" color="'+ cCorFont +'">' + aDados[w,07]  + '</font> </td>'
		cHtml +=	'    <td class="texto" align="right"><font size="2" color="'+ cCorFont +'">' + Transform(aDados[w,08],PesqPict("SC7",'C7_QUANT'))  + '</font> </td>'
		cHtml +=	'    <td class="texto" align="right"><font size="2" color="'+ cCorFont +'">' + Transform(aDados[w,09],PesqPict("SC7",'C7_PRECO'))  + '</font> </td>'
		cHtml +=	'    <td class="texto" align="right"><font size="2" color="'+ cCorFont +'">' + Transform(aDados[w,10],PesqPict("SC7",'C7_TOTAL'))  + '</font> </td>'
		cHtml +=	'    <td class="texto" align="right"><font size="2" color="'+ cCorFont +'">' + Transform(aDados[w,13],PesqPict("SC7",'C7_VALFRE'))  + '</font> </td>'
		cHtml +=	'    <td class="texto"><font size="2" color="'+ cCorFont +'">' + aDados[w,11]  + '</font> </td>'
		cHtml +=	'  </tr>' 																																 

		nTPC 		+= aDados[w,10] + aDados[w,13]
		nTGeral 	+= aDados[w,10] + aDados[w,13]
		cChave 	:= aDados[w,01] 
	Next w

	cHtml +=	'  <tr>'
	cHtml +=	'    <td class="texto" colspan="7"><strong><font size="2" color="'+ cCorFont +'">TOTAL</font></strong></td>'
	cHtml +=	'    <td class="texto" align="right"><strong><font size="2" color="'+ cCorFont +'">' + Transform(nTPC,PesqPict("SC7",'C7_TOTAL'))  + '</font></strong></td>'
	cHtml +=	'    <td class="texto"><font size="2" color="'+ cCorFont +'">&nbsp;</font> </td>' 
	cHtml +=	'    <td class="texto"><font size="2" color="'+ cCorFont +'">&nbsp;</font> </td>'
	cHtml +=	'  </tr>' 	
	cHtml	+=	'</table>'

	cHtml	+=	'<br>'
	cHtml	+=	'<table width="100%" border="0">' 	 
	cHtml	+=	'  <tr>' 																																		 
	cHtml	+=	'    <td align="right"><strong>TOTAL GERAL: ' + Transform(nTGeral,PesqPict("SC7",'C7_TOTAL'))  + '</strong></td>' 	 
	cHtml	+=	'  </tr>' 																																		 
	cHtml	+=	'</table>'

	&& RodapÈ
	cHtml	+=	'<br><br>'
	cHtml	+=	'<table width="100%" border="1" align="center" cellpadding="0" cellspacing="0" bordercolor="#E5E5E5" bgcolor="#F7F7F7" >' 	 
	cHtml	+=	'  <tr>' 																																		 
	cHtml	+=	'    <td width="100%" bordercolor="#FFFFFF"><div align="right" class="texto-layer">WorkFlow @ Grupo Ambipar</div></td>' 	 
	cHtml	+=	'  </tr>' 																																		 
	cHtml	+=	'</table>' 																																		 
	cHtml	+=	'</body>' 																																		 
	cHtml	+=	'</html>' 		
Return(cHtml) 

	***************************************************************
//+-------------------------------------------
//|FunÁ„o: fGetInfoU 
//+-------------------------------------------
STATIC FUNCTION fGetInfoU(cCodUser,nOP)   
	Local aInfo 	:= {}
	Local cRet		:= ""

	PswOrder(1)
	If PswSeek( cCodUser, .T. )  
		aInfo := PswRet(1)
	EndIf

	If Len(aInfo) > 0
		cRet := aInfo[01,nOP]
	EndIf

	Return(cRet)

	***************************************************************
//+-------------------------------------------
//|FunÁ„o: fRetSM0 
//+-------------------------------------------
STATIC FUNCTION fRetSM0(cCod_Emp,cCod_Fil,nOpcao)
	Local aAreaSM0	:=  {}
	Local cRet		:= 	''
	Local nPos		:= 	0 

	If Empty(aSM0)
		aAreaSM0 := SM0->(GetArea())

		SM0->(dbgotop())   	
		While SM0->(!Eof())
			aAdd(aSM0,{ AllTrim(SM0->M0_CODIGO) , AllTrim(SM0->M0_NOME), AllTrim(SM0->M0_CODFIL) , AllTrim(SM0->M0_FILIAL) })
			SM0->(DbSkip())
		EndDo
		RestArea(aAreaSM0)
	EndIf

	nPos	:= aScan(aSM0,{|x| x[1]+x[3] == AllTrim(cCod_Emp)+AllTrim(cCod_Fil) })

	If nOpcao == 1 //-- Retorna a Empresa
		cRet := aSM0[nPos,02]	
	ElseIf nOpcao == 2 //-- Retorna a Filial
		cRet := aSM0[nPos,04]
	EndIf
RETURN(cRet)
