#Include "TOTVS.CH"
#include "TBICONN.ch"
#include "PROTHEUS.ch"
#Include "RESTFUL.CH"
#Include "RWMAKE.CH"
#Include "TOPCONN.CH"

WSRESTFUL ESTOQUES DESCRIPTION "Métodos para gerenciamento de estoque"
    WSMETHOD POST MOVMULTIPLA DESCRIPTION "Realizar Movimentações múltiplas via MATA241" PATH "/movmultipla"
    WSMETHOD POST ENDERECAR DESCRIPTION "Realizar Endereçamento via MATA265" PATH "/enderecar"
    WSMETHOD POST TRANSFERIR DESCRIPTION "Realizar Transferência via MATA261" PATH "/transferir"
    WSMETHOD POST CADPRODUTO DESCRIPTION "Realiza o cadastro de produto via MATA010" PATH "/produto"
END WSRESTFUL

WSMETHOD POST MOVMULTIPLA WSSERVICE ESTOQUES
    Local lOk		:= .T.
    Local cBody		:= ::GetContent()
    Local cDoc      := ""
    Local aCab      := {}
    Local aItem     := {}
    Local aItens    := {}
    Local nIndex    := 0

    Private oJson
    Private lMsErroAuto := .F.
    //Private lAutoErrNoFile := .T.

    ::SetContentType("application/json") //Define o tipo de retorno do metodo

    If !FWJsonDeserialize(cBody,@oJson) //Converte a estrutura Json em Objeto
        lOk := .F.
        SetRestFault(99, "Nao foi possivel processar a estrutura Json." )
    Else
        cDoc = oJson:DOC
        if Empty(oJson:FILIAL)
            SetRestFault(10, "Parametro da Empresa Vazia")
            Return .F.
        ElseIf Empty(oJson:TIPOMOV)
            SetRestFault(10, "Parametro do Tipo de Mov Vazia")
            Return .F.
        ElseIf Empty(oJson:DOC)
            cDoc := GetSXENum("SD3","D3_DOC")
        ElseIf Len(oJson:ITENS) == 0
            SetRestFault(10, "Sem Itens")
            Return .F.
        Endif

        If (oJson:FILIAL <> '0101')
            RpcClearEnv()
            RpcSetType(3)
            RPCSetEnv("01", oJson:FILIAL,"","","EST","",{"SD3","SB1","SDB","SD5","SB2","SB8"})
        EndIf

        aCab := {;
            { "D3_DOC",     PadR(cDoc, TamSx3('D3_DOC')[1]), NIL },;
            { "D3_CC" ,     PadR(oJson:CC, TamSx3('D3_CC')[1]), NIL},;
            { "D3_TM",      PadR(oJson:TIPOMOV, TamSx3('D3_TM')[1]), Nil  },;
            { "D3_EMISSAO", dDatabase, Nil };
        }

        For nIndex := 1 to Len(oJson:ITENS)

            aItem := {;
                { "D3_COD",     PadR(oJson:ITENS[nIndex]:PRODUTO, TamSx3('D3_COD')[1]), Nil },;
                { "D3_QUANT",   oJson:ITENS[nIndex]:QUANTIDADE, Nil },;
                { "D3_UM" ,     POSICIONE("SB1", 1, xFilial("SB1") + oJson:ITENS[nIndex]:PRODUTO, "B1_UM"), NIL},;
                { "D3_LOCAL",   PadR(oJson:ITENS[nIndex]:ARMAZEM, TamSx3('D3_LOCAL')[1]), Nil },;
                { "D3_LOTECTL", PadR(oJson:ITENS[nIndex]:LOTE, TamSx3('D3_LOTECTL')[1]), Nil },;
                { "D3_LOCALIZ", PadR(oJson:ITENS[nIndex]:ENDERECO, TamSx3('D3_LOCALIZ')[1]), Nil },;
                { "D3_MHIST",   "MOVIMENTO DE AJUSTE AUTOMATICO", Nil };
            }
            AAdd(aItens, aItem)
        Next nIndex

        MSExecAuto({|x,y,z| MATA241(x,y,z)}, aCab, aItens, 3)

        If lMsErroAuto 
            SetRestFault(40, MemoRead(cValToChar(NomeAutoLog())) )
            DisarmTransaction() 
            lOk := .F.
        Else 
            ::SetStatus(200)
            ::SetResponse('{')
            ::SetResponse('"errorCode": "0",' )
            ::SetResponse('"errorMessage": ' + CHR(34) + "Movimentacoes realizadas com sucesso." + CHR(34) + "," )
            ::SetResponse('"documento": ' + CHR(34) + cDoc + CHR(34) + ",")
            ::SetResponse('"sequencial": ' + CHR(34) + AllTrim(SD3->D3_NUMSEQ) + CHR(34) )
            ::SetResponse('}')
        EndIf
    EndIf
Return( lOk )

WSMETHOD POST ENDERECAR WSSERVICE ESTOQUES
    Local lOk := .T.
    Local cQry := ""
	Local aCabSDA := {}
	Local aItSDB := {}
	Local _aItensSDB := {}
    Local cBody		:= ::GetContent()
    Local cInEndereco := "WMS-SPARK" 
    Local nOp := 3
    Local cEstorno := " "
    Local bExecutou := .F.

    Private oJson
    Private lMsErroAuto := .F.
	Private lMsHelpAuto	:= .F.

    //Prepara parametros
    If !FWJsonDeserialize(cBody,@oJson) //Converte a estrutura Json em Objeto
        SetRestFault(99, "Nao foi possivel processar a estrutura Json." )
        Return .F.
    ElseIf Type("oJson:FILIAL") == "U"
        SetRestFault(10, "Parametro Filial Obrigatório")
        Return .F.
    ElseIf Type("oJson:PRODUTO") == "U"
        SetRestFault(10, "Parametro Produto Obrigatório")
        Return .F.
    ElseIf Type("oJson:SEQUENCIA") == "U"
        SetRestFault(10, "Parametro Sequencia Obrigatório")
        Return .F.
    ElseIf Type("oJson:ARMAZEM") == "U"
        SetRestFault(10, "Parametro Armazem Obrigatório")
        Return .F.
    EndIf

    If Type("oJson:ESTORNO") <> "U" .AND. !Empty(oJson:ESTORNO)
        cEstorno := "S"
        nOp := 4
    EndIf
    If Type("oJson:ENDERECO") <> "U" .AND. !Empty(oJson:ENDERECO)
        cInEndereco := oJson:ENDERECO
    Else 
        DBSelectArea("NNR")
        DBSetOrder(1)
        DbSeek(xFilial("NNR") + oJson:ARMAZEM)
        if !Found()
            SetRestFault(10, "Armazem não encontrado")
            Return .F.
        Else
            cInEndereco := NNR->NNR_ENDPAD
        EndIf
    EndIf
    //

    If (oJson:FILIAL <> '0101')
        RpcClearEnv()
        RpcSetType(3)
        RPCSetEnv("01", oJson:FILIAL,"","","EST","",{"SDA","SDB"})
    EndIf

	// Verifica se tem o Endereço cadastrado 
	DbSelectArea("SBE")
	DbSetOrder(1)
	DbSeek(xFilial("SBE")+oJson:ARMAZEM+cInEndereco)
	If !Found()
        lOk := .F.
        SetRestFault(99, "Endereço não encontrado" )
	Endif


	//Cabeçalho com a informação do item e NumSeq que sera endereçado.
	//DA_FILIAL+DA_PRODUTO+DA_LOCAL+DA_NUMSEQ+DA_DOC+DA_SERIE+DA_CLIFOR+DA_LOJA
	cQry := " SELECT DA_PRODUTO,DA_NUMSEQ,DA_DATA,DA_SALDO,DA_NUMSEQ,DA_LOTECTL,DA_QTSEGUM"
	cQry += " FROM " + RetSqlName("SDA") + " DA "
	cQry += " WHERE D_E_L_E_T_ =' ' "
    If (cEstorno == "S")
        cQry += "   AND DA_SALDO = 0 "
    Else
	    cQry += "   AND DA_SALDO > 0 "
    EndIf 
	cQry += " AND DA_FILIAL = '" + xFilial("SDA") + "'"
	cQry += " AND DA_NUMSEQ = '" + oJson:SEQUENCIA + "'"
	cQry += " AND DA_LOCAL = '" + oJson:ARMAZEM + "'"
	cQry += " AND DA_PRODUTO = '" + oJson:PRODUTO +  "'"

	dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQry),"QSDA",.T.,.F.)

	While !Eof()
		aCabSDA := {;
            {"DA_PRODUTO" ,QSDA->DA_PRODUTO	,Nil},;
            {"DA_NUMSEQ"  ,QSDA->DA_NUMSEQ	,Nil};
        }

		//Dados do item que será endereçado
		aItSDB := {	;
            {"DB_ITEM"	  	,"0001"				                        ,Nil},;
            {"DB_ESTORNO"  	,cEstorno	   		                        ,Nil},;
            {"DB_LOTECTL"	,QSDA->DA_LOTECTL	                        ,Nil},;
            {"DB_LOCAL"  	,PadR(oJson:ARMAZEM, TamSx3('DB_LOCAL')[1])	,Nil},;
            {"DB_LOCALIZ"  	,PadR(cInEndereco, TamSx3('DB_LOCALIZ')[1]) ,Nil},;
            {"DB_DATA"	   	,dDatabase			                        ,Nil},;
            {"DB_QUANT"  	,QSDA->DA_SALDO                             ,Nil};
        }

		Aadd(_aItensSDB, aitSDB)

		//Executa o endereçamento do item
		Begin Transaction
			MATA265( aCabSDA, _aItensSDB, nOp)
		End Transaction

		_aItensSDB	:= {}

		If lMsErroAuto 
            SetRestFault(40, MemoRead(cValToChar(NomeAutoLog())) )
            DisarmTransaction() 
            lOk := .F.
            Exit
        Else 
            bExecutou := .T.
        EndIf
		//Endif
		DbSelectArea("QSDA")
		DbSkip()
	Enddo
    If lOk 
        If bExecutou
            ajustaB8()
        EndIf
        ::SetStatus(200)
        ::SetResponse('{')
        ::SetResponse('"errorCode": "0",' )
        ::SetResponse('"errorMessage": ' + CHR(34) + "Enderecamentos realizados com sucesso." + CHR(34) )
        ::SetResponse('}')
    EndIf
	QSDA->(DbCloseArea())

Return (lOk)

WSMETHOD POST TRANSFERIR WSSERVICE ESTOQUES 
    Local lOk := .T.
    Local aAuto := {}
    Local aLinha := {}
    Local bLocProd := .F.
    Local bLocLote := .F.
    Local cArqLog := 'MATA261_WS.log'
    Local cBody		:= ::GetContent()

    Private oJson
    Private lMsErroAuto := .F.
    Private lMsHelpAuto := .T. // se .t. direciona as mensagens de help

    If !FWJsonDeserialize(cBody, @oJson) //Converte a estrutura Json em Objeto
        SetRestFault(99, "Nao foi possivel processar a estrutura Json." )
        Return .F.
    ElseIf Type("oJson:FILIAL") == "U"
        SetRestFault(10, "Parametro Filial Obrigatório")
        Return .F.
    ElseIf Type("oJson:PRODUTO") == "U"
        SetRestFault(10, "Parametro Produto Obrigatório")
        Return .F.
    ElseIf Type("oJson:LOCALORIGEM") == "U"
        SetRestFault(10, "Parametro Local Origem Obrigatório")
        Return .F.
    ElseIf Type("oJson:LOCALDESTINO") == "U"
        SetRestFault(10, "Parametro Local Destino Obrigatório")
        Return .F.
    ElseIf Type("oJson:ENDERECOORIGEM") == "U"
        SetRestFault(10, "Parametro Endereço Origem Obrigatório")
        Return .F.
    ElseIf Type("oJson:ENDERECODESTINO") == "U"
        SetRestFault(10, "Parametro Endereço Destino Obrigatório")
        Return .F.
    ElseIf Type("oJson:LOTEORIGEM") == "U"
        SetRestFault(10, "Parametro Lote Origem Obrigatório")
        Return .F.
    ElseIf Type("oJson:LOTEDESTINO") == "U"
        SetRestFault(10, "Parametro Lote Destino Obrigatório")
        Return .F.
    ElseIf Type("oJson:QUANTIDADE") == "U"
        SetRestFault(10, "Parametro Quantidade Obrigatório")
        Return .F.
    EndIf

    If (oJson:FILIAL <> "0101")
        RpcClearEnv()
        RpcSetType(3)
        RPCSetEnv("01", oJson:FILIAL,"","","EST","",{"SD3","SB8","SB1"})
    EndIf

    DbSelectArea("SB1")
    DbSetOrder(1)
    DbSeek(xFilial("SB1") + oJson:PRODUTO)
    bLocProd := Found()

    DbSelectArea("SB8")
    DbSetOrder(1)
    DbSeek(xFilial("SB8") + SB1->B1_COD + "01")
    If Found()
        While !EoF() .And. SB8->B8_PRODUTO == SB1->B1_COD
            u_writeLog(cArqLog, 'Laço1: ' + SB8->B8_LOTECTL)
            If (AllTrim(SB8->B8_LOTECTL) == oJson:LOTEORIGEM)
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
        aadd(aLinha,{"D3_LOCAL", PadR(oJson:LOCALORIGEM, TamSx3('D3_LOCAL')[1]), Nil}) //armazem origem 
        aadd(aLinha,{"D3_LOCALIZ", PadR(oJson:ENDERECOORIGEM, TamSx3('D3_LOCALIZ')[1]), Nil}) //Informar endereço origem

        //Destino 
        aadd(aLinha,{"D3_COD", SB1->B1_COD, Nil}) //cod produto destino 
        aadd(aLinha,{"D3_DESCRI", SB1->B1_DESC, Nil}) //descr produto destino 
        aadd(aLinha,{"D3_UM", SB1->B1_UM, Nil}) //unidade medida destino 
        aadd(aLinha,{"D3_LOCAL", PadR(oJson:LOCALDESTINO, TamSx3('D3_LOCALIZ')[1]), Nil}) //armazem destino 
        aadd(aLinha,{"D3_LOCALIZ", PadR(oJson:ENDERECODESTINO, TamSx3('D3_LOCALIZ')[1]), Nil}) //Informar endereço destino

        aadd(aLinha,{"D3_NUMSERI", SB8->B8_SERIE, Nil}) //Numero serie
        aadd(aLinha,{"D3_LOTECTL", SB8->B8_LOTECTL, Nil}) //Lote Origem
        aadd(aLinha,{"D3_NUMLOTE", SB8->B8_NUMLOTE, Nil}) //sublote origem
        aadd(aLinha,{"D3_DTVALID", SB8->B8_DTVALID, Nil}) //data validade 
        aadd(aLinha,{"D3_POTENCI", 0, Nil}) // Potencia
        aadd(aLinha,{"D3_QUANT", cValToChar(oJson:QUANTIDADE), Nil}) //Quantidade
        aadd(aLinha,{"D3_QTSEGUM", 0, Nil}) //Seg unidade medida
        aadd(aLinha,{"D3_ESTORNO", "", Nil}) //Estorno 
        aadd(aLinha,{"D3_NUMSEQ", "", Nil}) // Numero sequencia D3_NUMSEQ

        aadd(aLinha,{"D3_LOTECTL", PadR(oJson:LOTEDESTINO, TamSx3('D3_LOTECTL')[1]), Nil}) //Lote destino
        aadd(aLinha,{"D3_NUMLOTE", SB8->B8_NUMLOTE, Nil}) //sublote destino 
        aadd(aLinha,{"D3_DTVALID", SB8->B8_DTVALID, Nil}) //validade lote destino
        aadd(aLinha,{"D3_ITEMGRD", "", Nil}) //Item Grade

        aadd(aLinha,{"D3_CODLAN", "", Nil}) //cat83 prod origem
        aadd(aLinha,{"D3_CODLAN", "", Nil}) //cat83 prod destino 
        aadd(aLinha,{"D3_USUARIO", "laravel", Nil}) //usuario
        
        aAdd(aAuto,aLinha)

        MSExecAuto({|x,y| mata261(x,y)},aAuto, 3)

        If lMsErroAuto 
            SetRestFault(40, MemoRead(cValToChar(NomeAutoLog())) )
            DisarmTransaction() 
            lOk := .F.
        Else 
            ::SetStatus(200)
            ::SetResponse('{')
            ::SetResponse('"errorCode": "0",' )
            ::SetResponse('"errorMessage": ' + CHR(34) + "Movimentacoes realizadas com sucesso." + CHR(34) + "," )
            ::SetResponse('"sequencial": ' + CHR(34) + AllTrim(SD3->D3_NUMSEQ) + CHR(34) )
            ::SetResponse('}')
        EndIf
    Else 
        u_writeLog(cArqLog, 'Bug do Milenium')
        SetRestFault(40, "Produto e/ou Lote não encontrado(s)" )
    EndIf
RETURN (lOk)

WSMETHOD POST CADPRODUTO WSSERVICE ESTOQUES 
    Local lOk := .T.

    Private oJson

    If !FWJsonDeserialize(cBody,@oJson) //Converte a estrutura Json em Objeto
        SetRestFault(99, "Nao foi possivel processar a estrutura Json." )
        Return .F.
    ElseIf Type("oJson:FILIAL") == "U"
        SetRestFault(10, "Parametro Filial Obrigatório")
        Return .F.
    ElseIf Type("oJson:PRODUTO") == "U"
        SetRestFault(10, "Parametro Produto Obrigatório")
        Return .F.
    ElseIf Type("oJson:SEQUENCIA") == "U"
        SetRestFault(10, "Parametro Sequencia Obrigatório")
        Return .F.
    ElseIf Type("oJson:ARMAZEM") == "U"
        SetRestFault(10, "Parametro Armazem Obrigatório")
        Return .F.
    EndIf

    If (oJson:FILIAL <> '0101')
        RpcClearEnv()
        RpcSetType(3)
        RPCSetEnv("01", oJson:FILIAL,"","","EST","",{"SDA","SDB"})
    EndIf

Return (lOk)

Static Function ajustaB8()
    DbSelectArea("SB8")
    DbSetOrder(3)
    DbSeek(xFilial("SB8") + SDA->DA_PRODUTO + SDB->DB_LOCAL + SDB->DB_LOTECTL)
    If Found()
        RecLock("SB8", .F.)
        SB8->B8_QACLASS := SDA->DA_SALDO
        SB8->(MsUnLock())
    EndIf
Return .T.
