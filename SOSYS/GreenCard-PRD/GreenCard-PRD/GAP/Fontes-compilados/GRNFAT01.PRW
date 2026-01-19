#INCLUDE "TOTVS.CH"

/*/
{Protheus.doc} GRNFAT01
Geração da nota fiscal de saída via JOB.

@description
Este Job irá gerar as NFs de saída automaticamente.

Exemplo de como montar o JOB:
;
[OnStart]
jobs=GRNFAT01,...,....,...,...
RefreshRate=300
;
[GRNFAT01]
Environment=HML/PROD
Main=U_GRNFAT01

@author Marcos Vieira
@since 17/02/2023

@country Brasil
@language Português

@type Function 
@table 
	SM0 - Empresas
	SC9 - Pedidos Liberados
    SC5 - Pedidos de Venda
    SC6 - Itens dos pedidos de venda
    SF2 - Cabeçalho das NFs de saída.
    SD2 - Itens das NFs de saída.
    SB1 - Produtos 
    SB2 - Saldos Fisicos e Financeiros
    SF4 - TES
    SE4 - Condições de pagamentos
/*/
User Function GRNFAT01()
	
	Local _cJob			:= ""	// Nome do semaforo que sera criado
	Local oLocker		:= Nil	// Objeto que ira criar um semaforo
	Local _aTables    	:= {'SF1', 'SD1', 'SF2', 'SD2', 'SA1', 'SC5', 'SD3', 'EE7', 'EE8'}

	Private _aMatriz  	:= {"01","01"}  
	Private _lIsBlind   :=  IsBlind() .OR. Type("__LocalDriver") == "U"    
	Private _lJob		:= .T.
	
	If _lIsBlind
		If Type("cFilAnt") == "C" .and. TCisConnected()
			RpcClearEnv()
		EndIf

		RpcSetType(3)
		RpcSetEnv(_aMatriz[1],_aMatriz[2], Nil, Nil, "SF1", Nil, _aTables)

		_cJob := "GRNFAT01"
		oLocker := LJCGlobalLocker():New()

		If !oLocker:GetLock( _cJob )
			FwLogMsg("INFO",,"FAT",FunName(),"","01","JOB já em Execução!"+DTOC(dDataBase)+" - "+TIME()	, 0, 0, {})
			RpcClearEnv()
			Return
		EndIf       

		FwLogMsg("INFO",,"FAT",FunName(),"","01","INÍCIO DO PROCESSAMENTO - GERAÇÃO DE DOCUMENTO DE SAÍDA"	, 0, 0, {})
        CONOUT("Inicio U_FAT01A")
		U_FAT01A()
        CONOUT("Fim U_FAT01A")
		FwLogMsg("INFO",,"FAT",FunName(),"","01","FINAL DO PROCESSAMENTO - GERAÇÃO DE DOCUMENTO DE SAÍDA"	, 0, 0, {})
		
		oLocker:ReleaseLock( _cJob )
		RpcClearEnv()
	EndIf
Return



/*/
{Protheus.doc} FAT01A
Seleção de Filiais para geração da NFs de saída.

@author Marcos Vieira
@since 17/02/2023

@type Function
/*/
User Function FAT01A()
	Local _aAreaSM0	:= SM0->(GetArea())
	
	If _lJob
		SM0->(DbGoTop())
		While !SM0->(EOF()) .And. SM0->M0_CODIGO = _aMatriz[1]
			cEmpAnt 	:= SM0->M0_CODIGO
			cFilAnt 	:= SM0->M0_CODFIL 
            FwLogMsg("INFO",,"FAT",FunName(),"","01","Gerando NFs para a Filial: "+cFilAnt	, 0, 0, {})
            CONOUT("Inicio U_FAT01B")
		    U_FAT01B()
            CONOUT("Fim U_FAT01B")
		    FwLogMsg("INFO",,"FAT",FunName(),"","01","Finalizando geração de NFs para a Filial: "+cFilAnt	, 0, 0, {})
           
			SM0->(DBSkip())
		EndDo
		SM0->(restArea(_aAreaSM0))
	EndIf
Return()



/*/
{Protheus.doc} FAT01B
Filtrar pedidos liberados e popula array da geração da NF de saída.

@author Marcos Vieira
@since 17/02/2023

@type Function
/*/
User Function FAT01B()
	Local _aPvAux   := {}
    Local _nPrcVen  := 0
    Local _dCorte	:= AllTrim(GetMv("GRN_DTCORT"))
    Local _cSC9     := GetNextAlias()

    Private _cPedLib  := ""

	BeginSql Alias _cSC9
        SELECT 
            C9_FILIAL, C9_PEDIDO, C9_ITEM, C9_DATALIB, C9_SEQUEN, C9_QTDLIB, 
			C9_PRCVEN, C9_PRODUTO, C9_BLEST, C9_BLCRED, C9_PRODUTO, C9_LOCAL, 
			SC9.R_E_C_N_O_ RECSC9, C9_QTDLIB2
        FROM 
            %Table:SC9% SC9 
        WHERE 
            SC9.%NotDel%
           	AND SC9.C9_FILIAL   = %Exp:cFilAnt%
            AND SC9.C9_DATALIB  > %exp:_dCorte%
            AND SC9.C9_BLCRED   = ''
            AND SC9.C9_BLEST    = ''
        ORDER BY
           C9_FILIAL, C9_PEDIDO, C9_ITEM
	EndSql

    (_cSC9)->( dbGoTop() )
	While(!(_cSC9)->(EOF()))
        _aPvAux     :=  {}
        _cPedLib    := (_cSC9)->C9_PEDIDO
        CONOUT("Dentro do U_FAT01B "+_cPedLib)
        While(!(_cSC9)->(EOF())) .AND. (_cSC9)->C9_PEDIDO = _cPedLib    
            SC5->(DbSetOrder(1))
            IF !(SC5->(MsSeek(xFilial("SC5")+(_cSC9)->C9_PEDIDO)))    //FILIAL+NUMERO
                 (_cSC9)->(DbSkip())
                 Loop
            else
                //alterado dia 26/07/2023 - para não carregar Pedidos de Vendas que não tenho adiantamento vinculado
                SE4->(DbSetOrder(1))
                SE4->(MsSeek(xFilial("SE4")+SC5->C5_CONDPAG))       //FILIAL+CONDICAO PAGTO
                If SE4->E4_CTRADT = '1' //1-SIM (controla adiantamento)
                    FIE->(DbSetOrder(1))
                    IF !(FIE->(MsSeek(xFilial("FIE")+"R"+(_cSC9)->C9_PEDIDO)))    //FILIAL+NUMERO+ITEM
                        (_cSC9)->(DbSkip())
                        Loop
                    EndIf
                EndIf
            EndIf

            SC6->(DbSetOrder(1))
            SC6->(MsSeek(xFilial("SC6")+(_cSC9)->C9_PEDIDO+(_cSC9)->C9_ITEM))    //FILIAL+NUMERO+ITEM

            SE4->(DbSetOrder(1))
            SE4->(MsSeek(xFilial("SE4")+SC5->C5_CONDPAG))       //FILIAL+CONDICAO PAGTO

            SB1->(DbSetOrder(1))
            SB1->(MsSeek(xFilial("SB1")+SC6->C6_PRODUTO))       //FILIAL+PRODUTO

            SB2->(DbSetOrder(1))
            SB2->(MsSeek(xFilial("SB2")+SC6->(C6_PRODUTO+C6_LOCAL)))    //FILIAL+PRODUTO+LOCAL

            SF4->(DbSetOrder(1))
            SF4->(MsSeek(xFilial("SF4")+SC6->C6_TES))   //FILIAL+TES

            _nPrcVen := (_cSC9)->C9_PRCVEN
            If ( SC5->C5_MOEDA <> 1 )
                _nPrcVen := xMoeda(_nPrcVen,SC5->C5_MOEDA,1,dDataBase)
            EndIf

            AAdd(_aPvAux,   {   (_cSC9)->C9_PEDIDO  ,;
                                (_cSC9)->C9_ITEM    ,;
                                (_cSC9)->C9_SEQUEN  ,;
                                (_cSC9)->C9_QTDLIB  ,;
                                _nPrcVen            ,;
                                (_cSC9)->C9_PRODUTO ,;
                                .F.                 ,;
                                (_cSC9)->RECSC9     ,;
                                SC5->(RecNo())      ,;
                                SC6->(RecNo())      ,;
                                SE4->(RecNo())      ,;
                                SB1->(RecNo())      ,;
                                SB2->(RecNo())      ,;
                                SF4->(RecNo())      ,;
                                SB2->B2_LOCAL       ,;
                                0                   ,;
                                (_cSC9)->C9_QTDLIB2 ;
                            })

            (_cSC9)->(DbSkip())
        Enddo

        If Len(_aPvAux) > 0
            CONOUT("Inico Dentro do U_FAT01B - ARRAY -"+ALLTRIM(STR(Len(_aPvAux))))
            U_FAT01C(_aPvAux) //Gera a Nota Fiscal de Saída.
            CONOUT("Fim Dentro do U_FAT01B - ARRAY -"+ALLTRIM(STR(Len(_aPvAux))))
        EndIf

        //Exit //temporário para não gerar para todos os pedidos
	Enddo

	If Select(_cSC9) > 0
		(_cSC9)->(DbCloseArea())
	EndIf

Return()


/*/
{Protheus.doc} FAT01BC
Gerar as NFs de saída automaticamente.

@author Marcos Vieira
@since 17/02/2023

@type Function
/*/
User Function FAT01C(_aPvlNfs)
	Local _cNfSaida :=  ""
	Local _cMsgErro :=  ""
	Local _cSerie	:=	AllTrim(GetMv("GRN_SERNF"))
Local _nI
	Pergunte("MT460A",.F.)

	SetFunName("MATA461")
    CONOUT("Inico Dentro do U_FAT01C" )
    For _nI := 1 to Len(_aPvlNfs)
        CONOUT("C9_PEDIDO "+_aPvlNfs[_nI,1]  )
        CONOUT("C9_ITEM "+_aPvlNfs[_nI,2]  )
        CONOUT("C9_SEQUEN "+_aPvlNfs[_nI,3]  )
        CONOUT("C9_QTDLIB ")
        CONOUT(_aPvlNfs[_nI,4]  )
        CONOUT("pRCvEN ")
        CONOUT(_aPvlNfs[_nI,5]  )
        CONOUT("C9_PRODUTO "+_aPvlNfs[_nI,6]  )
        CONOUT(_aPvlNfs[_nI,7]  )
        CONOUT("RECSC9 ")
        CONOUT(_aPvlNfs[_nI,8]  )
        CONOUT("SC5 ")
        CONOUT(_aPvlNfs[_nI,9]  )
        CONOUT("SC6 "  )
        CONOUT(_aPvlNfs[_nI,10]  )

        CONOUT("SE4 "  )
        CONOUT(_aPvlNfs[_nI,11]  )
        
        CONOUT("SB1 " )
        CONOUT(_aPvlNfs[_nI,12]  )

        CONOUT("SB2 " )
        CONOUT(_aPvlNfs[_nI,13]  )
        
        CONOUT("SF4 " )
        CONOUT(_aPvlNfs[_nI,14]  )
        
        CONOUT("B2_LOCAL "  )
        CONOUT(_aPvlNfs[_nI,15]  )
        
        CONOUT("0 "  )
        CONOUT(_aPvlNfs[_nI,16]  )
        
        CONOUT("C9_QTDLIB2 " )
        CONOUT(_aPvlNfs[_nI,17]  )

    Next _nI
    CONOUT("Fim Dentro do U_FAT01C "  )

	_cNfSaida 	:= 	MaPvlNfs(_aPvlNfs,_cSerie, 2, .F., .F., .F., .F., '0', '0', .T., .F., '', {||}, {||}, {||}, {|| .T. }, 'dDataBase', .T.)

    If Empty(_cNFSaida)
        FwLogMsg("INFO",,"FAT",FunName(),"","01","Nota Fiscal não gerada para o Pedido: "+_cPedLib	, 0, 0, {})
        _cMsgErro += "NF nao gerada, para o Pedido: "+_cPedLib
    Else
        FwLogMsg("INFO",,"FAT",FunName(),"","01","Nota Fiscal No.:"+AllTrim(_cNfSaida)+" gerada para o Pedido: "+_cPedLib, 0, 0, {})
        _cMsgErro += "Nota Fiscal No.:"+AllTrim(_cNfSaida)+" gerada para o Pedido: "+_cPedLib"
    EndIf

Return()
