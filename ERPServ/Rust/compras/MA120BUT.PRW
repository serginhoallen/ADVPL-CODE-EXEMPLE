#INCLUDE "PROTHEUS.CH"
#INCLUDE "RWMAKE.CH"                
#INCLUDE "TOPCONN.CH"
/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ MA120BUT ³ Autor ³ Cesar Chena           ³ Data ³15/06/2010³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Ponto Entrada para inclusao de botao na tela de Ped.Compras³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Aplicacao ³ Array com os botoes adicionais                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Estoque                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Analista Resp.    ³  Data  ³ Manutencao Efetuada                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³                  ³  /  /  ³                                           ³±±
±±³                  ³  /  /  ³                                           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
User Function MA120BUT

_aMyBtn := {}                            
aGetArea    := GetArea()
aGetAreaSC7 := SC7->(GetArea())
cAlias    := Alias()
nOrder    := Indexord()
nRecno    := Recno()

//_cTipVend := space(7)          // Tipo da Venda (1=Rust,2=Resinar)
//_aTipVend := {"Rust","Resinar"}           // Tipo da Venda (1=Rust,2=Resinar)
//_cTipoSC  := ""           // Tipo da SC (T=Total,P=Parcial,A=Adicional)
//_aTipoSC  := {"Total","Parcial","Adicional"}           // Tipo da SC (T=Total,P=Parcial,A=Adicional)
                                 
//aButtons[x][1] = String com o nome do bitmap padrao incluido na dll padrao do SIGA.
//aButtons[x][2] = Bloco de codigo com a fun‡ao a executar (pode ser um execblock, fun‡ao SIGA,etc.).
//aButtons[x][3] = Texto a ser exibido na legenda do Botao.
//aButtons[x][4] = Texto a ser exibido abaixo do bitmap.

//Aadd(_aMyBtn, {"S4WB005N", { ||MATA010()   }  , OemToAnsi( 'Cadastro de Produtos' ) } )
Aadd(_aMyBtn, { "FOLDER6" , { ||MA120BUT2() }, OemToAnsi( 'Dados Adicionais' ), OemToAnsi( 'Adicionais' ) } )
AAdd( _aMyBtn, { "EDIT"   , { ||MsDocument()}, "Banco de Conhecimento", "Conhecimento" } ) 
            
RestArea(aGetArea)
RestArea(aGetAreaSC7)
Dbselectarea(cAlias)
Dbsetorder(nOrder)
Dbgoto(nRecno)

Return( _aMyBtn )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ MA120BUT2ºAutor  ³Microsiga           º Data ³  06/16/10   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function MA120BUT2
       
oDlg := NIL
_cNumPed  := cA120Num     // Numero do PC

//MSGSTOP(_cNumPed)

DbSelectArea("SZ7")
DbSetOrder(1)
IF dbseek(xfilial("SZ7")+_cNumPed)

//	_cProjeto := SZ7->Z7_PROJETO     // Cliente/Projeto
//	_cLocentr := SZ7->Z7_LOCENTR     // Local de Entrega
//	_dDtEntOb := SZ7->Z7_DTENTOB     // Data de Entrega dos Produtos na Obra
//	_cTipVend := iif(SZ7->Z7_TIPVEND="1",_aTipVend:={"Rust"},_aTipVend:={"Resinar"})  // Tipo da Venda (1=Rust,2=Resinar)
//	_cTransp  := SZ7->Z7_TRANSP      // Transportadora
//	_cTipoSC  := iif(SZ7->Z7_TIPOSC="T",_aTipoSC:={"Total"},iif(SZ7->Z7_TIPOSC="P",_aTipoSC:={"Parcial"},_aTipoSC:={"Adicional"}))  // Tipo da SC (T=Total,P=Parcial,A=Adicional)
	_cObserv  := MSMM(SZ7->Z7_OBSERV,,,,3)    // Observacao

//	nLinha	:= MLCount(cAuxDet,80)
//	If nLinha > 0
//		For nBegin:=1 To nLinha
//			cSumaria += Memoline(cAuxDet,80,nBegin,,.f.)
//		Next nBegin
//	EndIf               

	cTitulo   := OemToAnsi("Dados Adicionais do Pedido de Compras")

	//Criacao da interface
    
   	DEFINE MSDIALOG oDlg FROM 110,120 TO 400,790 TITLE cTitulo OF oDlg PIXEL
                                                   
	@ 005,005 To 0140,330 Title OemToAnsi("Dados informados:")
	
	@ 020,015 Say OemToAnsi("Ped.compras número:")   Size 70,8  OF oDlg PIXEL
	@ 020,070 Say _cNumPed   Size 35,8 OF oDlg PIXEL
	
/*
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
*/
	@ 035,015 Say OemToAnsi("Observações:") Size 55,8 OF oDlg PIXEL
	@ 034,070 GET _cObserv MEMO SIZE 250,70 READONLY OF oDlg PIXEL

	// Botoes
	@ 120,290 BmpButton Type 2 Action (oDlg:End()) //Close(oDlg)
	
	// Ativa Dialog
	Activate MsDialog oDlg Centered

Else
   
	MsgBox("Dados Adicionais do Pedido de Compras não cadastrados!","A T E N C A O","ALERT")

Endif
      
                 
Return(NIL)

