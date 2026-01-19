#Include "Protheus.ch"
#Include "Topconn.ch"
#Include "Tbiconn.ch"        
#Include "TOTVS.ch"     
#include "rwmake.ch"
                        /*
#INCLUDE "XMLXFUN.CH"
#INCLUDE "SHELL.CH"    
#INCLUDE "COLORS.CH"
#INCLUDE "RPTDEF.CH"
#INCLUDE "FWPrintSetup.ch"
#include "ap5mail.ch"     */
 
//Constantes
#Define CLR_AZUL      RGB(058,074,119)                                  //Cor Azul
 
//Variaveis
Static COL_T1   := 001              //Primeira Coluna da tela
Static COL_T2   := 123              //Segunda Coluna da tela
Static COL_T3   := 245              //Terceira Coluna da tela
Static COL_T4   := 367              //Quarta Coluna da tela
Static ESP_CAMPO    := 038              //Espacamento do campo para coluna
Static TAM_FILIAL   := FWSizeFilial()   //Tamanho do campo Filial
 
/*/{Protheus.doc} zCadSX6
Lista parametros ao usuario com as opcoes de incluir, alterar e excluir
@author Atilio
@since 14/11/2014
@version 1.0
    @param aParams, Array, Parametros que serao listados ao usuario para edicao
    @param lCombo, Logico, Define se os parametros serao mostrados em combo quando houver inclusao
    @param lDelet, Logico, Define se sera possivel a exclusao de parametros
    @example
    aParams := { "MV_X_AMBOF","MV_X_USERS"}
    u_zCadSX6(aParams, .T., .T.)
/*/
 
User Function LE001TI(aParams, lCombo, lDelet)
    Local aArea   := GetArea()
    Local aAreaX6 := SX6->(GetArea())
    Local nAtual  := 0
    Local nColuna := 6  
    Local cParametr := ""
    Default lCombo := .T.
    Default lDelet := .F.
    Default aParams := {}
    Private lComboPvt := lCombo
    Private aParamsPvt := {}
    Private cParamsPvt := ""
	 
    //Tamanho da Janela
    Private aTamanho := MsAdvSize()
    Private nJanLarg := aTamanho[5]
    Private nJanAltu := aTamanho[6]
    Private nColMeio := (nJanLarg)/4
    Private nEspCols := ((nJanLarg/2)-12)/4
    COL_T1  := 003
    COL_T2  := COL_T1+nEspCols
    COL_T3  := COL_T2+nEspCols
    COL_T4  := COL_T3+nEspCOls
	 
    //Objetos graficos
    Private oDlgSX6
	 
    //GetDados
    Private oMsGet
    Private aHeader     := {}
    Private aCols       := {}
	 
    //Botoes
    Private aButtons    := {}
    
    //Parâmetros editaveis        
    cParametr := getMV("LE_PARAMET")
    aParams := strtokarr(cParametr, ',')
    
    aAdd(aButtons,{"Incluir",    "{|| fInclui()}", "oBtnInclui"})
    aAdd(aButtons,{"Alterar",    "{|| fAltera()}", "oBtnAltera"})
    aAdd(aButtons,{"Visualizar", "{|| fVisualiza()}", "oBtnVisual"})
    If lDelet
        aAdd(aButtons,{"Excluir",    "{|| fExclui()}", "oBtnExclui"})
    EndIf
    aAdd(aButtons,{"Sair", "{|| oDlgSX6:End()}", "oBtnSair"})
     
    //Se nao tiver parametros
    If Len(aParams) <= 0
        MsgStop("Parametros devem ser informados!", "Atencao")
        Return
    Else
        aParamsPvt := aParams
        cParamsPvt := ""
         
        //Percorrendo os parametros e adicionando
        For nAtual := 1 To Len(aParamsPvt)
            cParamsPvt += aParamsPvt[nAtual]+";"
        Next
    EndIf
     
    //Adicionando cabecalho
    aAdd(aHeader,{"Filial",     "ZZ_FILIAL",    "@!",   TAM_FILIAL, 0,  ".F.",  ".F.",  "C",    "", ""  ,})
    aAdd(aHeader,{"Parametro",  "ZZ_PARAME",    "@!",   010,        0,  ".F.",  ".F.",  "C",    "", ""  ,})
    aAdd(aHeader,{"Tipo",       "ZZ_TIPO",      "@!",   001,        0,  ".F.",  ".F.",  "C",    "", ""  ,})
    aAdd(aHeader,{"Descricao",  "ZZ_DESCRI",    "@!",   150,        0,  ".F.",  ".F.",  "C",    "", ""  ,})
    aAdd(aHeader,{"Conteudo",   "ZZ_CONTEU",    "@!",   250,        0,  ".F.",  ".F.",  "C",    "", ""  ,})
    aAdd(aHeader,{"RecNo",      "ZZ_RECNUM",    "",     018,        0,  ".F.",  ".F.",  "N",    "", ""  ,})
     
    //Atualizando o aCols
    fAtuaCols(.T.)
     
    //Criando a janela
    DEFINE MSDIALOG oDlgSX6 TITLE "Parametros:" FROM 000, 000  TO nJanAltu, nJanLarg COLORS 0, 16777215 PIXEL
        oMsGet := MsNewGetDados():New(  3,;                                     //nTop
                                            3,;                                     //nLeft
                                            (nJanAltu/2)-33,;                       //nBottom
                                            (nJanLarg/2)-3,;                        //nRight
                                            GD_INSERT+GD_DELETE+GD_UPDATE,;     //nStyle
                                            "AllwaysTrue()",;                       //cLinhaOk
                                            ,;                                      //cTudoOk
                                            "",;                                    //cIniCpos
                                            ,;                                      //aAlter
                                            ,;                                      //nFreeze
                                            999999,;                                //nMax
                                            ,;                                      //cFieldOK
                                            ,;                                      //cSuperDel
                                            ,;                                      //cDelOk
                                            oDlgSX6,;                               //oWnd
                                            aHeader,;                               //aHeader
                                            aCols)                                  //aCols  
        oMsGet:lActive := .F.
     
        //Grupo Legenda
        @ (nJanAltu/2)-30, 003  GROUP oGrpLeg TO (nJanAltu/2)-3, (nJanLarg/2)-3     PROMPT "Acoes: "        OF oDlgSX6 COLOR 0, 16777215 PIXEL
		  
        //Adicionando botoes
        For nAtual := 1 To Len(aButtons)
            @ (nJanAltu/2)-20, nColuna  BUTTON &(aButtons[nAtual][3]) PROMPT aButtons[nAtual][1]   SIZE 60, 014 OF oDlgSX6  PIXEL
            (&(aButtons[nAtual][3]+":bAction := "+aButtons[nAtual][2]))
            nColuna += 63
        Next
    ACTIVATE MSDIALOG oDlgSX6 CENTERED
     
    RestArea(aAreaX6)
    RestArea(aArea)
Return
 
/*---------------------------------------------------------------------*
 | Func:  fInclui                                                      |
 | Autor: Daniel Atilio                                                |
 | Data:  14/11/2014                                                   |
 | Desc:  Funcao de inclusao de parametro                              |
 | Obs.:  /                                                            |
 *---------------------------------------------------------------------*/
 
Static Function fInclui()
    Local nAtual   := oMsGet:nAt
    Local aColsAux := oMsGet:aCols
    Local nPosRecNo:= aScan(aHeader,{|x| AllTrim(x[2]) == "ZZ_RECNUM" })
     
    fMontaTela(3, 0)
Return
 
/*---------------------------------------------------------------------*
 | Func:  fAltera                                                      |
 | Autor: Daniel Atilio                                                |
 | Data:  14/11/2014                                                   |
 | Desc:  Funcao de alteracao de parametro                             |
 | Obs.:  /                                                            |
 *---------------------------------------------------------------------*/
 
Static Function fAltera()
    Local nAtual   := oMsGet:nAt
    Local aColsAux := oMsGet:aCols
    Local nPosRecNo:= aScan(aHeader,{|x| AllTrim(x[2]) == "ZZ_RECNUM" })
     
    //Se tiver recno valido
    If aColsAux[nAtual][nPosRecNo] != 0
        fMontaTela(4, aColsAux[nAtual][nPosRecNo])
    EndIf
Return
 
/*---------------------------------------------------------------------*
 | Func:  fExclui                                                      |
 | Autor: Daniel Atilio                                                |
 | Data:  14/11/2014                                                   |
 | Desc:  Funcao de exclusao de parametro                              |
 | Obs.:  /                                                            |
 *---------------------------------------------------------------------*/
 
Static Function fExclui()
    Local nAtual   := oMsGet:nAt
    Local aColsAux := oMsGet:aCols
    Local nPosRecNo:= aScan(aHeader,{|x| AllTrim(x[2]) == "ZZ_RECNUM" })
     
    //Se tiver recno valido
    If aColsAux[nAtual][nPosRecNo] != 0
        fMontaTela(5, aColsAux[nAtual][nPosRecNo])
    EndIf
Return
 
/*---------------------------------------------------------------------*
 | Func:  fVisualiza                                                   |
 | Autor: Daniel Atilio                                                |
 | Data:  14/11/2014                                                   |
 | Desc:  Funcao de visualizacao de parametro                          |
 | Obs.:  /                                                            |
 *---------------------------------------------------------------------*/
 
Static Function fVisualiza()
    Local nAtual   := oMsGet:nAt
    Local aColsAux := oMsGet:aCols
    Local nPosRecNo:= aScan(aHeader,{|x| AllTrim(x[2]) == "ZZ_RECNUM" })
     
    //Se tiver recno valido
    If aColsAux[nAtual][nPosRecNo] != 0
        fMontaTela(2, aColsAux[nAtual][nPosRecNo])
    EndIf
Return
 
/*---------------------------------------------------------------------*
 | Func:  fAtuaCols                                                    |
 | Autor: Daniel Atilio                                                |
 | Data:  14/11/2014                                                   |
 | Desc:  Funcao que atualiza o aCols com os parametros                |
 | Obs.:  Como a intencao e ter poucos parametros, sempre ele ira      |
 |        percorrer a SX6 e adicionar no aCols                         |
 *---------------------------------------------------------------------*/
Static Function fAtuaCols(lFirst)
    Local aAreaSX6 := SX6->(GetArea())
    aCols := {}
     
    //Selecionando a tabela de parametros e indo ao topo
    DbSelectArea("SX6")
    SX6->(DbGoTop())
     
    //Percorrendo os parametros, e adicionando somente os que estao na filtragem
    While !SX6->(EoF())
        If Alltrim(SX6->X6_VAR) $ cParamsPvt
            aAdd( aCols, {  SX6->X6_FIL,;                                            //Filial
                                SX6->X6_VAR,;                                            //Parametro
                                SX6->X6_TIPO,;                                       //Tipo
                                SX6->X6_DESCRIC+SX6->X6_DESC1+SX6->X6_DESC2,;      //Descricao
                                SX6->X6_CONTEUD,;                                        //Conteudo
                                SX6->(RecNo()),;                                     //RecNo
                                .F.})                                                   //Excluido?
        EndIf
     
        SX6->(DbSkip())
    EndDo
 
    //Se tiver zerada, adiciona conteudo em branco
    If Len(aCols) == 0
        aAdd( aCols, {  "",;        //Filial
                            "",;        //Parametro
                            "",;        //Tipo
                            "",;        //Descricao
                            "",;        //Conteudo
                            0,;         //RecNo
                            .F.})       //Excluido?
    EndIf
 
    //Senao for a primeira vez, atualiza grid
    If !lFirst
        oMsGet:setArray(aCols)
    EndIf
 
    RestArea(aAreaSX6)
Return
 
/*---------------------------------------------------------------------*
 | Func:  fMontaTela                                                   |
 | Autor: Daniel Atilio                                                |
 | Data:  14/11/2014                                                   |
 | Desc:  Funcao que atualiza o aCols com os parametros                |
 | Obs.:  /                                                            |
 *--------------------------------------------------------------------*/
Static Function fMontaTela(nOpcP, nRecP)
    Local nColuna := 6
    Local nEsp := 15
    Local nAtual
    Private nOpcPvt := nOpcP
    Private nRecPvt := nRecP
    Private aOpcTip := {" ", "C - Caracter", "N - Numerico", "L - Logico", "D - Data", "M - Memo"}
    Private oFontNeg := TFont():New("Tahoma")
    Private oDlgEdit
    //Campos
    Private oGetFil, cGetFil
    Private oGetPar, cGetPar
    Private oGetTip, cGetTip
    Private oGetDes, cGetDes
    Private oGetCon, cGetCon
    Private oGetRec, nGetRec
    //Botoes
    Private aBtnPar := {}
    aAdd(aBtnPar,{"Confirmar",   "{|| fBtnEdit(1)}", "oBtnConf"})
    aAdd(aBtnPar,{"Cancelar",    "{|| fBtnEdit(2)}", "oBtnCanc"})
 
    //Se nao for inclusao, pega os campos conforme array
    If nOpcP != 3
        aColsAux := oMsGet:aCols
        nLinAtu  := oMsGet:nAt
        nPosFil  := aScan(aHeader,{|x| AllTrim(x[2]) == "ZZ_FILIAL" })
        nPosPar  := aScan(aHeader,{|x| AllTrim(x[2]) == "ZZ_PARAME" })
        nPosTip  := aScan(aHeader,{|x| AllTrim(x[2]) == "ZZ_TIPO" })
        nPosDes  := aScan(aHeader,{|x| AllTrim(x[2]) == "ZZ_DESCRI" })
        nPosCon  := aScan(aHeader,{|x| AllTrim(x[2]) == "ZZ_CONTEU" })
        nPosRec  := aScan(aHeader,{|x| AllTrim(x[2]) == "ZZ_RECNUM" })
 
        //Atualizando gets
        cGetFil := aColsAux[nLinAtu][nPosFil]
        cGetPar := aColsAux[nLinAtu][nPosPar]
        cGetTip := aColsAux[nLinAtu][nPosTip]
        cGetDes := aColsAux[nLinAtu][nPosDes]
        cGetCon := aColsAux[nLinAtu][nPosCon]
        nGetRec := aColsAux[nLinAtu][nPosRec]
 
        //Caracter
        If cGetTip == "C"
            cGetTip := aOpcTip[2]
        //Numerico
        ElseIf cGetTip == "N"
            cGetTip := aOpcTip[3]
        //Logico
        ElseIf cGetTip == "L"
            cGetTip := aOpcTip[4]
        //Data
        ElseIf cGetTip == "D"
            cGetTip := aOpcTip[5]
        //Memo
        ElseIf cGetTip == "M"
            cGetTip := aOpcTip[6]
        EndIf
 
    //Senao, deixa os campos zerados
    Else
     
        //Atualizando gets
        cGetFil := Space(TAM_FILIAL)
        cGetPar := Space(010)
        cGetTip := aOpcTip[1]
        cGetDes := Space(150)
        cGetCon := Space(250)
        nGetRec := 0
    EndIf
 
    oFontNeg:Bold := .T.
 
    //Criando a janela
    DEFINE MSDIALOG oDlgEdit TITLE "Dados:" FROM 000, 000  TO nJanAltu, nJanLarg COLORS 0, 16777215 PIXEL
        nLinAux := 6
            //Filial
            @ nLinAux    , COL_T1                       SAY             oSayFil PROMPT  "Filial:"                       SIZE 040, 007 OF oDlgEdit COLORS CLR_AZUL                           PIXEL
            @ nLinAux-003, COL_T1+ESP_CAMPO             MSGET           oGetFil VAR     cGetFil                     SIZE 060, 010 OF oDlgEdit COLORS 0, 16777215                        PIXEL
            //Parametro
            @ nLinAux    , COL_T2                       SAY             oSayPar PROMPT  "Parametro:"                    SIZE 040, 007 OF oDlgEdit COLORS CLR_AZUL       FONT oFontNeg       PIXEL
            If lComboPvt
                @ nLinAux-003, COL_T2+ESP_CAMPO         MSCOMBOBOX      oGetPar VAR     cGetPar ITEMS aParamsPvt        SIZE 060, 010 OF oDlgEdit COLORS 0, 16777215                        PIXEL
            Else
                @ nLinAux-003, COL_T2+ESP_CAMPO         MSGET           oGetPar VAR     cGetPar                     SIZE 060, 010 OF oDlgEdit COLORS 0, 16777215    VALID (cGetPar $ cParamsPvt)    PIXEL
            EndIf
            //Tipo
            @ nLinAux    , COL_T3                       SAY             oSayTip PROMPT  "Tipo:"                     SIZE 040, 007 OF oDlgEdit COLORS CLR_AZUL       FONT oFontNeg       PIXEL
            @ nLinAux-003, COL_T3+ESP_CAMPO             MSCOMBOBOX      oGetTip VAR     cGetTip ITEMS aOpcTip       SIZE 060, 010 OF oDlgEdit COLORS 0, 16777215                        PIXEL
            //RecNo
            @ nLinAux    , COL_T4                       SAY             oSayRec PROMPT  "RecNo:"                        SIZE 040, 007 OF oDlgEdit COLORS CLR_AZUL                           PIXEL
            @ nLinAux-003, COL_T4+ESP_CAMPO             MSGET           oGetRec VAR     nGetRec                     SIZE 060, 010 OF oDlgEdit COLORS 0, 16777215                        PIXEL
        nLinAux += nEsp
            //Descricao
            @ nLinAux    , COL_T1                       SAY             oSayDes PROMPT  "Descricao:"                    SIZE 040, 007 OF oDlgEdit COLORS CLR_AZUL       FONT oFontNeg       PIXEL
            @ nLinAux-003, COL_T1+ESP_CAMPO             MSGET           oGetDes VAR     cGetDes                     SIZE 300, 010 OF oDlgEdit COLORS 0, 16777215                        PIXEL
        nLinAux += nEsp
            //Conteudo
            @ nLinAux    , COL_T1                       SAY             oSayCon PROMPT  "Conteudo:"                 SIZE 040, 007 OF oDlgEdit COLORS CLR_AZUL       FONT oFontNeg       PIXEL
            @ nLinAux-003, COL_T1+ESP_CAMPO             MSGET           oGetCon VAR     cGetCon                     SIZE 300, 010 OF oDlgEdit COLORS 0, 16777215                        PIXEL
     
        //Grupo Legenda
        @ (nJanAltu/2)-30, 003  GROUP oGrpLegEdit TO (nJanAltu/2)-3, (nJanLarg/2)-3     PROMPT "Acoes (Confirmacao): "      OF oDlgEdit COLOR 0, 16777215 PIXEL
        //Adicionando botoes
        For nAtual := 1 To Len(aBtnPar)
            @ (nJanAltu/2)-20, nColuna  BUTTON &(aBtnPar[nAtual][3]) PROMPT aBtnPar[nAtual][1]   SIZE 60, 014 OF oDlgEdit  PIXEL
            (&(aBtnPar[nAtual][3]+":bAction := "+aBtnPar[nAtual][2]))
            nColuna += 63
        Next
         
        //Se for visualizacao ou exclusao, todos os gets serao desabilitados
        If nOpcP == 2 .Or. nOpcP == 5
            oGetFil:lActive := .F.
            oGetPar:lActive := .F.
            oGetTip:lActive := .F.
            oGetDes:lActive := .F.
            oGetCon:lActive := .F.
        Else
            //Se for alteracao, desabilita a Filial, Parametro e Tipo
            If nOpcP == 4
                oGetFil:lActive := .F.
                oGetPar:lActive := .F.
                oGetTip:lActive := .F.
            EndIf
        EndIf
         
        //Campo de RecNo sempre sera desabilitado
        oGetRec:lActive := .F.
    ACTIVATE MSDIALOG oDlgEdit CENTERED
Return
 
/*---------------------------------------------------------------------*
 | Func:  fBtnEdit                                                     |
 | Autor: Daniel Atilio                                                |
 | Data:  16/12/2014                                                   |
 | Desc:  Funcao que confirma a tela                                   |
 | Obs.:  /                                                            |
 *---------------------------------------------------------------------*/
 
Static Function fBtnEdit(nConf)
    Local aAreaAux := GetArea()
    local msg:=""
     
    //Se for o Cancelar
    If nConf == 2
        oDlgEdit:End()
    //Se for o Confirmar
    ElseIf nConf == 1
        //Se for visualizar
        If nOpcPvt == 2
            oDlgEdit:End()
             
        //Senao for visualizar
        Else
            //Se for exclusao
            If nOpcPvT == 5
                SX6->(DbGoTo(nRecPvt))
                RecLock("SX6", .F.)
                    DbDelete()
                SX6->(MsUnlock())
                oDlgEdit:End()
            Else
                //Descricao ou conteudo em branco?
                If Empty(cGetDes) .Or. Empty(cGetCon)
                    If !MsgYesNo("O campo <b>Descricao</b> e/ou <b>Conteudo</b> estao com conteudo em branco!<br>Deseja continuar?", "Atencao")
                        Return
                    EndIf
                EndIf
                 
                //Se for inclusao
                If nOpcPvt == 3
                    //Tipo e parametro em branco?
                    If Empty(cGetTip) .Or. Empty(cGetPar)
                        MsgAlert("O campo <b>Parametro</b> e/ou <b>Tipo</b> estao com conteudo em branco!", "Atencao")
                        Return
                    EndIf
                     
                    //Ja existe registro?
                    SX6->(DbGoTop())
                    If (SX6->(DbSeek(cGetFil+cGetPar)))
                        MsgAlert("Filial e Parametro ja existem!", "Atencao")
                        Return
                    EndIf
                     
                    //Travando tabela para inclusao
                    RecLock("SX6", .T.)
                    X6_FIL          := cGetFil
                    X6_VAR          := cGetPar
                    X6_TIPO     := cGetTip
                //Se for alteracao, trava tabela para alteracao
                ElseIf nOpcPvt == 4
                    SX6->(DbGoTo(nRecPvt))
                    RecLock("SX6", .F.)
                EndIf
                vx6conteud:= X6_CONTEUD 
                //Gravando informacoes
                X6_DESCRIC      := SubStr(cGetDes,001,50)
                X6_DESC1        := SubStr(cGetDes,051,50)
                X6_DESC2        := SubStr(cGetDes,101,50)
                X6_CONTEUD      := cGetCon
                SX6->(MsUnlock())
                oDlgEdit:End()
                //--------------------------------------------------------- 
                // Leef - Machado - 17/09/21 - Chamado 56249
                // envia email
                msg:="<html>NOTIFICACAO DE ALTERAÇÃO DE PARAMETRO<br><br>"
                msg+=" EM..........: "+dtoc(date())+" as "+time()+"<br>"
                msg+=" Usuario.....: "+retcodusr()+"-"+usrRetName(retcodusr())+"<br>"
                msg+=" Parametro...: "+cGetPar+"<br>"
                msg+=" Na Filial...: "+cGetFil+"<br>"+"<br>"
                if nOpcPvt==3 // inclusao
                   msg+=" INCLUSAO "+"<br><br>"
                   msg+=" Conteudo....: "+cGetCon+"<br>"
                ElseIf nOpcPvt == 4   // alteracao
                   msg+=" ALTERACAO "+"<br><br>"
                   msg+=" Conteudo Anterior: "+vx6conteud+"<br>"
                   msg+=" Conteudo Atual...: "+cGetCon+"<br>"
                elseif nOpcPvT == 5   // exclusao
                   msg+=" EXCLUSAO "+"<br><br>"
                   msg+=" Conteudo Anterior: "+vx6conteud+"<br>"
                endif
                msg+="</html>"
                vDest:="alt.parametros@utcleaf.com.br"
                //vdest:="machado@leef.com.br"
                _aArq := {}
	            pTit  := "Notificacao de Alteracao de Parametros"
	            _cFrom:= getmv("MV_RELFROM")
                u_dz_enmail(msg,pTit,vDest,,,_aArq,_cFrom)	
                //--------------------------------------------------------- 
            EndIf
        EndIf
         
        //Atualizando a grid
        fAtuaCols(.F.)
    EndIf
     
    RestArea(aAreaAux)
Return
