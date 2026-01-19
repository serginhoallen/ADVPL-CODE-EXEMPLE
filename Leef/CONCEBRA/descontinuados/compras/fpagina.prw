#include "protheus.ch"
#include 'xmlxfun.ch'
#include "totvs.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³fPagina ºAutor  ³Roland           º Data ³ 07/03/2017       º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Customização para abrir pagina da sefaz .	              º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ concebra                                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
/*
User Function fPagina()
	//Local cNfe :=  &(cAlias+'->'+__PrefAux+'_chvnfe')
	Local cNfe :=  SF1->F1_CHVNFE
	Local aSize := MsAdvSize() // pega o tamanho da tela
	Local oDlg1, oTIBrw, oNfe
	
	iF Empty(cNfe) 
		MsgStop('Documento de entrada sem Chave de NFe .')
	ElseIf  Len(Alltrim(cNfe)) < 44
		MsgStop('Documento de entrada com Chave invalida.')
	Else
		DEFINE MSDIALOG oDlg1 TITLE "Navegador" From aSize[7],0 to aSize[6],aSize[5] of oMainWnd PIXEL
		@ 008, 010 MSGET oNfe   VAR cNfe SIZE 146, 010 PIXEL
		@ 008, 168 Button oBtnImp PROMPT "Imprimir" Size 40,12 Action oTIBrw:Print() Of oDlg1 Pixel
		@ 008, 210 Button oBtnSair PROMPT "Sair" Size 40,12 Action oDlg1:End() Of oDlg1 Pixel
		
		oTIBrw:= TIBrowser():New( 025,010,aSize[5]-450, aSize[4], "https://www.nfe.fazenda.gov.br/portal/consulta.aspx?tipoConsulta=completa&tipoConteudo=XbSeqxE8pl8=", oDlg1 )
		
		Activate MsDialog oDlg1 Centered
	EndIF
Return
*/