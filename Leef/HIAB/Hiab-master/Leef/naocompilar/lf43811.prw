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
    //AADD(aPrdA,'E53')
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
    AADD(aPrdA,'I50')
    //AADD(aPrdA,'IN0')
    //AADD(aPrdA,'IN1')
    //AADD(aPrdA,'IN4')
    AADD(aPrdA,'PE')
    //AADD(aPrdA,'PP')
    //AADD(aPrdA,'SC0')
    for _xn:=1 to len(aPrdA)
        ConOut("####  LF43811 - ASSIS - Processando Grupo de Produtos iniciados por : '"+aPrdA[_xn]+"' "+Time())
        Processa({|| LfAjEstru(aPrdA[_xn])})
        ConOut("####  LF43811 - ASSIS - Final do Grupo de Produtos '"+aPrdA[_xn]+"' "+Time())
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
            if alltrim(cCodPai)<>''
                ///*
                //====  AQUI SERA FEITA A INCLUSAO DO ITEM MOD  ====
            //*/
                aGets := {}
                aadd(aGets, {"G1_COD"  ,cCodPai    ,NIL})
                aadd(aGets, {"G1_COMP"  ,cITEM_MOD           ,NIL})
                aadd(aGets, {"G1_TRT"       ,Space(3)            ,NIL} )
                aadd(aGets, {"G1_QUANT"     ,1                   ,NIL} )
                aadd(aGets, {"G1_PERDA"     ,0                   ,NIL} )
                aadd(aGets, {"G1_INI"       ,dDataBase           ,NIL} )
                aadd(aGets, {"G1_FIM"       ,CTOD("31/12/49")    ,NIL} )
                aadd(aItensSG1,aGets)
                // Alert("Acumulado dados  do Produto "+cCodPai + "  Levando na Array aTSG1 ")
                aadd(aTSG1,{aCabSG1,aItensSG1})
            endif
            cCodPai := SG1->G1_COD
            SB1->(DbSetOrder(1))
            SB1->(DbGotop())
            SB1->(dbSeek(xFilial('SB1')+cCodPai))
            if SB1->(Eof())
                ConOut('####  LF43811 - ASSIS - Codigo PAI   ['+cCodPai+'] nao existe na SB1 !')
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
            lTemPai:= .T.
            aCabSG1   := {}
            aItensSG1 := {}
            aCabSG1   := {;
                {"G1_COD"       ,cCodPai           ,NIL},;
                {"G1_QUANT"     ,1                 ,NIL},;
                {"NIVALT"       ,"S"               ,NIL}} //A variavel NIVALT eh utilizada pra recalcular ou nao a estrutura
        endif
        aGets := {}
        aadd(aGets, {"G1_COD"  ,cCodPai   ,NIL})
        aadd(aGets, {"G1_COMP"  ,SG1->G1_COMP      ,NIL})
        aadd(aGets, {"G1_TRT"  ,SG1->G1_TRT  ,NIL})
        aadd(aGets, {"G1_QUANT"  ,SG1->G1_QUANT  ,NIL})
        aadd(aGets, {"G1_PERDA"  ,SG1->G1_PERDA  ,NIL})
        aadd(aGets, {"G1_INI"  ,SG1->G1_INI  ,NIL})
        aadd(aGets, {"G1_FIM"  ,SG1->G1_FIM  ,NIL})
        aadd(aItensSG1,aGets)
        SG1->(DbSkip())
    End do
    IF lTemPai
        aGets := {}
        aadd(aGets, {"G1_COD"  ,cCodPai   ,NIL})
        aadd(aGets, {"G1_COMP"  ,cITEM_MOD          ,NIL})
        aadd(aGets, {"G1_TRT"       ,Space(3)           ,NIL})
        aadd(aGets, {"G1_QUANT"     ,1                  ,NIL})
        aadd(aGets, {"G1_PERDA"     ,0                  ,NIL})
        aadd(aGets, {"G1_INI"       ,dDataBase      ,NIL})
        aadd(aGets, {"G1_FIM"       ,CTOD("31/12/49")   ,NIL})
        aadd(aItensSG1,aGets)
        aadd(aTSG1,{aCabSG1,aItensSG1})
    ENDIF
    //MemoWrite("C:\leef\aTSG1.TXT", VarInfo("Tckt-43811", aTSG1 , , .F.))
    ProcRegua(len(aTSG1))
    IncProc("Ajustando de Estrutura dos Produtos que iniciam com '"+_LfCodPrd+"' - inclusão do item :"+cITEM_MOD)
    ConOut("####  LF43811 - ASSIS - Produtos iniciados por '"+_LfCodPrd+"' - Existem ("+str(len(aTSG1),3)+" Produtos Para Alterar !")
    if len(aTSG1)>0
        For A_xnA := 1 to len (aTSG1)
            aCab :=aTSG1[A_xnA,1]
            aItem :=aTSG1[A_xnA,2]
            IncProc('inclusão do ['+cITEM_MOD+'] na Estrutura do Produto ['+alltrim(aCab[1,2])+']')

            ConOut('####  LF43811 - ASSIS - inclusão do  ['+cITEM_MOD+'] na Estrutura do Produto ['+alltrim(aCab[1,2])+']')
            ConOut("####  LF43811 - ASSIS - Inicio: MSExecAuto({|x,y,z| mata200(x,y,z)},aCab,aItem,4) "+Time())
            // Begin Transaction
            MSExecAuto({|x,y,z| mata200(x,y,z)},aCab,aItem,4) //AlteraÃ§Ã£o
            ConOut("####  LF43811 - ASSIS - Finalizando : Produto "+aCab[1,2]+" "+Time())
            If lMSErroAuto
                _Oerro:=Mostraerro()
                ConOut("####  LF43811 - ASSIS - Ferrou de erro no MSexecAuto "+Time()+ " -- MsErroAuto->"+_Oerro)
                DisarmTransaction()
            Else
                ConOut("####  LF43811 - ASSIS - A estrutura do Produto "+aCab[1,2]+" foi Alterada com sucesso !!!")
            Endif
            // End Transition
        Next A_xnA
    endif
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
