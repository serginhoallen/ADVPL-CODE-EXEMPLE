#INCLUDE "APWEBSRV.CH"
#INCLUDE "TOPCONN.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "TBICONN.CH"
#INCLUDE "TBICODE.CH"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  WS_CONS_PROD บ Autor ณ Willian Wamser   บ Data ณ  16/03/21   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ WS criado para consultar informa็๕es do produto e retornar,บฑฑ
ฑฑบ O mesmo traz o local do produto e a quantidade de saldo atual.        บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Sigafat                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

WSSTRUCT stDados
	WSDATA aDados  as Array Of itensSB1  optional
EndWsStruct

WSSTRUCT itensSB1

	WSDATA Produto		as String	optional
	WSDATA DescProd     as String	optional
	WSDATA Local	    as String	optional
	WSDATA Armazem	    as String	optional
	WSDATA SldDisp		as FLOAT	optional
	WSDATA SldAtual		as FLOAT	optional
	WSDATA QtdPedi		as FLOAT	optional
	WSDATA QtdRese		as FLOAT	optional
	WSDATA QtdPrev		as FLOAT	optional


EndWsStruct

WSSERVICE WS_CONS_PROD Description "Servico responsavel por consultar os dados do produto e retornar."

	WSDATA xBarCode 		as String
	WSDATA aDados	        as stDados	OPTIONAL

	WSMETHOD CONSPRODUT	Description "Retorna a localizacao e estoque do produto repassado."

ENDWSSERVICE



/*******************************************************************************************************************
 *                                              Fun็๕es Auxiliares                                                 *
 *******************************************************************************************************************/

WSMETHOD CONSPRODUT WSRECEIVE xBarCode WSSEND aDados WSSERVICE WS_CONS_PROD
*************************************************************************************************************************************************************************
    Local lReturn:= .T.
    Local cBarCode:= ::xBarCode
    Local aRetorno:={}
	Local nCont:=1
        
    RPCSetType(3) 
    RpcSetEnv("01", "01")   

	If(!Empty(cBarCode).and. cBarCode<>"")
        DbSelectArea("SB1")
        DbSetOrder(1)
		If(DbSeek(xFilial("SB1")+cBarCode))
            
            aRetorno:=fConsDados(cBarCode,1)
             
			If(Len(aRetorno)>0)
                nCont := 1
			
                AAdd(::aDados:aDados, WSClassNew( "itensSB1" ) )
                //Alimentando campos de retorno do Ws
				
				::aDados:aDados[ nCont ]:Produto:= Alltrim(aRetorno[1])
				::aDados:aDados[ nCont ]:DescProd:= AllTrim(aRetorno[2])
				::aDados:aDados[ nCont ]:Local:= Alltrim(aRetorno[3])
				::aDados:aDados[ nCont ]:Armazem:=Alltrim(aRetorno[9])
				
				::aDados:aDados[ nCont ]:SldAtual:=aRetorno[5]
				::aDados:aDados[ nCont ]:QtdPedi:=aRetorno[6]
				::aDados:aDados[ nCont ]:QtdRese:=aRetorno[7]
				::aDados:aDados[ nCont ]:QtdPrev:=aRetorno[8]
				If(aRetorno[4]>0)
					::aDados:aDados[ nCont ]:SldDisp:=aRetorno[4]
				Else
					::aDados:aDados[ nCont ]:SldDisp:=0
				EndIf
			EndIf
			            
		Else
            DbSetOrder(15)
			If(DbSeek(xFilial("SB1")+cBarCode))

                aRetorno:=fConsDados(cBarCode,2)
				               
				If(Len(aRetorno)>0)
                    nCont := 1
                    
					 AAdd(::aDados:aDados, WSClassNew( "itensSB1" ) )
                    //Alimentando campos de retorno do Ws
			
                    ::aDados:aDados[ nCont ]:Produto:= Alltrim(aRetorno[1])
                    ::aDados:aDados[ nCont ]:DescProd:= AllTrim(aRetorno[2])
                    ::aDados:aDados[ nCont ]:Local:= Alltrim(aRetorno[3])
					::aDados:aDados[ nCont ]:Armazem:=Alltrim(aRetorno[9])
					
					::aDados:aDados[ nCont ]:SldAtual:=aRetorno[5]
					::aDados:aDados[ nCont ]:QtdPedi:=aRetorno[6]
					::aDados:aDados[ nCont ]:QtdRese:=aRetorno[7]
					::aDados:aDados[ nCont ]:QtdPrev:=aRetorno[8]
                    If(aRetorno[4]>0)
        	        	::aDados:aDados[ nCont ]:SldDisp:=aRetorno[4]
					Else
						::aDados:aDados[ nCont ]:SldDisp:=0
					EndIf

				EndIf

			Else
                lReturn:=.F.
                ::Retorno:="ERRO"
                Conout("ERRO: Produto nใo encontrado pelo c๓digo ou c๓digo EAN.")
                SetSoapFault("ATENวรO","Produto nใo encontrado pelo c๓digo ou c๓digo EAN.")
			EndIf
		EndIf
	Else
        lReturn:=.F.
        ::Retorno:="ERRO"
        Conout("ERRO")
        SetSoapFault("ATENวรO","C๓digo de barras vazio")
	EndIf

    RpcClearEnv()

Return lReturn

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  WS_CONS_PROD บ Autor ณ Willian Wamser   บ Data ณ  16/03/21   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Fun็ใo que consulta o local de estoque do produto.   	  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Sigafat                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fConsDados(cCodigo,cTipo)
    
	Local aDados:={}
	Local cQuery:=""

	If(cTipo=1)

		cQuery+=" SELECT
		cQuery+="     B1_COD, "
		cQuery+="     B1_DESC, "
		cQuery+="     B2_QATU - B2_RESERVA SLD_DISP,"
    	cQuery+="     B2_QATU SLD_ATUAL, "
    	cQuery+="     B2_QPEDVEN QTD_PD_VND, "
    	cQuery+="     B2_RESERVA RESERVA, "
    	cQuery+="     B2_SALPEDI QTD_ET_PRE, "
    	cQuery+="     B2_LOCAL ARMAZEM, "
    	cQuery+="     B1_LOCFIS LOCFIS "
		cQuery+=" FROM "+RetSqlName("SB2")+" B2 "
    	cQuery+="     INNER JOIN "+RetSqlName("SB1")+" B1 ON B1_COD = B2_COD "
    	cQuery+="     AND B2_LOCAL = B1_LOCPAD "
		cQuery+=" WHERE B1.D_E_L_E_T_<>'*' "
    	cQuery+="     AND B1_FILIAL = '"+xFilial("SB1")+"' "
    	cQuery+="     AND B2.D_E_L_E_T_<>'*' "
    	cQuery+="     AND B2_FILIAL = '"+xFilial("SB2")+"' "
    	cQuery+="     AND B1_COD = '"+cCodigo+"' "

	ElseIf(cTipo=2)

		cQuery+=" SELECT
		cQuery+="     B1_COD, "
		cQuery+="     B1_DESC, "
		cQuery+=" 	  B2_QATU - B2_RESERVA SLD_DISP,"
    	cQuery+="     B2_QATU SLD_ATUAL, "
    	cQuery+="     B2_QPEDVEN QTD_PD_VND, "
    	cQuery+="     B2_RESERVA RESERVA, "
    	cQuery+="     B2_SALPEDI QTD_ET_PRE, "
    	cQuery+="     B2_LOCAL ARMAZEM, "
    	cQuery+="     B1_LOCFIS LOCFIS "
		cQuery+=" FROM "+RetSqlName("SB2")+" B2 "
    	cQuery+="     INNER JOIN "+RetSqlName("SB1")+" B1 ON B1_COD = B2_COD "
    	cQuery+="     AND B2_LOCAL = B1_LOCPAD "
		cQuery+=" WHERE B1.D_E_L_E_T_<>'*' "
    	cQuery+="     AND B1_FILIAL = '"+xFilial("SB1")+"' "
    	cQuery+="     AND B2.D_E_L_E_T_<>'*' "
    	cQuery+="     AND B2_FILIAL = '"+xFilial("SB2")+"' "
    	cQuery+="     AND B1_YCODEAN = '"+cCodigo+"' "

	EndIf

	If Select("QRYSB1WS") <> 0
		QRYSB1WS->(dbCloseArea())
	End

	cQuery := ChangeQuery(cQuery)
	TCQUERY cQuery NEW ALIAS "QRYSB1WS"

	If (QRYSB1WS->(!Eof()))

		AAdd(aDados,AllTrim(QRYSB1WS->B1_COD))
		AAdd(aDados,AllTrim(QRYSB1WS->B1_DESC))
		AAdd(aDados,AllTrim(QRYSB1WS->LOCFIS))
		AAdd(aDados,QRYSB1WS->SLD_DISP)
		AAdd(aDados,QRYSB1WS->SLD_ATUAL)
		AAdd(aDados,QRYSB1WS->QTD_PD_VND)
		AAdd(aDados,QRYSB1WS->RESERVA)
		AAdd(aDados,QRYSB1WS->QTD_ET_PRE)
		AAdd(aDados,QRYSB1WS->ARMAZEM)
		
	EndIf

Return aDados
