#INCLUDE "rwmake.ch"
#INCLUDE "TOPCONN.ch"
#INCLUDE "XMLXFUN.CH"
#include "TOTVS.CH"
#INCLUDE "TBICONN.CH"

/*/----------------------------------------------------------------
|  Programa: CGPEM001()             Data: 21/05/2020			  |
|																  |
|  Descriacao: Programa que importa dados a paritr de excel (CSV) |
-------------------------------------------------------------------/*/
       
User Function CGPEM001() 

Local   lRet      := .F.
Local   nOpc      := 0
Private cCaminho  := Space(100)
Private oGetVrb 
Private cGetVrb	  := space(3)
Private oGetCon 
Private cGetCon   := space(6)
Private nTotReg   := 0 //Total de registros lidos
private cOrigem   := "  " 
Private aImport   := {}

While !lRet
	nOpc := 0
	lRet := .F.
	DEFINE MSDIALOG oDlg TITLE "Integração da folha de pagamento x Lançamentos Futuros " From 0,0 To 13,50
	tSay():New(05,07,{|| "Este programa realiza leitura da planilha de Quebra de caixa  "+chr(13)+chr(10)+;
	                      "e atualiza a tabela lançamentos futuros."},oDlg,,,,,,.T.,,,200,80)		
	oSayVrb := tSay():New(043,007,{|| "Verba:"},oDlg,,,,,,.T.,,,020,080)
    @040,025 MSGET oGetVrb VAR cGetVrb F3 "SRV" SIZE 020, 010 OF oDlg PIXEL HASBUTTON
//	oSayCon := tSay():New(043,050,{|| "Convenio:"},oDlg,,,,,,.T.,,,020,080)
//	@040,080 MSGET oGetCon VAR cGetCon SIZE 020, 010 OF oDlg PIXEL HASBUTTON
	
	oSayArq := tSay():New(55,07,{|| "Informe o local onde se encontra o arquivo para atualização:"},oDlg,,,,,,.T.,,,200,80)
	oGetArq := TGet():New(65,05,{|u| If(PCount()>0,cCaminho:=u,cCaminho)},oDlg,150,010,'@!',,,,,,,.T.,,,,,,,,,,'cCaminho') 
	oBtnArq := tButton():New(65,160,"Abrir..." ,oDlg,{|| cCaminho := SelectFile(cCaminho)},30,12,,,,.T.) 
	oBtnImp := tButton():New(80,050,"Importar" ,oDlg,{|| nOpc:=1,oDlg:End()},40,12,,,,.T.) //Importar
	oBtnCan := tButton():New(80,110,"Cancelar" ,oDlg,{|| nOpc:=0,oDlg:End()},40,12,,,,.T.) //Cancelar

	ACTIVATE MSDIALOG oDlg CENTERED                                                          

	//-- Validacoes	
	If nOpc == 1  
		If Empty(cGetVrb)
			MsgInfo("Verba não informada.","Atenção!")
			lRet := .F.
		Endif
		If Empty(cCaminho)
			MsgInfo("Arquivo não informado.","Atenção!")
			lRet := .F.
		ElseIf !File(cCaminho)
			MsgInfo("Arquivo não encontrado.","Atenção!")
			lRet := .F.
		Else
			lRet := .T.
		EndIf
	Else
		lRet := .T.
	EndIf
	If lRet .And. nOpc == 1
		Processa({|| aImport := fLerArq(cCaminho,cOrigem)},"Processando a leitura do arquivo.","Aguarde..") 
		If Len(aImport) > 0
			If MsgYesNo(AllTrim(Str(Len(aImport)))+" registros serão integrados."+" Confirma?")  		
				Processa({|| aImport := fGeraLanc(aImport)},"Fazendo a integração com a Folha","Aguarde...")
			EndIf
		EndIf	
	Endif
End
Return lRet      

/*/------------------------------------------------------------------
|  Funcao: SelectFile()             Data: 21/05/2020			    |
|																    |
|  Descriacao: Rotina utilizada para selecionar o arquivo de origem |
-------------------------------------------------------------------/*/

Static Function SelectFile(cArquivo)
//cType 	 := "Extensão do arquivo" +" (*.xml) |*.xml|"
cType 	 := "Extensão do arquivo" +" (*.csv) |*.csv|"
cArquivo := cGetFile(cType, "Ok")
If !Empty(cArquivo)
	cArquivo += Space(100-Len(cArquivo))
Else
	cArquivo := Space(100)
EndIf
Return cArquivo

/*/------------------------------------------------------------------
|  Funcao: fLerArq()             Data: 21/05/2020	    		    |
|																    |
|  Descriacao: Rotina que le o arquivo de origem                    |
-------------------------------------------------------------------/*/

Static Function fLerArq(cCaminho,cOrigem)

Local aDados  := {}
Local lCabec  := .T.

FT_FUSE(cCaminho)// ABRIR
FT_FGOTOP()
ProcRegua(FT_FLASTREC())
nTotReg := FT_FLASTREC()
ProcRegua(nTotReg)

//****************************VERIFICA AS POSIÇÕES DAS COLUNAS QUE DESEJA IMPORTAR*************************//
While !FT_FEOF()
	IncProc()
	
	// Capturar dados
	cBuffer := FT_FREADLN() //LENDO LINHA
	
	aDados := Separa(cBuffer,";",.T.)

	//If Empty(Val(aDados[1]))                      
	If (ALLTRIM(aDados[1]) $ "RK_FILIAL") .OR. empty(aDados[1])
		FT_FSKIP() //proximo registro no arquivo 
		Loop
	Endif
	
	AAdd(aImport,{aDados[1],;  //RK_FILIAL
				  aDados[2],;  //MAT
				  aDados[3],;  //RK_MAT
				  aDados[4],;  //RK_PD
				  REPLACE(aDados[5],",","."),;  //RK_VALORTO
				  aDados[6],;  //RK_PARCELA
				  REPLACE(aDados[7],",","."),;  //RK_VALORPA
				  aDados[8],;  //RK_DOCUMEN
				  aDados[9],;  //RK_CC	
				  aDados[10],; //RK_PERINI
				  aDados[11],; //RK_NUMPAGO	
				  aDados[12],; //RK_STATUS
				  aDados[13],; //PROCESSO
				  aDados[14]}) //RK_PROCES				  
				  
	
	FT_FSKIP()   //proximo registro no arquivo 
EndDo
FT_FUSE()
Return aImport

/*/-------------------------------------------------------------------------
|  Funcao: fGeraLanc()             Data: 21/05/2020	    		           |
|																           |
|  Descriacao: Rotina que grava os dados do arquivo de origem nos lancamen |
|			   tos futuros												   |
---------------------------------------------------------------------------/*/

Static Function fGeraLanc(aImport)

Local cFilSRA := "" 
Local nRegPrc := 0
Local lExistL := .f.    
Local lSoma   := .t.           
Local cDocOri := Space(6)
Local cDocGrv := Space(6)
Local nValor  := 0

DbSelectArea("SRA")
DbSelectArea("SRK")
SRA->(dbSetOrder(1)) //RK_FILIAL + RK_MAT + RK_PD + RK_CC
SRK->(dbSetOrder(4)) //RK_FILIAL + RK_MAT + RK_PD + RK_PERINI
nRegPrc := 0
For _ni:=1 to len(aImport)
	nValor  := 0
	lSoma   := .f.
	lExistL := .f.
	IF SRA->(DbSeek(ALLTRIM(aImport[_ni][1]) + ALLTRIM(aImport[_ni][3]))) 
		nRegPrc++
		
		//lExistL := SRK->(DbSeek(aImport[1][1] + aImport[_ni][3] + cGetVrb + SRA->RA_CC))

		lExistL := SRK->(DbSeek(ALLTRIM(aImport[_ni][1]) + ALLTRIM(aImport[_ni][3]) + cGetVrb + ALLTRIM(aImport[_ni][10])))
//		cDocOri := SRK->RK_DOCUMEN  
//		aImport[_ni][3] := strzero(val(strtran(aImport[_ni][3],".","")),6)
		
		If lExistL
			If MsgYesNo("Já existe um lançamento para filial "+aImport[_ni][1]+" matrícula "+" - "+SRA->RA_MAT+chr(13)+chr(10)+chr(13)+chr(10)+;
			            "Clique em sim para SOMAR o lançamento ou não para SOBREPOR."+chr(13)+chr(10)+chr(13)+chr(10)+;
			            "- Valor no arquivo: "+transform(VAL(aImport[_ni][5]), "@E 999,999,999.99") +chr(13)+chr(10)+;
			            "- Valor no sistema: "+transform(SRK->RK_VALORTO     , "@E 999,999,999.99") )
				lSoma := .T.
			Endif 
		Endif        
		
		If lExistL .and. lSoma
			nValor := (SRK->RK_VALORTO + VAL(aImport[_ni][5]))
		Else
			nValor := VAL(aImport[_ni][5])
		Endif
		
//		If SRA->RA_MAT == "000060"
//			Teste:=""
//		EndIf
		
//		aImport[_ni][3] := strzero(val(strtran(aImport[_ni][3],".","")),6)
//		aImport[_ni][5] := strzero(val(strtran(cValtochar(VAL(aImport[_ni][5])),".","")),6)
		
		
		RecLock("SRK",!lExistL)
			SRK->RK_FILIAL	 := ALLTRIM(aImport[_ni][1])
			SRK->RK_MAT		 := SRA->RA_MAT
			SRK->RK_PD		 := cGetVrb                                                                    
			SRK->RK_VALORTO	 := nValor
			SRK->RK_PARCELA	 := 1
			SRK->RK_VALORPA	 := nValor
			SRK->RK_DTVENC	 := DDATABASE
			SRK->RK_DTMOVI	 := DDATABASE
			SRK->RK_DOCUMEN	 := aImport[_ni][8]
			SRK->RK_REGRADS	 := "1"
			SRK->RK_PARCPAG	 := 0
			SRK->RK_CC		 := SRA->RA_CC
			SRK->RK_PERINI	 := aImport[_ni][10]
			SRK->RK_NUMPAGO	 := aImport[_ni][11]
			SRK->RK_STATUS	 := aImport[_ni][12]			
			SRK->RK_PROCES   := aImport[_ni][14]
		SRK->(MsUnlock())
  
	ELSE
		MSGINFO("Matrícula não encontrada. " + aImport[_ni][1] +" "+ aImport[_ni][3], FUNNAME() )
    ENDIF
Next
If nRegPrc > 0
	MsgInfo(If(nRegPrc>1,"Foram processados ","Foi processado") + transform(nRegPrc, "@E 9999")+ If(nRegPrc>1," registros"," registro") )
EndIf

Return 