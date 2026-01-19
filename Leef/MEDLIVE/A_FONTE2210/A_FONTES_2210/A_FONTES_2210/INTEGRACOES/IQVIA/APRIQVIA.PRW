#INCLUDE "RWMAKE.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "TBICONN.CH"
#INCLUDE "XMLXFUN.CH"
#INCLUDE "FILEIO.CH"
#INCLUDE "TOPCONN.CH"
#Include 'FWMVCDef.ch'                                  
/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±± Programa  : APRIQVIA                                                    ±±
±± Autor     : Leandro - Leef tecnologia                                   ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±± Descricao: Aprova de pedido IQVIA                                       ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±± Uso : MDELIVE geral                                                     ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
/*/    
User Function APRIQVIA()
// Declaração de variavel
Local aHeader   :=  {}
Local aLine     :=  {}
Local aItems    :=  {}
Local nOpr      :=  3
Local cID       :=  ZX1_ID
Local cCliente  :=  ""
Local cLoja     :=  ""
Local nIT       :=  0
Local cSigla    :=  "CHS"
Local cCNPJ     :=  ZX1_CNPJCD
Local nITA      :=  0
Local nITN      :=  0
Local bCALL     := .T.
Local cLAB      := Alltrim(ZX1_LAB)
Local bGera     := .F.
Private lMsErroAuto :=  .F.

// Valida estatos
If ZX1_STATUS <> "A"

    If ZX1_STATUS == "C"
        If Aviso("Atenção","Registro ja foi re´provado. Deseja aprovar novamente ?",{"Sim","Não"},2) == 1

            // BLoqueia o registro para alteração    
            If RECLOCK("ZX1", .F.) 

                REPLACE ZX1_STATUS WITH "A"
                REPLACE ZX1_PEDPRO WITH ""
                REPLACE ZX1_DATAAP WITH ""
                REPLACE ZX1_USER   WITH ""
                REPLACE ZX1_DES    WITH "" 

                // Destrava o registro
                MSUNLOCK() 

                Aviso("Atenção","Registro disponivel para nova aprovação apos os ajustes necessarios",{"Ok"},2)

            Endif

            Return 
        Endif
    Else
        Aviso("Atenção","Registro não esta disponivel para aprovação",{"Ok"},2)
        Return 
    Endif

Endif

IF .T. //AVISO("Atenção","Gerar pedido no call center ou faturamento",{"Call center","Faturamento"},2)==1

    // Busca o cliente 
    DbselectArea("ZX5")
    Dbsetorder(1)
    Dbgotop()
    If Dbseek(xFilial("ZX5")+cID)
        cCliente    :=  ZX5_CODSA1
        cLoja       :=  ZX5_LOJSA1
    Endif

    DbselectArea("SA1")
    Dbsetorder(1)
    Dbseek(xFilial("SA1")+cCliente+cLoja)

    cUltitem:='00'
   
    cUanum:=GetSXENum("SUA", "UA_NUM")
    ConfirmSx8()
    
    nItemtot := 0

    DbselectArea("ZX2")
    Dbsetorder(1)
    Dbgotop()
    If Dbseek(xFilial("ZX2")+cID)

        While !Eof() .And. ZX2_ID == cID

            If ZX2_QTDATE <> 0

                cNovoitem    := Soma1(cUltitem)
                cUltitem     := cNovoitem
                nItemtot      := nItemtot+1

                DbselectArea("SB1") 
                DBSETORDER(1)   
                Dbseek(xFilial("SB1")+ZX2->ZX2_CODSB1)
                DbselectArea("ZX2")

                If Reclock("SUB",.T.)

                    REPLACE     SUB->UB_FILIAL  WITH    xFilial("SUB")
                    REPLACE     SUB->UB_ITEM    WITH    cNovoitem
                    REPLACE     SUB->UB_NUM     WITH    cUanum

                    //REPLACE     SUB->UB_ITEMPC  WITH    :=PADL(ALLTRIM(sz8->z8_seq),6,'0')
                    REPLACE     SUB->UB_PRODUTO WITH    SB1->B1_COD
                    REPLACE     SUB->UB_DTVALID WITH    SB1->B1_MVALIDA
                    REPLACE     SUB->UB_UM      WITH    SB1->B1_UM
                    REPLACE     SUB->UB_SEGUM   WITH    SB1->B1_SEGUM

                    If Alltrim(SB1->B1_SEGUM) <> "" .And. SB1->B1_CONV>0

                        If SB1->B1_TIPCONV == 'D'

                            nQTD := ZX2->ZX2_QTDATE*SB1->B1_CONV
                            REPLACE     SUB->UB_QUANT   WITH    nQTD
                            REPLACE     SUB->UB_VRUNIT  WITH    ZX2->ZX2_PRECO/SB1->B1_CONV
                            REPLACE     SUB->UB_VLRITEM WITH    (ZX2->ZX2_PRECO/SB1->B1_CONV)*nQTD
                            
                        Else

                            nQTD := ZX2->ZX2_QTDATE/SB1->B1_CONV
                            REPLACE     SUB->UB_QUANT   WITH    nQTD
                            REPLACE     SUB->UB_VRUNIT  WITH    ZX2->ZX2_PRECO*SB1->B1_CONV
                            REPLACE     SUB->UB_VLRITEM WITH    (ZX2->ZX2_PRECO*SB1->B1_CONV)*nQTD

                        Endif

                    Else

                        nQTD := ZX2->ZX2_QTDATE
                        REPLACE     SUB->UB_QUANT   WITH    nQTD
                        REPLACE     SUB->UB_VRUNIT  WITH    ZX2->ZX2_PRECO
                        REPLACE     SUB->UB_VLRITEM WITH    ZX2->ZX2_PRECO*nQTD

                    Endif

                    //REPLACE     SUB->UB_MPLUCRO WITH    :=sz8->z8_mplucro
                    //REPLACE     SUB->UB_PRESP   WITH    :=if(sz8->z8_prcunit==sz8->z8_prcesp,"S","N")
                    //REPLACE     SUB->UB_CODBIO  WITH    :=sz8->z8_COD
                    //REPLACE     SUB->UB _SEQBIO WITH    :=sz8->z8_seq
                    //REPLACE     SUB->UB_COTCLI  WITH   SZ7->Z7_CODBION
                    //REPLACE     SUB->UB_PRDCLI  WITH   SZ8->Z8_PRODBIO

                    MSUNLOCK()
                    bGera := .T.

                Endif

            Endif

            DbselectArea("ZX2")
            Dbskip()

        Enddo

    Endif

    iF bGera

    If Reclock("SUA",.T.)
        
        REPLACE SUA->UA_FILIAL     WITH    xFilial("SUA")
        REPLACE SUA->UA_NUM        WITH    cUanum
        REPLACE SUA->UA_EMISSAO    WITH    dDatabase
        REPLACE SUA->UA_VEND       WITH    IIF(cLAB=="Sandoz","000164",IIF(cLAB=="Chiesi","000228",IIF(cLAB=="TEVA","000229","")))
        
        REPLACE SUA->UA_MVEND      WITH    Posicione("SA3",1,xFilial("SA3")+IIF(cLAB=="Sandoz","000164",IIF(cLAB=="Chiesi","000228",IIF(cLAB=="TEVA","000229",""))),"A3_NOME")
        
        REPLACE SUA->UA_CLIENTE    WITH    cCliente
        REPLACE SUA->UA_LOJA       WITH    cLoja
        REPLACE SUA->UA_MORIGEM    WITH    'IQ' //:='06'  // bionexo ver SX5 1Z
        REPLACE SUA->UA_PROSPEC    WITH    .F.
        REPLACE SUA->UA_DTLIM      WITH    dDatabase + 2 
        REPLACE SUA->UA_VEND2      WITH    SA1->A1_VEND2 //IIF(cLAB=="Sandoz","000164",IIF(cLAB=="Chiesi","000228",IIF(cLAB=="TEVA","000229","")))

        REPLACE SUA->UA_VOPE       WITH    ""//IIF(cLAB=="Sandoz","000164",IIF(cLAB=="Chiesi","000228",IIF(cLAB=="TEVA","000229","")))
        
        REPLACE SUA->UA_MVLCURT    WITH    SA1->A1_MDIAVLT
        REPLACE SUA->UA_MNITECL    WITH    nItemtot
        
        MSUNLOCK()

    Endif

    eNDIF


    // BLoqueia o registro para alteração    
    If RECLOCK("ZX1", .F.) 

        REPLACE ZX1_STATUS WITH "O"
        REPLACE ZX1_PEDPRO WITH cUanum
        REPLACE ZX1_DATAAP WITH DATE()
        REPLACE ZX1_USER   WITH RetCodUsr()
        REPLACE ZX1_DES    WITH "1" 

        // Destrava o registro
        MSUNLOCK() 

    Endif

    // Gera arquivo retorno
    U_RETIQVIA(cID)

Else

    // Busca o cliente 
    DbselectArea("ZX5")
    Dbsetorder(1)
    Dbgotop()
    If Dbseek(xFilial("ZX5")+cID)
        cCliente    :=  ZX5_CODSA1
        cLoja       :=  ZX5_LOJSA1
    Endif

    // cNum := GetSXENum("SC5", "C5_NUM") // REMOVER PARA GERAÇÃO DE NUMERAÇÃO AUTOMÁTICA PELA ROTINA
    // DADOS DO CABEÇALHO
    // AAdd(aHeader, {"C5_NUM", cNum, NIL}) // REMOVER PARA GERAÇÃO DE NUMERAÇÃO AUTOMÁTICA PELA ROTINA
    AAdd(aHeader, {"C5_TIPO"        , "N",              NIL})
    AAdd(aHeader, {"C5_CLIENTE"     , cCliente,   NIL})
    AAdd(aHeader, {"C5_LOJACLI"     , cLoja,   NIL})
    AAdd(aHeader, {"C5_LOJAENT"     , cLoja,   NIL})
    AAdd(aHeader, {"C5_CONDPAG"     , "001",    NIL})

    DbselectArea("ZX2")
    Dbsetorder(1)
    Dbgotop()
    If Dbseek(xFilial("ZX2")+cID)

        While !Eof() .And. ZX2_ID == cID
            // DADOS DOS ITENS

            DbselectArea("SB1") 
            DBSETORDER(1)   
            Dbseek(xFilial("SB1")+zx2->ZX2_CODSB1)
            DbselectArea("ZX2")

            AAdd(aLine, {"C6_PRODUTO"   , ZX2_CODSB1             , NIL})

            If Alltrim(SB1->B1_SEGUM) <> "" .And. SB1->B1_CONV>0

                AAdd(aLine, {"C6_SEGUM"    , SB1->B1_SEGUM             , NIL})
                            
                If SB1->B1_TIPCONV == 'D'

                    nQTD := ZX2_QTDATE*SB1->B1_CONV
                    AAdd(aLine, {"C6_QTDVEN"    , nQTD           , NIL})

                    AAdd(aLine, {"C6_PRUNIT"    , ZX2_PRECO/SB1->B1_CONV              , NIL})
                    AAdd(aLine, {"C6_PRCVEN"    , ZX2_PRECO/SB1->B1_CONV              , NIL})

//                    AAdd(aLine, {"C6_PRUNIT"    , ZX2_PRECO/nQTD              , NIL})
//                    AAdd(aLine, {"C6_PRCVEN"    , ZX2_PRECO/nQTD              , NIL})
                    //AAdd(aLine, {"C6_VALOR"     , ZX2_PRECO*ZX2_QTDATE   , NIL})

                Else

                    nQTD := ZX2_QTDATE/SB1->B1_CONV
                    AAdd(aLine, {"C6_QTDVEN"    , nQTD             , NIL})

                    AAdd(aLine, {"C6_PRUNIT"    , ZX2_PRECO*SB1->B1_CONV             , NIL})
                    AAdd(aLine, {"C6_PRCVEN"    , ZX2_PRECO*SB1->B1_CONV             , NIL})

//                    AAdd(aLine, {"C6_PRUNIT"    , ZX2_PRECO/nQTD             , NIL})
//                    AAdd(aLine, {"C6_PRCVEN"    , ZX2_PRECO/nQTD              , NIL})
                    //AAdd(aLine, {"C6_VALOR"     , (ZX2_PRECO/nQTD)*ZX2_QTDATE   , NIL})

                Endif

            Else
                AAdd(aLine, {"C6_QTDVEN"    , ZX2_QTDATE             , NIL})
                AAdd(aLine, {"C6_PRUNIT"    , ZX2_PRECO              , NIL})
                AAdd(aLine, {"C6_PRCVEN"    , ZX2_PRECO              , NIL})
                //AAdd(aLine, {"C6_VALOR"     , ZX2_PRECO*ZX2_QTDATE   , NIL})

            Endif
            
            

            AAdd(aLine, {"C6_TES"       , "524"                  , NIL})
            //AAdd(aLine, {"C6_OPER"       , "01"                  , NIL})
            AAdd(aItems, aLine)
            aLine := {}
            Dbskip()

        Enddo

    Endif

    MsExecAuto({|x, y, z| MATA410(x, y, z)}, aHeader, aItems, nOpr)

    // VALIDAÇÃO DE ERRO
    If (lMsErroAuto)

        MostraErro()

        // RollbackSX8() // REMOVER PARA GERAÇÃO DE NUMERAÇÃO AUTOMÁTICA PELA ROTINA
        ConOut(Repl("-", 80))
        ConOut(PadC("MATA410 automatic routine ended with error", 80))
        ConOut(PadC("Ended at: " + Time(), 80))
        ConOut(Repl("-", 80))

    Else

        cPedido := C5_NUM

        // ConfirmSX8() // REMOVER PARA GERAÇÃO DE NUMERAÇÃO AUTOMÁTICA PELA ROTINA
        ConOut(Repl("-", 80))
        ConOut(PadC("MATA410 automatic routine successfully ended", 80))
        ConOut(PadC("Ended at: " + Time(), 80))
        ConOut(Repl("-", 80))

        DbselectArea("ZX1")
        // BLoqueia o registro para alteração    
        If RECLOCK("ZX1", .F.) 

            REPLACE ZX1_STATUS WITH "O"
            REPLACE ZX1_PEDPRO WITH cPedido
            REPLACE ZX1_DATAAP WITH DATE()
            REPLACE ZX1_USER   WITH RetCodUsr()
            REPLACE ZX1_DES    WITH "F" 

            // Destrava o registro
            MSUNLOCK() 

        Endif

        // Gera arquivo retorno
        U_RETIQVIA(cID)
        
    EndIf

Endif

Return
