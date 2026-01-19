#INCLUDE 'PROTHEUS.CH'
#INCLUDE 'RWMAKE.CH'
#INCLUDE 'FONT.CH'
#INCLUDE 'COLORS.CH'

/* ------------------------------------------------------------------------
 * Rotina para alteração da série da pré-nota
 * Eduardo Pessoa - 19/10/2016
 * Autorizado por Thiago Andrade e levantado com Rodrigo Amorim (Zanini)   
 *--------------------------------------------------------------------------
*/

User Function AletraSerie()
                                                                           
Local cSerie := Space(03)
Local nRecF1 := SF1->(Recno())                         
Local cChv   := ""

Private _cFilial := SF1->F1_FILIAL
Private _cDoc    := SF1->F1_DOC
Private _cSerie  := SF1->F1_SERIE
Private _cFornece:= SF1->F1_FORNECE
Private _cLoja   := SF1->F1_LOJA

cChv := SF1->(F1_FILIAL+F1_DOC+F1_SERIE+F1_FORNECE+F1_LOJA)

/*ÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±± Declaração de Variaveis Private dos Objetos                             ±±
Ù±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ*/
SetPrvt("oFont12b","oFont16b","oDlg1","oGrp1","oSay1","oSay3","oPanel1","oSay2","oPanel2","oGet1","oSBtn1")

/*ÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±± Definicao do Dialog e todos os seus componentes.                        ±±
Ù±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ*/
oFont12b   := TFont():New( "Lucida Sans Typewriter",0,-16,,.T.,0,,700,.F.,.F.,,,,,, )
oFont16b   := TFont():New( "Calibri",0,-21,,.T.,0,,700,.F.,.F.,,,,,, )
oDlg1      := MSDialog():New( 092,232,310,769,"Alteração da Série da Pré-Nota",,,.F.,,,,,,.T.,,,.T. )
oGrp1      := TGroup():New( 004,004,064,260," Altere a Série ",oDlg1,CLR_BLACK,CLR_WHITE,.T.,.F. )
oSay1      := TSay():New( 016,012,{||"Série Atual:"},oGrp1,,oFont12b,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,072,012)
oSay3      := TSay():New( 032,088,{||"Nova Série"},oGrp1,,oFont12b,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,060,012)
oPanel1    := TPanel():New( 028,012,"",oGrp1,,.F.,.F.,,,068,028,.T.,.F. )
oSay2      := TSay():New( 004,004,{||"oSay2"},oPanel1,,oFont16b,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,056,020)
oPanel2    := TPanel():New( 012,144,"",oGrp1,,.F.,.F.,,,104,048,.T.,.F. )
oGet1      := TGet():New( 008,012,{ | u | If( PCount() == 0, cSerie, cSerie := u ) } ,oPanel2,084,030,'',,CLR_BLACK,CLR_WHITE,oFont16b,,,.T.,"",,,.F.,.F.,,.F.,.F.,"","",,)
oSBtn1     := SButton():New( 076,220,1,{|| fTrocaSer(cChv,cSerie)},oDlg1,,"Troca a serie da NF", )
oSBtn2     := SButton():New( 076,172,2,{|| oDlg1:End()},oDlg1,,"Cancela", )         

//oSay1:SetText("001")     

oSay2:SetText(_cSerie)

oDlg1:Activate(,,,.T.)

Return        
           

Static Function fTrocaSer(cChv,cPar)
Local lVai := .F.
Local aRecTroca := {}
Local nx:= 0
Local i := 0

dbSelectArea("SD1")
dbSetOrder(1)
dbGoTop()
dbSeek(cChv)    

While !SD1->(Eof()) .AND. SD1->(D1_FILIAL+D1_DOC+D1_SERIE+D1_FORNECE+D1_LOJA)==_cFilial+_cDoc+_cSerie+_cFornece+_cLoja
	// Logica da validação do registro para troca de serie
	If Empty(SD1->D1_TES)
   	Aadd(aRecTroca,{SD1->(Recno())})
   EndIf	
   SD1->(dbSkip())
End
       
// vamos pegar o array e alterar a tabela de itens
For i:= 1 to Len(aRecTroca)   
   nx := aRecTroca[i,1]
	GoTo(nx)
	RecLock("SD1",.F.)
	SD1->D1_SERIE := cPar
	MsUnlock()
Next i       

RecLock("SF1",.F.)
SF1->F1_SERIE := cPar
MsUnlock()


MsgInfo(OemToAnsi("Operação executada com sucesso!"),OemToAnsi("Alteração de Serie da pré-nota"))        
oDlg1:End()
Return
