#INCLUDE "PROTHEUS.CH"
#INCLUDE "RWMAKE.CH"                
#INCLUDE "TOPCONN.CH"
/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ MA110BAR ³ Autor ³ Alessandro de Farias  ³ Data ³04/04/2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Ponto de Entrada para inclusao do botao na tela de SolCpa  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Aplicacao ³ Array com os botoes adicionais                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Estoque                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Analista Resp.    ³  Data  ³ Manutencao Efetuada                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Alessandro Farias ³02/08/06³ Revisao da rotina                         ³±±
±±³                  ³  /  /  ³                                           ³±±
±±³                  ³  /  /  ³                                           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
User Function MA110BAR

Local _aMyBtn 		:= {}                            
Local aGetArea    	:= GetArea()
Local aGetAreaSC1 	:= SC1->(GetArea())
Local cAlias    := Alias()
Local nOrder    := Indexord()
Local nRecno    := Recno()

If SM0->M0_CODIGO != "01"
     Return
Endif

_cTipVend := space(7)          		// Tipo da Venda (1=Rust,2=Resinar)
_aTipVend := {"Rust","Resinar"}     // Tipo da Venda (1=Rust,2=Resinar)
_cTipoSC  := ""          					 // Tipo da SC (T=Total,P=Parcial,A=Adicional)
_aTipoSC  := {"Total","Parcial","Adicional"} // Tipo da SC (T=Total,P=Parcial,A=Adicional)
                                 
//aButtons[x][1] = String com o nome do bitmap padrao incluido na dll padrao do SIGA.
//aButtons[x][2] = Bloco de codigo com a fun‡ao a executar (pode ser um execblock, fun‡ao SIGA,etc.).
//aButtons[x][3] = Texto a ser exibido na legenda do Botao.
//aButtons[x][4] = Texto a ser exibido abaixo do bitmap.

//Aadd(_aMyBtn, {"S4WB005N", { ||MATA010() }  , OemToAnsi( 'Cadastro de Produtos' ) } )
Aadd(_aMyBtn, { "FOLDER6" , { ||MA110BAR2() }, OemToAnsi( 'Dados Adicionais' ), OemToAnsi( 'Adicionais' ) } )
            
RestArea(aGetArea)
RestArea(aGetAreaSC1)
Dbselectarea(cAlias)
Dbsetorder(nOrder)
Dbgoto(nRecno)

Return( _aMyBtn )

Static Function MA110BAR2
       
LOCAL   oDlg := NIL
_cNumSol  := SC1->C1_NUM         // Numero da SC

DbSelectArea("SZ6")
DbSetOrder(1)
IF dbseek(xfilial("SZ6")+_cNumSol)

	_cProjeto := SZ6->Z6_PROJETO     // Cliente/Projeto
	_cLocentr := SZ6->Z6_LOCENTR     // Local de Entrega
	_dDtEntOb := SZ6->Z6_DTENTOB     // Data de Entrega dos Produtos na Obra
	_cTipVend := iif(SZ6->Z6_TIPVEND="1",_aTipVend:={"Rust"},_aTipVend:={"Resinar"})  // Tipo da Venda (1=Rust,2=Resinar)
	_cTransp  := SZ6->Z6_TRANSP      // Transportadora
	_cTipoSC  := iif(SZ6->Z6_TIPOSC="T",_aTipoSC:={"Total"},iif(SZ6->Z6_TIPOSC="P",_aTipoSC:={"Parcial"},_aTipoSC:={"Adicional"}))  // Tipo da SC (T=Total,P=Parcial,A=Adicional)
	_cObserv  := MSMM(SZ6->Z6_OBSERV,,,,3)    // Observacao

//	nLinha	:= MLCount(cAuxDet,80)
//	If nLinha > 0
//		For nBegin:=1 To nLinha
//			cSumaria += Memoline(cAuxDet,80,nBegin,,.f.)
//		Next nBegin
//	EndIf               

	cTitulo   := OemToAnsi("Dados Adicionais da Solicitação de Compra")

	//Criacao da interface
    
   	DEFINE MSDIALOG oDlg FROM 110,120 TO 550,790 TITLE cTitulo OF oDlg PIXEL
                                                   
	@ 005,005 To 0217,330 Title OemToAnsi("Dados informados:")
	
	@ 020,015 Say OemToAnsi("Sol.compra número:")   Size 70,8  OF oDlg PIXEL
	@ 019,070 Say _cNumSol   Size 35,8 OF oDlg PIXEL
	
	@ 035,015 Say OemToAnsi("Projeto/obra:")     Size 70,8  OF oDlg PIXEL
	@ 034,070 Say _cProjeto  Size 180,10  Picture "@!" OF oDlg PIXEL
	
	@ 050,015 Say OemToAnsi("Local de entrega:") Size 70,8  OF oDlg PIXEL
	@ 049,070 Say _cLocentr  Size 180,10   Picture "@!" OF oDlg PIXEL
	
	@ 065,015 Say OemToAnsi("Data de entrega:") Size 75,8  OF oDlg PIXEL
	@ 064,070 Say _dDtEntOb  Size 76,10   Picture "@D" OF oDlg PIXEL
   	
	@ 080,015 Say OemToAnsi("Empresa vendedora:") Size 75,8  OF oDlg PIXEL
	@ 079,070 ComboBox _cTipVend Items _aTipVend Size 80,08 OF oDlg PIXEL

	@ 095,015 Say OemToAnsi("Transportadora:") Size 70,8 OF oDlg PIXEL
	@ 094,070 Say _cTransp  Size 180,10   Picture "@!" OF oDlg PIXEL

	@ 110,015 Say OemToAnsi("Tipo de solicitação:") Size 75,8  OF oDlg PIXEL
	@ 109,070 ComboBox _cTipoSC Items _aTipoSC Size 80,08 OF oDlg PIXEL

	@ 125,015 Say OemToAnsi("Observações:") Size 55,8 OF oDlg PIXEL
	@ 124,070 GET _cObserv MEMO SIZE 250,70  READONLY OF oDlg PIXEL

	// Botoes
	@ 200,290 BmpButton Type 2 Action (oDlg:End()) //Close(oDlg)
	
	// Ativa Dialog
	Activate MsDialog oDlg Centered

Else
   
	MsgBox("Dados Adicionais da Solicitação de Compra não cadastrados!","A T E N C A O","ALERT")

Endif
      
Return

