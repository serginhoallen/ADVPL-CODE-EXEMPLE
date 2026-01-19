#include "totvs.ch" 
      
/*/{Protheus.doc} M410FSQL

PE para realizar filtro na mbrowse da rotina de pedido de venda
PE executado antes da montagem da mbrowse

@type function	
@author Thabata Leite
@since 01/10/2023
/*/
User function M410FSQL()

Local cFilSQL := ""
Local cMsg    := ""
Local nValor  := 0
Local cCnpj   := Space(20)

Private cPict := PesqPict('SC5','C5_PARC1')
Private oDlg


cMsg := "Deseja Filtrar os Pedidos de Venda por CNPJ e\ou Valor Parcela 1 ? '" 

If ( MsgYesNo(cMsg,"Atencao") )
				
    DEFINE MSDIALOG oDlg TITLE "Filtrar Pedidos" FROM 379,492 TO 468,795 PIXEL

    @ 005,050 MSGET cCnpj SIZE 60, 11 OF oDlg PIXEL  
    @ 006,009 Say "CNPJ do Cliente" Size 047,008 COLOR CLR_BLUE PIXEL OF oDlg

    @ 025,050 MSGET nValor Picture cPict SIZE 50, 11 OF oDlg PIXEL 
    @ 026,009 Say "Valor do Pedido: " Size 047,008 COLOR CLR_BLUE PIXEL OF oDlg

    DEFINE SBUTTON FROM 028,120 TYPE 1 ENABLE OF oDlg ACTION (cFilSQL:=grvOk(cCnpj , nValor),oDlg:End())

    ACTIVATE MSDIALOG oDlg CENTERED

EndIf

Return cFilSQL

Static Function grvOk(cCnpj , nValor)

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
    cFilSQL += " C5_CLIENTE = '" + cCliente + "' .AND. C5_LOJACLI = '" + cLoja + "' "
EndIf

If !Empty(nValor) .and. nValor > 0
    If Empty(cFilSQL)
        cFilSQL += " C5_PARC1 = " + ValToSql(nValor) + " "
    else
        cFilSQL += " .AND. C5_PARC1  = " +  ValToSql(nValor) + " "
    EndIf    
EndIf


Return cFilSQL
