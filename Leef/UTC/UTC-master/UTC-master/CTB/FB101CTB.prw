#Include "Ctba500.Ch"
#Include "PROTHEUS.Ch"
#INCLUDE "RWMake.ch"
#include "TBIConn.ch"
#Include "TopConn.ch"

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FB101CTB     º Autor ³ Bruno Silva        º Data ³  28/12/15º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUnidade  TRS     	   º Contato ³ bruno.fernando@totvs.com.br        º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³WF para lancamentos contabeis TXT.                          º±± 
±±?       	                                         	                  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Especifico para TNH                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±ºAnalista  ³ Data	   ³Manutencao Efetuada                               º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±º          ³  /  /   ³                                                  º±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/

// Baseado na rotina CTBA500

User Function FB101CTB()

If 'SCHEDULE' $ Upper(Alltrim(GetEnvServer()))
	Conout("Inicio da rotina FB101CTB - " + DTOC(Date())+' ' + Time())	
	PREPARE ENVIRONMENT EMPRESA '01' FILIAL '01' USER 'integracao' PASSWORD 'totvs@virtuallis' MODULO 'CTB'  TABLES 'CT2,CT5' 	
EndIf

ImpCtbTXT()	

If 'SCHEDULE' $ Upper(Alltrim(GetEnvServer()))
	Conout("Final da rotina FB101CTB - " + DTOC(Date())+' ' + Time())
	RESET ENVIRONMENT
EndIf

Return

Static Function ImpCtbTXT()

Local dDataSalv 
Local cLocal
Local aFiles  
Local _nI
Local _cArqRen
Local _cArq
Private cCadastro
Private lAtureg         
Private lUsu   
Private aErros := {}
Private cMailErro := Alltrim(GetMv("MV_MAILCTB")) //"bruno.fernando@totvs.com.br"

dDataSalv := dDataBase
cLocal := Alltrim(GETMV("MV_TCTBIMP"))
cCadastro := OemToAnsi(OemtoAnsi(STR0001))  //"Contabiliza‡„o de Arquivos TXT"
lAtureg := .T.        
lUsu := .T.    

Conout("Rotina FB101CTB - ImpCtbTXT()" + DTOC(Date())+' ' + Time())

// Ponto de Entrada executado ao acessar rotina
IF ExistBlock("CTB500USU") 
	lUsu := ExecBlock( "CTB500USU", .F. , .F. ) 
	If !lUsu 
		Return
	EndIf
Endif
          
//Ponto de entrada provisorio ate correção do Remote. BOPS 00000138556
If ExistBlock("CT500REG")
	lAtureg:=ExecBlock("CT500REG",.F.,.F.)
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis utilizadas para parametros                         ³
//³ mv_par01 // Mostra Lan‡amentos Cont beis                     ³
//³ mv_par02 // Aglutina Lan‡amentos Cont beis                   ³
//³ mv_par03 // Arquivo a ser importado                          ³
//³ mv_par04 // Numero do Lote                                   ³
//³ mv_par05 // Quebra Linha em Doc.							 ³
//³ mv_par06 // Tamanho da linha	 							 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

Conout("Rotina FB101CTB - ImpCtbTXT() - 90 - " + DTOC(Date())+' ' + Time())
Conout("Rotina FB101CTB - " + Alltrim(GETMV("MV_TCTBIMP")) + "*.txt")

aFiles := Directory( Alltrim(GETMV("MV_TCTBIMP")) + "*.txt", "D")

Conout("Arquivos a serem processados: "+cValToChar(Len(aFiles))+ " - " + DTOC(Date())+' ' + Time())
//Alert(Alltrim(GETMV("MV_TCTBIMP")) + "*.txt - " + cValToChar(Len(aFiles))+ " - " + DTOC(Date())+' ' + Time())

For _nI := 1 To Len(aFiles)	
	// Atualiza parametros
	U_GravaSX1("CTB500    ", "01", 2 ) // Mostra Lan‡amentos Cont beis
	U_GravaSX1("CTB500    ", "02", 2 )	// Aglutina Lan‡amentos Cont beis 
	U_GravaSX1("CTB500    ", "03", cLocal + aFiles[_nI,1] ) // Caminho do arquivo a ser importado
	U_GravaSX1("CTB500    ", "04", "000001" )  // Numero do Lote 
	U_GravaSX1("CTB500    ", "05", 2 )  // Quebra Linha em Doc.
	U_GravaSX1("CTB500    ", "06", 193 )  // Tamanho da linha
	//U_GravaSX1("CTB500    ", "07", 1 )  // Tamanho da linha
	//U_GravaSX1("CTB500    ", "08", 1 )  // Tamanho da linha
	Pergunte("CTB500",.F.)
	//Processa({|lEnd| Ctb500Proc()})
	If Ctb500Proc()
		// Cria diretorio, caso não exista
		If ! ExistDir(Alltrim(GETMV("MV_TCTBIMP")) +"Processados\")
			MakeDir(Alltrim(GETMV("MV_TCTBIMP")) +"Processados\")
		EndIf
		// Renomeia arquivo para a *.
		
		// ** Alterado por Maurício C.Dani - TRS - Adicionado tratamento para verificar em qual base será executado o programa, assim alterando 
		// ** Protheus12_Prototipo por Protheus12
			If GetMV("MV_BASEINT") == "P"
				_cArq := "\\apptotvs\erp\Protheus12\Protheus_data" + Alltrim(GETMV("MV_TCTBIMP")) + aFiles[_nI,1]				
				_cArqRen := SubStr(_cArq,1,Len(_cArq)-4)+".PROCESSADO"
				Conout("Renomeando arquivo de " + _cArq + " para " + _cArqRen)
				FRename(_cArq,_cArqRen)
			
			Else
				_cArq := "\\apptotvs\erp\Protheus12_Prototipo\Protheus_data" + Alltrim(GETMV("MV_TCTBIMP")) + aFiles[_nI,1]				
				_cArqRen := SubStr(_cArq,1,Len(_cArq)-4)+".PROCESSADO"
				Conout("Renomeando arquivo de " + _cArq + " para " + _cArqRen)
				FRename(_cArq,_cArqRen)
			EndIf
			
		// ** Fim da alteração
		
		//If CpyS2T(Alltrim(GETMV("MV_TCTBIMP")) + aFiles[_nI,1] ,;
		 //            GetSrvProfString("ROOTPATH","") + Alltrim(GETMV("MV_TCTBIMP")) + "Processados\")
		//	FErase( Alltrim(GETMV("MV_TCTBIMP")) + aFiles[_nI,1] )
		//EndIf
	EndIf
		
Next

// Envia Log de erros caso existam
If Len(aErros) > 0 
	//Alert(cErro)
	//u_EnviaWF("Erro na rotina de contabilização TXT - FB101CTB.",aErros, cMailErro)
	aErros := {}
EndIf

dDataBase := dDataSalv

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³CTB500Proc³ Autor ³ Pilar S. Albaladejo   ³ Data ³ 29.01.02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Processamento do lancamento contabil TXT                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ CTB500Proc()                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function Ctb500Proc()

Local cLote		:= CriaVar("CT2_LOTE")
Local cArquivo
Local cPadrao
Local lHead		:= .F.					// Ja montou o cabecalho?
Local lPadrao
Local lAglut
Local nTotal	:=0
Local nHdlPrv	:=0
Local nBytes	:=0
Local nHdlImp
Local nTamArq
Local nTamLinha := Iif(Empty(mv_par06),512,mv_par06)
Local lRet := .F.
Local cFilAtu := cFilAnt // guarda a filial atual

PRIVATE xBuffer	:=Space(nTamLinha)
Private aRotina := {	{ "","" , 0 , 1},;
						{ "","" , 0 , 2 },;
						{ "","" , 0 , 3 },;
						{ "","" , 0 , 4 } }
Private Inclui := .T.	

Conout("Rotina FB101CTB - Ctb500Proc() - Importando arquivo: " + Alltrim(mv_par03) +" - "+ DTOC(Date())+' ' + Time())

If Empty(mv_par03)
	Help(" ",1,"NOFLEIMPOR")
	Conout("Rotina FB101CTB - Ctb500Proc() 172 - Arquivo não encontrado " + Alltrim(mv_par03) +" - "+ DTOC(Date())+' ' + Time())
	aAdd(aErros, "Arquivo não encontrado " + Alltrim(mv_par03) +" - "+ DTOC(Date())+' ' + Time())
	Return
End	

nHdlImp := FOpen(Mv_Par03,64)
If nHdlImp == -1
	Help(" ",1,"NOFLEIMPOR")
	Conout("Rotina FB101CTB - Ctb500Proc() 179 - Arquivo não encontrado " + Alltrim(mv_par03) +" - "+ DTOC(Date())+' ' + Time())
	aAdd(aErros, "Arquivo não encontrado " + Alltrim(mv_par03) +" - "+ DTOC(Date())+' ' + Time())
	Return
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica o N£mero do Lote                                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cLote := mv_par04

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ P.E. Manipula numero do Lote                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If ExistBlock("CT500LOT")     
	cLote := ExecBlock("CT500LOT",.F.,.F.,cLote)
Endif

If Empty(cLote)
	Help(" ",1,"NOCT210LOT")
	Conout("Rotina FB101CTB - Ctb500Proc() 197 - Lote nao informado - "+ DTOC(Date())+' ' + Time())
	aAdd(aErros, "Lote não informado - " + Alltrim(mv_par03) +" - "+ DTOC(Date())+' ' + Time())
	Return
	
EndIf	

nTamArq:=FSeek(nHdlImp,0,2)
FSeek(nHdlImp,0,0)
ProcRegua(nTamArq)

While nBytes < nTamArq
   If lAtureg
		IncProc()
	endIf	
	xBuffer	:= Space(nTamLinha)
	FREAD(nHdlImp,@xBuffer,nTamLinha)

	cPadrao	:= SubStr(xBuffer,1,3)
	lPadrao	:= VerPadrao(cPadrao)
	
	// Seta a filial da linha do arquivo
	cFilAnt := "0103"  
	
	IF lPadrao
		IF !lHead
			lHead := .T.
			nHdlPrv:=HeadProva(cLote,"CTBA500",Substr(cUsuario,7,6),@cArquivo)
		End
		nTotal += DetProva(nHdlPrv,cPadrao,"CTBA500",cLote)
		If mv_par05 == 1			// Cada linha contabilizada sera um documento
			RodaProva(nHdlPrv,nTotal)
						
			If ExistBlock("CT500PRV")
				ExecBlock("CT500PRV",.F.,.F.,{nTotal})
			Endif
						
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Envia para Lan‡amento Cont bil                      ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			lDigita	:=IIF(mv_par01==1,.T.,.F.)
			lAglut 	:=IIF(mv_par02==1,.T.,.F.)
			cA100Incl(cArquivo,nHdlPrv,3,cLote,lDigita,lAglut)
			lHead	:= .F.     
			If ExistBlock("CT500ARQ")     
				ExecBlock("CT500ARQ",.F.,.F.)
			Endif

		EndIf
	EndIf
	nBytes += nTamLinha
EndDo

FClose(nHdlImp)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Grava Rodape                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lHead
	RodaProva(nHdlPrv,nTotal)
	Conout("Rotina FB101CTB - Ctb500Proc() 250 - "+ DTOC(Date())+' ' + Time())

	If ExistBlock("CT500PRV")
		ExecBlock("CT500PRV",.F.,.F.,{nTotal})
	Endif

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Envia para Lan‡amento Cont bil                      ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	lDigita := IIF(mv_par01==1,.T.,.F.)
	lAglut  := IIF(mv_par02==1,.T.,.F.)
	cA100Incl(cArquivo,nHdlPrv,3,cLote,lDigita,lAglut)
	Conout("Rotina FB101CTB - Ctb500Proc() 262 - "+ DTOC(Date())+' ' + Time())
Endif

lRet := .T.

cFilAnt := cFilAtu 

Return lRet
