/*
*/
#INCLUDE "protheus.ch"
#INCLUDE "TOPCONN.CH"
user function CRIASXE(_cTab,_cCampo)

	local aArea     := getArea()
	Local cAlias_   //paramixb[1]//cAlias - Nome da tabela;
	local cCpoSx8   //paramixb[2]//cCpoSX8 - Nome do campo que será utilizado para verificar o próximo sequencial;
		//local cAlias_Sx8:= paramixb[3] //cAliasSX8 - Filial e nome da tabela na base de dados que será utilizada para verificar o sequencial;
		//local nOrdSX8   := paramixb[4]//nOrdSX8 - Índice de pesquisa a ser usada na tabela.
	//local aTabelas  := {}         //Tabelas que irão permitir a execução do P.E
	local cTabela   := ""         //Alias corrente que irá permitir a execução do P.E.
	//local nCount    := 0
	local cQuery    := " "         //Na query eu vejo o ultimo número que tá no banco.
	local cProxNum  := Nil        //Retorno da função.
	Local cMax:= ' '
	Local cMin:= ' '
	Local nTam:=0
	Local _cFilCampo:=' '
	If TYPE ("paramixb")=='A'
		cAlias_:= paramixb[1]
		cCpoSx8   := paramixb[2]
	Else
		cAlias_:=_cTab
		cCpoSx8:=_cCampo
	EndIf
	//conout("[u_CRIASXE] 01 - Entrou no ponto de entrada CRIASXE / Se nao tiver log entre mensagem 01 e 02, nao foi feito nada aqui!")
	DbSelectArea("ZZ1")
	DbSetOrder(1)
	If TYPE ("cCpoSx8")='U'
		If DbSeek(xFilial("ZZ1")+cAlias_)
			_cFilCampo:=  SubStr(cCpoSx8, 1, AT( '_', cCpoSx8 ))  + 'FILIAL'
			While !ZZ1->(EoF()) .AND. ZZ1->ZZ1_FILIAL==xFilial("ZZ1").AND.ZZ1->ZZ1_TABELA==cAlias_.AND.Alltrim(ZZ1->ZZ1_CAMPO)==AllTrim(cCpoSx8)
				//Definindo as tabelas que irão executar o P.E / Caso precise executar em mais alguma só adicionar no array e pronto..
				cTabela:=cAlias_
				cMax:=ZZ1->ZZ1_VLMAX
				cMin:=  ZZ1->ZZ1_VLMIN
				nTam:=  ZZ1->ZZ1_TAMANH
				ZZ1->(dbSkip())
			EnddO
			//Se a tabela corrente estiver na coleção de tabelas E as variáveis dos parâmetros não estiverem com problema.
			if( !empty(cTabela) .AND.  ! ( empty(cAlias_) .AND. empty(cCpoSx8) ) )
				//conout("[u_CRIASXE] ->  Antes de criar consulta para pegar ultimo numero do campo "+cCpoSx8 )
				cQuery := " SELECT MAX("+ cCpoSx8+ ") AS ULTIMO_NUM FROM "+ RetSqlName(cAlias_) +" AS TMP "
				cQuery += " WHERE TMP.D_E_L_E_T_ = ''  "
				cQuery += " AND  "  + cCpoSx8 + ">='" + RTRIM(cMin) +"'"
				cQuery += " AND  "  + cCpoSx8 + "<='" + RTRIM(cMax) +"'"
				cQuery += " AND " + _cFilCampo + "='" +xFilial(cAlias_)  +"'"
				cQuery += " AND LEN(" + cCpoSx8 + ")="+ CValtoChar(nTam)
				cQuery := changeQuery(cQuery)
				TcQuery cQuery New Alias 'TMP_QRY'
				//conout("[u_CRIASXE] ->  Depois de criar consulta para pegar ultimo número do campo "+cCpoSx8 )
				//Caso a query retorne ultimo número
				if( !TMP_QRY->(eof() ) )
					cProxNum := soma1(RTRIM(TMP_QRY->ULTIMO_NUM)) //pego ultimo código e somo 1
					//conout("[u_CRIASXE] ->  Proximo numero do campo  "+cCpoSx8+" sera "+cProxNum )
				else
					cProxNum:=nil
					//conout("[u_CRIASXE] ->  A query veio vazia ou ocorreu algum problema, nao conseguiu incrementar o proximo numero do campo"+cCpoSx8 )
				endif
				TMP_QRY->( dbCloseArea() )
			endif
			//conout("[u_CRIASXE] 02 - Encerrou taferas no ponto de entrada CRIASXE")
		Endif
	Else
		cProxNum:=nil
	EndIf
	restArea( aArea )

return cProxNum
