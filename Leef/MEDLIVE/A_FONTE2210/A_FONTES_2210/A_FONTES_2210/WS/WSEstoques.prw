#INCLUDE "PROTHEUS.CH"
#INCLUDE "APWEBSRV.CH"
#INCLUDE "RWMAKE.CH"
#INCLUDE "TOPCONN.CH"
#INCLUDE "TBICONN.CH"

WSSTRUCT stTransferencia
    WSDATA FILIAL AS String
    WSDATA PRODUTO AS String
    WSDATA LOCALORIGEM AS String
    WSDATA LOCALDESTINO AS String
    WSDATA ENDERECOORIGEM AS String
    WSDATA ENDERECODESTINO AS String
    WSDATA LOTEORIGEM AS String
    WSDATA LOTEDESTINO AS String
    WSDATA QUANTIDADE AS Float
ENDWSSTRUCT

WSSTRUCT stBloqueio
    WSDATA FILIAL AS String
    WSDATA PRODUTO AS String
    WSDATA LOCAL AS String
    WSDATA LOTE AS String
    WSDATA QUANTIDADE AS Float
    WSDATA MOTIVO AS String
    WSDATA OBSERVACAO AS String OPTIONAL
ENDWSSTRUCT

WSSTRUCT stLiberacao
    WSDATA FILIAL AS STRING 
    WSDATA DOC AS STRING
ENDWSSTRUCT

WSSTRUCT stResultMov
    WSDATA ERRO AS BOOLEAN
    WSDATA MENSAGEM AS STRING
    WSDATA DADOS AS STRING OPTIONAL
ENDWSSTRUCT

WSSTRUCT stEndereca 
    WSDATA FILIAL AS STRING
    WSDATA NUMSEQ AS STRING
    WSDATA ARMAZEM AS STRING
    WSDATA PRODUTO AS STRING
    WSDATA ESTORNO AS BOOLEAN OPTIONAL
    WSDATA ENDERECO AS STRING OPTIONAL
ENDWSSTRUCT

WSSERVICE WSEstoques DESCRIPTION "Movimentações internas múltiplas"
    WSDATA TRANSFERENCIA AS stTransferencia
    WSDATA BLOQUEIO AS stBloqueio
    WSDATA LIBERACAO AS stLiberacao
    WSDATA ENDERECAMENTO AS stEndereca
    WSDATA RETORNO AS stResultMov
    
    WSMETHOD TRANSFERIR DESCRIPTION "Realiza a transferencia interna múltipla via MATA261"
    WSMETHOD BLOQUEAR DESCRIPTION "Realiza a Bloqueio de Estoque via MATA275"
    WSMETHOD LIBERAR DESCRIPTION "Realiza a Liberação de Estoque"
    WSMETHOD ENDERECAR DESCRIPTION "Realiza o endereçamento ou estorno de enderecamento de produtos"
ENDWSSERVICE

WSMETHOD TRANSFERIR WSRECEIVE TRANSFERENCIA WSSEND RETORNO WSSERVICE WSEstoques
    Local aAuto := {}
    Local aLinha := {}
    Local bLocProd := .F.
    Local bLocLote := .F.
    Local oTransferencia := ::TRANSFERENCIA
    Local cArqLog := 'MATA261_WS.log'

    Private lMsErroAuto := .F.
    Private lMsHelpAuto := .T. // se .t. direciona as mensagens de help

    If (oTransferencia:FILIAL <> "0101")
        RpcClearEnv()
        RpcSetType(3)
        RPCSetEnv("01", oTransferencia:FILIAL,"","","EST","",{"SD3","SB8","SB1"})
    EndIf

    DbSelectArea("SB1")
    DbSetOrder(1)
    DbSeek(xFilial("SB1") + oTransferencia:PRODUTO)
    bLocProd := Found()

    DbSelectArea("SB8")
    DbSetOrder(1)
    DbSeek(xFilial("SB8") + SB1->B1_COD + "01")
    If Found()
        While !EoF() .And. SB8->B8_PRODUTO == SB1->B1_COD
            u_writeLog(cArqLog, 'Laço1: ' + SB8->B8_LOTECTL)
            If (AllTrim(SB8->B8_LOTECTL) == oTransferencia:LOTEORIGEM)
                u_writeLog(cArqLog, 'Laço2: ' + SB8->B8_LOTECTL)
                bLocLote := .T.
                Exit
            EndIf
            SB8->(dBSkip())
		EndDo
    EndIf

    If (bLocLote .And. bLocProd) 
        u_writeLog(cArqLog, 'Entrou no IF')
        aadd(aAuto,{"",dDataBase}) //Cabecalho
    
        //Origem 
        aadd(aLinha,{"D3_COD", SB1->B1_COD, Nil}) //Cod Produto origem 
        aadd(aLinha,{"D3_DESCRI", SB1->B1_DESC, Nil}) //descr produto origem 
        aadd(aLinha,{"D3_UM", SB1->B1_UM, Nil}) //unidade medida origem 
        aadd(aLinha,{"D3_LOCAL", PadR(oTransferencia:LOCALORIGEM, TamSx3('D3_LOCAL')[1]), Nil}) //armazem origem 
        aadd(aLinha,{"D3_LOCALIZ", PadR(oTransferencia:ENDERECOORIGEM, TamSx3('D3_LOCALIZ')[1]), Nil}) //Informar endereço origem

        //Destino 
        aadd(aLinha,{"D3_COD", SB1->B1_COD, Nil}) //cod produto destino 
        aadd(aLinha,{"D3_DESCRI", SB1->B1_DESC, Nil}) //descr produto destino 
        aadd(aLinha,{"D3_UM", SB1->B1_UM, Nil}) //unidade medida destino 
        aadd(aLinha,{"D3_LOCAL", PadR(oTransferencia:LOCALDESTINO, TamSx3('D3_LOCALIZ')[1]), Nil}) //armazem destino 
        aadd(aLinha,{"D3_LOCALIZ", PadR(oTransferencia:ENDERECODESTINO, TamSx3('D3_LOCALIZ')[1]), Nil}) //Informar endereço destino

        aadd(aLinha,{"D3_NUMSERI", SB8->B8_SERIE, Nil}) //Numero serie
        aadd(aLinha,{"D3_LOTECTL", SB8->B8_LOTECTL, Nil}) //Lote Origem
        aadd(aLinha,{"D3_NUMLOTE", SB8->B8_NUMLOTE, Nil}) //sublote origem
        aadd(aLinha,{"D3_DTVALID", SB8->B8_DTVALID, Nil}) //data validade 
        aadd(aLinha,{"D3_POTENCI", 0, Nil}) // Potencia
        aadd(aLinha,{"D3_QUANT", oTransferencia:QUANTIDADE, Nil}) //Quantidade
        aadd(aLinha,{"D3_QTSEGUM", 0, Nil}) //Seg unidade medida
        aadd(aLinha,{"D3_ESTORNO", "", Nil}) //Estorno 
        aadd(aLinha,{"D3_NUMSEQ", "", Nil}) // Numero sequencia D3_NUMSEQ

        aadd(aLinha,{"D3_LOTECTL", PadR(oTransferencia:LOTEDESTINO, TamSx3('D3_LOTECTL')[1]), Nil}) //Lote destino
        aadd(aLinha,{"D3_NUMLOTE", SB8->B8_NUMLOTE, Nil}) //sublote destino 
        aadd(aLinha,{"D3_DTVALID", SB8->B8_DTVALID, Nil}) //validade lote destino
        aadd(aLinha,{"D3_ITEMGRD", "", Nil}) //Item Grade

        aadd(aLinha,{"D3_CODLAN", "", Nil}) //cat83 prod origem
        aadd(aLinha,{"D3_CODLAN", "", Nil}) //cat83 prod destino 
        aadd(aLinha,{"D3_USUARIO", "laravel", Nil}) //usuario
        
        aAdd(aAuto,aLinha)

        MSExecAuto({|x,y| mata261(x,y)},aAuto, 3)

        If lMsErroAuto 
        u_writeLog(cArqLog, 'Falhou')
            ::RETORNO:ERRO := .T.
            ::RETORNO:MENSAGEM := MemoRead(cValToChar(NomeAutoLog()))
        Else 
            u_writeLog(cArqLog, 'Deu Certo')
            ::RETORNO:ERRO := .F.
            ::RETORNO:MENSAGEM := "Operação realizada com sucesso"
        EndIf
    Else 
        u_writeLog(cArqLog, 'Bug do Milenium')
        ::RETORNO:ERRO := .T.
        ::RETORNO:MENSAGEM := "Produto e/ou Lote não encontrado(s)"
    EndIf
RETURN .T.

WSMETHOD BLOQUEAR WSRECEIVE BLOQUEIO WSSEND RETORNO WSSERVICE WSEstoques
    Local aVetor := {}   
    Local cDoc := NextNumero("SDD", 1, "DD_DOC", .T.)

    Private lMsErroAuto := .F.          
    
    If (::BLOQUEIO:FILIAL <> '0101')
        RpcClearEnv()
        RpcSetType(3)
        RPCSetEnv("01", ::BLOQUEIO:FILIAL,"","","EST","",{"SDD","SB1"})
    EndIf
    
    aVetor := {;                
        {"DD_DOC", cDoc, NIL},;
        {"DD_PRODUTO" ,  PadR(::BLOQUEIO:PRODUTO, TamSx3('DD_PRODUTO')[1]), NIL},;
        {"DD_LOCAL" , PadR(::BLOQUEIO:LOCAL, TamSx3('DD_LOCAL')[1]), NIL},;    
        {"DD_LOTECTL",	PadR(::BLOQUEIO:LOTE, TamSx3('DD_LOTECTL')[1]), NIL},;    
        {"DD_QUANT", ::BLOQUEIO:QUANTIDADE, NIL},;
        {"DD_MOTIVO", ::BLOQUEIO:MOTIVO, NIL}}    

    If (!Empty(::BLOQUEIO:OBSERVACAO))
        aAdd(aVetor, {"DD_OBSERVA", ::BLOQUEIO:OBSERVACAO, NIL})
    EndIf                                           	
        
    
    MSExecAuto({|x, y| mata275(x, y)}, aVetor, 3)       
    
    If lMsErroAuto 
        ::RETORNO:ERRO := .T.
        ::RETORNO:MENSAGEM := MemoRead(cValToChar(NomeAutoLog()))
        ::RETORNO:DADOS := ""
    Else 
        ::RETORNO:ERRO := .F.
        ::RETORNO:MENSAGEM := "Operação realizada com sucesso"
        ::RETORNO:DADOS := cDoc
    EndIf
RETURN .T.

WSMETHOD LIBERAR WSRECEIVE LIBERACAO WSSEND RETORNO WSSERVICE WSEstoques
    Local aVetor := {}   

    Private lMsErroAuto := .F.          
    
    If (::LIBERACAO:FILIAL <> '0101')
        RpcClearEnv()
        RpcSetType(3)
        RPCSetEnv("01", ::LIBERACAO:FILIAL,"","","EST","",{"SDD","SB1"})
    EndIf
    
    aVetor := { {"DD_DOC", PadR(::LIBERACAO:DOC, TamSx3('DD_DOC')[1]), NIL} }                                               	
    MSExecAuto({|x, y| mata275(x, y)},aVetor, 4)       
    
    If lMsErroAuto 
        ::RETORNO:ERRO := .T.
        ::RETORNO:MENSAGEM := MemoRead(cValToChar(NomeAutoLog()))
        ::RETORNO:DADOS := ""
    Else 
        ::RETORNO:ERRO := .F.
        ::RETORNO:MENSAGEM := "Operação realizada com sucesso"
        ::RETORNO:DADOS := ""
    EndIf
RETURN .T.

WSMETHOD ENDERECAR WSRECEIVE ENDERECAMENTO WSSEND RETORNO WSSERVICE WSEstoques
    Local cQry := ""
	Local aCabSDA := {}
	Local aItSDB := {}
	Local _aItensSDB := {}

    Local cInNumSeq := ""
    Local cInLoc := ""
    Local cInCodPrd := ""
    Local cInEndereco := "WMS-SPARK" 
    Local nOp := 3
    Local cEstorno := " "
    Local dInData := dDataBase

	Private lMsErroAuto := .F.
	Private lMsHelpAuto	:= .F.

    If (::ENDERECAMENTO:FILIAL <> '0101')
        RpcClearEnv()
        RpcSetType(3)
        RPCSetEnv("01", ::ENDERECAMENTO:FILIAL,"","","EST","",{"SDA","SDB"})
    EndIf

    //Carrega parametros
    cInNumSeq := ::ENDERECAMENTO:NUMSEQ 
    cInLoc := ::ENDERECAMENTO:ARMAZEM
    cInCodPrd := ::ENDERECAMENTO:PRODUTO 
    
    If ::ENDERECAMENTO:ESTORNO
        nOp := 4
        cEstorno := "S"
    EndIf

    If ::ENDERECAMENTO:ENDERECO
        cInEndereco := ::ENDERECAMENTO:ENDERECO
    Else
        DBSelectArea("NNR")
        DBSetOrder(1)
        DbSeek(xFilial("NNR") + cInLoc)
        if !Found()
            ::RETORNO:ERRO := .T.
            ::RETORNO:MENSAGEM := "Não foi encontrado endereço padrão para o armazém "+ cInLoc + " Endereço " + cInEndereco
            Return .T.
        Else
            cInEndereco := NNR->NNR_ENDPAD
        EndIf
    EndIf

	// Verifica se tem o Endereço cadastrado 
	DbSelectArea("SBE")
	DbSetOrder(1)
	DbSeek(xFilial("SBE") + cInLoc + cInEndereco)
	If !Found()
        ::RETORNO:ERRO := .T.
        ::RETORNO:MENSAGEM := "Não foi encontrado endereço padrão para o armazém "+ cInLoc + " Endereço " + cInEndereco
        Return .T.
	Endif


	//Cabeçalho com a informação do item e NumSeq que sera endereçado.
	//DA_FILIAL+DA_PRODUTO+DA_LOCAL+DA_NUMSEQ+DA_DOC+DA_SERIE+DA_CLIFOR+DA_LOJA
	cQry := "SELECT DA_PRODUTO,DA_NUMSEQ,DA_DATA,DA_SALDO,DA_NUMSEQ,DA_LOTECTL,DA_QTSEGUM"
	cQry += "  FROM " + RetSqlName("SDA") + " DA "
	cQry += " WHERE D_E_L_E_T_ =' ' "
    If (cEstorno == "S")
        cQry += "   AND DA_SALDO = 0 "
    Else
	    cQry += "   AND DA_SALDO > 0 "
    EndIf 
	cQry += "   AND DA_FILIAL = '" + xFilial("SDA") + "'"
	cQry += "   AND DA_NUMSEQ = '" + cInNumSeq+ "'"
	cQry += "   AND DA_LOCAL = '" + cInLoc + "'"
	cQry += "   AND DA_PRODUTO = '" + cInCodPrd +  "'"

	dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQry),"QSDA",.T.,.F.)

	While !Eof()

		//If MsgYesNo("Deseja fazer o endereçamento automático para o endereço 'WMS-SPARK'? ",ProcName(0)+"."+ Alltrim(Str(ProcLine(0))))
		aCabSDA := {;
		{"DA_PRODUTO" ,QSDA->DA_PRODUTO	,Nil},;
		{"DA_NUMSEQ"  ,QSDA->DA_NUMSEQ	,Nil}}

		//Dados do item que será endereçado
		aItSDB := {	;
		{"DB_ITEM"	  	,"0001"				,Nil},;
		{"DB_ESTORNO"  	,cEstorno	   		,Nil},;
		{"DB_LOTECTL"	,QSDA->DA_LOTECTL	,Nil},;
		{"DB_LOCAL"  	,PadR(cInLoc, TamSx3('DB_LOCAL')[1])		   		,Nil},;
		{"DB_LOCALIZ"  	,PadR(cInEndereco, TamSx3('DB_LOCALIZ')[1])	   	,Nil},;
		{"DB_DATA"	   	,dInData			,Nil},;
		{"DB_QUANT"  	,QSDA->DA_SALDO     ,Nil}}

		Aadd(_aItensSDB, aitSDB)
		lMsErroAuto := .F.
		//Executa o endereçamento do item
		Begin Transaction
			MATA265( aCabSDA, _aItensSDB, nOp)
		End Transaction

		_aItensSDB	:= {}

		If lMsErroAuto 
            ::RETORNO:ERRO := .T.
            ::RETORNO:MENSAGEM := MemoRead(cValToChar(NomeAutoLog()))
            ::RETORNO:DADOS := ""
        Else 
            ::RETORNO:ERRO := .F.
            ::RETORNO:MENSAGEM := "Operação realizada com sucesso"
            ::RETORNO:DADOS := ""
        EndIf
		//Endif
		DbSelectArea("QSDA")
		DbSkip()
	Enddo
	QSDA->(DbCloseArea())
RETURN .T.
