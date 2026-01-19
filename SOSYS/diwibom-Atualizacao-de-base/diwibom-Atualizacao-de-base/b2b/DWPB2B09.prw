#INCLUDE "Protheus.ch"
#INCLUDE "TOTVS.CH"
#INCLUDE "TOPCONN.CH"
#INCLUDE "TBICONN.CH"
#INCLUDE "RESTFUL.ch"
#INCLUDE "XMLXFUN.CH"


#DEFINE _sEnter  CHR(13)+CHR(10)

/*--------------------------------------------------------------------------------------------------*
| Func:  DWPB2B09()                                                      							|
| Autor: Valmor Marchi                                              								|
| Data:  18/08/2020                                                   								|
| Desc:  Rotina de Cancelamento de Pedidos do B2B da Unilever (Infracommerce)				        |
|																									|
| Alterações .:  /                                                            						|
*--------------------------------------------------------------------------------------------------*/

User Function DWPB2B09(_sCodCli, _sLojaCli,_sNumPed,_sStatus,_lJOB)
	Local _sQuery := ""
	Local _sMsg := ""
	Local _sInfMot := ""
	Local _sUsuario := ""
	Local _lMenu := .F.

	Default _sCodCli  := ""
	Default _sLojaCli := ""
	Default _sNumPed  := ""
	Default _sStatus  := ""
	Default _lJOB := .F.

	
	If Select("SX2") <> 0 .And. !_lJOB
		_lMenu := .t.
	Endif

	If !_lMenu
		RPCSetType(3)
		PREPARE ENVIRONMENT EMPRESA '01' FILIAL "00" MODULO "SIGAFAT"
	EndIf
	
	
	If _lMenu
		_sCodCli := SC5->C5_CLIENTE //'020523'
		_sLojaCli := SC5->C5_LOJACLI //'01'
		_sStatus := 'CAN'
		_sNumPed := SC5->C5_NUM //'99DSTM'
	EndIf
	
	
	_sQuery := " SELECT *                            " + CRLF
	_sQuery += "   FROM SC5010 SC5    				 " + CRLF
	_sQuery += "  WHERE D_E_L_E_T_ = ''      		 " + CRLF
	_sQuery += "    AND C5_CLIENTE = '"+_sCodCli+"'  " + CRLF
	_sQuery += "    AND C5_LOJACLI = '"+_sLojaCli+"' " + CRLF
	//_sQuery += "    AND C5_B2BPAY <> 'AP'       	 " + CRLF //Pedidos com pagamento confirmado não serão encerrados
	_sQuery += "    AND C5_B2BPDID <> ''       	     " + CRLF // Somente pedidos vindos do B2B
	_sQuery += "    AND C5_NUM = '"+_sNumPed+"'      " + CRLF 
	DbUseArea(.t.,'TOPCONN',TcGenQry(,,_sQuery), "_SC5",.F.,.F.)
	
	if Empty(_SC5->C5_NUM) .Or. (Alltrim(_SC5->C5_B2BPAY) == 'AP' .And. Alltrim(_SC5->C5_B2BLCOK) == 'N') .Or. (Alltrim(_SC5->C5_B2BSTAT) $ "NFS|FAT|ETR|ENT")
		//MsgAlert("Pedido não é válido para ser cancelado. Nada será feito.")
		//Return
		_sMsg := "Pedido possui pagamento aprovado ou já foi faturado. Deseja cancelar o pedido no B2B mesmo assim? "
	else

		_sMsg := "Deseja cancelar o pedido no B2B? "
	EndIf

	If _lMenu	
		If !MSGYESNO( _sMsg, "Cancelar Pedido B2B" )
			MsgAlert("Processo Abortado pelo usuário.")
			_SC5->(DbCloseArea())
			Return
		Else
			_sUsuario := UsrRetname(RetCodUsr())
			While Empty(Alltrim(_sInfMot))
				_sInfMot := Alltrim( U__Get("Informe o motivo", ;
				"C", ;
				200, ;
				"", ;
				"", ;
				SPACE(200),;
				"Cancelamento de Pedido B2B"))
				
				If Empty(Alltrim(_sInfMot))
					If MSGYESNO("É obrigatório informar o motivo do cancelamento. Deseja abortar o processo?")
						Exit
					EndIf
				Else
					_sInfMot := "CP - "+_sInfMot
				EndIf
			EndDo
		EndIf
	Else
		_sInfMot := "Pedido Cancelado via Plataforma B2B"
		_sUsuario := "B2B"
	EndIf

	While !_SC5->(EOF())
		DbSelectArea('SC9')
		SC9->(DbSetOrder(1)) //C9_FILIAL + C9_PEDIDO + C9_ITEM
		SC9->(DbGoTop())

		DbSelectArea("SC6")
		DbSetorder(1)
		DbSeek(xFilial("SC6")+_SC5->C5_NUM)
		While !SC6->(EOF()) .And. SC6->C6_FILIAL == _SC5->C5_FILIAL .And. SC6->C6_NUM == _SC5->C5_NUM
			
			//Posiciona na liberação do item do pedido e estorna a liberação
			SC9->(DbSeek(xFilial("SC9")+SC6->C6_NUM+SC6->C6_ITEM))
            While  (!SC9->(Eof())) .AND. SC9->(C9_FILIAL+C9_PEDIDO+C9_ITEM) == xFilial('SC9')+SC6->(C6_NUM+C6_ITEM)
                SC9->(a460Estorna(.T.))
                SC9->(DbSkip())
            EndDo
			
			Reclock("SC6",.F.)
				SC6->C6_BLQ := "R"
			MsUnlock()
			
			MaResDoFat() //Elimina Residuo
			
			SC6->(DbSkip())
		End
		SC6->(DbCloseArea())
		SC9->(DbCloseArea())

		DbSelectArea("SC5")
		DbGoTo(_SC5->R_E_C_N_O_)
		
		Reclock("SC5",.F.)
			SC5->C5_NOTA := "XXXXXXXXX" 
			SC5->C5_B2BSTAT := _sStatus
			SC5->C5_B2BPAY  := "RP"
			SC5->C5_MOTCAN  := _sInfMot
			SC5->C5_USRCAN  := Alltrim(_sUsuario) 
		MsUnlock()

		//Chama rotina de Tracking
		U_DWPB2B08(SC5->C5_NUM)

		_SC5->(DbSkip())

	End
	_SC5->(DbCloseArea())
	
	MsgAlert("Pedido Cancelado no B2B.", "Pedido Cancelado")
	
	If !_lMenu
		RESET ENVIRONMENT
	Endif

Return
