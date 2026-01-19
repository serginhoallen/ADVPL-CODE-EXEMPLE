#include "totvs.ch" 
      
/*/{Protheus.doc} F110FIL

PE F110FIL sera utilizado como chave de filtro complementar para Indregua
da selecao de titulos para baixa automatica a receber.

@type function	
@author Thabata Leite
@since 01/10/2023
/*/
User function F110FIL()

Local cFilSQL := ""
Local cMsg    := ""
Local cCnpj   := Space(20)

Private oDlg

cMsg := "Deseja Filtrar os Titulos por CNPJ ?" 

If ( MsgYesNo(cMsg,"Atencao") )
				
    DEFINE MSDIALOG oDlg TITLE "Filtrar Titulos a Receber" FROM 379,492 TO 468,795 PIXEL

    @ 005,050 MSGET cCnpj SIZE 60, 11 OF oDlg PIXEL  
    @ 006,009 Say "CNPJ do Cliente" Size 047,008 COLOR CLR_BLUE PIXEL OF oDlg


    DEFINE SBUTTON FROM 028,120 TYPE 1 ENABLE OF oDlg ACTION (cFilSQL:=grvOk(cCnpj),oDlg:End())

    ACTIVATE MSDIALOG oDlg CENTERED

EndIf

Return cFilSQL

Static Function grvOk(cCnpj)

Local cFilSQL  := ""
Local cCliente := ""
Local cLoja    := ""

If !Empty(cCnpj)

    //Retirando caracteres
    cCnpj := StrTran(cCnpj, ".", "")
    cCnpj := StrTran(cCnpj, "/", "")
    cCnpj := StrTran(cCnpj, "-", "")

    cCliente := Posicione("SA1",3,xFilial("SA1")+Alltrim(cCnpj),"A1_COD")
    cLoja    := Posicione("SA1",3,xFilial("SA1")+Alltrim(cCnpj),"A1_LOJA")
EndIf

If !Empty(cCliente) .and. !Empty(cCnpj)
    cFilSQL += " E1_CLIENTE = '" + cCliente + "' AND E1_LOJA = '" + cLoja + "' "
EndIf


Return cFilSQL
