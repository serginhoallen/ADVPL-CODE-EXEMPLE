#Include "Protheus.ch"
#INCLUDE "APWebSrv.ch"

User Function DummyF03()
Return
/*/{Protheus.doc} WebService W0100501
    Gravação do cadastro de titulos a receber
    @type  Function
    @author Gianluca Moreira
    @since 15/12/2020
    @History 12/11/2021 - AJUSTES - Tiago Dantas da Cruz
/*/
WSStruct Entrada3
    WSData OPCAO      As String
    WSData EMPRESA    As String Optional
    WSData Cabecalho  As PVSC5
    WSData Itens      As Array Of PVSC6
EndWSStruct

WSStruct Retorno3
    WSData cRetorno   As String 
EndWSStruct

WSStruct PVSC5
    WSData C5_FILIAL  As String
    WSData C5_NUM     As String
    WSData C5_TIPO    As String 
    WSData C5_CLIENTE As String 
    WSData C5_LOJACLI As String 
    WSData C5_TIPOCLI As String 
    WSData C5_CONDPAG As String
    WSData C5_NATUREZ As String
	WSData C5_MENNOTA As String Optional
	WSData C5_DESC1   As Float Optional
    WSData C5_DESCONT As Float Optional
	WSData CAMPOS     As Array Of PEDVENCB OPTIONAL
EndWSStruct

WSStruct PVSC6
    WSData C6_ITEM    As String Optional //Usado somente na alteração
    WSData C6_PRODUTO As String
    WSData C6_QTDVEN  As Float 
    WSData C6_PRCVEN  As Float
    WSData C6_DESCONT As Float Optional
    WSData C6_VALDESC As Float Optional
    WSData C6_TES     As String
	WSData CAMPO     As Array Of PEDVENIT OPTIONAL
EndWSStruct

WSStruct PEDVENCB
    WSData CAMPO  As String 
    WSData VALOR  As String
EndWSStruct

WSStruct PEDVENIT
    WSData CAMPO  As String 
    WSData VALOR  As String
EndWSStruct
WSService W0100301 Description "Importação de Pedido de Vendas"
    WSData WPEDVEND  As Entrada3
    WSData WRETORNO  As Retorno3

    WSMethod GRVPEDVEN Description "Importação de Pedido de Vendas"

EndWSService

WSMethod GRVPEDVEN WSReceive WPEDVEND WSSend WRETORNO WSService W0100301
	Begin WSMethod
		WRETORNO:cRetorno := U_F0100301(::WPEDVEND)
	End WSMethod
Return .T.
