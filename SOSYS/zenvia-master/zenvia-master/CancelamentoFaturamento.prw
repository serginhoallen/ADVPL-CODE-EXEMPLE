#Include "TOTVS.ch"
#Include "TBICONN.ch"

// ###################################################################################
// -------------------------------------------------------------------------------- ##
// Fonte: CancelamentoFaturamento.PRW                                               ##
// Tipo......: (X) Programa  ( ) Gatilho  ( ) Ponto de Entrada  	                ##
// -------------------------------------------------------------------------------- ##
// Autor.....: Guilherme Barrios - Sosys Business Insight            				##
// Data......: 05/06/2021                                                           ##
// Objetivo..: Deleta documentos de Saída do faturamento de Maio                    ##
//					                                            					##
// ###################################################################################

User Function CancFat()

    Local cBusca := ''
    Local aHeader := {}
    Local nI := 0
    Local nHandle := FCreate('C:\Temp\log_cancelamento_faturamento_' + FWTimeStamp() + ".txt")
    Private lMsErroAuto := .F.  

    RPCSetType(3)
	RpcSetEnv('01', '0101  ', 'Admin')

    //11.161 notas para cancelar
    IIF( Select('T_SE1')  !=0, T_SE1->(DbCLoseArea()  ), ) // Busca as notas da SE1010
    cBusca := "select * from SE1010 where ( "
    cBusca += " (E1_NUM = '000052566' AND E1_PREFIXO = 'SVA') OR "
    cBusca += " (E1_NUM = '000055872' AND E1_PREFIXO = 'RSP') OR "
    //cBusca += " (E1_NUM = '000052565' AND E1_PREFIXO = 'SVA') OR "
    //cBusca += " (E1_NUM = '000055871' AND E1_PREFIXO = 'RSP') OR "
    cBusca += " (E1_NUM = '000052563' AND E1_PREFIXO = 'SVA') OR "
    cBusca += " (E1_NUM = '000055869' AND E1_PREFIXO = 'RSP') OR "
    cBusca += " (E1_NUM = '000052562' AND E1_PREFIXO = 'SVA') OR "
    cBusca += " (E1_NUM = '000055868' AND E1_PREFIXO = 'RSP') OR "
    cBusca += " (E1_NUM = '000052564' AND E1_PREFIXO = 'SVA') OR "
    cBusca += " (E1_NUM = '000055870' AND E1_PREFIXO = 'RSP') ) "
    dbUseArea(.T., "TOPCONN", TCGenQry(,,cBusca), "T_SE1", .F., .T.)

    FWrite(nHandle, "Cancelamento - Inicio" + CRLF)
    ConOut("Cancelamento - Inicio")
    nI := 1
    WHILE T_SE1->(!EOF()) 
        ConOut("================================================")
        FWrite(nHandle, "================================================"+ CRLF)
        
        If !Empty(T_SE1->E1_NUMBCO)
            ConOut("Tirando de Bordero")
            FWrite(nHandle,"Tirando de Bordero" + CRLF)
            dbSelectArea('SE1') 
            DBGoTo( T_SE1->REGSE1 )
     
            RecLock("SE1",.F.)
                E1_NUMBCO  := ''
                E1_NUMBOR  := ''
                E1_DATABOR := StoD('')
                E1_IDCNAB  := ''
                E1_SITUACA := '0'
            MsUnlock()
        EndIf

        ConOut("Cancelando nota: " + AllTrim(T_SE1->E1_NUM) + ' - Prefixo: ' + AllTrim(T_SE1->E1_PREFIXO) )
        FWrite(nHandle,"Cancelando nota: " + AllTrim(T_SE1->E1_NUM) + ' - Prefixo: ' + AllTrim(T_SE1->E1_PREFIXO) + CRLF)
        aHeader := {}
        lMsErroAuto := .F.
        AAdd(aHeader, {"F2_DOC"   , PadR(AllTrim(T_SE1->E1_NUM)    , TamSX3("F2_DOC")[1])  ,      NIL }) // NÚMERO DA NOTA
        AAdd(aHeader, {"F2_SERIE" , PadR(AllTrim(T_SE1->E1_PREFIXO), TamSX3("F2_SERIE")[1]),      NIL }) // SÉRIE
        MsExecAuto({|x| MATA520(x)}, aHeader) // REALIZA A OPERAÇÃO
    
        If (lMsErroAuto) // VERIFICA STATUS FINAL
            ConOut("Erro ao cancelar NF: " + T_SE1->E1_NUM + ' - Prefixo: ' + T_SE1->E1_PREFIXO )
            FWrite(nHandle,"Erro ao cancelar NF: " + T_SE1->E1_NUM + ' - Prefixo: ' + T_SE1->E1_PREFIXO + CRLF)
            //MostraErro()
        Else
            ConOut("NF cancelada com sucesso.")
            FWrite(nHandle,"NF cancelada com sucesso." + CRLF)
        EndIf
        conOut(AllTrim(Str(nI))+'/10')
        nI++
        T_SE1->(dbSkip())
    EndDo 
    FClose(nHandle)
    Reset Environment
Return
