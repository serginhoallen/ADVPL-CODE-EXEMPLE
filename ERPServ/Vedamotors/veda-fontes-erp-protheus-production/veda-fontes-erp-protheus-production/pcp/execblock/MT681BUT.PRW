#Include "protheus.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³MT681INC  ºAutor  ³Fabricio Cargnin    º Data ³  31/01/20   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Adiciona o botão de matriculas no apontamento de produção  º±±
±±º          ³ PCP Mod2                                                   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

User function MT681BUT()
***********************
Local aButtons :=  { { 'BITMAP', { || U_VD681But() }, OemtoAnsi('Informa Matriculas') } }

Public a_VDMatriculas:={}  /// Utilizado na função  A680MOD() para gravar matriculas na ZH6 após confirmação
  
Return (aButtons)

User Function VD681But()
************************
Local nUsado	:= 0
Local aCols		:={}
Local aHeader	:={}
Local i
Private oFont08 := TFont():New("Arial",08,08,,.F.,,,,.F.,.F.)

SX3->(DBSetOrder(2))

SX3->(DbSeek("RA_MAT"))
////aAdd(aHeader,{Trim(X3Titulo())    ,SX3->X3_Campo, SX3->X3_Picture, SX3->X3_Tamanho,   SX3->X3_Decimal, SX3->X3_Valid,SX3->X3_Usado,SX3->X3_Tipo,SX3->X3_F3,SX3->X3_Context,SX3->X3_CBOX})
Aadd(aHeader,{Trim("Matricula") , "MATRICULA" , SX3->X3_PICTURE , SX3->X3_TAMANHO , SX3->X3_DECIMAL,"Vazio().or.ExistCpo('SRA')","",SX3->X3_TIPO,"",""})
nUsado ++

If len(a_VDMatriculas)>0
	For i:=1 to len(a_VDMatriculas)
		Aadd(aCols,Array(nUsado+1))
		aCols[i][1] := a_VDMatriculas[i]
		aCols[i][2] := .F.
	Next i 
Else
	Aadd(aCols,Array(nUsado+1))
	aCols[1][1] := CriaVar("RA_MAT",.F.)
	aCols[1][2] := .F.
Endif

oMainWnd:ReadClientCoords()
oDlg := MsDialog():New(oMainWnd:nTop+150,oMainWnd:nLeft+150,oMainWnd:nBottom-150,oMainWnd:nRight-150,OemToAnsi("Digitação de Matriculas"),,,.F.,,,,,oMainWnd,.T.,,,.F.)

oPnl := TPanel():New(nil,nil,,oDlg,,.T.,.F.,,,1,1,,)   //// Painel total
oPnl:Align := CONTROL_ALIGN_ALLCLIENT

oPnlTop := TPanel():New(nil,nil,,oPnl,,.T.,.F.,,,1,1,,) //// Painel Topo
oPnlTop:Align := CONTROL_ALIGN_ALLCLIENT

oPnlBot := TPanel():New(nil,nil,,oPnl,,.T.,.F.,,,30,30,,) /// Painel inferior
oPnlBot:Align := CONTROL_ALIGN_BOTTOM

@ 001,001 To (oPnlTop:nClientHeight/2)-015 ,(oPnlTop:nClientWidth/2)-001  Label oemtoansi("Matriculas") Of oPnlTop Pixel

Private MBPro := MsNewGetDados():New(010, 010, (oPnlTop:nClientHeight/2)-020, (oPnlTop:nClientWidth/2)-005, GD_INSERT+GD_UPDATE+GD_DELETE ,"u_VldMat681()","AllwaysTrue" , ,{"MATRICULA"} , , , , , , oPnlTop  ,aHeader,aCols)

oBotaoOK	:= TButton():New(005,005,"Confirmar",oPnlBot,{|| fConfirma(MBPro:aCols)},45,20,,oFont08,,.T.)
oBotaoCan	:= TButton():New(005,060,"Fechar",oPnlBot,{|| oDlg:End()},45,20,,oFont08,,.T.)

Activate Dialog oDlg Centered

Return

Static Function fConfirma(aCols)
********************************
Local i
Local lRet:=.T.
a_VDMatriculas:={}

For i:=1 to len(aCols)
	If !aCols[i][2].and.!Empty(aCols[i][1])
		If Ascan(a_VDMatriculas,aCols[i][1])==0
			aadd(a_VDMatriculas,aCols[i][1])
		Else
			Alert("A matricula "+aCols[i][1]+" foi inserida mais de uma vez na tabela, favor corrigir!")
			lRet:=.F.
		Endif
	Endif
Next i

If lRet
	oDlg:End()
Endif

Return 

User Function VldMat681()
Local lRet:=.T.
Local i
Local cMatAtu:=MBPro:aCols[MBPro:nAt][1]

For i:=1 to len(MBPro:aCols)
	If !MBPro:aCols[i][2].and.i<>MBPro:nAt.and.MBPro:aCols[i][1]==cMatAtu
		Alert("A matricula "+cMatAtu+" foi inserida mais de uma vez na tabela, favor corrigir!")
		lRet:=.F.
	Endif		
Next i

Return lRet