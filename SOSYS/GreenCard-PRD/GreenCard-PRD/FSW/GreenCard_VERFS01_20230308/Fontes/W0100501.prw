#Include "Protheus.ch"
#INCLUDE "APWebSrv.ch"

User Function DummyF05()
Return
/*/{Protheus.doc} WebService W0100501
    Gravação do cadastro de titulos a receber
    @type  Function
    @author Gianluca Moreira
    @since 21/12/2020
    @History 11/11/2021 - AJUSTES - Tiago Dantas da Cruz
/*/
WSStruct W01005ENT
    WSData OPCAO      As String
    WSData EMPRESA    As String
    WSData CPO        As SE1CAMPOS
EndWSStruct

WSStruct SE1CAMPOS
    WSData E1_FILIAL  As String
    WSData E1_PREFIXO As String
    WSData E1_NUM     As String
    WSData E1_PARCELA As String
    WSData E1_TIPO    As String
    WSData E1_NATUREZ As String
    WSData E1_CLIENTE As String
    WSData E1_LOJA    As String
    WSData E1_EMISSAO As String
    WSData E1_VENCTO  As String
    WSData E1_VENCREA As String
    WSData E1_VALOR   As Float
    WSData CBCOAUTO   As String Optional
    WSData CAGEAUTO   As String Optional
    WSData CCTAAUTO   As String Optional
	WSData CAMPOS     As Array Of TITULOR OPTIONAL
    WSData CONSULTA   As String Optional
EndWSStruct

WSStruct W01005RET
    WSData cRetorno   As String 
EndWSStruct

WSStruct FiltroSE1
    WSData EMPRESA    As String
    WSData E1_FILIAL  As String
    WSData E1_PREFIXO As String Optional
    WSData E1_NUM     As String Optional
    WSData E1_PARCELA As String Optional
    WSData E1_TIPO    As String Optional
    WSData E1_CLIENTE As String Optional
    WSData E1_LOJA    As String Optional
    WSData EMISSAOINI As String Optional
    WSData EMISSAOFIM As String Optional
    WSData CAMPOS     As Array Of TITULOCR OPTIONAL
EndWSStruct

WSStruct RetConsSE1
    WsData Titulos    As Array Of SE1CAMPOS Optional
    WSData cRetorno   As String
EndWSStruct

WSStruct TITULOR
    WSData CAMPO  As String 
    WSData VALOR  As String
EndWSStruct

WSStruct TITULOCR
    WSData CAMPO  As String 
EndWSStruct

WSService W0100501 Description "WebService de Títulos a Receber"
    WSData WTITAREC  As W01005ENT
    WSData WRETORNO  As W01005RET
    WSData WFILTRO   As FiltroSE1
    WSData WCONSULT  As RetConsSE1

    WSMethod GRVTITREC Description "Importação de Títulos a Receber"
    WSMethod CONTITREC Description "Consulta Títulos a Receber"

EndWSService

WSMethod GRVTITREC WSReceive WTITAREC WSSend WRETORNO WSService W0100501
	Begin WSMethod
		WRETORNO:cRetorno := U_F0100501(::WTITAREC)
	End WSMethod
Return .T. 

WSMethod CONTITREC WSReceive WFILTRO WSSend WCONSULT WSService W0100501
	Begin WSMethod
		U_F0100502(::WFILTRO, ::WCONSULT)
	End WSMethod
Return .T. 
