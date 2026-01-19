#Include "Protheus.ch"

/*__________________________________________________________________________
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦Funcao    ¦ MT120FOL  ¦ Autor ¦João Elso      ¦ Data ¦ 2020/06/02	  ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦E-mail	 ¦ joaoelsovieira@gmail.com									  ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦LOCALIZAÇÃO :Function A120PEDIDO - Função do Pedido de Compras         ¦¦¦
¦¦¦responsavel pela inclusao, alteracao, exclusao e copia dos PCs.        ¦¦¦                                         ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦EM QUE PONTO : Se encontra dentro da rotina que monta a dialog do      ¦¦¦
¦¦¦pedido de compras antes  da montagem dos folders e da chamada da       ¦¦¦
¦¦¦getdados.                                                              ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦ Uso      ¦Concebra                                                    ¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
*/

User Function MT120FOL( )
    Local aArea     := GetArea()
    Local nOpc    := PARAMIXB[1]
    Local aPosGet := PARAMIXB[2]
    Local lEdit     := IIF(nOpc == 3 .Or. nOpc == 4 .Or. nOpc ==  9, .T., .F.) //Somente será editável, na Inclusão, Alteração e Cópia
    local cSay := "Obs Envio"
    local cSay2 := "Resp. Carga"
    Local oXObs
    local oRespCarg


    Public cXObs := ""
    Public cRespCarg := ""

    //Define o conteúdo para os campos
    SC7->(DbGoTo(nRecPC))
    If nOpc == 3
        cXObs := CriaVar("C7_XOBS",.F.)
        cRespCarg := CriaVar("C7_XRCARG",.F.)
    Else
        cXObs := SC7->C7_XOBS
        cRespCarg := SC7->C7_XRCARG
    EndIf

    
   
        @ 006,aPosGet[1,1] SAY cSay OF oFolder:aDialogs[7] PIXEL SIZE 070,009
        @ 005,aPosGet[1,2] MSGET oXObs  VAR cXObs OF oFolder:aDialogs[7] PIXEL SIZE 100, 006
        oXObs:bHelp := {|| ShowHelpCpo( "C7_XOBS", {GetHlpSoluc("C7_XOBS")[1]}, 5  )}

        @ 021,aPosGet[1,1] SAY cSay2 OF oFolder:aDialogs[7] PIXEL SIZE 070,009
        @ 020,aPosGet[1,2] MSGET oRespCarg  VAR cRespCarg OF oFolder:aDialogs[7] PIXEL SIZE 100, 006
         oRespCarg:bHelp := {|| ShowHelpCpo( "C7_XRCARG", {GetHlpSoluc("C7_XRCARG")[1]}, 5  )}

       //Se não houver edição, desabilita os gets
    If !lEdit
        oXObs:lActive := .F.
        oRespCarg:lActive := .F.
    EndIf
    
     RestArea(aArea)
Return Nil