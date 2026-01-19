#include "totvs.ch"


                                               

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³IMPCAD    ºAutor  ³Ricardo Rey         º Data ³  12/12/16   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Importação de cadastros via CSV                            º±±
±±º          ³ -Cadastro de Clientes                                      º±±
±±º          ³ -Cadastro de Fornecedores                                  º±±
±±º          ³ -Cadastro de Produtos                                      º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/



User Function IMPCAD
Local i
Private lChk	:= .T.
Private aObrigat
Private aAlias	:= {"SA1","SA2","SB1"}
Private cCmb 	:= "SA1"
Define MsDialog oDlg Title "Importar Arquivo de Cadastro" from 0,0 to 400,500 Pixel
@ 10,10 Say "Este programa importa informações de um arquivo CSV para as tabelas abaixo."+CRLF+;
"Desative a opção abaixo para importar, caso contrário "+;
"o processo apenas irá informar se o arquivo está Ok." Size 225,200 of oDlg Pixel
@ 140,10 CheckBox oChk  Var lChk  Prompt "Apenas Validar dados do CSV" Size 100,10 of oDlg Pixel
@ 110,10 Say "Tabela destino:" of oDlg Pixel
@ 110,70 ComboBox cCmb Items aAlias Size 50,10 of oDlg Pixel
@ 170,10 Button "Processa" Size 50,10 of oDlg Pixel Action (aObrigat:=Obrigat(cCmb),Atualiza())
@ 170,70 Button "Sair" Size 50,10 of oDlg Pixel Action oDlg:End()
Activate MsDialog oDlg Centered
Return             



Static Function Obrigat(cAlias)
Local aArea:=GetArea()
Local aCampos:={}
DbSelectArea("SX3")
DbSetOrder(1)
SX3->(DbSeek(cAlias)	)
While SX3->(!Eof().and.X3_ARQUIVO==cAlias)
	If X3Obrigat(SX3->X3_CAMPO).and.X3USO(SX3->X3_USADO).and.SX3->X3_CAMPO<>"A2_COD".and.SX3->X3_CAMPO<>"A2_LOJA"
		AADD(aCampos,Alltrim(SX3->X3_CAMPO))
	Endif
	SX3->(DbSkip())
End

RestArea(aArea)
Return aCampos

Static Function Atualiza
Local cMens
Local cArq
Local aVal
Local oDlg
Private aCab:={}
cArq:=cGetFile("Arquivos CSV | *.csv","Abrir arquivo",1,"c:\",.t.)
If Empty(cArq)
	Return
Endif
Processa({|| aVal:=MontaArray(cArq)})
If !Empty(aVal)
	Processa({|| Altera(aVal)})
Endif
Return

Static Function Altera(aVal)
Local i,j
Local lRet
Local aDat:={}
Local aErros:={}
Local lErro
PRIVATE lMsErroAuto := .F.
Private lMsHelpAuto	:= .T.
pRIVATE INCLUI:=.T.

ProcRegua(Len(aval))
For i:=1 to Len(aVal)
	aDat:={}
	aVal[i]:=LimpaArray(aVal[i])
	For j:=1 to Len(aVal[i])
		AADD(aDat,{aCab[j,1],aVal[i,j],Nil})
	Next    
	lErro := .F.
	If cCmb=="SB1"
		lMsErroAuto:=.F.
		MsExecAuto({|x,y| Mata010(x,y)},aDat,3)
		If lMsErroAuto
			MostraErro("c:\impcad\",cCmb+StrZero(i,6)+".txt")
		Endif
	ElseIf cCmb=="SA1"
		lMsErroAuto:=.F.
		nCGC:=aScan(aCab,{|x| x[1]=="A1_CGC"})
		nIE:=aScan(aCab,{|x| x[1]=="A1_INSCR"})
		nNome:=aScan(aCab,{|x| x[1]=="A1_NOME"})
		nUf:=aScan(aCab,{|x| x[1]=="A1_EST"})
		If !IE(aVal[i,nIE],aVal[i,nUF],.f.)
			aadd(aErros,{aVal[i,nNome],aVal[i,nIE],aVal[i,nUF],aVal[i,nCGC],"IE Inválida"})
			lErro := .T.
		Endif
		If !CGC(aVal[i,nCGC],,.f.)
			aadd(aErros,{aVal[i,nNome],aVal[i,nIE],aVal[i,nUF],aVal[i,nCGC],"CGC Inválido"})
			lErro := .T.
		Endif
		if !lErro .AND. !lChk
			MsExecAuto({|x,y| Mata030(x,y)},aDat,3)
			If lMsErroAuto
				MostraErro("c:\impcad\",cCmb+StrZero(i,6)+".txt")
			Endif
	
		endif
	ElseIf cCmb=="SA2"
		lMsErroAuto:=.F.
		nCGC:=aScan(aCab,{|x| x[1]=="A2_CGC"})
		nIE:=aScan(aCab,{|x| x[1]=="A2_INSCR"})
		nNome:=aScan(aCab,{|x| x[1]=="A2_NOME"})
		nUf:=aScan(aCab,{|x| x[1]=="A2_EST"})
		If !IE(aVal[i,nIE],aVal[i,nUF],.f.)
			aadd(aErros,{aVal[i,nNome],aVal[i,nIE],aVal[i,nUF],aVal[i,nCGC],"IE Inválida"})
			lErro := .T.
		Endif
		If !CGC(aVal[i,nCGC],,.f.)
			aadd(aErros,{aVal[i,nNome],aVal[i,nIE],aVal[i,nUF],aVal[i,nCGC],"CGC Inválido"})
			lErro := .T.
		Endif

		if !lErro .AND. !lChk

			MsExecAuto({|x,y| Mata020(x,y)},aDat,3)

			If lMsErroAuto
				MostraErro("c:\impcad\",cCmb+StrZero(i,6)+".txt")
			Endif
	
		endif

	endif
	
	IncProc()
Next
If Len(aErros)>0
	nF1:=fCreate("c:\IMPCAD\"+cCmb+".csv")
	fWrite(nF1,"NOME;INSC.EST;UF;CGC;MOTIVO"+CRLF)
	For i:=1 to len(aErros)
		fWrite(nF1,aErros[i,1]+";"+aErros[i,2]+";"+aErros[i,3]+";"+aErros[i,4]+";"+aErros[i,5]+CRLF)
	Next
	fClose(nF1)
/*
	oEx := MsExcel():New()
	oEx:WorkBooks:Open("c:\temp\"+cCmb+".csv")
	oEx:SetVisible(.T.)
*/
Endif
Return

Static Function MontaArray(cArq)
Local cLinha
Local i
Local aVal:={}
Local aExc:={}
Local cCampo
Local nDiv
Local nExc:=0
Local nCol:=0
Local nCols:=0
FT_FUSE(cArq)
ProcRegua(FT_FLASTREC())
FT_FGOTOP()
cLinha:=FT_FREADLN()
FT_FSKIP()
For i:=1 to Len(aObrigat)
	If !aObrigat[i]$cLinha
		If Empty(CriaVar(aObrigat[i],.T.))
			MsgStop("Coluna "+aObrigat[i]+" é campo obrigatório e não foi encontrada na estrutura do CSV")
		Endif
	Endif
Next
While .t.
	nDiv:=At(";",cLinha)
	++nCols
	cCampo:=If(nDiv>0,Left(cLinha,nDiv-1),cLinha)
	If !Empty(RetField("SX3",2,Padr(cCampo,10),"X3_CAMPO")).and.!Padr(cCampo,10)$"B1_CODEMB ,B1_IPI"
		AADD(aCab,{cCampo,ValType(CriaVar(cCampo,.f.))})
	Else
		AADD(aExc,nCols)
	Endif
	cLinha:=If(nDiv>0,Substr(cLinha,nDiv+1),"")
	If nDiv==0.and.Empty(cLinha)
		Exit
	Endif
End
While !FT_FEOF()
	cLinha:=FT_FREADLN()
	AADD(aVal,Array(Len(aCab)))
	nCol:=0
	nExc:=0
	For i:=1 to nCols
		nDiv:=At(";",cLinha)
		cCampo:=If(nDiv>0,Left(cLinha,nDiv-1),cLinha)
		++nExc
		If aScan(aExc,{|x| x=nExc})==0
			++nCol
			aVal[Len(aVal),nCol]:=If(aCab[nCol,2]#"C",If(aCab[nCol,2]=="D",CTOD(cCampo),VAL(StrTran(cCampo,",","."))),cCampo)
		Endif
		cLinha:=Substr(Upper(cLinha),nDiv+1)
	Next
	IncProc()
	FT_FSKIP()
End
FT_FUSE()
Return aVal

Static Function LimpaArray(aVal)
Local i
Local aMask
Local nCampo
Local nPessoa
Local nEst
If cCmb=="SA1"
	nEst:=aScan(aCab,{|X| x[1]=="A1_EST"})
	nPessoa:=aScan(aCab,{|X| x[1]=="A1_PESSOA"})
	If aVal[nPessoa]=="F"
		aMask:={{"A1_COD",6},{"A1_LOJA",2},{"A1_CGC",11},{"A1_COD_MUN",5},{"A1_CODPAIS",5},{"A1_INSCR",NumInsc(aVal[nEst])}}
	Else
		aMask:={{"A1_COD",6},{"A1_LOJA",2},{"A1_CGC",14},{"A1_COD_MUN",5},{"A1_CODPAIS",5},{"A1_INSCR",NumInsc(aVal[nEst])}}
	Endif
	nCampo:=aScan(aCab,{|x| x[1]=="A1_NREDUZ"})
	If Empty(aVal[nCampo])
		aVal[nCampo]:=aVal[aScan(aCab,{|x| x[1]=="A1_NOME"})]
	Endif
	nCampo:=aScan(aCab,{|x| x[1]=="A1_CGC"})
	aVal[nCampo]:=StrTran(aVal[nCampo],".","")
	aVal[nCampo]:=StrTran(aVal[nCampo],"-","")
	aVal[nCampo]:=StrTran(aVal[nCampo],"/","")
	nCampo:=aScan(aCab,{|x| x[1]=="A1_INSCR"})
	aVal[nCampo]:=Upper(StrTran(aVal[nCampo],".",""))
	aVal[nCampo]:=StrTran(aVal[nCampo],"-","")
	aVal[nCampo]:=StrTran(aVal[nCampo],"/","")
ElseIf cCmb=="SA2"
	nEst:=aScan(aCab,{|X| x[1]=="A2_EST"})
	nPessoa:=aScan(aCab,{|X| x[1]=="A2_TIPO"})
	If aVal[nPessoa]=="F"
		aMask:={{"A2_COD",6},{"A2_LOJA",2},{"A2_CGC",11},{"A2_COD_MUN",5},{"A2_CODPAIS",5},{"A2_INSCR",NumInsc(aVal[nEst])}}
	Else
		aMask:={{"A2_COD",6},{"A2_LOJA",2},{"A2_CGC",14},{"A2_COD_MUN",5},{"A2_CODPAIS",5},{"A2_INSCR",NumInsc(aVal[nEst])}}
	Endif
	nCampo:=aScan(aCab,{|x| x[1]=="A2_NREDUZ"})
	If Empty(aVal[nCampo])
		aVal[nCampo]:=aVal[aScan(aCab,{|x| x[1]=="A2_NOME"})]
	Endif
	nCampo:=aScan(aCab,{|x| x[1]=="A2_CGC"})
	aVal[nCampo]:=StrTran(aVal[nCampo],".","")
	aVal[nCampo]:=StrTran(aVal[nCampo],"-","")
	aVal[nCampo]:=StrTran(aVal[nCampo],"/","")
	nCampo:=aScan(aCab,{|x| x[1]=="A2_INSCR"})
	aVal[nCampo]:=Upper(StrTran(aVal[nCampo],".",""))
	aVal[nCampo]:=StrTran(aVal[nCampo],"-","")
	aVal[nCampo]:=StrTran(aVal[nCampo],"/","")
ElseIf cCmb=="SB1"
Endif
For i:=1 to Len(aVal)
	If Empty(aVal[i]).and.aVal[i]#CriaVar(aCab[i,1],.t.)
		aVal[i]:=CriaVar(aCab[i,1])
	Endif
	nCampo:=aScan(aMask,{|x| x[1]==aCab[i,1]})
	If nCampo>0
		aVal[i]:=IIF(Alltrim(aVal[i])<>"ISENTO",PadL(AllTrim(aVal[i]),aMask[nCampo,2],"0"),Alltrim(aVal[i]))
		If aVal[i]<>"ISENTO" .and. Val(aVal[i])==0
			aVal[i]:=PadL(AllTrim(aVal[i]),aMask[nCampo,2])
		Endif
	Endif
Next
Return aVal

Static Function NumInsc(cUF)
Local nNum
If cUf$"PR|RS"
	nNum:=10
ElseIf cUf$"SP""
	nNum:=12
ElseIf cUF$"MG"
	nNum:=13
ElseIf cUf=="MT"
	nNum:=11
ElseIf cUF=="RJ"
	nNum:=8
Else //MS|PE|RJ|PB|AM|SC|ES|GO
	nNum:=9
Endif
Return nNum


