#include "Protheus.ch"
#INCLUDE "TOPCONN.CH"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³MT103FIM  ºAutor  ³Microsiga           º Data ³  06/01/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Ponto de entrada depois da inclusao do documento de entradaº±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

User Function MT103FIM()
	Local aArea      := GetArea()
	Local _aSD1 	   := SD1->( GetArea() )
	Local _aSF1	   := SF1->( GetArea() )
	local lEscRat := GetMv("MV_XESCRAT",,.F.)
	local lEscZZ5 := GetMv("MV_XESCZZ5",,.F.)
	Local nOpcao     := PARAMIXB[1]  // 3 - Inclusão, 4 - Classificação e 5 - Exclusão
	Local nConfirma  := PARAMIXB[2]
	local lLeadTime := getmv("MV_XLTIME",,.F.)
	
	if nOpcao == 3 .and. nConfirma == 1

		u_fCamposAdc() // Gravar campos adicionais na SF1

		/*
		BEGINSQL ALIAS "QryCP"

		SELECT SE2.*, A2_NOME, ED_DESCRIC FROM %table:SE2% SE2,%table:SA2% SA2,%table:SED% SED
		WHERE SE2.%notdel% AND SA2.%notdel%
		AND SE2.E2_FILIAL = SA2.A2_FILIAL
		AND SE2.E2_FORNECE = SA2.A2_COD
		AND SE2.E2_LOJA = SA2.A2_LOJA
		AND SE2.E2_NATUREZ = SED.ED_CODIGO

		ORDER BY A2_NOME

		ENDSQL
		*/

		if Select("QryPC") <> 0
			QryPC->(dbCloseArea())
		endif

		BEGINSQL Alias "QryPC"
			SELECT C7_FILIAL,C7_NUM,C7_ITEM
			FROM  %table:SC7% SC7, %table:SD1% SD1
			WHERE SC7.%notdel% AND SD1.%notdel%
			AND SC7.C7_NUM = SD1.D1_PEDIDO
			AND SC7.C7_FILIAL = SD1.D1_FILIAL
			AND SC7.C7_ITEM   = SD1.D1_ITEMPC
			AND SD1.D1_DOC = %Exp:SF1->F1_DOC%
			AND SD1.D1_SERIE = %Exp:SF1->F1_SERIE%
			AND SD1.D1_FILIAL = %xfilial:SD1%
			AND SD1.D1_FORNECE = %Exp:SF1->F1_FORNECE%
			AND SD1.D1_LOJA = %Exp:SF1->F1_LOJA%
		ENDSQL
		aStru := AC9->(DbStruct())

		While !eof()
			cQuery := "SELECT TOP 1 * FROM " + RetSQLName("AC9")
			cQuery += " WHERE D_E_L_E_T_ = ' ' "
			cQuery += "   AND AC9_ENTIDA = 'SC7' "
			cQuery += "   AND LEFT(AC9_CODENT,8) = '"+ QryPC->C7_FILIAL+QryPC->C7_NUM + "' "

			if Select("TRBAC9") <> 0
				trbac9->(dbCloseArea())
			endif

			cQuery := ChangeQuery(cQuery)
			dbUseArea(.T., "TOPCONN", TCGenQry(,,cQuery), "TRBAC9", .F., .T.)
			aEval(aStru, {|e| If(e[2] != "C", TCSetField("TRBAC9", e[1], e[2],e[3],e[4]),Nil)})

			DBSelectArea("TRBAC9")
			DBGotop()

			While !eof()

				DBSelectArea("AC9")
				DBSetOrder(2) // Filial + Codigo da Entidade
				IF !DBSeek(xFilial("AC9")+ "SF1" + SF1->F1_FILIAL + SF1->F1_DOC + SF1->F1_SERIE + SF1->F1_FORNECE + SF1->F1_LOJA + SF1->F1_FORMUL)

					Reclock("AC9",.T.)
					For i1 :=  1 to Len(aStru)

						if aStru[i1,1] != "AC9_ENTIDA"
							xField := if(aStru[i1,1] == "AC9_CODENT",SF1->F1_DOC + SF1->F1_SERIE + SF1->F1_FORNECE + SF1->F1_LOJA + SF1->F1_FORMUL,TRBAC9->( FieldGet(i1)))
							AC9->(FieldPut(FieldPos(aStru[i1,1]),xField))
						else
							AC9->AC9_ENTIDA := "SF1"
						endif

					Next
					MsUnlock()

				ENDIF
				DBSelectArea("TRBAC9")
				DBSkip()
			Enddo

			DBSelectArea("QryPC")
			DBSkip()
		Enddo

	EndIf

	//Para inclusao e classificacao executar rateio
	if (nOpcao == 4 .OR. nOpcao == 3) .AND. nConfirma == 1
		if lEscRat
			U_fRatSD1(SF1->F1_FILIAL,SF1->F1_SERIE,SF1->F1_DOC,SF1->F1_FORNECE,SF1->F1_LOJA)
		endif 
		fWFDuplic()
	endif
	
	//Para classificacao
	if nOpcao == 4 .AND. nConfirma == 1
		//Escrever informacoes de LeadTime
		if lLeadTime
			u_fLeadTime("SF1")
		endif
		
	endif
	
	//Para Inclusão,Classificação e Exclusão
	if (nOpcao == 4 .OR. nOpcao == 3 .OR. nOpcao == 5) .AND. nConfirma == 1
		DbSelectArea("SD1")
		SD1->(DbSetOrder(1))//D1_FILIAL, D1_DOC, D1_SERIE, D1_FORNECE, D1_LOJA, D1_COD, D1_ITEM, R_E_C_N_O_, D_E_L_E_T_
		//Excluir lancamento de pedido de compras com lancamento de nota fiscal
		if SD1->(DbSeek(SF1->F1_FILIAL + SF1->F1_DOC + SF1->F1_SERIE + SF1->F1_FORNECE + SF1->F1_LOJA)) .AND. !Empty(SD1->D1_PEDIDO) .AND. lEscZZ5
			fProcZZ5()
		endif
	endif

	RestArea(_aSD1)      
	RestArea(_aSF1)
	RestArea(aArea)   
	
	//Migrado para funcao de usuario fCamposAdc
	//if nOpcao == 3 .and. nConfirma == 1
	//MT103FINA()
	//EndIf

Return()


static function fProcZZ5
	U_fGrvCond(SD1->D1_FILIAL,SD1->D1_PEDIDO,SD1->D1_FORNECE,SD1->D1_LOJA,2)
return 

/*__________________________________________________________________________
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦Funçào    ¦ fWFDuplic  ¦ Autor ¦ Joao Elso  ¦ Data ¦ 2018/10/30   	  ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦Descricao ¦ Funcao workflow para documento de entrada com mesmo número ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦ Uso      ¦Concebra                                                    ¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
*/


static function fWFDuplic()
	local cCC := ""
	local cBCC := ""
	local cAssunto := ""
	local cBody := ""
	local cFile := ""
	local gwEvent := "996" // 996 - NOTA FISCAL COM MESMA NUMERACAO SERIE DIFERENTE         
	local cQuery := ""
	local cEoL := chr(13)+chr(10)
	local lWFDuplic := GetMv("MV_XWFDUPL",,.F.)
	
	if !lWFDuplic
		return
	endif
	
	cQuery := "SELECT SF1.F1_DOC" + cEoL
	cQuery += "FROM "+RetSqlName("SF1")+ " SF1" + cEoL
	cQuery += "WHERE SF1.D_E_L_E_T_ <> '*' "+ cEoL
	cQuery += "AND SF1.F1_SERIE <> '"+SF1->F1_SERIE+"' AND SF1.F1_DOC = '"+SF1->F1_DOC+"' AND SF1.F1_FORNECE = '"+SF1->F1_FORNECE+"' AND SF1.F1_LOJA = '"+SF1->F1_LOJA+"' " + cEoL

	MemoWrite("C:\temp\fWFDuplic.txt",cQuery)

	cQuery := ChangeQuery(cQuery)

	if Select("TMP") > 0
		TMP->(DbCloseArea())
	endif

	TcQuery cQuery New Alias "TMP" 

	dbSelectArea("TMP") 
	TMP->(dbGoTop())

	if TMP->(EoF()) //Se nao existir sair
		return
	endif

	cCC := u_fMailEvent(gwEvent)
	cAssunto := "Inclusão de Nota Fiscal com numeração já existente, series diferentes"


	cBody	 := " <html> "
	cBody	 += " <head> "
	cBody	 += " <meta charset='utf-8'> "
	cBody	 += " <meta http-equiv='X-UA-Compatible' content='IE=edge'> "
	cBody	 += " <meta name='viewport' content='width=device-width, initial-scale=1'> "
	cBody	 += " <title>Simple Theme</title> "
	cBody	 += " <link href='http://portaldocandidato.triunfoconcebra.com.br/pc/pedidocompras/multiColumnTemplate.css' rel='stylesheet' type='text/css'> "
	cBody	 += " <!-- HTML5 shim and Respond.js for IE8 support of HTML5 elements and media queries --> "
	cBody	 += " <!-- WARNING: Respond.js doesn't work if you view the page via file:// --> "
	cBody	 += " <!--[if lt IE 9]> "
	cBody	 += "       <script src='https://oss.maxcdn.com/html5shiv/3.7.2/html5shiv.min.js'></script> "
	cBody	 += "       <script src='https://oss.maxcdn.com/respond/1.4.2/respond.min.js'></script> "
	cBody	 += "     <![endif]--> "
	cBody += '<style>'
	cBody += 'table, th, td {'
	cBody += 'border: 1px solid black;'
	cBody += 'border-collapse: collapse;'
	cBody += '} '
	cBody += 'th, td { '
	cBody += 'padding: 5px; '
	cBody += '} '
	cBody += '</style> '		
	cBody	 += " </head> "
	cBody	 += " <body> "
	cBody	 += " <div style=' 120%; vertical-align: middle; text-align:center; font-family:verdana; font-size: 250%; color: #FFFFFF; background-color: #1E90FF; border: 0px solid black; '> "
	cBody	 += " <p> " + cAssunto + " </p> 
	cBody	 += " </div > " 
	cBody	 += " <div class='container' > "
	cBody	 += "   <header>  " //<img src='http://portaldocandidato.triunfoconcebra.com.br/pc/imagens-rh/topo_fundo.jpg' width='1216' height='149'> "
	cBody	 += "       <table width='623' border='0'> "
	cBody	 += "         <tbody> "
	cBody	 += "           <tr> "
	cBody	 += "            <td width='159'>Nota fiscal:</td> "
	cBody	 += "            <td width='448' style = ' font-size: 150%; color: red'  > <b>" + alltrim(SF1->F1_DOC)+" </b></td> "
	cBody	 += "            <td width='159'>Serie:</td> "
	cBody	 += "            <td width='448' style = ' font-size: 150%; color: red'  > <b>" + alltrim(SF1->F1_SERIE)+" </b></td> "
	cBody	 += "        	</tr> "	
	cBody	 += "           <tr> "
	cBody	 += "            <td>Fornecedor:</td> "
	cBody	 += "            <td>" + alltrim(SF1->F1_FORNECE) + alltrim(posicione("SA2",1,SF1->F1_FORNECE + SF1->F1_LOJA,"A2_NOME"))+ " </td> "
	cBody	 += "            <td>Loja:</td> "
	cBody	 += "            <td>" + alltrim(SF1->F1_LOJA)+ " </td> "
	cBody	 += "        	</tr> "		
	cBody	 += "        	<tr> "
	cBody	 += "            <td>Data de Digitação:</td> "
	cBody	 += "            <td>" + alltrim(DtoC(SF1->F1_DTDIGIT)) + " </td> " 
	cBody	 += "      	    </tr> "
	cBody	 += "           <tr> "
	cBody	 += "            <td>Usuario Inclusão: </td> "
	cBody	 += "            <td><b>" + FWLeUserlg("F1_USERLGI",1)  + "</b></td> "  //Retorna a Usuario Inclusao	
	cBody	 += "           </tr> "
	cBody	 += "           <tr> "
	cBody	 += "            <td>Data Inclusão: </td> "
	cBody	 += "            <td><b>" + FWLeUserlg("F1_USERLGI",2)  + "</b></td> " //Retorna a Data Inclusao	
	cBody	 += "           </tr> "
	cBody	 += "        </tbody> "
	cBody	 += "     </table> "
	cBody	 += "  </header> "
	cBody	 += " </div> "
	cBody	 += " </body> "
	cBody	 += " </html> "

	u_sendMail(cCC,cBCC,cAssunto,cBody,cFile)

return