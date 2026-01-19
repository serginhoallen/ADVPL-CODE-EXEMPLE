#INCLUDE "RWMAKE.CH"
#Include "Topconn.ch"
#include "protheus.ch"

User Function SLBET02(_cParam1)
SetPrvt("ARETURN,CPERG,CPARAM1")
SetPrvt("NLASTKEY,M_PAG,NLIN,LIMITE,CTAMANHO,CPROGRA")
SetPrvt("CBTXT,CBCONT,NSTQTDPREV,NSTQTDPEND,NSTQTDFAT,NSTTOTPREV")
SetPrvt("NETIQ")
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define Variaveis                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aReturn    := { "Zebrado", 1,"Administracao", 1, 1, 1, "",1 }
cPerg      := "SLBET02"
nLastKey   := 0
nEtiq      := 1
nLin       := 1
nUltima    := 0
nQtdEtiq   := 0
cTamanho   := "G"
cProgra    := "SLBET02"
cBtxt      := Space( 10 )
cBcont     := 0
aTrab      := {}
lFim       := .F.
CPARAM1    :=_cParam1
Private _nPosHor := 0
Private _nLinha  := 0
Private _nEspLin := 0
Private _nTxtBox := 0
Private _nPosVer := 0
Private _CLIENTE
Private _NENDER
Private _BAIRRO
Private _CIDADE
Private _ESTADO
Private _CEP
Private _CONTATO

Private TRB  := GetNextAlias() //Alias Tabela Temporária


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis utilizadas para parametros        ³
//³ mv_par01            // Do Cliente           ³
//³ mv_par02            // Ate o Cliente        ³
//³ mv_par03            // N. de Etiquetas      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica as perguntas selecionadas                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ValidPerg(cPerg,CPARAM1)
Pergunte(cPerg,.T.)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Envia controle para a funcao SETPRINT.                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nEtiq := mv_par03
//WnRel := cProgra
//WnRel := SetPrint(cString,WnRel,cPerg,@Titulo,cDesc1,cDesc2,cDesc3,.T.)
If nLastKey == 27
	Set Filter To
	Return
Endif

//SetDefault(aReturn,cString)
if nLastKey == 27
	Set Filter To
	Return
Endif

RptStatus({|| RptDetail() })

Return




Static Function RptDetail()
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria a Estrutura do Arquivo de Trabalho                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
AADD(aTrab,{ "MARK"   ,"C", 02, 0 })
AADD(aTrab,{ "CLIENTE","C", 40, 0 })
AADD(aTrab,{ "ENDER"  ,"C", 40, 0 })
AADD(aTrab,{ "BAIRRO" ,"C", 15, 0 })
AADD(aTrab,{ "CIDADE" ,"C", 20, 0 })
AADD(aTrab,{ "ESTADO" ,"C", 02, 0 })
AADD(aTrab,{ "CEP"    ,"C", 08, 0 })
AADD(aTrab,{ "CONTATO","C", 15, 0 })

//cArqDBF0 := CriaTrab( aTrab, .T. )
//cArqNTX0 := CriaTrab( NIL, .F. )
//Use &cArqDBF0 Alias "TRB" Exclusive New

//-------------------
//Criação do objeto
//-------------------
If (Select(TRB) > 0)
	oTRB:Delete()
EndIf
oTRB := FWTemporaryTable():New( TRB, aTrab )
oTRB:AddIndex("01", { "CLIENTE" } )	
oTRB:Create()


if cParam1 = "SA1"
  cQuery := " SELECT A1_NOME AS NOME,A1_END AS ENDERE,A1_BAIRRO AS BAIRRO,A1_MUN AS CIDADE,A1_EST AS UF,A1_CEP AS CEP,A1_CONTATO AS CONTATO FROM SA1010 "
  cQuery += " WHERE A1_COD BETWEEN '"+mv_par01+"' AND '"+mv_par02+"' AND D_E_L_E_T_ <> '*'"
elseif cParam1 = "SA2"
  cQuery := " SELECT A2_NOME AS NOME,A2_END AS ENDERE,A2_BAIRRO AS BAIRRO,A2_MUN AS CIDADE,A2_EST AS UF,A2_CEP AS CEP,A2_CONTATO AS CONTATO  FROM SA2010 "
  cQuery += " WHERE A2_COD BETWEEN '"+mv_par01+"' AND '"+mv_par02+"' AND D_E_L_E_T_ <> '*'"
elseif cParam1 = "SA4"
  cQuery := " SELECT A4_NOME AS NOME,A4_END AS ENDERE,A4_BAIRRO AS BAIRRO,A4_MUN AS CIDADE,A4_EST AS UF,A4_CEP AS CEP,A4_CONTATO AS CONTATO FROM SA4010 "
  cQuery += " WHERE A4_COD BETWEEN '"+mv_par01+"' AND '"+mv_par02+"' AND D_E_L_E_T_ <> '*'"
endif

MemoWrit("SLB001.sql",cQuery)
dbUseArea(.T.,"TOPCONN", TCGenQry(,,cQuery),"TRB1", .F., .T.)
COUNT TO nRecCount
If nRecCount == 0
	MsgStop("Não existem dados para este relatório!")
	(TRB)->(dbCloseArea())
	TRB1->(dbCloseArea())	
Else
	SetRegua(nRecCount)
	dbSelectArea("TRB1")
	dbGoTop()
	While !EOF()
		IncRegua()
		_CLIENTE := TRB1->NOME
		_NENDER  := TRB1->ENDERE
		_BAIRRO  := TRB1->BAIRRO
		_CIDADE  := TRB1->CIDADE
		_ESTADO  := TRB1->UF
		_CEP     := TRB1->CEP
		_CONTATO := TRB1->CONTATO
		
		IncRegua()
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Verifica se usuario teclou ALT+A para abandonar                  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		
		Inkey( 0.01 )
		If LastKey() == 286
			Exit
		EndIf
	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Grava arquivo temporario                                         ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		DbSelectarea(TRB)
		(TRB)->(DBAppend()) //RECLOCK( "TRB", .T. )
		
		(TRB)->CLIENTE := _CLIENTE
		(TRB)->ENDER   := _NENDER
		(TRB)->BAIRRO  := _BAIRRO
		(TRB)->CIDADE  := _CIDADE
		(TRB)->ESTADO  := _ESTADO
		(TRB)->CEP     := _CEP
		(TRB)->CONTATO := _CONTATO

		(TRB)->(DBCommit()) //MSUNLOCK()
		
		dbSelectArea("TRB1")
		dbSkip()
	EndDo
	dbselectarea(TRB)
	(TRB)->(DbGoTop())

	aCampos := {}
	AADD(aCampos,{"MARK"      ,"BORDERO" })
	AADD(aCampos,{"CLIENTE"   ,"CLIENTE" })
	AADD(aCampos,{"ENDER"     ,"ENDERECO"})
	AADD(aCampos,{"BAIRRO"    ,"BAIRRO"  })
	AADD(aCampos,{"CIDADE"    ,"CIDADE"  })
	AADD(aCampos,{"ESTADO"    ,"ESTADO"  })
	AADD(aCampos,{"CEP"       ,"CEP"     })
	AADD(aCampos,{"CONTATO"   ,"CONTATO" })

//	AADD(aCampos,{"MARK"      ,"BORDERO" })
//	AADD(aCampos,{"NOMBRE"    ,"CLIENTE" })
//	AADD(aCampos,{"DER"     ,"ENDERECO"})
//	AADD(aCampos,{"BAIRRO"    ,"BAIRRO"  })
//	AADD(aCampos,{"CIDADE"    ,"CIDADE"  })
//	AADD(aCampos,{"ESTADO"    ,"ESTADO"  })
//	AADD(aCampos,{"CEP"       ,"CEP"     })
//	AADD(aCampos,{"CONTATO"   ,"CONTATO" })
   
//	@ 100,1 TO 500,640 MSDIALOG oDlg2 TITLE "Selecao de Registros"

    DEFINE MSDIALOG oDlg2 TITLE "Seleção de Registros 13/03/17 "  FROM 100, 1  TO 500, 640 COLORS 0, 16777215 PIXEL
	@ 10,7 TO 170,320 BROWSE (TRB) FIELDS aCampos MARK "MARK"
	@ 180,80 BUTTON "Ok"       SIZE 40,15 ACTION fcontinua()Of oDlg2 PIXEL
	@ 180,160 BUTTON "Cancela" SIZE 40,15 ACTION fSai() Of oDlg2 PIXEL 
    @ 180,250 BUTTON "Alt.Contato" SIZE 40,15 ACTION fLctCt() Of oDlg2 PIXEL
	ACTIVATE MSDIALOG oDlg2 CENTERED
	
    
EndIf
Return


Static Function fcontinua()
bBloco := { |lEnd| OkProcs2() }
MsAguarde(bBloco,"Aguarde","Gerando Arquivo...",.f.)
Close(oDlg2)
Return


Static Function fSai()
Close(oDlg2)
TRB1->(dbCloseArea())
(TRB)->(dbCloseArea())
Return


Static Function OkProcs2()
Local kk := 1
nEtiq := mv_par03
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicio da Impressao                                              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbselectarea(TRB)
(TRB)->(dbGotop())
m_pag := 1
 cTamanho := "P" // P/M/G
 nCaracter:= 18
 Limite := 80 // 80/132/220
 aOrdem := {} // Ordem do Relatorio
cTitulo := 'Etiquetas' //"Prescricao Eletronica"
nLastKey := 0
aReturn := {'Zebrado', 2, 'Administracao', 1, 4, "LPT1", "", 1} //"Zebrado"###"Administracao"
cNomProg := "SLBET02"
cNomeRel := "SLBET02"
cDrive := "Epson.drv"
cNomeImp := "LPT1"
cAlias := "TRB"
cCabec1 := ''
cCabec2 := ''
LServer := Nil
cNaoMostra := .T.
cNomeRel := SetPrint(cAlias,cNomeRel,nil ,@cTitulo,"","","",.F.,"",.F.,cTamanho,nil ,nil ,nil ,cDRive,cNaoMostra, LServer,cNomeImp)
SetDefault(aReturn, cAlias)
Set Printer to LPT1
InitPrint()
Set Printer On
Set Device to Printer
_Passou := .F.
SETPRC(0, 0)
dbselectarea(TRB)
dbGotop()
E_primeira := 1
Do While !eof()
	IF MARKED("MARK")
       For KK:= 1 to nEtiq
            if E_primeira >= 12
               eject
               E_primeira := 1
            endif
            if E_primeira = 1 
               @ prow(),0 psay chr(15)
               @ prow(),1 psay alltrim(CONTATO)
               @ prow()+1,1 psay alltrim(CLIENTE)
            else
               @ prow()+1,1 psay alltrim(CONTATO)
               @ prow()+1,1 psay alltrim(CLIENTE)
            endif
            @ prow()+1,1 psay alltrim(ENDER)
            @ prow()+1,1 psay alltrim(BAIRRO)
            @ prow()+1,1 psay alltrim(CIDADE) + "/" + ESTADO + " " + left(CEP,5) + "-" + right(CEP,3)
            @ prow()+1,1 psay ""
            E_primeira ++
	   Next(KK)
	ENDIF                            
	dbSkip()
EndDo
//primeiro: antes de dar o eject, configure o tamanho da pagina para 1 linha:
@ prow()+1,pcol() psay chr(27)+'C'+chr(1)
Set Printer to   
Set Device to Screen
If aReturn[5] == 1
   OurSpool(cNomeRel)
EndIf 
TRB1->(dbCloseArea())
(TRB)->(dbCloseArea())
Return NIL


Static Function ValidPerg(cPerg,CPARAM1)
Local w_i := 1
Local w_j := 1
/*
_sAlias := Alias()
dbSelectArea("SX1")
dbSetOrder(1)
cPerg   := PADR(cPerg,10)
aRegs   :={}
if cParam1 = "SA1"
  aAdd(aRegs,{cPerg,"01","Do Codigo         ?","","","mv_ch1","C",06,0,0,"G","","mv_par01","","","","","","","","","","","","","","","","","","","","","","","","","SA1","","",""})
  aAdd(aRegs,{cPerg,"02","Até o Codigo      ?","","","mv_ch2","C",06,0,0,"G","","mv_par02","","","","","","","","","","","","","","","","","","","","","","","","","SA1","","",""})
elseif cParam1 = "SA2"
  aAdd(aRegs,{cPerg,"01","Do Codigo         ?","","","mv_ch1","C",06,0,0,"G","","mv_par01","","","","","","","","","","","","","","","","","","","","","","","","","SA2","","",""})
  aAdd(aRegs,{cPerg,"02","Até o Codigo      ?","","","mv_ch2","C",06,0,0,"G","","mv_par02","","","","","","","","","","","","","","","","","","","","","","","","","SA2","","",""})
elseif cParam1 = "SA4"
  aAdd(aRegs,{cPerg,"01","Do Codigo         ?","","","mv_ch1","C",06,0,0,"G","","mv_par01","","","","","","","","","","","","","","","","","","","","","","","","","SA4","","",""})
  aAdd(aRegs,{cPerg,"02","Até o Codigo      ?","","","mv_ch2","C",06,0,0,"G","","mv_par02","","","","","","","","","","","","","","","","","","","","","","","","","SA4","","",""})
endif
aAdd(aRegs,{cPerg,"03","Numero de Copias  ?","","","mv_ch3","N",02,0,0,"G","","mv_par03","","","","","","","","","","","","","","","","","","","","","","","","","","","",""})
For w_i := 1 to Len(aRegs)
	If !dbSeek(cPerg+aRegs[w_i,2])
		RecLock("SX1",.T.)
		For w_j:=1 to FCount()
			If w_j <= Len(aRegs[w_i])
				FieldPut(w_j,aRegs[w_i,w_j])
			Endif
		Next
		MsUnlock()
    else
		RecLock("SX1",.F.)
		For w_j:=1 to FCount()
			If w_j <= Len(aRegs[w_i])
				FieldPut(w_j,aRegs[w_i,w_j])
			Endif
		Next
		MsUnlock()
	Endif
Next

dbSelectArea(_sAlias)
*/

Return

Static Function fLctCt()
local oCTDialog
Local XConta := ""
Local Xnopcao := 0
dbselectarea(TRB)
XConta := (TRB)->CONTATO 
//XConta := TRB->CUIDADO 
DEFINE MSDIALOG oCTDialog TITLE "Contato A/C  " + (TRB)->CLIENTE + " " FROM 000, 000  TO 350, 400 COLORS 0, 16777215 PIXEL
@ 010,010 SAY "Contato A/C.:" OF oCTDialog PIXEL SIZE 040,007
@ 010,070 MSGET XConta PICTURE "@!" OF oCTDialog PIXEL SIZE 040,007
@ 040,010 BUTTON "&OK" SIZE 35 ,15 ACTION  (Xnopcao := 1, oCTDialog:End()) Of oCTDialog PIXEL
ACTIVATE MSDIALOG oCTDialog CENTERED

if Xnopcao = 1
   RecLock(TRB,.F.)
   (TRB)->CONTATO := XConta 
//   TRB->CUIDADO := XConta 
   (TRB)->(MsUnlock("TRB"))
endif

Return
