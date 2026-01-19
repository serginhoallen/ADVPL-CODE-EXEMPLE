#include "rwmake.ch"
#INCLUDE 'TOTVS.CH'
#include "topconn.ch"
#INCLUDE "FWBROWSE.CH"
#INCLUDE "protheus.ch"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ ML_SZ5   ³ Autor ³ Eleandro Casagrande   ³ Data ³ Jun/2006 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Fechamento do Caixa - Urbano                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Utilizacao³ Especifico para Clientes Microsiga                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   Data   ³ Programador   ³Manutencao Efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/


/*/{Protheus.doc} ml_sz5
Fechamento do Caixa - Urbano         
@author Stadtbus
@since 01/06/2006
@version 1.0
@param cFilSE5, character, Fil SE5
@table SZ5
/*/
User Function ml_sz5 (cFilSE5)
Local aRotAdic := {}
/*

FUNCTION AxCadastro(cAlias,cTitle,cDel,cOk,aRotAdic,bPre,bOK,bTTS,bNoTTS,aAuto,nOpcAuto,aButtons,aACS)
          
Parametros ExpC1 := Alias do arquivo
           ExpC2 := Titulo da Janela
           ExpC3 := Nome de funcao para validacao da exclusao
           ExpC4 := Nome de funcao para validacao da tela
           ExpA5 := Array de funcoes adicionais
           ExpB6 := CodeBlock Executado antes da Interface
           ExpB7 := CodeBlock Executado na validacao da Interface
           ExpB8 := CodeBlock Executado na validacao da Interface
*/
  
//Alterado em 10/04/2012 por Dario Jr - Inclusão de Bloco de Código de Validação (Tudo Ok)
Local bOk := {|| If(U_GTLJV1("GTLJA1"),.T.,.F.)}
//Alterado em 10/04/2012 por Dario Jr - Inclusão de Bloco de Código de Gravação em tabela (Após a transação)
//Local bNoTTs := {|| If(U_GTLJG1("GTLJA1"),.T.,.F.)}
Local bTTs := {|| U_GTLJG1("GTLJA1")}
//	Alterado em 20/11/2019 por Dario Jr. Objetivo: Otimização do processo personalizado, antes (com Set Filter To) demorava demais para apresentar a interface do usuário
Local aSizeAut	:=	MsAdvSize(.T.)
Local aInfo		:=	{}
Local aObjects	:=	{}
Local aPosObj		:=	{}
Local aHeader		:=	{}
Local aCols		:=	{}
Local lSair

Private	aButtons	:=	{}
Private lInclui		:=	.F.
Private cQryTrb		:=	''

aadd(aButtons,{"Pesquisar",{|| AxPesqui()},"Pesquisar","Pesquisar"})
aadd(aButtons,{"Visualizar",{|| AxVisual()},"Visualizar","Visualizar"})
aadd(aButtons,{"Incluir",{|| IncluiReg()},"Incluir","Incluir"})
aadd(aButtons,{"Alterar",{|| AxAltera()},"Alterar","Alterar"})
aadd(aButtons,{"Excluir",{|| AxDeleta()},"Excluir","Excluir"})

aadd(aRotAdic,{ "Gera Título","U_GeraSE1(SZ5->Z5_DATA,0,.T.)", 0 , 6 })

//	Alterado em 20/11/2019 por Dario Jr. Objetivo: Otimização do processo personalizado, antes (com Set Filter To) demorava demais para apresentar a interface do usuário
Private	_aYesField	:=	{	"Z5_COD","Z5_MAT","RA_NOME","Z5_DATA","Z5_CARRO","Z5_LINHA","Z5_ROLETAI","Z5_ROLETAF","Z5_VTINFOR","Z5_VLRARR","Z5_VT_ELET","Z5_ISENTOS",;
							"Z5_VLPSG","Z5_VLRCAIX","Z5_DIFVLR","Z5_DIFVALE","Z5_KMINI","Z5_KMFIM" }
aTemp := U_GeraHead ("SZ5",.T.,,_aYesField,.T.)
for _k := 1 to len(aTemp)
	Aadd(aHeader, aTemp[_k])
next _k
Private aArray	:=	Array(Len(aHeader)+1)
Private aItem	:=	{}
Private	cZ5Cod	:= aScan(aHeader,{|x| Alltrim(x[02]) == "Z5_COD" })
Private cZ5Mat	:= aScan(aHeader,{|x| Alltrim(x[02]) == "Z5_MAT" })
Private cRaNome	:= aScan(aHeader,{|x| Alltrim(x[02]) == "RA_NOME" })
Private dZ5Data := aScan(aHeader,{|x| Alltrim(x[02]) == "Z5_DATA" })	
Private cZ5Carro:= aScan(aHeader,{|x| Alltrim(x[02]) == "Z5_CARRO" })
Private cZ5Linha:= aScan(aHeader,{|x| Alltrim(x[02]) == "Z5_LINHA" })
Private nZ5RoleI:= aScan(aHeader,{|x| Alltrim(x[02]) == "Z5_ROLETAI" })
Private nZ5RoleF:= aScan(aHeader,{|x| Alltrim(x[02]) == "Z5_ROLETAF" })
Private	nZ5VtInf:= aScan(aHeader,{|x| Alltrim(x[02]) == "Z5_VTINFOR" })
Private nZ5VlArr:= aScan(aHeader,{|x| Alltrim(x[02]) == "Z5_VLRARR" })
Private nZ5VtEle:= aScan(aHeader,{|x| Alltrim(x[02]) == "Z5_VT_ELET" })	
Private nZ5Isen	:= aScan(aHeader,{|x| Alltrim(x[02]) == "Z5_ISENTOS" })
Private nZ5VlPsg:= aScan(aHeader,{|x| Alltrim(x[02]) == "Z5_VLPSG" })
Private nZ5VlCai:= aScan(aHeader,{|x| Alltrim(x[02]) == "Z5_VLRCAIX" })
Private nZ5DifVl:= aScan(aHeader,{|x| Alltrim(x[02]) == "Z5_DIFVLR" })
Private nZ5DifVt:= aScan(aHeader,{|x| Alltrim(x[02]) == "Z5_DIFVALE" })
Private nZ5KmIni:= aScan(aHeader,{|x| Alltrim(x[02]) == "Z5_KMINI" })
Private nZ5KmFim:= aScan(aHeader,{|x| Alltrim(x[02]) == "Z5_KMFIM" })

dbSelectArea("SZ5")	
If cFilSE5 != Nil
	cQryTrb	:=	"	SELECT	Z5_COD,Z5_MAT,RTRIM(RA_NOME) AS 'RA_NOME',Z5_DATA,Z5_CARRO,Z5_LINHA,Z5_ROLETAI,Z5_ROLETAF,Z5_VTINFOR,Z5_VLRARR,Z5_VT_ELET,Z5_ISENTOS,	"
	cQryTrb	+=	"			Z5_VLPSG,Z5_VLRCAIX,Z5_DIFVLR,Z5_DIFVALE,Z5_KMINI,Z5_KMFIM	"
	cQryTrb	+=	"	FROM	"	+	RetSqlName("SZ5")	+	","	+	RetSqlName("SRA")
	cQryTrb	+=	"	WHERE	Z5_FILIAL	=	'"	+	xFilial("SZ5")	+	"'	"
	cQryTrb	+=	"	AND		"	+	cFilSE5	+	"	"
	cQryTrb	+=	"	AND		RA_FILIAL	=	Z5_FILIAL	"
	cQryTrb	+=	"	AND		RA_MAT		=	Z5_MAT	"
	cQryTrb	+=	"	AND		"	+	RetSqlName("SZ5")	+	".D_E_L_E_T_	=	''	"
	cQryTrb	+=	"	AND		"	+	RetSqlName("SRA")	+	".D_E_L_E_T_	=	''	"
	TcQuery cQryTrb New ALIAS "TRB"
	While !TRB->(Eof())
		aADD(aItem,aClone(aArray))
		nLenIte := Len(aItem)
		aItem[nLenIte,1]	:= TRB->Z5_COD
		aItem[nLenIte,2]	:= TRB->Z5_MAT
		aItem[nLenIte,3]	:= TRB->RA_NOME
		aItem[nLenIte,4]	:= StoD(TRB->Z5_DATA)
		aItem[nLenIte,5]	:= TRB->Z5_CARRO
		aItem[nLenIte,6]	:= TRB->Z5_LINHA
		aItem[nLenIte,7]	:= TRB->Z5_ROLETAI
		aItem[nLenIte,8]	:= TRB->Z5_ROLETAF		
		aItem[nLenIte,9]	:= TRB->Z5_VTINFOR
		aItem[nLenIte,10]	:= TRB->Z5_VLRARR
		aItem[nLenIte,11]	:= TRB->Z5_VT_ELET
		aItem[nLenIte,12]	:= TRB->Z5_ISENTOS
		aItem[nLenIte,13]	:= TRB->Z5_VLPSG
		aItem[nLenIte,14]	:= TRB->Z5_VLRCAIX
		aItem[nLenIte,15]	:= TRB->Z5_DIFVLR
		aItem[nLenIte,16]	:= TRB->Z5_DIFVALE
		aItem[nLenIte,17]	:= TRB->Z5_KMINI
		aItem[nLenIte,18]	:= TRB->Z5_KMFIM
		aItem[nLenIte,Len(aItem[nLenIte])]	:= .F.
		TRB->(DbSkip())
	EndDo
	aCols	:=	aClone(aItem)
	aSort(aCols,,,{|x,y| x[1] < y[1]})
	If Len(aCols) = 0
		MsgInfo("Sem dados a apresentar.","Atenção")
		Return
	EndIf
	AAdd( aObjects, { 100,  100, .T., .T. } )
	aInfo := { aSizeAut[ 1 ], aSizeAut[ 2 ], aSizeAut[ 3 ], aSizeAut[ 4 ], 3, 3 }
	aPosObj := MsObjSize( aInfo, aObjects, .T. )	
	aPosObj[1,1] ++
	oDlg := TDialog():New(0,0,aSizeAut[6],aSizeAut[5],"Fechamento de Caixa",,,,,CLR_BLACK,CLR_WHITE,,,.T.)		
	aGetDados := MsNewGetDados():New(aPosObj[1,1] +30 ,aPosObj[1,2],aPosObj[1,3]*.90,aPosObj[1,4]  ,GD_UPDATE,"AllwaysTrue()","AllwaysTrue()",,;
	 							{"Z5_VTINFOR","Z5_VLRARR","Z5_VT_ELET","Z5_KMINI","Z5_KMFIM"},,,/*fieldok*/,/*superdel*/,/*delok*/,oDlg,aHeader,aCols)
	oDlg:lMaximized := .T.
	oDlg:Activate(,,,.T.,{|| },, {|| EnchoiceBar(oDlg,{||  (lSair:=.F.,oDlg:End() ) },{|| (lSair:=.T. , oDlg:End() ) },,) } )	
	
	aDados := {}
	lMarkAll := .T.	
	
	If ! lSair				
		For nX := 1 to Len(aGetDados:aCols)
			If	aGetDados:aCols[nX,16]	<>	0	.Or.	aGetDados:aCols[nX,17]	<>	0
				dbSelectArea("SZ5")
				dbSetOrder(1)
				dbGoTop()
				If	dbSeek(xFilial("SZ5") + aGetDados:aCols[nX,1])
					If	SZ5->Z5_COD			==	aGetDados:aCols[nX,1]	.And.	SZ5->Z5_MAT		==	aGetDados:aCols[nX,2]	.And.;
						SZ5->Z5_DATA		==	aGetDados:aCols[nX,3]	.And.	SZ5->Z5_CARRO	==	aGetDados:aCols[nX,4]	.And.;
						SZ5->Z5_LINHA		==	aGetDados:aCols[nX,5]	.And.	SZ5->Z5_ROLETAI	==	aGetDados:aCols[nX,6]	.And.;
						SZ5->Z5_ROLETAF		==	aGetDados:aCols[nX,7]
					RecLock("SZ5",.F.)
						SZ5->Z5_KMINI	:=	aGetDados:aCols[nX,16]
						SZ5->Z5_KMFIM	:=	aGetDados:aCols[nX,17]
					MsUnlock()
					EndIf
				EndIf
			EndIf
		Next nX
	EndIf

	//AxCadastro("TRB","Fechamento de Caixa", "ExecBlock('ML_SZ5EX',.F.,.F.)" , "ExecBlock('ML_SZ5VD',.F.,.F.)",aRotAdic, ,bOk,bTTS,,,,)//,,bNoTTS)
	//Set Filter To &(cFilSE5)
	
//	Fim da alteração em 20/11/2019 por Dario Jr. Objetivo: Otimização do processo personalizado, antes (com Set Filter To) demorava demais para apresentar a interface do usuário	
Else
	AxCadastro("SZ5","Fechamento de Caixa", "ExecBlock('ML_SZ5EX',.F.,.F.)" , "ExecBlock('ML_SZ5VD',.F.,.F.)",aRotAdic, ,bOk,bTTS,,,,)//,,bNoTTS)
	dbSelectArea("SZ5")	
	If cFilSE5 != Nil				
		Set Filter To	
	EndIf
EndIf

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ ML_SZ5EX ³ Autor ³ Eleandro Casagrande   ³ Data ³ Jun/2006 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Fechamento do Caixa - Urbano                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Exclusao                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Utilizacao³ Especifico para Clientes Microsiga                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   Data   ³ Programador   ³Manutencao Efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

/*/{Protheus.doc} ml_sz5ex
Fechamento do Caixa - Urbano       
@author Stadtbus 
@since 01/06/2006
@version 1.0
/*/user function ml_sz5ex ()

_cUsuario := UPPER(alltrim(cusuario))
//Alert("_cUsuario: " + _cUsuario)
If __CUSERID <> "000000" .And.	__CUSERID <> "000030"	//	Somente Administrador ou Vanderlei (Diretor Stadtbus) podem efetuar a Exclusão do registro 
   
	msginfo("Usuario " + _cUsuario + " sem permissao para esta rotina, consulte o administrador !", "Aviso")  

	return(.f.)
   
endif

return(.t.)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ ML_SZ5VD ³ Autor ³ Eleandro Casagrande   ³ Data ³ Ago/2006 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Fechamento do Caixa - Urbano (Validacoes)                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Utilizacao³ Especifico para Clientes Microsiga                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   Data   ³ Programador   ³Manutencao Efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

/*/{Protheus.doc} ML_SZ5VD
Fechamento do Caixa - Urbano (Validacoes)   
@author Stadtbus
@since 01/08/2006
@version 1.0
@table SZ5,SZ3,ST9
/*/user function ML_SZ5VD()

//begin transaction

If M->Z5_KMFIM < M->Z5_KMINI
	   msginfo("KM Final deve ser MAIOR que KM Inicial !","Aviso")
	   return(.f.)
EndIf

If SZ3->Z3_TIPO == "R"	.And. cFilAnt = '010103'
	If (M->Z5_QTRUR0+M->Z5_QTRUR30+M->Z5_ISENTOS+M->Z5_VTURC+M->Z5_PEURC+M->Z5_URCINT+M->Z5_URCMEIA) != M->Z5_QTPSG   // Alterado em 11-08-2010 para considerar os campos (Z5_VTURC e Z5_VTPEURC) na validação
	   msginfo("Encontrada diferenca entre passagens rurais e total passagens !","Aviso")
	   return(.f.)
	EndIf
EndIf


//end transaction

return .t.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Rotina de Alteracao do Numero da Roleta                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
User Function ML_ST9()

Local _lRet   := .F.
Local _xSenha := AllTrim(GetMv("ML_SENHARO"))

_xSenha := _xSenha + Space(6-Len(_xSenha))

Do While .T.
	// Solicita digitacao da senha
	_cSenha := VldSenha()
    // Administrador           ou Senha do Parametro Liberam
	If (__CUSERID == "000000") .Or. (_cSenha == _xSenha)	//.Or.	(__CUSERID == "000030")
		_lRet   := .T.
	Endif
	If !_lRet
		MsgInfo("Usuario Nao Autorizado!!!","Verifique!!!")
		Return
	Else
		Exit
	Endif
Enddo

Private cCadastro := OemToAnsi("Alteracao Numero Roleta")
Private aRotina   := {  /*{"Pesquisar"  ,"PesqBrw()"   , 0 , 1} ,*/;
                        /*{"Visualizar" ,"AxVisual"    , 0 , 2} ,*/;
                        {"Atualizar"  ,"U_MLST9ATU"  , 0 , 4} ,;
			            {"Historico"  ,"U_ML_HISRL1" , 0 , 4} ,;
			            {"Rel. Roleta","U_ML_RELZ8"  , 0 , 4}}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Endereca a funcao de BROWSE                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("ST9")
SET FILTER TO	T9_FILIAL = cFilAnt	.AND. T9_CATBEM = '4' .AND. T9_SITBEM = 'A'
dbSetOrder(1)
dbGoTop()
mBrowse(6,1,22,75,"ST9")

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Restaura a Integridade da Rotina                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DbSelectArea("ST9")
DbSetOrder(1)
DbClearFilter()
SET FILTER TO
Return(.T.)

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ MLST9ATU ³ Autor ³     Jeferson Rech     ³ Data ³ Jan/2006 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Programa de alteracao de Cadastro                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ML_ST9                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
*/
User Function MLST9ATU(cAlias,nReg,nOpcx)

_xroleta := st9 -> T9_ZROLETA
_xMotivo  := space(80)
_bOk     := .F.

//@ 100, 050 TO 245, 435 DIALOG oDlg1 TITLE "Alteracao Roleta:"
DEFINE MSDIALOG oDlg1 TITLE "Alteracao Roleta:" FROM 100,050 TO 245, 435 PIXEL
//@ 015, 006 Say "Novo Numero:"
@ 010, 010 SAY "Novo Numero:" SIZE 015,006 OF oDlg1 PIXEL
//@ 015, 060 GET _xroleta Picture "@E 9999999999" Valid .T.    SIZE 80, 12
@ 020,010 MSGET _xroleta Picture "@E 9999999999" Valid .T. SIZE 80, 12 OF oDlg1 PIXEL
//@ 030, 006 Say "Motivo:"
@ 010, 090 SAY "Motivo:" SIZE 030,006 OF oDlg1 PIXEL
//@ 030, 060 GET _xMotivo Picture "@!" Valid .T.    SIZE 80, 12
@ 020,090 MSGET _xMotivo Picture "@!" Valid .T. SIZE 80, 12 OF oDlg1 PIXEL
@ 050, 050 BMPBUTTON TYPE 1 ACTION Close(oDlg1) .And. (_bOk := .T.)
@ 050, 128 BMPBUTTON TYPE 2 ACTION Close(oDlg1)
ACTIVATE DIALOG oDlg1 CENTERED

If _bOk  // Se confirmou
	DbSelectArea("ST9")
	RecLock("ST9" , .f. )
	st9 -> T9_ZROLETA := _xroleta
	MsunLock()                       
	dbselectarea("SZ8")
	reclock("SZ8", .t. )
	sz8 -> z8_filial  := xFilial("SZ8")
	sz8 -> z8_codbem  := st9 -> t9_codbem
	sz8 -> z8_data    := ddatabase
	sz8 -> z8_motivo  := _xMotivo
	sz8 -> z8_usuario := SUBSTR(cUsuario,7,15)
	msunlock()
Endif

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³  VldSenha    ³ Autor ³  Jeferson Rech    ³ Data ³ Abr/2006 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Monta dialogo para o usuario informar a senha              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ VldSenha()                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function VldSenha()

Local _xSenha := Space(6)
//@ 100, 050 TO 245, 435 DIALOG oDlg1 TITLE "Autorizacao"
DEFINE MSDIALOG oDlg1 TITLE "Autorizacao" FROM 100,050 TO 245, 435 PIXEL
//@ 115, 060 Say "Digite a Senha:"
@ 010,060 SAY "Digite a Senha:" SIZE 060,010 OF oDlg1 PIXEL
//@ 115, 060 GET _xSenha PassWord
@ 020,060 MSGET _xSenha SIZE 060,010 OF oDlg1 PIXEL
@ 050,128 BMPBUTTON TYPE 1 ACTION Close( oDlg1 )
//ACTIVATE DIALOG oDlg1 CENTERED
ACTIVATE MSDIALOG oDlg1 CENTERED
_xSenha := _xSenha + Space(6-Len(_xSenha))
Return( _xSenha )



//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Rotina de Visualizacao do Numero da Roleta                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
User Function ML_ST9V()

Local _cCondicao := ""
Local _aIndST9   := {}

Private cCadastro   := OemToAnsi("Visualizacao Numero Roleta")
Private bFiltraBrw  := {|| Nil}

_cCondicao  := 'ST9->T9_FILIAL=="' + xFilial("ST9") + '"'
_cCondicao  += '.And.ST9->T9_ZROLETA > 0 '

bFiltraBrw := {|| FilBrowse("ST9",@_aIndST9,@_cCondicao) }
Eval(bFiltraBrw)

Private aRotina   := {  {"Pesquisar" ,"PesqBrw()"   , 0 , 1},;
			            {"Historico", "U_ML_HISRL1" , 0, 4} }

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Endereca a funcao de BROWSE                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
mBrowse(6,1,22,75,"ST9")

EndFilBrw("ST9",_aIndST9)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Restaura a Integridade da Rotina                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DbSelectArea("ST9")
DbSetOrder(1)
DbClearFilter()
Return(.T.)
