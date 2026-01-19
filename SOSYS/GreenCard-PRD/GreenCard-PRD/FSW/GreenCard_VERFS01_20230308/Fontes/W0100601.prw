#Include "Protheus.ch"
#INCLUDE "APWebSrv.ch"

User Function DummyF06()
Return
/*/{Protheus.doc} WebService W0100601
    Gravação do cadastro de titulos a pagar
    @type  Function
    @author Gianluca Moreira
    @since 21/12/2020
    @History 11/11/2021 - AJUSTES - Tiago Dantas da Cruz
/*/
WSStruct W01006ENT
    WSData OPCAO      As String
    WSData EMPRESA    As String
    WSData CPO        As SE2CAMPOS
EndWSStruct

WSStruct SE2CAMPOS
    WSData E2_FILIAL  As String 
    WSData E2_PREFIXO As String
    WSData E2_NUM     As String
    WSData E2_PARCELA As String
    WSData E2_TIPO    As String
    WSData E2_NATUREZ As String
    WSData E2_FORNECE As String
    WSData E2_LOJA    As String
    WSData E2_EMISSAO As String
    WSData E2_VENCTO  As String
    WSData E2_VENCREA As String
    WSData E2_VALOR   As Float
    WSData AUTBANCO   As String Optional
    WSData AUTAGENCIA As String Optional
    WSData AUTCONTA   As String Optional
	WSData CAMPOS     As Array Of TITULOP OPTIONAL
    WSData CONSULTA   As String Optional
EndWSStruct

WSStruct W01006RET
    WSData cRetorno   As String 
EndWSStruct

WSStruct FiltroSE2
    WSData EMPRESA    As String
    WSData E2_FILIAL  As String
    WSData E2_PREFIXO As String Optional
    WSData E2_NUM     As String Optional
    WSData E2_PARCELA As String Optional
    WSData E2_TIPO    As String Optional
    WSData E2_FORNECE As String Optional
    WSData E2_LOJA    As String Optional
    WSData EMISSAOINI As String Optional
    WSData EMISSAOFIM As String Optional
    WSData CAMPOS     As Array Of TITULOCP OPTIONAL    
EndWSStruct

WSStruct RetConsSE2
    WsData Titulos    As Array Of SE2CAMPOS Optional
    WSData cRetorno   As String
EndWSStruct

WSStruct TITULOP
    WSData CAMPO  As String 
    WSData VALOR  As String
EndWSStruct

WSStruct TITULOCP
    WSData CAMPO  As String 
EndWSStruct

WSService W0100601 Description "WebService de Títulos a Pagar"
    WSData WTITAPAG  As W01006ENT
    WSData WRETORNO  As W01006RET
    WSData WFILTRO   As FiltroSE2
    WSData WCONSULT  As RetConsSE2

    WSMethod GRVTITPAG Description "Importação de Títulos a Pagar"
    WSMethod CONTITPAG Description "Consulta Títulos a Pagar"

EndWSService

WSMethod GRVTITPAG WSReceive WTITAPAG WSSend WRETORNO WSService W0100601
	Begin WSMethod
		WRETORNO:cRetorno := U_F0100601(::WTITAPAG)
	End WSMethod
Return .T. 

WSMethod CONTITPAG WSReceive WFILTRO WSSend WCONSULT WSService W0100601
	Begin WSMethod
		U_F0100602(::WFILTRO, ::WCONSULT)
	End WSMethod
Return .T. 
