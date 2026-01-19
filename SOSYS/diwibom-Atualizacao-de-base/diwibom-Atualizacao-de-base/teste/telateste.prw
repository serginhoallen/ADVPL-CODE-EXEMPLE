#INCLUDE "TOTVS.CH"
#INCLUDE "FWMVCDEF.CH"
#INCLUDE "TOPCONN.CH"

User Function MFAT024()
	Local aArea        := GetArea()
	Local oBrowse
	Local cFunBkp     := FunName()
	Local cArquivo    := "\teste"+GetDBExtension()
	Local cArqs       := ""
	Local cEmis       := ""
	Local cQuery      := ""
	Local TRB         := ""
	Local aStrut      := {}
	Local aBrowse     := {}
	Local aIndex      := {}
	Private aRotina    := {}
	Private cAliasTmp := "CADTMP"


	cQuery += "SELECT C5_NUM,C5_EMISSAO,C5_CLIENTE,C5_NOTA,C5_B2BPDID,C5_B2BSTAT,C5_B2BLCOK,C5_B2BSEP,C5_B2BFAT,C5_B2BNFOK,C5_B2BENT1,C5_B2BENT2,C5_CONDPAG,C5_CPAGB2B"
	cQuery += " FROM SC5010"
	cQuery += " WHERE C5_EMISSAO > '20240101'"
	DbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"TRB",.T.,.T.) //entra na query

	TRB->(DbGoTop())
	If TRB->(!Eof())
		//Criando a estrutura que terá na tabela
		aAdd(aStrut, {"TR_NUM"   , "C", 06, 0} )
		aAdd(aStrut, {"TR_CLI", "C", 50, 0} )
		aAdd(aStrut, {"TR_B2B", "C", 10, 2} )
		aAdd(aStrut, {"TR_EMI", "D", 08, 0} )


		//Se o arquivo dbf / ctree existir, usa ele
		If Select(cAliasTmp) == 0
			If File(cArquivo)
				DbUseArea(.T., "DBFCDX", cArquivo, cAliasTmp, .T., .F.)

				//Senão, cria uma temporária
			Else
				//Criando a temporária
				cArqs := CriaTrab( aStrut, .T. )
				DbUseArea(.T., "DBFCDX", cArqs, cAliasTmp, .T., .F.)

				//		MsgInfo("Arquivo criado '"+cArqs+GetDBExtension()+"'", "Atenção")
			EndIf
		EndIf
		oMarkBrowse := FWMarkBrowse():New()
		//oMarkBrowse:AllMark()


		aRotina := MenuDef()
		oBrowse := FWMBrowse():New()
		oBrowse :FWMarkBrowse():New()
		oBrowse :AllMark()
		oBrowse:SetAlias('TRB')
		oBrowse:SetDescription("Pedidos do Tracking B2B")


		aAdd(aBrowse, {"Pedido" ,"TRB->C5_NUM"    , "C", 06, 0, "@!"} )
		aAdd(aBrowse, {"Cliente","TRB->C5_CLIENTE", "C", 50, 0, "@!"} )
		aAdd(aBrowse, {"Status" ,"TRB->C5_B2BSTAT", "C", 10, 2, "@!"} )
		aAdd(aBrowse, {"Emissao","TRB->C5_EMISSAO", "D", 08, 0, "@!"} )

		aAdd(aIndex, "TRB->C5_NUM" )

		SetFunName("MFAT024")



		oBrowse:AddLegend( "TRB->C5_B2BSTAT == 'MAP'", "GREEN" ,  "MAP - Limite de Crédito Aprovado" )
		oBrowse:AddLegend( "TRB->C5_B2BSTAT == 'WMS'", "ORANGE", "WMS - Em Separação" )
		oBrowse:AddLegend( "TRB->C5_B2BSTAT == 'NFS'", "YELLOW", "NFS - Nf Emitida" )
		oBrowse:AddLegend( "TRB->C5_B2BSTAT == 'FAT'", "BLUE"  ,   "FAT - Pedido Faturado" )
		oBrowse:AddLegend( "TRB->C5_B2BSTAT == 'ETR'", "GRAY"  ,   "ETR - Pedido Entregue" )
		oBrowse:AddLegend( "TRB->C5_B2BSTAT == 'ENT'", "RED"   ,    "ENT - Entrega Concluída" )
		oBrowse:AddLegend( "TRB->C5_B2BSTAT == 'CAN'", "BLACK" ,  "CAN - Pedido Cancelado" )


		//Criando o browse da temporária

		oBrowse:SetQueryIndex(aIndex)
		oBrowse:SetMenuDef('MFAT024')
		oBrowse:SetTemporary(.T.)
		oBrowse:SetFields(aBrowse)
		oBrowse:AfterExecute("Visualizar",1,1)
		oBrowse:DisableDetails()
		oBrowse:SetMenuDef('MFAT024')

		oBrowse:Activate()

		SetFunName(cFunBkp)
		RestArea(TRB)
	endif
Return Nil

Static Function MenuDef()
	Local aRotina := {}

	//Adicionando opcoes do menu
	aAdd(aRotina, {"Pesquisar", "AXPESQUI", 0, 1})
	aAdd(aRotina, {"Visualizar", "AXVISUAL", 0, 2})
	aAdd(aRotina, {"Tracking", alert("AXINCLUI"), 0, 3})
	aAdd(aRotina, {"Alterar", "AXALTERA", 0, 4})
	aAdd(aRotina, {"Excluir", "AXDELETA", 0, 5})

Return aRotina



