//{IX} ================================================================================
//{IX} 000015 = User Function Leef43811    // Fontes desenvolvimento para alimentar em LOTE as estruturas da SG1 de um novo item baseada em um filtro.
//{IX} 000064 = Static Function LfAjEstru(_LfCodPrd)   // Função que Executa oi Ajuste da Estrutura
//{IX} 000159 = Static Function JaExistStru(_cCodPai,_cITEM_MOD)  // Função para verificar se já existe o item na Estrutura de um Produto
//{IX} ================================================================================
#INCLUDE "PROTHEUS.CH"
#INCLUDE "TOTVS.CH"
#INCLUDE "RWMAKE.CH"
#INCLUDE "TOPCONN.CH"
#INCLUDE "TBICONN.CH"
#INCLUDE "RPTDEF.CH"
#INCLUDE "FWPrintSetup.ch"
#INCLUDE "ap5mail.ch"

User Function Leef43811    // Fontes desenvolvimento para alimentar em LOTE as estruturas da SG1 de um novo item baseada em um filtro.
    Local aArea  := GetArea()
    Local aAreaSG1 := SG1->(GetArea())
    Local aPrdA     :={}
    Local _xn       := 0
    Private cITEM_MOD := "MOD122008"
    SB1->(DbSetOrder(1))
    if !(SB1->(DbSeek(xFilial("SB1")+cITEM_MOD)))
        Alert("Código "+cITEM_MOD+ " não encontrado ! Operação não será realizada")
        return
    endif
    //AADD(aPrdA,'E11')
    //AADD(aPrdA,'E13')
    //AADD(aPrdA,'E17')
    //AADD(aPrdA,'E21')
    //AADD(aPrdA,'E09')
    //AADD(aPrdA,'E25')
    //AADD(aPrdA,'E30')
    //AADD(aPrdA,'E35')
    //AADD(aPrdA,'E45')
    //AADD(aPrdA,'E50')
    AADD(aPrdA,'E53')
    //AADD(aPrdA,'E62')
    //AADD(aPrdA,'EN4')
    //AADD(aPrdA,'EN5')
    //AADD(aPrdA,'EP0')
    //AADD(aPrdA,'EP1')
    //AADD(aPrdA,'EP2')
    //AADD(aPrdA,'ES4')
    //AADD(aPrdA,'I04')
    //AADD(aPrdA,'I07')
    //AADD(aPrdA,'I09')
    //AADD(aPrdA,'I10')
    //AADD(aPrdA,'I12')
    //AADD(aPrdA,'I16')
    //AADD(aPrdA,'I20')
    //AADD(aPrdA,'I35')
    //AADD(aPrdA,'I40')
    //AADD(aPrdA,'I43')
    //AADD(aPrdA,'I45')
    //AADD(aPrdA,'I50')
    //AADD(aPrdA,'IN0')
    //AADD(aPrdA,'IN1')
    //AADD(aPrdA,'IN4')
    //AADD(aPrdA,'PE')
    //AADD(aPrdA,'PP')
    //AADD(aPrdA,'SC0')
    for _xn:=1 to len(aPrdA)
        Processa({|| LfAjEstru(aPrdA[_xn])})
    next _xn
    RestArea( aAreaSG1 )
    RestArea( aArea )
Return

Static Function LfAjEstru(_LfCodPrd)   // Função que Executa oi Ajuste da Estrutura
    Local aTSG1     := {}
    Local aItensSG1 := {}
    Local aCabSG1   := {}
    Local cCodPai   := ''
    Local aGets     := {}
    Local A_xnA      := 0
    Private lMSErroAuto := .F.
    Private _Oerro   :=''
    SG1->(dbSetOrder(1))
    SG1->(DbGoTop())
    SG1->(dbSeek(xFilial('SG1')+_LfCodPrd,.f.))
    cCodPai:=''
    aTSG1:={}
    lTemPai:= .F.
    Do While !(SG1->(Eof()))
        if left(SG1->G1_COD,len(_LfCodPrd)) <> _LfCodPrd
            SG1->(DbGoBottom())
            exit
        endif
        if SG1->G1_COD<>cCodPai
            cCodPai := SG1->G1_COD
            cAliasTmp:="EsTMP"
            Estrut2(cCodPai, 1, cAliasTmp)
            While ! (cAliasTmp)->(EoF())
                Alert("Produto: " + (cAliasTmp)->CODIGO + ", Componente: " + (cAliasTmp)->COMP + ", Quantidade: " + cValToChar((cAliasTmp)->QUANT))
                (cAliasTmp)->(DbSkip())
            EndDo
            FIMESTRUT2()
        endif
        SG1->(DbSkip())
    End do
Return




Static Function JaExistStru(_cCodPai,_cITEM_MOD)  // Função para verificar se já existe o item na Estrutura de um Produto
    Local lTemcMOD := .F.
    Local _aAreaSG1 := SG1->(GetArea())
    SG1->(dbSetOrder(1))
    SG1->(DbGoTop())
    SG1->(dbSeek(xFilial('SG1')+_cCodPai,.f.))
    Do While !(SG1->(Eof()))
        if SG1->G1_COD <> _cCodPai
            SG1->(DbGoBottom())
            exit
        endif
        if alltrim(SG1->G1_COMP)=_cITEM_MOD
            lTemcMOD := .T.
            exit
        endif
        SG1->(DbSkip())
    End do
    RestArea( _aAreaSG1 )
Return(lTemcMOD)
