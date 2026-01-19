#include "rwmake.ch"


User Function M460FIL()

	_cRet := ""

	If AllTrim(FunName()) == "DV_MATA460A" //20190418

		_cQuery := " SELECT DISTINCT C9_PEDIDO "
		_cQuery += " FROM "+RetSqlName("SC9")+" "
		_cQuery += " WHERE C9_FILIAL='"+xFilial("SC9")+"' "
		_cQuery += " AND C9_NFISCAL ='"+Space(Len(SC9->C9_NFISCAL))+"' "
		_cQuery += " AND C9_BLCRED  <> '10'  "
		_cQuery += " AND C9_BLEST   <> '10'  "
		//20151001 - criado parametro para poder desativar este controle. 
		//Em algumas situações ao longo do ano, os pedidos são
		// digitados por outro usuário.
		If GetMV("DW_USRFAT") == .T.
			_cQuery += " AND C9_USRIMP = '"+__CUSERID+"' "
		Endif

		_cQuery += " AND C9_PEDIDO BETWEEN '"+mv_par05+"' and '"+mv_par06+"' "
		_cQuery += " AND C9_DATALIB BETWEEN '"+DTOS(mv_par11)+"' and '"+DTOS(mv_par12)+"' "
		_cQuery += " AND C9_CLIENTE BETWEEN '"+mv_par07+"' and '"+mv_par08+"' "
		_cQuery += " AND C9_LOJA BETWEEN '"+mv_par09+"' and '"+mv_par10+"' "
		_cQuery += " AND "+RetSqlName("SC9")+".D_E_L_E_T_ = ' ' "

		dbUseArea(.T., "TOPCONN", TCGenQry(,,_cQuery), '_SC9', .F., .T.)

		While _SC9->(!Eof())

			_cRet += _SC9->C9_PEDIDO+"/"


			_SC9->(DbSkip())

		Enddo



		_SC9->(DbCloseArea())

		_cRet := 'SC9->C9_PEDIDO $ "'+ _cRet +'" '

	EndIf

Return(_cRet)

