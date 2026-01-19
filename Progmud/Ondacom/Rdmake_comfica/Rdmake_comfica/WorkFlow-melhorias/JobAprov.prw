#INCLUDE "FIVEWIN.CH"
#Include "TbiConn.ch"
#Include "rwmake.ch"
#Include "colors.ch"
#Include "font.ch"
#include "TOPCONN.ch"
#INCLUDE "PROTHEUS.CH"


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ JobCom  ³ Autor ³ Henrique Martins          ³ Data ³ 19/10/22 ³±±
±±                                                                            ±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Envia e-mail com os pedidos pendentes de aprovação            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/


User Function JobAprov(aParam)

	PRIVATE cEmail    := ""
	PRIVATE cHtml     := ""
	PRIVATE cHtmlCom  := ""
	PRIVATE NTOTAL    := 0
	PRIVATE cEmailCom := ""

	DEFAULT aParam := {"01","01"}

	RPCSetType(3)  // Nao utilizar licenca 

	PREPARE ENVIRONMENT EMPRESA aParam[1] FILIAL aParam[2] FUNNAME FunName() TABLES 'SC7','SC1','SCR','SM0'

	cQuery1 := "SELECT DISTINCT SCR.CR_USER APROV " + CRLF
	cQuery1 += " FROM  " + retsqlname("SC7") + "  SC7  " + CRLF
	cQuery1 += " INNER JOIN  " + retsqlname("SA2") + "  SA2 ON (SA2.A2_FILIAL = '" + xFilial("SA2") + "' AND SC7.C7_FORNECE = SA2.A2_COD AND SC7.C7_LOJA = SA2.A2_LOJA AND SA2.D_E_L_E_T_ = ' ') " + CRLF
	cQuery1 += " INNER JOIN  " + retsqlname("SCR") + "  SCR ON (SCR.CR_FILIAL = SC7.C7_FILIAL AND SCR.CR_NUM = SC7.C7_NUM AND SCR.D_E_L_E_T_ = ' ' AND SCR.CR_TIPO = 'IP' AND SCR.CR_STATUS = '02') " + CRLF
	cQuery1 += " WHERE SC7.C7_CONAPRO = 'B'  " + CRLF
	cQuery1 += " AND SC7.C7_QUJE < SC7.C7_QUANT  " + CRLF
	cQuery1 += " AND SC7.D_E_L_E_T_ = ' '  " + CRLF
	cQuery1 += " AND SC7.C7_RESIDUO = ''  " + CRLF

	If Select("TMPA") > 0
		DbSelectArea("TMPA")
		DbCloseArea()
	Endif

	dbUseArea(.T., "TOPCONN", TCGENQRY(,,cQuery1), "TMPA", .F., .T.)

	While TMPA->(!Eof())

		cQuery := "SELECT SC7.C7_FILIAL FILIAL, " + CRLF
		cQuery += "       SC7.C7_CC CC," + CRLF
		cQuery += "       SC7.C7_XCCRATE CCRATEIO," + CRLF
		cQuery += "       SC7.C7_NUM NUM," + CRLF
		cQuery += "       SC7.C7_EMISSAO EMISSAO, " + CRLF
		cQuery += "       SC7.C7_FORNECE FORNECE, " + CRLF
		cQuery += "       SC7.C7_LOJA LOJA, " + CRLF
		cQuery += "       SA2.A2_NOME NOME, " + CRLF
		cQuery += "       SC7.C7_ITEM ITEM, " + CRLF
		cQuery += "       SC7.C7_PRODUTO PRODUTO, " + CRLF
		cQuery += "       SC7.C7_DESCRI DESCRI, " + CRLF
		cQuery += "       SC7.C7_UM UM, " + CRLF
		cQuery += "       SC7.C7_QUANT QUANT, " + CRLF
		cQuery += "       SC7.C7_PRECO PRECO, " + CRLF
		cQuery += "       SC7.C7_TOTAL TOTAL, " + CRLF
		cQuery += "       SC7.C7_XCLASSE CLASSE, " + CRLF
		cQuery += "       SC7.C7_XCDESCR DESCRCC, " + CRLF
		cQuery += "       SCR.CR_USER APROV, " + CRLF
		cQuery += "       SC7.C7_USER C7USER " + CRLF
		//cQuery += "       (SELECT SC1.C1_USER FROM " + retsqlname("SC1") + " SC1 WHERE SC1.C1_FILIAL = SC7.C7_FILIAL AND SC1.C1_NUM = SC7.C7_NUMSC AND SC1.C1_ITEM = SC7.C7_ITEMSC AND SC1.D_E_L_E_T_ = ' ') SOLIC " + CRLF
		cQuery += " FROM  " + retsqlname("SC7") + "  SC7  " + CRLF
		cQuery += " INNER JOIN  " + retsqlname("SA2") + "  SA2 ON (SA2.A2_FILIAL = '" + xFilial("SA2") + "' AND SC7.C7_FORNECE = SA2.A2_COD AND SC7.C7_LOJA = SA2.A2_LOJA AND SA2.D_E_L_E_T_ = ' ') " + CRLF
		cQuery += " INNER JOIN  " + retsqlname("SCR") + "  SCR ON (SCR.CR_FILIAL = SC7.C7_FILIAL AND SCR.CR_NUM = SC7.C7_NUM AND SCR.D_E_L_E_T_ = ' ' AND SCR.CR_TIPO = 'IP' AND SCR.CR_STATUS = '02') " + CRLF
		cQuery += " WHERE SC7.C7_CONAPRO = 'B'  " + CRLF
		cQuery += " AND SC7.C7_QUJE < SC7.C7_QUANT  " + CRLF
		cQuery += " AND SC7.D_E_L_E_T_ = ' '  " + CRLF
		cQuery += " AND SC7.C7_RESIDUO = ''  " + CRLF
		cQuery += " AND SCR.CR_USER = '"+TMPA->APROV+"' " + CRLF
		cQuery += " ORDER BY SCR.CR_USER, SC7.C7_FILIAL,SC7.C7_NUM " + CRLF

		If Select("TMP") > 0
			DbSelectArea("TMP")
			DbCloseArea()
		Endif

		dbUseArea(.T., "TOPCONN", TCGENQRY(,,cQuery), "TMP", .F., .T.)

		If TMP->(!Eof())

			NTOTAL := 0
				
			cHtml  := ' <HTML> '
			cHtml  += ' <FORM ACTION="MAILTO:%WFMAILTO%" METHOD="POST"NAME="FRONTPAGE_FORM1"> '

			//IF aParam[1] == "04"
			//	cHtml  += ' <IMG SRC="https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTpZ3XaNkBMAL4KW7X5RoILXKQV_a4oOA8L5HF7081Y94XS6nUWEYlNJYgKzFWkHvxAvtQ&usqp=CAU"><FONT SIZE="4" FACE="VERDANA"><BR>'+ UPPER(SM0->M0_NOME) +'</FONT> '
			//ELSE
			cHtml  += ' <IMG SRC="https://www.sinttel.com.br/wp-content/uploads/2024/05/ONDACOM-%E2%80%93-PROPOSTA-PATRONAL-EMPURRA-REAJUSTE-PARA-SEGUNDO-SEMESTRE.-SINTTEL-REJEITA.png"><FONT SIZE="4" FACE="VERDANA"><BR>'+ UPPER(SM0->M0_NOME) +'</FONT> '
			//ENDIF

			cHtml  += ' <BR><BR> '
			cHtml  += ' <TABLE BORDER="0" WIDTH="639"> '
			cHtml  += '   <TR> '
			cHtml  += '     <TD COLSPAN="2" WIDTH="639" BGCOLOR="#DFEFFF" HEIGHT="24"><P ALIGN="LEFT"><FONT SIZE="4" FACE="VERDANA"><B>PEDIDOS DE COMPRAS NÃO LIBERADOS</B></FONT></P></TD> '
			cHtml  += '   </TR> '
			cHtml  += ' </TABLE> '
			cHtml  += ' <BR><BR> '
			cHtml  += ' <TABLE BORDER="1" WIDTH="639" HEIGHT="85"> '
			cHtml  += ' <TR> '
			cHtml  += '    <td width="72"  height="0" align="center" valign="middle" bgcolor="#dfefff"><span class="style22"><font face="Verdana, Arial, Helvetica, sans-serif">Filial</font></span></td>'
			cHtml  += '    <td width="72"  height="0" align="center" valign="middle" bgcolor="#dfefff"><span class="style22"><font face="Verdana, Arial, Helvetica, sans-serif">CC</font></span></td>'
			cHtml  += '    <td width="240" height="0" align="center" valign="middle" bgcolor="#dfefff"><span class="style22"><font face="Verdana, Arial, Helvetica, sans-serif">Classe</font></span></td>'
			cHtml  += '    <td width="54"  height="0"                valign="middle" bgcolor="#dfefff"><div align="center"><span class="style22"><font face="Verdana, Arial, Helvetica, sans-serif">Pedido</font></span></td>'
			cHtml  += '    <td width="70"   height="0" align="center" valign="middle" bgcolor="#dfefff"><span class="style22"><font face="Verdana, Arial, Helvetica, sans-serif">Emissao</font></span></td>'
			cHtml  += '    <td width="102"  height="0" align="center" valign="middle" bgcolor="#dfefff"><span class="style22"><font face="Verdana, Arial, Helvetica, sans-serif">Cod_Fornecedor</font></span></td>'
			cHtml  += '    <td width="72"  height="0" align="center" valign="middle" bgcolor="#dfefff"><span class="style22"><font face="Verdana, Arial, Helvetica, sans-serif">Fornecedor</font></span></td>'
			cHtml  += '    <td width="57"  height="0"                valign="middle" bgcolor="#dfefff"><div align="center" class="style23"><span class="style24"><font face="Verdana, Arial, Helvetica, sans-serif">Item</font></span></div></td>'
			cHtml  += '    <td width="112" height="0" align="center" valign="middle" bgcolor="#dfefff"><span class="style22"><font face="Verdana, Arial, Helvetica, sans-serif">Produto</font></span></td>'
			cHtml  += '    <td width="240" height="0" align="center" valign="middle" bgcolor="#dfefff"><span class="style22"><font face="Verdana, Arial, Helvetica, sans-serif">Descricao</font></span></td>'
			cHtml  += '    <td width="66"  height="0" align="center" valign="middle" nowrap="nowrap" bgcolor="#dfefff"><span class="style22"><font face="Verdana, Arial, Helvetica, sans-serif">Quantidade</font></span></td>'
			cHtml  += '    <td width="44"  height="0" align="center" valign="middle" bgcolor="#dfefff"><span class="style22"><font face="Verdana, Arial, Helvetica, sans-serif">UM</font></span></td>'
			cHtml  += '    <td width="52"  height="0" align="center" valign="middle" bgcolor="#dfefff"><span class="style22"><font face="Verdana, Arial, Helvetica, sans-serif">Vl Unitario</font></span></td>'
			cHtml  += '    <td width="52"  height="0" align="center" valign="middle" bgcolor="#dfefff"><span class="style22"><font face="Verdana, Arial, Helvetica, sans-serif">Vl Total</font></span></td> '
			cHtml  += '    <td width="141" height="0" align="center" valign="middle" bgcolor="#dfefff"><span class="style22"><font face="Verdana, Arial, Helvetica, sans-serif">Usuario</font></span></td>'

			cHtml  += ' </TR> '
			
			WHILE TMP->(!Eof())

				cNomeUsu := UsrRetName(TMP->C7USER)

				if TRIM(TMP->CC) == " "
					_cCCusto := TRIM(TMP->CCRATEIO)
					_cCCDesc := TRIM(POSICIONE("CTT",1,XFILIAL("CTT")+_cCCusto,"CTT_DESC01"))
				else
					_cCCusto := TRIM(TMP->CC)
					_cCCDesc := TRIM(TMP->DESCRCC)
				EndIf
				

				cHtml  += ' <TR> '
				cHtml  += '     <TD ALIGN="LEFT"><FONT SIZE="1" FACE="VERDANA">'+TRIM(TMP->FILIAL) +'</FONT></TD> '
				cHtml  += '     <TD ALIGN="LEFT"><FONT SIZE="1" FACE="VERDANA">'+_cCCusto + ' - ' + _cCCDesc +'</FONT></TD> '
				cHtml  += '     <TD ALIGN="LEFT"><FONT SIZE="1" FACE="VERDANA">'+TRIM(TMP->CLASSE) +'</FONT></TD> '	
				cHtml  += '     <TD ALIGN="LEFT"><FONT SIZE="1" FACE="VERDANA">'+TRIM(TMP->NUM) +'</FONT></TD> '		
				cHtml  += '     <TD ALIGN="LEFT"><FONT SIZE="1" FACE="VERDANA">'+DTOC(STOD(TMP->EMISSAO)) +'</FONT></TD> '
				cHtml  += '     <TD ALIGN="LEFT"><FONT SIZE="1" FACE="VERDANA">'+TRIM(TMP->FORNECE) + "-" + TRIM(TMP->LOJA) +'</FONT></TD> '
				cHtml  += '     <TD ALIGN="LEFT"><FONT SIZE="1" FACE="VERDANA">'+TRIM(TMP->NOME) +'</FONT></TD> '				
				cHtml  += '     <TD ALIGN="LEFT"><FONT SIZE="1" FACE="VERDANA">'+TRIM(TMP->ITEM) +'</FONT></TD> '		
				cHtml  += '     <TD ALIGN="LEFT"><FONT SIZE="1" FACE="VERDANA">'+TRIM(TMP->PRODUTO) +'</FONT></TD> '	
				cHtml  += '     <TD ALIGN="LEFT"><FONT SIZE="1" FACE="VERDANA">'+TRIM(TMP->DESCRI) +'</FONT></TD> '			
				cHtml  += '     <TD ALIGN="LEFT"><FONT SIZE="1" FACE="VERDANA">'+TransForm(TMP->QUANT,PesqPict("SC7","C7_QUANT")) +'</FONT></TD> '		
				cHtml  += '     <TD ALIGN="LEFT"><FONT SIZE="1" FACE="VERDANA">'+TRIM(TMP->UM) +'</FONT></TD> '			
				cHtml  += '     <TD ALIGN="LEFT"><FONT SIZE="1" FACE="VERDANA">'+TRANSFORM(TMP->PRECO,"@E 999,999,999.99")+'</FONT></TD> '
				cHtml  += '     <TD ALIGN="LEFT"><FONT SIZE="1" FACE="VERDANA">'+TRANSFORM(TMP->TOTAL,"@E 999,999,999.99")+'</FONT></TD> '
				cHtml  += '     <TD ALIGN="LEFT"><FONT SIZE="1" FACE="VERDANA">'+TRIM(cNomeUsu) +'</FONT></TD> '		


				cHtml  += ' </TR> '
				
				cCodUser := TMP->APROV
				NTOTAL   := NTOTAL + TMP->TOTAL
				
				TMP->(Dbskip())

			EndDo

			cHtml  += ' </TABLE><BR> '
			cHtml  += ' <FONT SIZE="1" FACE="VERDANA">TOTAL DOS PEDIDOS: '+ TRANSFORM(NTOTAL,"@E 999,999,999.99") +'<BR><BR> '
			cHtml  += ' SR. APROVADOR FAVOR EFETUAR A LIBERAÇÃO DOS PEDIDOS ACIMA <BR> '
			cHtml  += ' FAVOR ENTRAR NO SISTEMA:<BR> '
			cHtml  += ' ATUALIZAÇÃO\ LIBERAÇÃO\ LIBERAÇÃO DE DOCTOS \ EXIBIR DOCUMENTOS = NÃO LIBERADOS \ PESQUISAR O PEDIDO ACIMA \ LIBERAR </FONT> '
			cHtml  += ' </FORM> '
			cHtml  += ' </BODY> '
			cHtml  += ' </HTML> '
			
			cEmail:= UsrRetMail(cCodUser)
			
			SyEnvMail(cHtml,cEmail)
			DbSelectArea("TMP")

		EndIf

		TMPA->(DbSkip())

	EndDo

	If Select("TMP") > 0
		DbSelectArea("TMP")
		DbCloseArea()
	EndIf

	If Select("TMPA") > 0
		DbSelectArea("TMPA")
		DbCloseArea()
	EndIf

Return 

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³SyEnvMail ³ Autor ³  Henrique Martins     ³ Data ³ 19/10/22 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Envia por e-mail o relatorio                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Especifico                                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function SyEnvMail(cHtml,cEmail)

Local lResult    := .T.
Local cError     := ""
Local cTo        := ""
Local cSubject   := "Pedidos de Compras Nao Liberados" 
Local lAuth      := GetMv("MV_RELAUTH",,.T.)
Local cMailConta := GetMv("MV_RELACNT",,"")
Local cMailServer:= GetMv("MV_RELSERV",,"")
Local cMailSenha := GetMv("MV_RELPSW",,"")
Local cMailAut   := Left(cMailConta, At("@", cMailConta)-1)

cTo := RTrim(cEmail) + ";marcelo.canteiro@comfica.com.br"


If !Empty(cMailServer) .And. !Empty(cMailConta) .And. !Empty(cMailSenha)
	// Envia e-mail com os dados necessarios
	CONNECT SMTP SERVER cMailServer ACCOUNT cMailConta PASSWORD cMailSenha RESULT lResult
	
	// Autenticacao da conta de e-mail
	If lResult
		If lAuth
			lResult := MailAuth(cMailConta,cMailSenha)
		EndIf
		
		If !lResult
			lResult := MailAuth(cMailAut,cMailSenha)
		EndIf
		
		If lResult
			SEND MAIL  				;
			FROM       cMailConta	;
			TO		   cTo			;
			SUBJECT	   cSubject		;
			BODY	   cHtml		;
			RESULT	   lResult
			
			
			If !lResult
				//Erro no Envio do E-Mail.
				GET MAIL ERROR cError
				ConOut(cError)
			EndIf
		Else
			//Erro na autenticacao da conta
			GET MAIL ERROR cError
			ConOut(cError)
		Endif
	Else
		//Erro na conexao com o SMTP Server
		GET MAIL ERROR cError
		ConOut(cError)
	Endif
Endif

Return
