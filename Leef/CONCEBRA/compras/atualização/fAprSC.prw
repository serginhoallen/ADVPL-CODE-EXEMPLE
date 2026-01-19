#INCLUDE 'TOTVS.CH'
#INCLUDE "topconn.ch"
#include "Protheus.ch"
#INCLUDE "MATA110.ch"

/*__________________________________________________________________________
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦Funçào    ¦ fAprSC  ¦ Autor ¦      ¦ Data ¦ 2019/02/15 	              ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦Descriçào ¦Fonte que escreve os dados Status e Aprovador de aprovacao  ¦¦¦
¦¦¦na Solicitacao de Compras   											  ¦¦¦ 
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦ Uso      ¦Concebra                                                    ¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
*/
//nOp = 1 Inclusao
user function fAprSC(gwFilial,gwSC,nOp)
	local lApSC := getmv("MV_XAPSC",,.T.)
	local aAreaSC1 := SC1->(getArea())
	local aAreaCTT := CTT->(getArea())
	local cQuery := ""
	local cEoL := chr(13)+chr(10)
	local gwItem := ""
	local lJust := GetMv("MV_XSCJUS",,.F.) //Parametro para Habilitar/Desabilitar justificativa

	local gwAprov := ""
	local lRAprSC := GetMV("MV_XAPRSC",,.F.)

	if	!lRAprSC
		return 
	endif

	if !lApSC
		restArea(aAreaCTT)
		restArea(aAreaSC1)
		return
	endif

	cQuery := "SELECT MIN(C1_ITEM) AS ITEM"  + cEoL
	cQuery += "FROM " +RetSqlName("SC1")+ " SC1" + cEoL
	cQuery += "WHERE SC1.D_E_L_E_T_ <> '*' " + cEoL
	cQuery += " AND SC1.C1_FILIAL = '"+gwFilial+"' AND  SC1.C1_NUM = '"+gwSC+"'" + cEoL 

	MemoWrite("C:\temp\fAprSC.TXT",cQuery)

	cQuery := ChangeQuery(cQuery)

	if Select("TMP") > 0
		TMP->(DbCloseArea())
	endif

	TcQuery cQuery New Alias "TMP"

	DbSelectArea("TMP")
	if !TMP->(EoF())
		gwItem := TMP->ITEM
	endif

	DbSelectArea("SC1")
	SC1->(DbSetOrder(1))//C1_FILIAL, C1_NUM, C1_ITEM, C1_ITEMGRD, R_E_C_N_O_, D_E_L_E_T_
	SC1->(DbGoTop())
	if SC1->(DbSeek(gwFilial+ gwSC+gwItem ))

		DbSelectArea("CTT")
		CTT->(DbSetOrder(1)) //
		CTT->(DbGoTop())

		if CTT->(DbSeek(xFilial("CTT") + SC1->C1_XCCSC))
			gwAprov := CTT_XAPSC
		endif

		if !Empty(gwAprov)
			Begin Transaction
				while SC1->(C1_FILIAL + C1_NUM ) == gwFilial + gwSC
					Reclock("SC1",.F.)
					SC1->C1_XAPSC := gwAprov
					SC1->C1_XSTAP := "1"
					if lJust
						SC1->C1_XRJUS := ""
					endif
					SC1->C1_XDTAPV := StoD("")
					SC1->C1_XHRAPV := ""
					MsUnlock()
					SC1->(DbSkip())
				enddo
			End Transaction
		else
			Begin Transaction
				while SC1->(C1_FILIAL + C1_NUM ) == gwFilial + gwSC
					Reclock("SC1",.F.)
					SC1->C1_XAPSC := gwAprov
					SC1->C1_XSTAP := "0"

					MsUnlock()
					SC1->(DbSkip())
				enddo
			End Transaction
		endif
	endif

/*	if nOp == 1
		fWfInclusao(gwFilial, gwSC,gwItem)
	endif*/

	restArea(aAreaCTT)
	restArea(aAreaSC1)
return 

/*__________________________________________________________________________
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦Funçào    ¦ fAprova  ¦ Autor ¦      ¦ Data ¦ 2019/02/15 	              ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦Descriçào ¦Fonte com a rotina de aprovacao							  ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦ Uso      ¦Concebra                                                    ¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
*/

user function fAprova
	local aArea := getArea()
	local cField := ""
	local gwUsr := RetCodUsr()
	LOCAL aIndex := {}
	Local cFiltro := "" //Expressao do Filtro
	local lRAprSC := GetMV("MV_XAPRSC",,.F.)
	local gwCodAp := ""

	private gwFields := {}
	private gwFBrw := {}
	private gwAlias := "GWSC1"
	private gwTab
	private aSeek := {}


	Private cCadastro := "Aprovacao Solicitacao"

	if	!lRAprSC
		Aviso("Rotina Desativada","Por favor verifique o parametro MV_XAPRSC, rotina desativada.",{"Ok"},2)
		return 
	endif

	DbSelectArea("SAK")
	SAK->(DbSetOrder(2))//AK_FILIAL, AK_USER, R_E_C_N_O_, D_E_L_E_T_
	SAK->(DbGoTop())

	if SAK->(DbSeek(xFilial("SAK")+ gwUsr))
		gwCodAp := SAK->AK_COD
	endif

	cFiltro := "C1_XSTAP == '1' .AND. C1_XAPSC == '"+gwCodAp+"'" //Expressao do Filtro
	/*
	Rotina 
	1. Nome a aparecer no cabecalho
	2. Nome da Rotina associada    
	3. Reservado                       
	4. Tipo de Transação a ser efetuada:     

	1 - Pesquisa e Posiciona em um Banco de Dados  
	2 - Simplesmente Mostra os Campos
	3 - Inclui registros no Bancos de Dados             
	4 - Altera o registro corrente

	5 - Remove o registro corrente do Banco de Dados 
	5. Nivel de acesso                                   
	6. Habilita Menu Funcional
	*/
	//(gwAlias,GWSC1->(RecNo()),1)
	Private aRotina := {{ "Aprovar"	,"u_fEApr(gwAlias,SC1->(RecNo()),2,1)"		,0	,4	,0,.T.},;
	{ "Rejeitar","u_fEApr(gwAlias,SC1->(RecNo()),2,2)"		,0	,4	,0,.T.}}


	Private bFiltraBrw := { || FilBrowse( "SC1" , @aIndex , @cFiltro ) } //Determina a Expressao do Filtro Private cCadastro := "Exemplo de Filtro da mBrowse usando FilBrowse" Eval( bFiltraBrw ) //Efetiva o Filtro antes da Chamada a mBrowse 


	Private cDelFunc := ".T." // Validacao para a exclusao. Pode-se utilizar ExecBlock


	Eval( bFiltraBrw )

	/*
	[n][1]  -->  Descrição do campo
	[n][2]  -->  Nome do campo
	[n][3]  -->  Tipo do dado: “C” (caracter), “N” (numérico), “D” (data), etc.
	[n][4]  -->  Tamanho
	[n][5]  -->  Número de casas decimais
	[n][6]  -->  Picture (formatação dos dados)
	*/

	mBrowse( 6,1,22,75,"SC1")//gwTab:GetAlias(),gwFBrw)

	EndFilBrw( "SC1" , @aIndex )

	restArea(aArea)

return
/*
static function fWfInclusao(gwFilial,gwSC,gwItem)
	local cCC  := ""
	local cBcc := ""
	local cEoL := chr(13)+chr(10)

	local cEmails := {}
	local xCount := 1

	local gwUsr := RetCodUsr()
	local gwNome :=  UsrFullName(gwUsr) 
	local gwEmail := alltrim(UsrRetMail(gwUsr)) 
	local gwAprov := ""

	local cFile := ""
	local cBody := ""

	local gwCodAp := ""

	aAdd(cEmails,gwEmail)


	SC1->(DbGoTop())

	cAssunto := "Inclusao de Solicitacao de Compras"




	if SC1->(DbSeek(gwFilial+ gwSC+gwItem))

		gwAprov := SC1->C1_XAPSC

		DbSelectArea("SAK")
		SAK->(DbSetOrder(1))//AK_FILIAL, AK_COD, R_E_C_N_O_, D_E_L_E_T_
		SAK->(DbGoTop())


		if SAK->(DbSeek(xFilial("SAK")+ gwAprov))
			gwCodAp := SAK->AK_USER
			gwEmailAp := alltrim(UsrRetMail(gwCodAp)) 
			aAdd(cEmails,gwEmailAp)
		endif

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
		cBody	 += "            <td width='159'>Solicitacao:</td> "
		cBody	 += "            <td width='448' style = ' font-size: 150%;'  > <b>" + alltrim(SC1->C1_NUM)+" </b></td> "
		cBody	 += "            <td width='159'>Data de Emissao:</td> "
		cBody	 += "            <td width='448' style = ' font-size: 150%;'  > <b>" + DtoC(SC1->C1_EMISSAO)+" </b></td> "
		cBody	 += "        	</tr> "	
		cBody	 += "            <td>Usuario Inclusão: </td> "
		cBody	 += "            <td><b>" + alltrim(gwUsr) + "</b></td> "  
		cBody	 += "            <td>Nome Usuario: </td> "
		cBody	 += "            <td><b>" + alltrim(gwNome) + "</b></td> " 
		cBody	 += "           </tr> "
		cBody	 += "        	</tr> "	
		cBody	 += "            <td>Aprovador: </td> "
		cBody	 += "            <td><b>" + alltrim(gwAprov) + "</b></td> "  
		cBody	 += "            <td>Nome Aprovador: </td> "
		cBody	 += "            <td><b>" + alltrim(UsrFullName(gwCodAp)) + "</b></td> " 
		cBody	 += "           </tr> "

		while !SC1->(EoF()) .AND. SC1->(C1_FILIAL + C1_NUM) == (gwFilial+ gwSC)
			cBody	 += "           <tr> "
			cBody	 += "            <td>Item: </td> "
			cBody	 += "            <td><b>" + alltrim(SC1->C1_ITEM)  + "</b></td> " //Retorna a Data Inclusao	
			cBody	 += "           </tr> "
			cBody	 += "           <tr> "
			cBody	 += "            <td>Produto: </td> "
			cBody	 += "            <td><b>" + alltrim(SC1->C1_PRODUTO)  + "</b></td> " //Retorna a Data Inclusao	
			cBody	 += "            <td>Descricao: </td> "
			cBody	 += "            <td><b>" + alltrim(POSICIONE("SB1",1,xFilial("SB1")+SC1->C1_PRODUTO,"B1_DESC"))  + "</b></td> " //Retorna a Data Inclusao	
			cBody	 += "           </tr> "
			cBody	 += "           <tr> "
			cBody	 += "            <td>Quantidade: </td> "
			cBody	 += "            <td><b>" + cValtoChar(SC1->C1_QUANT) + "</b></td> " //Retorna a Data Inclusao	
			cBody	 += "            <td>Observacao: </td> "
			cBody	 += "            <td><b>" + alltrim(SC1->C1_OBS)  + "</b></td> " //Retorna a Data Inclusao	
			cBody	 += "           </tr> "
			SC1->(DbSkip())
		enddo
	endif


	cBody	 += "        </tbody> "
	cBody	 += "     </table> "
	cBody	 += "  </header> "
	cBody	 += " </div> "
	cBody	 += " </body> "
	cBody	 += " </html> "


	lPrimeiro := .T.
	for xCount := 1 to len (cEmails)
		if !lPrimeiro
			cCC += ';'
		endif
		cCC += cEmails[xCount] 
		lPrimeiro := .F.
	next xCount 

	u_sendMail(cCC,cBcc,cAssunto,cBody,cFile)

return
*/