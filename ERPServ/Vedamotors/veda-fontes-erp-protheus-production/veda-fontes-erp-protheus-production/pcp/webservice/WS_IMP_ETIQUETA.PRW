#INCLUDE "APWEBSRV.CH"
#INCLUDE "TOPCONN.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "TBICONN.CH"
#INCLUDE "TBICODE.CH"

WSSERVICE WS_IMP_ETIQUETA Description "Servico responsavel por receber os códigos de barras repassado pelo app."

    WSDATA xBarCode 		as String
    WSDATA xEtiqueta 		as String
    WSDATA xNumImpres 		as String

    WSDATA Retorno as String  

	WSMETHOD IMPETIQUET	Description "Imprime a etiqueta do produto repassado."

ENDWSSERVICE


/*******************************************************************************************************************
 *                                              Funções Auxiliares                                                 *
 *******************************************************************************************************************/

WSMETHOD IMPETIQUET WSRECEIVE xBarCode,xEtiqueta,xNumImpres  WSSEND Retorno WSSERVICE WS_IMP_ETIQUETA
*************************************************************************************************************************************************************************
    Local lReturn:= .T.
    Local cBarCode:= ::xBarCode
    Local cEtiqueta:= ::xEtiqueta
    Local cNumImpres:= ::xNumImpres

    RPCSetType(3) 
    RpcSetEnv("01", "01")   

	If(!Empty(cBarCode).and. cBarCode<>"")
        DbSelectArea("SB1")
        DbSetOrder(1)
        If(DbSeek(xFilial("SB1")+cBarCode))
            Conout("Entrou IMPETIQUET | Codigo Produto: "+cBarCode+" | Etiqueta: "+cEtiqueta+" | Qtde. Impressao: "+cNumImpres)
            U_VED385(cBarCode,cEtiqueta,cNumImpres)
            ::Retorno:="SUCESSO"
        Else
            DbSetOrder(15)
            If(DbSeek(xFilial("SB1")+cBarCode))
                Conout("Entrou IMPETIQUET | Codigo EAN: "+cBarCode+" | Etiqueta: "+cEtiqueta+" | Qtde. Impressao: "+cNumImpres)
                U_VED385(cBarCode,cEtiqueta,cNumImpres)
                ::Retorno:="SUCESSO"
            Else
                lReturn:=.F.
                ::Retorno:="ERRO"
                Conout("ERRO: Produto não encontrado pelo código ou código EAN.")
                SetSoapFault("ATENÇÃO","Produto não encontrado pelo código ou código EAN.")
            EndIf
        EndIf
	Else
        lReturn:=.F.
        ::Retorno:="ERRO"
        Conout("ERRO")
        SetSoapFault("ATENÇÃO","Código de barras vazio")
	EndIf

    RpcClearEnv()

Return lReturn
