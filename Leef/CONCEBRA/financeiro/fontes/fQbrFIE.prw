/*__________________________________________________________________________
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦Funçào    ¦ fQbrFIE  ¦ Autor ¦ Joao Elso      ¦ Data ¦ 2019/06/27	  ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦Descriçào ¦Fonte para excluir manualmente a relacionamento entre pedido¦¦¦
¦¦¦de compras e PA (tabela FIE)											  ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦ Uso      ¦Concebra                                                    ¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
*/

#INCLUDE "TOPCONN.CH"
#INCLUDE "totvs.ch"
#INCLUDE "protheus.ch"

User Function fQbrFIE()
	local gwSE2RecNo := ""
	local lGrvFie := getmv("MV_XGRVFIE")
	local gwUsrQbr := getmv("MV_XUSRQBR",,"")//Parametro com usuarios com permissao para quebra vinculo
	local gwUser := RetCodUsr()
	local lRet := .T.

	if !lGrvFie
		//AVISO( <cTítulo>, <cTexto>, <aBotões>, <nTamanho> )
		AVISO( "Rotina Desabilitada(fQbrFIE)", "Rotina desabilitada por favor verificar parametro MV_XGRVFIE.", {"Ok"}, 2 )      
		return
	endif

	if !Empty(SE2->E2_BAIXA) .and. SE2->E2_SALDO <> SE2->E2_VALOR
		MsgStop("Titulo ja baixado, por favor verifique o saldo esta diferente do valor e se possui data de baixa.","Erro ja baixado (fQbrFIE)")
		return
	elseif !SE2->E2_TIPO = 'PA' 
		MsgStop("Titulo nao e do tipo PA por favor verifique o tipo do titulo","Tipo do Titulo (fQbrFIE)")
		return
	else
		gwSE2RecNo := SE2->(RecNo())
	endif

	if !(gwUser $ gwUsrQbr)
		AVISO( "Usuario sem permissao(fQbrFIE)", "Usuario nao possui permissao para quebrar vinculo da PA.", {"Ok"}, 2 )
		return
	endif

	Begin Transaction

		lRet := u_fGrvFIE(gwSE2RecNo,2) //Excluir vinculo
	
		if lRet
			SE2->(Reclock("SE2",.F.))
			SE2->E2_XPEDIDO := ''
			SE2->E2_XPCFIL := ''
			SE2->(MsUnlock())
		else 
			MsgAlert( "Nao foi possivel quebrar vinculo da PA com o Pedido de Compras.", "Quebra de Vinculo Nao Realizado(fQbrFIE)" )
			DisarmTransaction()
			return
		endif

	End Transaction
	
	AVISO( "Executado com sucesso(fQbrFIE)", "Vinculo excluido com sucesso!", {"Ok"}, 2 )
	
return