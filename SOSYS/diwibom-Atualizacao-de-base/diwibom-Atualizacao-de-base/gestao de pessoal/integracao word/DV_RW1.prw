#INCLUDE "rwmake.ch"
#INCLUDE "topconn.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³DV_RW1    º Autor ³ Jose Vergani       º Data ³  17/10/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Rescisao antecipada do contrato de trabalho para empresa   º±±
±±º          ³ Gerado para imprimir em documento modelo do Word 2003/2007 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Uso exclusivo para Diwibom                                 º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

User Function DV_RW1()

Private cPerg := PADR("DV_RW1", LEN(SX1->X1_GRUPO)," ")

_ValidPerg()

@ 96,012 TO 250,400 DIALOG oDlg TITLE OemToAnsi("Recisao Antecipada - Microsoft Word")
@ 08,005 TO 048,190
@ 18,010 SAY OemToAnsi("Este programa ira imprimir o relatorio de recisao antecipada ")
@ 25,010 SAY OemToAnsi("do contrato de trabalho conforme os parametros informados    ")
@ 32,010 SAY OemToAnsi("pelo usuario.                                                ")

@ 56,100 BMPBUTTON TYPE 5 ACTION Pergunte(cPerg,.T.)
@ 56,130 BMPBUTTON TYPE 1 ACTION WordImp()
@ 56,160 BMPBUTTON TYPE 2 ACTION Close(oDlg)

ACTIVATE DIALOG oDlg CENTERED

Return

//
Static Function WordImp()


//Local waCod		:= {}
//Local waDescr	:= {}
//Local waVTot	:= {}
//Local nAuxTot	:= 0
//Local nK
Local cPathDot	:= ""

//SELECIONA O LAYOU CONFORME O PARAMETRO SELECIONADO       
//msgalert("Unidade mapeada: X:\ERP\PROTHEUS11\PROTHEUS_DATA\SYSTEM") //2013

If mv_par06 == 1
   //cPathDot	:= "S:\ERP\PROTHEUS10\PROTHEUS_DATA\SYSTEM\RESCISAO_ANTECIPADA_CONTRATO_TRABALHO_EMPRESA.DOTX" 
   //cPathDot	:= "X:\ERP\PROTHEUS11\PROTHEUS_DATA\SYSTEM\RESCISAO_ANTECIPADA_CONTRATO_TRABALHO_EMPRESA.DOTX"			//2013
   cPathDot	:= "X:\ERP\PROTHEUS12\PROTHEUS_DATA\SYSTEM\RESCISAO_ANTECIPADA_CONTRATO_TRABALHO_EMPRESA.DOTX"			//2016
Else
   //cPathDot	:= "X:\ERP\PROTHEUS11\PROTHEUS_DATA\SYSTEM\RESCISAO_ANTECIPADA_CONTRATO_TRABALHO_EMPREGADO.DOTX"      //2013
   cPathDot	:= "X:\ERP\PROTHEUS12\PROTHEUS_DATA\SYSTEM\RESCISAO_ANTECIPADA_CONTRATO_TRABALHO_EMPREGADO.DOTX"      //2016
EndIf

Private hWord
Private wcNomFunc
Private wcMatFunc
Private wcSetFunc
Private wcDtEnc
Private wcDtPgto
Private wcDtDiw
Private wcHrDiw
Private wcDtAss
Private wcDtAdm

Close(oDlg)

//SELECIONA O FUNCIONARIO
DbSelectArea("SRA")
DbSetOrder(1)
DbSeek(xFilial("SRA")+mv_par01)
Do While !Eof() .And. SRA->RA_FILIAL == xFilial("SRA")
   
   If SRA->RA_MAT != mv_par01
      DbSelectArea("SRA")
      DbSkip()
      Loop
   EndIf
	
	wcMatFunc := ALLTRIM(SRA->RA_MAT)
	wcNomFunc := ALLTRIM(SRA->RA_NOME)
	wcDtAdm   := AllTrim(Str(Day(SRA->RA_ADMISSA),2))  +' de '+;
	             AllTrim(MesExtenso(SRA->RA_ADMISSA))  +' de '+;
	             AllTrim(Str(Year(SRA->RA_ADMISSA),4))
   wcSetFunc := ALLTRIM(fBuscaCpo("SRJ",1,xFilial("SRJ")+SRA->RA_CODFUNC,"RJ_DESC"))
   
   DbSelectArea("SRA")
   DbSkip()
EndDo

wcDtEnc  := AllTrim(Str(Day(mv_par02),2))  +' de '+;
	         AllTrim(MesExtenso(mv_par02))  +' de '+;
	         AllTrim(Str(Year(mv_par02),4))

wcDtPgto := AllTrim(Str(Day(mv_par03),2))  +' de '+;
	         AllTrim(MesExtenso(mv_par03))  +' de '+;
	         AllTrim(Str(Year(mv_par03),4))

wcDtDiw  := AllTrim(Str(Day(mv_par04),2))  +' de '+;
	         AllTrim(MesExtenso(mv_par04))  +' de '+;
	         AllTrim(Str(Year(mv_par04),4))

wcHrDiw  := ALLTRIM(mv_par05)

wcDtAss  := wcDtEnc

wcDtAss2 := wcDtEnc

//for nK := 1 to 10
//	aAdd(waCod,"PR"+strZero(nK,3))
//	aAdd(waDescr,"PRODUTO NRO "+strZero(nK,3))
//	aAdd(waVTot,Transform(nK*100,"@E 999,999,999.99"))
//	nAuxTot += nK*100
//next

//Conecta ao word
hWord	:= OLE_CreateLink()
OLE_NewFile(hWord, cPathDot )

//Montagem das variaveis do cabecalho
OLE_SetDocumentVar(hWord, 'nom_func',   wcNomFunc)
OLE_SetDocumentVar(hWord, 'mat_func',   wcMatFunc)
OLE_SetDocumentVar(hWord, 'setor_func', wcSetFunc)
If mv_par06 == 2
	OLE_SetDocumentVar(hWord, 'dt_admis',  wcDtAdm)
EndIf
OLE_SetDocumentVar(hWord, 'dt_encerr',  wcDtEnc)
OLE_SetDocumentVar(hWord, 'dt_pgto',    wcDtPgto)
OLE_SetDocumentVar(hWord, 'dt_diw',     wcDtDiw)
OLE_SetDocumentVar(hWord, 'hr_diw',     wcHrDiw)
OLE_SetDocumentVar(hWord, 'dt_ass1',    wcDtAss)
OLE_SetDocumentVar(hWord, 'dt_ass2',    wcDtAss2)
OLE_SetDocumentVar(hWord, 'nom_func2',  wcNomFunc)

//variavel para identificar o numero total de linhas na parte variavel
//OLE_SetDocumentVar(hWord, 'Prt_nroitens',str(Len(waCod)))

//Sera utilizado na macro do documento para execucao do for next
//Montagem das variaveis dos itens. No documento word estas variaveis serao criadas //dinamicamente da seguinte forma:
//prt_cod1, prt_cod2 ... prt_cod10
//for nK := 1 to Len(waCod)
// OLE_SetDocumentVar(hWord,"Prt_Cod"+AllTrim(Str(nK)),waCod[nK])
//	OLE_SetDocumentVar(hWord,"Prt_Descr"+AllTrim(Str(nK)),waDescr[nK])
//	OLE_SetDocumentVar(hWord,"Prt_VTot"+AllTrim(Str(nK)),waVTot[nK])
//next

//OLE_ExecuteMacro(hWord,"tabitens")

//OLE_SetDocumentVar(hWord, 'prt_totorc', Transform(nAuxTot,"@E 999,999,999.99"))
		
OLE_UpdateFields(hWord)	// Atualizando as variaveis do documento do Word

If MsgYesNo("Imprime o Documento ?")
	Ole_PrintFile(hWord,"ALL",,,1)
EndIf
		
//If MsgYesNo("Fecha o Word e Corta o Link ?")
	OLE_CloseFile( hWord )
	OLE_CloseLink( hWord )
//Endif

Return

//
Static Function _ValidPerg()

	local _aArea  := GetArea()
   local _aRegs  := {}
   local _aHelps := {}
   local _i      := 0
   local _j      := 0

   _aRegs = {}   
   //           GRUPO  ORDEM PERGUNT                           PERSPA PERENG VARIAVL   TIPO TAM DEC PRESEL GSC  VALID VAR01       DEF01     DEFSPA1       DEFENG1         CNT01 VAR02 DEF02        DEFSPA2       DEFENG2         CNT02 VAR03 DEF03          DEFSPA3           DEFENG3           CNT03 VAR04 DEF04          DEFSPA4          DEFENG4            CNT04 VAR05 DEF05    DEFSPA5   DEFENG5  CNT05     F3  PYME GRPSXG
	AADD(_aRegs,{cPerg, "01", "Funcionario                  ?", "",    "",    "mv_ch1", "C", 06, 0,  0,     "G", "",   "mv_par01", "",           "",           "",           "",   "",   "",            "",           "",           "",   "",   "",              "",              "",              "",   "",   "",              "",              "",              "",   "",   "",      "",      "",      "",   "SRA",  "",   ""})
	AADD(_aRegs,{cPerg, "02", "Data Endcerramento Ativ.     ?", "",    "",	  "mv_ch2", "D", 08, 0,  0,     "G", "",   "mv_par02", "",           "",           "",           "",   "",   "",            "",           "",           "",   "",   "",              "",              "",              "",   "",   "",              "",              "",              "",   "",   "",      "",      "",      "",      "",  "",   ""})
	AADD(_aRegs,{cPerg, "03", "Data Periodo Restante        ?", "",	 "",	  "mv_ch3", "D", 08, 0,  0,     "G", "",   "mv_par03", "",           "",           "",           "",   "",   "",            "",           "",           "",   "",   "",              "",              "",              "",   "",   "",              "",              "",              "",   "",   "",      "",      "",      "",      "",  "",   ""})
	AADD(_aRegs,{cPerg, "04", "Data Acerto na Empresa       ?", "",	 "",	  "mv_ch4", "D", 08, 0,	 0,     "G", "",   "mv_par04", "",           "",           "",           "",   "",   "",            "",           "",           "",   "",   "",              "",              "",              "",   "",   "",              "",              "",              "",   "",   "",      "",      "",      "",      "",  "",   ""})
	AADD(_aRegs,{cPerg, "05", "Hora Acerto na Empresa       ?", "",	 "",	  "mv_ch5", "C", 05, 0,	 0,     "G", "",   "mv_par05", "",           "",           "",           "",   "",   "",            "",           "",           "",   "",   "",              "",              "",              "",   "",   "",              "",              "",              "",   "",   "",      "",      "",      "",      "",  "",   ""})
	AADD(_aRegs,{cPerg, "06", "Rescisao Partiu de Quem      ?", "",	 "",	  "mv_ch6", "N", 01, 0,	 1,     "C", "",   "mv_par06", "Empresa",    "",           "",           "",   "",   "Funcionario", "",           "",           "",   "",   "",              "",              "",              "",   "",   "",              "",              "",              "",   "",   "",      "",      "",      "",      "",  "",   ""})
	
	DbSelectArea ("SX1")
   DbSetOrder (1)
   For _i := 1 to Len (_aRegs)
      If ! DbSeek (cPerg + _aRegs [_i, 2])
         RecLock ("SX1", .T.)
      else
         RecLock ("SX1", .F.)
      endif
      For _j := 1 to FCount ()

         // Campos CNT nao sao gravados para preservar conteudo anterior.
         If _j <= Len (_aRegs [_i]) .and. left (fieldname (_j), 6) != "X1_CNT" .and. fieldname (_j) != "X1_PRESEL"
            FieldPut (_j, _aRegs [_i, _j])
         Endif
      Next
      MsUnlock ()

   Next

   // Deleta do SX1 as perguntas que nao constam em _aRegs
   DbSeek (cPerg, .T.)
   do while ! eof () .and. x1_grupo == cPerg
      if ascan (_aRegs, {|_aVal| _aVal [2] == sx1 -> x1_ordem}) == 0
         reclock ("SX1", .F.)
         dbdelete ()
         msunlock ()
      endif
      dbskip ()
   enddo
   
   restarea(_aArea)

Return