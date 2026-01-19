//Bibliotecas
#Include "Protheus.ch"
  
 /*--------------------------------------------------------------------------------------------------------------*
 | P.E.:  MT120TEL                                                                                              |
 | Desenv: Henrique Martins - 17/08/22                                                                          |
 | Desc:  Ponto de Entrada para adicionar campos no cabeçalho do pedido de compra                               |
 | Link:  http://tdn.totvs.com/display/public/mp/MT120TEL                                                       |
 *--------------------------------------------------------------------------------------------------------------*/
 
User Function MT120TEL()

    Local aArea     := GetArea()
    Local oDlg      := PARAMIXB[1] 
    Local aPosGet   := PARAMIXB[2]
    Local nOpcx     := PARAMIXB[4]
    Local nRecPC    := PARAMIXB[5]
    Local lEdit     := IIF(nOpcx == 3 .Or. nOpcx == 4 .Or. nOpcx ==  9, .T., .F.) //Somente será editável, na Inclusão, Alteração e Cópia
    Local oXObsAux
    Public cXEmail  := ""
    Public cXTel    := ""
    Public cXEndEnt := ""
    Public cDescFil := ""

    AAdd( aTitles, 'Duplicatas' ) //Nome do folder que será adicionado

  //aSM0 := FWSM0Util():GetSM0Data( CEMPANT , CFILANT)
 
    //Define o conteúdo para os campos
    SC7->(DbGoTo(nRecPC))
    If nOpcx == 3
        cXEmail  := Alltrim(POSICIONE('SY1',3,XFILIAL('SY1')+RetCodUsr(),'Y1_EMAIL'))
        cXTel    := Alltrim(POSICIONE('SY1',3,XFILIAL('SY1')+RetCodUsr(),'Y1_TEL'))
        cXEndEnt := CriaVar("C7_XENDENT",.F.)
        cDescFil := Alltrim(Posicione("SM0",1,"01"+cFilialEnt,"M0_FILIAL"))
    Else
        cXEmail  := SC7->C7_XEMAIL
        cXTel    := SC7->C7_XTEL
        cXEndEnt := SC7->C7_XENDENT
        cDescFil := Alltrim(Posicione("SM0",1,"01"+cFilialEnt,"M0_FILIAL"))
    EndIf
 
    //Criando na janela o campo Email e Tel
    @ 062, aPosGet[1,08] - 012 SAY Alltrim("E-mail") OF oDlg PIXEL SIZE 050,006
    @ 061, aPosGet[1,09] - 006 MSGET oXObsAux VAR cXEmail;
    PICTURE PesqPict('SC7','C7_XEMAIL') F3 CpoRetF3('C7_XEMAIL') SIZE 080, 006 OF oDlg COLORS 0, 16777215 PIXEL 
    oXObsAux:bHelp := {|| ShowHelpCpo( "C7_XEMAIL", {GetHlpSoluc("C7_XEMAIL")[1]}, 5  )}

    //Criando na janela o campo Email e Tel
    @ 062, aPosGet[1,12]+10 SAY Alltrim("Tel") OF oDlg PIXEL SIZE 019,006
    @ 061, aPosGet[1,7]+15 MSGET oXObsAux VAR cXTel;
    F3 CpoRetF3('C7_XTEL') SIZE 045, 006 OF oDlg COLORS 0, 16777215 PIXEL 
    oXObsAux:bHelp := {|| ShowHelpCpo( "C7_XTEL", {GetHlpSoluc("C7_XTEL")[1]}, 5  )}

    //Criando na janela o campo Descricao Filial Entrega
    @ 050, aPosGet[1,12]-45 SAY Alltrim("End Entr") OF oDlg PIXEL SIZE 050,006
    @ 049, aPosGet[1,7]-40 MSGET oXObsAux VAR cXEndEnt;
    When .T. SIZE 100, 006 OF oDlg COLORS 0, 16777215 PIXEL 
 
    //Se não houver edição, desabilita os gets
    If !lEdit
        oXObsAux:lActive := .F.
    EndIf
 
    RestArea(aArea)
Return
