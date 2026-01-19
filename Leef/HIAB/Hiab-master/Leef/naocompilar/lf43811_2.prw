//{IX} ================================================================================
//{IX} 000015 = User Function Leef43811    // Fontes desenvolvimento para alimentar em LOTE as estruturas da SG1 de um novo item baseada em um filtro.
//{IX} 000064 = Static Function LfAjEstru(_LfCodPrd)   // FunÃ§Ã£o que Executa oi Ajuste da Estrutura
//{IX} 000159 = Static Function JaExistStru(_cCodPai,_cITEM_MOD)  // FunÃ§Ã£o para verificar se jÃ¡ existe o item na Estrutura de um Produto
//{IX} ================================================================================
#INCLUDE "PROTHEUS.CH"
#INCLUDE "TOTVS.CH"
#INCLUDE "RWMAKE.CH"
#INCLUDE "TOPCONN.CH"
#INCLUDE "TBICONN.CH"
#INCLUDE "RPTDEF.CH"
#INCLUDE "FWPrintSetup.ch"
#INCLUDE "ap5mail.ch"

User Function Lf43811A    // Fontes desenvolvimento para alimentar em LOTE as estruturas da SG1 de um novo item baseada em um filtro.
    Local aArea  := GetArea()
    Local aAreaSG1 := SG1->(GetArea())
    Local aPrdA     :={}
    Local _xn       := 0
    Private cITEM_MOD := "MOD122008"
    SB1->(DbSetOrder(1))
    if !(SB1->(DbSeek(xFilial("SB1")+cITEM_MOD)))
        Alert("Código "+cITEM_MOD+ " não encontrado ! Operação não ser  realizada")
        return
    endif
    FAZCC()
    AADD(aPrdA,'E11')
    AADD(aPrdA,'E13')
    AADD(aPrdA,'E17')
    AADD(aPrdA,'E21')
    AADD(aPrdA,'E09')
    AADD(aPrdA,'E25')
    AADD(aPrdA,'E30')
    AADD(aPrdA,'E35')
    AADD(aPrdA,'E45')
    AADD(aPrdA,'E50')
    AADD(aPrdA,'E53')
    AADD(aPrdA,'E62')
    AADD(aPrdA,'EN4')
    AADD(aPrdA,'EN5')
    AADD(aPrdA,'EP0')
    AADD(aPrdA,'EP1')
    AADD(aPrdA,'EP2')
    AADD(aPrdA,'ES4')
    AADD(aPrdA,'I04')
    AADD(aPrdA,'I07')
    AADD(aPrdA,'I09')
    AADD(aPrdA,'I10')
    AADD(aPrdA,'I12')
    AADD(aPrdA,'I16')
    AADD(aPrdA,'I20')
    AADD(aPrdA,'I35')
    AADD(aPrdA,'I40')
    AADD(aPrdA,'I43')
    AADD(aPrdA,'I45')
    AADD(aPrdA,'I50')
    AADD(aPrdA,'IN0')
    AADD(aPrdA,'IN1')
    AADD(aPrdA,'IN4')
    AADD(aPrdA,'PE')
    AADD(aPrdA,'PP')
    AADD(aPrdA,'SC0')
    for _xn:=1 to len(aPrdA)
        ConOut("####  LF43811 - ASSIS - Processando Grupo de Produtos iniciados por : '"+aPrdA[_xn]+"' "+Time())
        Processa({|| LfAjEstru(aPrdA[_xn])})
        ConOut("####  LF43811 - ASSIS - Final do Grupo de Produtos '"+aPrdA[_xn]+"' "+Time())
    next _xn
    RestArea( aAreaSG1 )
    RestArea( aArea )
Return

Static Function LfAjEstru(_LfCodPrd)   // FunÃ§Ã£o que Executa oi Ajuste da Estrutura
    Local cCodPai   := ''
    Local A_xnA      := 0
    Private lMSErroAuto := .F.
    Private _Oerro   :=''
    conout('## NA ROTINA COM _LfCodPrd = '+ _LfCodPrd)
    SG1->(dbSetOrder(1))
    SG1->(DbGoTop())
    SG1->(dbSeek(xFilial('SG1')+_LfCodPrd,.f.))
    cCodPai:=''
    aTSG1:={}
    Do While !(SG1->(Eof()))
        if left(SG1->G1_COD,len(_LfCodPrd)) <> _LfCodPrd
            SG1->(DbGoBottom())
            exit
        endif
        if SG1->G1_COD<>cCodPai
            if alltrim(cCodPai)<>''
                if JaExistStru(cCodPai,cITEM_MOD)
                    cCodPai:= ''
                    SG1->(DbSkip())
                    loop
                endif
                nReg := SG1->R_E_C_N_O_
                RecLock("SG1",.T.)
                SG1->G1_FILIAL := xfilial("SG1")
                SG1->G1_COD := cCodPai
                SG1->G1_COMP  := cITEM_MOD
                SG1->G1_QUANT  :=1
                SG1->G1_FIXVAR :="V"
                SG1->G1_NIV  :='01'
                SG1->G1_NIVINV := '99'
                SG1->G1_INI := ctod("01/01/2017")
                SG1->G1_FIM    :=ctod("31/12/2049")
                SG1->G1_REVFIM := 'ZZZ'
                SG1->G1_VLCOMP := 'N'
                MSUNLOCK()
                conout('####  LF43811A - ASSIS - INCLUIDO '+cITEM_MOD+' No Pai -> '+ cCodPai)
                SG1-->(DbGoto(nReg))
            endif
            cCodPai := SG1->G1_COD
            SB1->(DbSetOrder(1))
            SB1->(DbGotop())
            SB1->(dbSeek(xFilial('SB1')+cCodPai))
            if SB1->(Eof())
                ConOut('####  LF43811A - ASSIS - Codigo PAI   ['+cCodPai+'] nao existe na SB1 !')
                Do While (SG1->G1_COD)=cCodPai
                    SG1->(DbSkip())
                End do
                cCodPai:= ''
                loop
            endif
            if JaExistStru(cCodPai,cITEM_MOD)
                cCodPai:= ''
                SG1->(DbSkip())
                loop
            endif
        endif
        SG1->(DbSkip())
    End do
    if alltrim(cCodPai)<>''
        RecLock("SG1",.T.)
        SG1->G1_FILIAL := xfilial("SG1")
        SG1->G1_COD := cCodPai
        SG1->G1_COMP  := "MOD122008"
        SG1->G1_QUANT  :=1
        SG1->G1_FIXVAR :="V"
        SG1->G1_NIV  :='01'
        SG1->G1_NIVINV := '99'
        SG1->G1_INI := ctod("01/01/2017")
        SG1->G1_FIM    :=ctod("31/12/2049")
        SG1->G1_REVFIM := 'ZZZ'
        SG1->G1_VLCOMP := 'N'
        MSUNLOCK()
        conout('####  LF43811A - ASSIS - INCLUIDO '+cITEM_MOD+' No Pai -> '+ cCodPai)
    endif
Return



Static Function JaExistStru(_cCodPai,_cITEM_MOD)  // FunÃ§Ã£o para verificar se jÃ¡ existe o item na Estrutura de um Produto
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
