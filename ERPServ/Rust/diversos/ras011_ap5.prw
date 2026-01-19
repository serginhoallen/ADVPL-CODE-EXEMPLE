#include "rwmake.ch"        

User Function ras011()        
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±º Programa ³ SQL2DBF  º Autor ³ Renato Takao       º Data ³     28/08/00º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Programa converte base SQL para DBF                        º±±
±±º          ³                                                            º±±
±±º          ³ Faz a leitura do SX2 sequencialmente e vai gravando para   º±±
±±º          ³ o diretorio informado atraves de copia.                    º±±
±±º          ³ Filtro para selecionar arquivos por prefixo.               º±±
±±º          ³ O diretorio informado deve estar contido no ROOTPATH       º±±
±±º          ³ do AP5SRV.INI.                                             º±±
±±º          ³                                                            º±±
±±º          ³ Acontecem erros em alguns arquivos "zerados" e para tanto  º±±
±±º          ³ foi criada opcao para copiar ou nao arquivos zerados.      º±±
±±º          ³                                                            º±±
±±º          ³ Bom para fazer backup's quando nao se tem estrutura para...º±±
±±º          ³                                                            º±±
±±ºCreditos  ³ Fonte original recebido de Sr. Marcos Calil Zanetti        º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Analistas   -  Para AP5                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
SetPrvt("_CARQSQL,_CARQDBF,_cPath,_cPrefixo,_cTPath,_cTPrefixo,")

_cTPath:=Space(50)
_cTPrefixo:=Space(03)
_bCopiaZerado:=.F.

@ 200,1 To 410,450 Dialog oDlg Title "Microsiga - SQL to DBF"
@ 3,10 TO 90,215
@ 14,14 Say "Path Destino.....:               "  // deve estar contido no ROOTPATH (AP5SRV.INI)
@ 14,70 Get _cTPath PICTURE "@!"
@ 28,14 Say "Prefixo..........:               "
@ 28,70 Get _cTPrefixo PICTURE "@!"  F3 "SX2"
@ 42,14 CHECKBOX "Copiar arquivos sem registros" VAR _bCopiaZerado
@ 55,14 Say "Use prefixo para selecionar arquivos.    "
@ 65,14 Say "Ex: SI  - Arquivos da contabilidade.       "
@ 75,14 Say "     SI1 - Somente plano de contas.         "
@ 90,90  BMPBUTTON TYPE 01 ACTION Confirma()
@ 90,120 BMPBUTTON TYPE 02 ACTION Close(oDlg)
Activate Dialog oDlg Centered

Return(nil)

Static Function Confirma()

dbSelectArea("SX2")
dbClearFilter()
dbSetOrder(1)
dbGoTop()

_cPath:=AllTrim(_cTPath)
_cPrefixo:=AllTrim(_cTPrefixo)

Processa( {|| RunProc() } )

Return

// Rotina de processamento
Static Function RunProc()

ProcRegua(Reccount())

If SubStr(_cPath,Len(Alltrim(_cPath)),1)# "\"   // corrige a barra do path
	_cPath=alltrim(_cPath)+"\"
Endif

if msgyesno("COM CONFIRMACAO INDIVIDUAL ?")
   confirmacao := .T.
else
   confirmacao := .F.
endif

While !Eof()
	
	IncProc()
	
	If Len(Alltrim(_cPrefixo)) > 0		// Filtra pelo prefixo informado
		If Substr(SX2->X2_CHAVE,1,Len(Alltrim(_cPrefixo))) # Alltrim(_cPrefixo)
			dbSelectArea("SX2")
			Dbskip()
			Loop
		Endif
	Endif
	
        if confirmacao 
           if msgyesno("Processa Arquivo: "+Alltrim(SX2->X2_ARQUIVO)+" ?")
		_cArqSql := Alltrim(SX2->X2_ARQUIVO)
		_cArqDbf := AllTrim(_cPath) + _cArqSql
		If TCCANOPEN(_cArqSql)
			Use &(_cArqSql) Alias SQL New Shared Via "TOPCONN"
			dbSelectArea("SQL")
			dbGotop()
			If Reccount()==0 .AND. _bCopiaZerado==.F.   // nao copia arquivo zerado
				dbSelectArea("SQL")
				dbCloseArea()
				dbSelectArea("SX2")
				Dbskip()
				Loop
	  		Endif
	   		Copy to &(_cArqDbf)
			dbSelectArea("SQL")
			dbCloseArea()
		EndIf
           endif
        else
		_cArqSql := Alltrim(SX2->X2_ARQUIVO)
		_cArqDbf := AllTrim(_cPath) + _cArqSql
		If TCCANOPEN(_cArqSql)
			Use &(_cArqSql) Alias SQL New Shared Via "TOPCONN"
			dbSelectArea("SQL")
			dbGotop()
			If Reccount()==0 .AND. _bCopiaZerado==.F.   // nao copia arquivo zerado
				dbSelectArea("SQL")
				dbCloseArea()
				dbSelectArea("SX2")
				Dbskip()
				Loop
	  		Endif
	   		Copy to &(_cArqDbf)
			dbSelectArea("SQL")
			dbCloseArea()
		EndIf
        endif

	dbSelectArea("SX2")
	dbSkip()
	
EndDo

Return
