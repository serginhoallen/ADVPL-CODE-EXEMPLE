#INCLUDE "TOTVS.CH" 


//-------------------------------------------------------------------
/*/{Protheus.doc} ViewMant
View para analisar os itens e custos de manutenção para o equipamento
chamado na tela de escolha de equipamento.
@author  Samuel Schneider
@since   04/06/19
@version 1.0
/*/
//-------------------------------------------------------------------
User Function ViewMant(cCodMaq,cCliente,cLojacli)


Local oDlg    as Object
Local oTxtCli as Object
Local oTxtLoc as Object
Local oLbx    as Object
Local oRadio  as Object
Local oVlrKm  as Object
Local oVlrTot as Object
Local nRadio  as Numeric
Local nVlrKm  as Numeric
Local nVlrTot as Numeric
Local cTxtCli as Character
Local cTxtLoc as Character
Local cEstCli as Character
Local cQtdKm  as Character
Local aCont   as Array
Local lShow   as Logical
Local cMsg    as Character


Local oManutencao as Object

lShow := .F.
oManutencao:= MANUTENCAO():new()
oManutencao:Set(cCodMaq,cCliente,cLojacli)
If oManutencao:GetResult()

    cTxtCli :=  oManutencao:cNomeCli
    cTxtLoc :=  oManutencao:cLocalCli
    cEstCli :=  oManutencao:cEstCli
    aCont   :=  oManutencao:aItens
    cQtdKm  :=  Transform(oManutencao:nQtdKm,PesqPict("SD2","D2_QUANT"))
    nVlrKm  :=  Transform(oManutencao:nValKm,PesqPict("SD2","D2_PRCVEN"))
    nVlrTot :=  Transform(oManutencao:vlrTotal,PesqPict("SD2","D2_PRCVEN"))
    lShow := .T.

EndIf
iF lShow
    DEFINE MSDIALOG oDlg FROM  0,0 TO 290,745 TITLE 'Dados Manutenção Equipamento'  PIXEL 
                    
                @01,03 TO 125,310 LABEL "" OF oDlg  PIXEL

                //@07,005 SAY 'Cliente/Loja:' OF oDlg PIXEL
                @05,005 MSGET oTxtCli VAR cTxtCli Picture "@!"  SIZE 140,9 WHEN .F.  OF oDlg PIXEL
                //@07,005 SAY 'Cidade/Estado:' OF oDlg PIXEL
                @05,150 MSGET oTxtLoc VAR Alltrim(cTxtLoc) Picture "@!"  SIZE 100,9 WHEN .F.  OF oDlg PIXEL
                @05,260 MSGET oTxtLoc VAR alltrim(cEstCli) Picture "@!"  SIZE 40,9 WHEN .F.  OF oDlg PIXEL
                            
                @20,05	LISTBOX oLbx FIELDS;
                        HEADER	'Codigo',; 
                                'Consumivel',; 
                                'Quantidade',; 							
                                'Valor';
                        SIZE 302,103  NOSCROLL OF oDlg PIXEL

                oLbx:SetArray(aCont)	
                oLbx:bLine:={||{	aCont[oLbx:nAt,1],;
                                    Substr(aCont[oLbx:nAt,2],1,15),;
                                    aCont[oLbx:nAt,3],;
                                    aCont[oLbx:nAt,4]}}										

                
                oLbx:nAt := 1
            
                @ 01,312 TO 125,372 LABEL "" OF oDlg PIXEL
            
                @ 08,317 SAY 'Quantidade KM' OF oDlg PIXEL COLOR CLR_RED 
            
                @ 17,318 TO 75,364 LABEL "" OF oDlg PIXEL
                @ 20,319 RADIO oRadio VAR nRadio 3D SIZE 43,16;
                            ITEMS cQtdKm OF oDlg;
                            ON CLICK (oRadio:SetFocus());
                            WHEN .T. PIXEL
            
             
                @ 80,317 SAY 'Valor Km' OF oDlg PIXEL COLOR CLR_RED 
            
                @ 90,315 MSGET oVlrKm VAR nVlrKm SIZE 47,10 WHEN .F. OF oDlg PIXEL

                @ 103,317 SAY 'Valor Total' OF oDlg PIXEL COLOR CLR_RED
                @ 110,315 MSGET oVlrTot VAR nVlrTot SIZE 47,10 WHEN .F. OF oDlg PIXEL

                DEFINE SBUTTON FROM 130,345 TYPE 01 ENABLE ONSTOP 'Sair' OF oDlg ACTION (oDlg:End()) 
                    
            ACTIVATE MSDIALOG oDlg CENTERED
Else
   
    cMsg := 'Não Encontrado' + CRLF
    cMsg += 'Equipamento não vinculado ao cadastro de Manutenções.' + CRLF
    Help(NIL ,NIL, 'NOT FOUND',NIL , cMsg, 1, 0, NIL, NIL, NIL, NIL, NIL, {"Contate o setor Responsavel"})

EndIf

Return