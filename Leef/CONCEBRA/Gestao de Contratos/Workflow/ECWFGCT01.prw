#include "Totvs.ch"
#include "Protheus.ch"
#INCLUDE "tbiconn.CH"
#INCLUDE 'topconn.ch'

/*/
========================================================================================
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦|¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦||||||¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦|||||¦¦¦¦
¦¦+------------+---------------------------------------------------------------------+¦¦
¦¦¦ Programa   ¦ ECWFGCT01                                       ¦ Versão ¦    01    ¦¦¦
¦¦+------------+---------------------------------------------------------------------+¦¦
¦¦¦ Autor      ¦ Cassiano Mendes - Econsiste                     ¦ Data   ¦ 22/07/20 ¦¦¦
¦¦+------------+---------------------------------------------------------------------+¦¦
¦¦¦ Descriçào  ¦ Prepara os dados para o worfklow dos eventos CT1, CT2 e CT3         ¦¦¦
¦¦+------------+---------------------------------------------------------------------+¦¦
¦¦¦ Uso        ¦ Gestão de Contratos - Inclusão e revisão dos contratos              ¦¦¦
¦¦+------------+---------------------------------------------------------------------+¦¦
¦¦¦ Parâmetros ¦ nWorkflow:  1 - Inclusão de Contrato                                ¦¦¦
¦¦¦            ¦             2 - Revisão de Contrato                                 ¦¦¦
¦¦¦            ¦             3 - Solic. Finalizacao de Contrato                      ¦¦¦
¦¦+------------+---------------------------------------------------------------------+¦¦
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦||||||¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦|||||¦
========================================================================================
/*/

User Function ECWFGCT01(nWorkflow)

Local aAliasCNA := CNA->(GetArea())
Local aAliasCNB := CNB->(GetArea())

Local aContrato := {}
Local aCliFor   := {}
Local aPlanilha := {}

Local cNomCliFor:= ""

Private aDados    := {}

    // If nWorkflow == 3
        cFilial   := CN9->CN9_FILIAL   // Filial    
        cContrato := CN9->CN9_NUMERO   // Nr Contrato
        cRevisao  := CN9->CN9_REVISA   // Revisão
        cSituacao := IF(nWorkflow == 3,PARAMIXB[1],CN9->CN9_SITUAC)   // Situalçai
        cDtInicio := CN9->CN9_DTINIC   // Dt Inicio
        cDtFim    := CN9->CN9_DTFIM    // Dt Fim
        cDtAssin  := CN9->CN9_ASSINA   // Dt Assinatura
        cUMVigen  := CN9->CN9_UNVIGE   // UM. Vigência
        cVigencia := CN9->CN9_VIGE     // Vigência
        cTpContra := Posicione("CN1",1,xFilial("CN1")+ CN9->CN9_TPCTO,"CN1_DESCRI")    // Descricao Tipo de Contrato
        cGrpAprov := CN9->CN9_APROV + " - " + Posicione("SAL",1,xFilial("SAL")+ CN9->CN9_APROV,"AL_DESC")    // Grupo de Aprovação
        cTipoCtr  := Posicione("CN1",1,xFilial("CN1")+ CN9->CN9_TPCTO,"CN1_ESPCTR")  // Compra ou Vendas
        CTipoRev  := CN9->CN9_TIPREV   // Cod Revisao
        cDescTpRev:= Posicione("CN0",1,xFilial("CN0")+ CN9->CN9_TIPREV,"CN0_DESCRI") // Desc Revisao
    // Else 
    //     cContrato := IIF(nWorkflow== 1,M->CN9_NUMERO,CN9->CN9_NUMERO)   // Nr Contrato
    //     cRevisao  := IIF(nWorkflow== 1,M->CN9_REVISA,CN9->CN9_REVISA)   // Revisão
    //     cSituacao := M->CN9_SITUAC   // Situalçai
    //     cDtInicio := M->CN9_DTINIC   // Dt Inicio
    //     cDtFim    := M->CN9_DTFIM    // Dt Fim
    //     cDtAssin  := M->CN9_ASSINA   // Dt Assinatura
    //     cUMVigen  := M->CN9_UNVIGE   // UM. Vigência
    //     cVigencia := M->CN9_VIGE     // Vigência
    //     cTpContra := M->CN9_TPCTO    // Descricao Tipo de Contrato
    //     cGrpAprov := M->CN9_APROV    // Grupo de Aprovação
    //     cTipoCtr  := Posicione("CN1",1,xFilial("CN1")+ M->CN9_TPCTO,"CN1_ESPCTR") // Compra ou Vendas
    //     CTipoRev  := M->CN9_TIPREV   // Cod Revisao
    //     cDescTpRev:= Posicione("CN0",1,xFilial("CN0")+ M->CN9_TIPREV,"CN0_DESCRI") // Desc Revisao
    // Endif

    AAdd(aContrato,cContrato)       // 1ª Posição - Numero do Contrato
    AAdd(aContrato,cRevisao)        // 2ª Posição - Revisão do Contrato
    AAdd(aContrato,cSituacao)       // 3ª Posição - Descrição da Situação do Contrato
    AAdd(aContrato,cDtInicio)       // 4ª Posição - Data Inicio do Contrato
    AAdd(aContrato,cDtFim)          // 5ª Posição - Data Fim do Contrato
    AAdd(aContrato,cDtAssin)        // 6ª Posição - Data Assinatura do Contrato
    AAdd(aContrato,cUMVigen)        // 7ª Posição - Unidade de Vigência do Contrato
    AAdd(aContrato,cVigencia)       // 8ª Posição - Vigência do Contrato
    AAdd(aContrato,cTpContra)       // 9ª Posição - Descricao Tipo de Contrato
    AAdd(aContrato,cGrpAprov)       // 10ª Posição - Grupo de Aprovação do Contrato
    AAdd(aContrato,UsrFullName())   // 11ª Posição - Usuário Logado na inclusão do Contrato
    AAdd(aContrato,CTipoRev)        // 12ª Posição - Codigo Revisao do Contrato
    AAdd(aContrato,cDescTpRev)      // 13ª Posição - Descrição Revisao do Contrato
    
    DBSelectArea("CNA")
    DBSetOrder(1)
    If DBSeek(xFilial("CNA") + cContrato + cRevisao)
    //If CNA->(CNA_FILIAL+CNA_CONTRA+CNA_REVISA) == cFilial + cContrato + cRevisao)
        While (CNA->(CNA_FILIAL+CNA_CONTRA+CNA_REVISA) == (cFilial + cContrato + cRevisao))           

            If cTipoCtr = "2"
                cCodCliFor := CNA->CNA_CLIENT
                cLojCliFor := CNA->CNA_LOJACL
                cNomCliFor := Posicione("SA1",1,xFilial("SA1")+ CNA->(CNA_CLIENT+CNA_LOJACL),"A1_NREDUZ")   
                cCgcCliFor := Posicione("SA1",1,xFilial("SA1")+ CNA->(CNA_CLIENT+CNA_LOJACL),"A1_CGC")    
            Else
                cCodCliFor := CNA->CNA_FORNEC 
                cLojCliFor := CNA->CNA_LJFORN 
                cNomCliFor := Posicione("SA2",1,xFilial("SA2")+ CNA->(CNA_FORNEC +CNA_LJFORN),"A2_NREDUZ")   
                cCgcCliFor := Posicione("SA2",1,xFilial("SA2")+ CNA->(CNA_FORNEC +CNA_LJFORN),"A2_CGC")  
            EndIf

            AAdd(aCliFor,{cCodCliFor,;          // 1ª Posição - Código do  Cliente ou Fornecedor
                            cLojCliFor,;        // 2ª Posição - Loja do  Cliente ou Fornecedor
                            cNomCliFor,;        // 3ª Posição - Nome do Cliente ou Fornecedor
                            cCgcCliFor,;        // 4ª Posição - CNPJ ou CPF do Cliente ou Fornecedor
                            CNA->CNA_NUMERO,;   // 5ª Posição - Codigo Da Planilha
                            CNA->CNA_VLTOT,;    // 6ª Posição - Valor Total da Planilha
                            CNA->CNA_SALDO})    // 7ª Posição - Saldo da Planilha

            DBSkip()
        End
        
    EndIf

    DBSelectArea("CNB")
    DBSetOrder(1)
    If DBSeek(xFilial("CNB") + cContrato + cRevisao)
    //If CNB->(CNB_FILIAL+CNB_CONTRA+CNB_REVISA) == cFilial + cContrato + cRevisao
        While (CNB->(CNB_FILIAL+CNB_CONTRA+CNB_REVISA) == cFilial + cContrato + cRevisao)
            
            AAdd(aPlanilha,{CNB->CNB_NUMERO,;   // 1ª Posição -  Código da  Planilha
                            CNB->CNB_PRODUT,;   // 2ª Posição -  Código da  Produto da  Planilha
                            CNB->CNB_DESCRI,;   // 3ª Posição -  Descrição do  Produto da  Planilha
                            CNB->CNB_UM,;       // 4ª Posição -  Unidade de Medida do  Produto da  Planilha
                            CNB->CNB_QUANT,;    // 5ª Posição -  Quantidade do  Produto da  Planilha
                            CNB->CNB_VLUNIT,;   // 6ª Posição -  Valor Unitário do  Produto da  Planilha
                            CNB->CNB_VLTOT})    // 7ª Posição -  Valor Total do  Produto da  Planilha

            DBSkip()
        End
        
    EndIf    

    RestArea(aAliasCNA)
    RestArea(aAliasCNB)

    aDados := {aContrato,aCliFor,aPlanilha}
    
    If nWorkflow == 1
        fVerEvento("CT1","WF - Notificacao de Contrato Incluido ")
        fPrepEnvio("CT1")
    ElseIf nWorkflow == 2
        fVerEvento("CT2","WF - Notificacao de Contrato Revisado ")
        fPrepEnvio("CT2")
    ElseIf nWorkflow == 3
       fVerEvento("CT3","WF - Solicitacao de Finalizacao de Contrato ")
       fPrepEnvio("CT3")
    EndIf

Return 

//==============================
// Verifica o Evento
//==============================
Static Function fVerEvento(cEvento,cDescEvent)

Local aAreaSX5 := SX5->(GetArea())
Local aAreaSAN := SAN->(GetArea())

    SX5->( DbSetOrder(1) )
    If ! SX5->( DbSeek( xFilial('SX5') + 'E3' + cEvento ) )           

        RecLock("SX5",.T.)
        SX5->X5_FILIAL := xFilial('SX5')
        SX5->X5_TABELA := 'E3'
        SX5->X5_CHAVE    := cEvento
        SX5->X5_DESCRI := SX5->X5_DESCSPA := SX5->X5_DESCENG := cDescEvent
        SX5->( MsUnlock() )

    Endif

     RestArea(aAreaSX5)

Return

//===============================
// Prepara o envio do workflow
//===============================
Static Function fPrepEnvio(cEvento)

Local cQry      := ""

Local cEmail    := ""
Local cTitulo   := ""
Local cBody     := ""
 
    //Busca Emails e o Título do Evento
    cQry += " SELECT CASE WHEN AN_EMAIL <> '' THEN AN_EMAIL " + CRLF
    cQry += " 	   ELSE (SELECT USR_EMAIL FROM SYS_USR WHERE D_E_L_E_T_ = ' ' AND USR_ID = AN_USER) END EMAIL, " + CRLF
    cQry += " 	   (SELECT X5_DESCRI FROM SX5010 WHERE D_E_L_E_T_ = ' ' AND X5_TABELA = 'E3' AND X5_CHAVE = AN_EVENTO ) TITULO " + CRLF
    cQry += " FROM SAN010 " + CRLF
    cQry += " WHERE D_E_L_E_T_ = ' ' AND AN_EVENTO = '"+cEvento+"'"

    cQry := ChangeQuery(cQry)

	If select("QRY")>0
		dbselectarea("QRY")
		QRY->(dbCloseArea())
	EndIf

	TcQuery cQry New Alias "QRY"
	QRY->(dbgotop())

	If QRY->(EoF())
        Return
	EndIf
    
    cTitulo := QRY->TITULO
    cBody := U_ECMSGEMGCT(VAL(SubStr(cEvento,3,1)),aDados)

	While QRY->(!EoF())

        If Vazio(cEmail) 
            cEmail += AllTrim(QRY->EMAIL)
        Else
            cEmail += ";" + AllTrim(QRY->EMAIL)
        EndIf

		QRY->(dbSkip())
	End    

    U_FEnvMail(,,cEmail,cTitulo,cBody,,,)     

Return
