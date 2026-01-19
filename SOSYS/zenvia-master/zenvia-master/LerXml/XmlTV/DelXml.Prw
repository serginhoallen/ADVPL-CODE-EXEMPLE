#Include "TOTVS.ch"
#Include "TBICONN.ch"

// ###################################################################################
// -------------------------------------------------------------------------------- ##
// Fonte: DelXml.PRW                                                                ##
// Tipo......: (X) Programa  ( ) Gatilho  ( ) Ponto de Entrada  	                ##
// -------------------------------------------------------------------------------- ##
// Autor.....: Guilherme Barrios - Sosys Business Insight            				##
// Data......: 12/06/2020                                                           ##
// Objetivo..: Deleta documentos de Saída pelo Xml                                  ##
//					                                            					##
// ###################################################################################

User Function DelXml(cNumNota)

    Local aHeader := {}
    Local lRet    := .F.
    Local cQuery  := ""

    Private lMsErroAuto := .F.
    Private lMsHelpAuto := .T.

    AAdd(aHeader, {"F2_DOC"   , PadR(AllTrim(cNumNota), TamSX3("F2_DOC")[1])  ,      NIL }) // NÚMERO DA NOTA
    AAdd(aHeader, {"F2_SERIE" , PadR("RSC"                                     , TamSX3("F2_SERIE")[1]),      NIL }) // SÉRIE
    MsExecAuto({|x| MATA520(x)}, aHeader) // REALIZA A OPERAÇÃO
    
    If (lMsErroAuto) // VERIFICA STATUS FINAL
        ConOut("Erro ao cancelar NF "+AllTrim(cNumNota))
        //MostraErro()
        lRet := .F.
    Else
        ConOut("NF cancelada com sucesso.")
        lRet := .T.
    EndIf

    If lRet
        IIF( Select('T_C5')  !=0, T_C5->(DbCLoseArea()  ), ) // Busca o pedido na SC5
		cQuery := "SELECT * FROM " + RetSqlName("SC5") + " WHERE D_E_L_E_T_ <> '*' AND C5_XMLNUM = '"+AllTrim(cNumNota)+"'"
		dbUseArea(.T., "TOPCONN", TCGenQry(,,cQuery), "T_C5", .F., .T.)

        dbSelectArea("SC5")
        dbSetOrder(3) // Filial+Cliente+Loja+Número

        SC5->( dbSeek(xFilial("SC5")+T_C5->C5_CLIENTE+T_C5->C5_LOJACLI+T_C5->C5_NUM ))
        If SC5->( found() )
            RecLock("SC5",.F.)
                SC5->C5_BLQ := '1'
            MsUnlock()
        EndIf 

        IIF( Select('T_SFT')  !=0, T_SFT->(DbCLoseArea()  ), ) // Busca os ítens da SFT para alterar data de cancelamento
		cQuery := "SELECT * FROM " + RetSqlName("SFT") + " WHERE D_E_L_E_T_ <> '*' AND FT_FILIAL = '"+xFilial("SFT")+"' AND FT_NFISCAL = '"+AllTrim(aHeader[1][2])+"'"
		dbUseArea(.T., "TOPCONN", TCGenQry(,,cQuery), "T_SFT", .F., .T.)
		
		WHILE T_SFT->(!EOF()) 					// Salva o Índice 3
            dbSelectArea("SFT")	
		    dbSetOrder(1)                       // Série+TipoMov+NFiscal+Serie
            If dbSeek(xFilial("SFT")+T_SFT->FT_TIPOMOV+T_SFT->FT_SERIE+T_SFT->FT_NFISCAL+T_SFT->FT_CLIEFOR+T_SFT->FT_LOJA+T_SFT->FT_ITEM+T_SFT->FT_PRODUTO)
                SFT->( RecLock("SFT", .F. ) )
                    SFT->FT_DTCANC := SFT->FT_EMISSAO
                SFT->( MsUnlock() )
            EndIf 
            T_SFT->(dbSkip())					// Proximo Registro
        EndDo
		T_SFT->(dbCloseArea())					// Fecha a Temporária
        SFT->(dbCloseArea())
    EndIf 
Return lRet
