#Include "Protheus.ch"
#INCLUDE "APWebSrv.ch"

User Function DummyF02()
Return
/*/{Protheus.doc} WebService W0100201
    Gravação do cadastro de Fornecedores
    @type  Function
    @author Gianluca Moreira
    @since 04/12/2020
    @History 09/11/2021 - AJUSTES - Tiago Dantas da Cruz
	/*/
WSStruct Entrada2
	WSData EMPRESA    As String	
    WSData OPCAO      As String
    WSData A2_FILIAL  As String
    WSData A2_COD     As String
    WSData A2_LOJA    As String
    WSData A2_NOME    As String
    WSData A2_NREDUZ  As String
    WSData A2_END     As String
    WSData A2_NR_END  As String
    WSData A2_BAIRRO  As String
    WSData A2_EST     As String
    WSData A2_ESTADO  As String
    WSData A2_COD_MUN As String
    WSData A2_MUN     As String
    WSData A2_CEP     As String
    WSData A2_TIPO    As String
    WSData A2_PFISICA As String
    WSData A2_CGC     As String
    WSData A2_DDI     As String
    WSData A2_DDD     As String
    WSData A2_TEL     As String
    WSData A2_INSCR   As String
    WSData A2_INSCRM  As String
    WSData A2_CONTATO As String
    WSData A2_BANCO   As String
    WSData A2_AGENCIA As String
    WSData A2_NUMCON  As String
    WSData A2_NATUREZ As String
    WSData A2_COND    As String
    WSData A2_CONTA   As String
    WSData A2_PAIS    As String
    WSData A2_EMAIL   As String
    WSData A2_TPESSOA As String
    WSData A2_TIPCTA  As String
    WSData A2_TPJ     As String
    WSData A2_DVAGE   As String
    WSData A2_DVCTA   As String
    WSData A2_COMPLEM As String
    WSData A2_RECINSS As String
    WSData A2_CALCIRF As String
    WSData A2_SIMPNAC As String
    WSData A2_RECPIS  As String
    WSData A2_RECCOFI As String
    WSData A2_RECCSLL As String
    WSData A2_RECISS  As String
    WSData A2_MSBLQL  As String
    WSData A2_TIPORUR As String
    WSData A2_MINIRF  As String
    WSData A2_CODPAIS As String
	WSData CAMPOS     As Array Of FORNEC OPTIONAL
EndWSStruct

WSStruct FORNEC
    WSData CAMPO  As String 
    WSData VALOR  As String
EndWSStruct

WSStruct Retorno2
    WSData cRetorno   As String 
EndWSStruct

WSService W0100201 Description "Importação de Cadastro de Fornecedores"
    WSData WFORNECED As Entrada2
    WSData WRETORNO  As Retorno2

    WSMethod GRVCADFOR Description "Importação de Cadastro de Fornecedores"

EndWSService

WSMethod GRVCADFOR WSReceive WFORNECED WSSend WRETORNO WSService W0100201
	Begin WSMethod
		WRETORNO:cRetorno := U_F0100201(::WFORNECED)
	End WSMethod
Return .T. 
