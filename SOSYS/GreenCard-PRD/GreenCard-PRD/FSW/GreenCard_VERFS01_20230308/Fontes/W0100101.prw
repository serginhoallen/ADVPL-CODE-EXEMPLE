#Include "Protheus.ch"
#INCLUDE "APWebSrv.ch"

User Function DummyF01()
Return

/*/{Protheus.doc} WEBService W0100101
    Gravação do cadastro de clientes
    @type  Function
    @author Gianluca Moreira
    @since 03/12/2020
    @History 09/11/2021 - AJUSTES - Tiago Dantas da Cruz
	/*/
WSStruct CLIENTES
    WSData EMPRESA    As String	
    WSData OPCAO      As String
    WSData A1_FILIAL  As String 
    WSData A1_COD     As String
    WSData A1_LOJA    As String
    WSData A1_NOME    As String
    WSData A1_NREDUZ  As String    
    WSData A1_END     As String        
    WSData A1_BAIRRO  As String
    WSData A1_TIPO    As String
    WSData A1_EST     As String
    WSData A1_COD_MUN As String
    WSData A1_MUN     As String
    WSData A1_CEP     As String
    WSData A1_INSCRM  As String
    WSData A1_INSCR   As String
    WSData A1_CGC     As String
    WSData A1_PAIS    As String
    WSData A1_CODPAIS As String
    WSData A1_EMAIL   As String
    WSData A1_DDD     As String
    WSData A1_TEL     As String
    WSData A1_PESSOA  As String
    WSData A1_VEND    As String    
    WSData A1_MSBLQL  As String	
    WSData CAMPOS     As Array Of CLIENTE OPTIONAL
EndWSStruct


WSStruct CLIENTE
    WSData CAMPO  As String 
    WSData VALOR  As String
EndWSStruct

WSStruct Retorno
    WSData cRetorno   As String 
EndWSStruct

WSService W0100101 Description "Importação de Cadastro de Clientes"
    
	WSData WCLIENTES As CLIENTES
    WSData WRETORNO  As Retorno

    WSMethod GRVCADCLI Description "Importação de Cadastro de Clientes"

EndWSService

WSMethod GRVCADCLI WSReceive WCLIENTES WSSend WRETORNO WSService W0100101
	Begin WSMethod
		WRETORNO:cRetorno := U_F0100101(::WCLIENTES)
	End WSMethod
Return .T. 
