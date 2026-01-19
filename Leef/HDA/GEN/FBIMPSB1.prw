#include "totvs.ch"
#include "protheus.ch"

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FBIMPSB1     º Autor ³ Bruno Silva        º Data ³  05/11/15º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUnidade  TRS     	   º Contato ³ bruno.fernando@totvs.com.br        º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³Rotina de importacao de pesos cadastro de produtos.         º±± 
±±?       	                                         	                  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Especifico para Farina                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±ºAnalista  ³ Data	   ³Manutencao Efetuada                              º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±º          ³  /  /   ³                                                  º±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
 
User Function FBIMPSB1()

Local aFiles := {}
Local _cDir  := ""

Private cRotina := "Importação Pesos SB1"
Private _nRegs := 0

// Funcao para busar o diretorio
_cDir := BuscaDir()


If ! Empty(_cDir) 
	aFiles := Directory( Alltrim(_cDir) + "*.csv", "D")
	
	Processa( {|| Importa(_cDir,aFiles) }, "Aguarde", "Processando...",.F.)
	If _nRegs > 0
		MsgInfo("Importação concluída com sucesso! " + cValToChar(_nRegs) + " foram produtos alterados. ",cRotina)
	EndIf
EndIf

 
Return


Static Function Importa(cCam,aArqs)

Local cArq    := ""
Local nX
Local lRet    := .T.
Local cLinha  := ""
Local _CodCli
Local _cTpLay := ""
Local aDados := {}
Local aErros := {}

Private aErro := {}

ProcRegua(Len(aArqs))

For nX := 1 to Len(aArqs) 
	cArq    := Alltrim(cCam) + Alltrim(aArqs[nX,1])		
		
	If !File(cArq)
		MsgStop("O arquivo " + cArq + " não foi encontrado. A importação será abortada!",cRotina)	
	EndIf			
	
	dbSelectArea("SB1")
	SB1->(dbSetOrder(1))
	
	FT_FUSE(cArq)	
	FT_FGOTOP()
	While !FT_FEOF()
	 
		cLinha := FT_FREADLN()			
		aDados := Separa(cLinha, ";")
		
		//U_ShowArray(aDados)
		
		//B1_COD;B1_DESC;B1_TIPO;B1_UM;B1_UMEDI;B1_LOCPAD;B1_GRUPO;B1_PESO;B1_PRODSBP;B1_PESBRU;B1_IPI;B1_ORIGEM;B1_POSIPI;B1_ATIVO;B1_GARANT;
		If Len(aDados) > 0 				
			cCodPro := PadL(Alltrim(aDados[1]),6,"0")
			nPesLiq := Val(StrTran(aDados[8] , ",", "."))
			nPesBru := Val(StrTran(aDados[10], ",", "."))
						
			If SB1->(dbSeek( xFilial("SB1") + cCodPro ))
				If Reclock("SB1", .F.)
					SB1->B1_PESO   := nPesLiq
					SB1->B1_PESBRU := nPesBru
					_nRegs ++
					MsUnlock()
				EndIf
			Else
				aAdd(aErros, cCodPro )								
			EndIf
		EndIf		 
		FT_FSKIP()
	EndDo
	
Next nX

FT_FUSE()

U_ShowArray(aErros)

Return lRet






// --------- Diretorio que estao os arquivos
Static Function BuscaDir()

Local cDiret := Space(100)//GETMV("FB_IMP001 ")

Local aParamBox := {}
Local cTitulo := "Seleção de diretório"
Local aRet := {}
Local bOk := {|| .T.}
Local aButtons := {}
Local lCentered := .T.
Local nPosx
Local nPosy
Local cLoad := ""
Local lCanSave := .F.
Local lUserSave := .F.
Local nX := 0
 
AADD(aParamBox,{6,"Diretorio do arquivo a importar:",cDiret, , ,"AllwaysTrue()",80,.T., ,"c:\", GETF_LOCALHARD + GETF_LOCALFLOPPY + GETF_RETDIRECTORY })
 
If ParamBox(aParamBox, cTitulo, aRet, bOk, aButtons, lCentered, nPosx,nPosy,, cLoad, lCanSave, lUserSave)
	cDiret := aRet[1]
	//PUTMV("FB_IMP001 ", cDiret)
EndIf

Return cDiret