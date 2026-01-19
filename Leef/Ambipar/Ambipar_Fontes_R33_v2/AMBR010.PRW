#INCLUDE "protheus.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ AMBR010 ³ Autor ³ Richard Anderson      ³ Data ³05.08.2009³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Relação de conhecimentos faturados                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ AMBR010                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ JAMEF                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function AMBR010(aDoctosFat)

Local cString  := "DT6"
Local wnrel    := "AMBR010"
Local cDesc1   := "Este programa tem por objetivo emitir a relação"
Local cDesc2   := "de documentos faturados"
Local cDesc3   := ""
Local cPerg    := ""
Local nTamanho := "P"

Private cTitulo    := "Relação de Documentos Faturados"
Private aReturn    := {"Zebrado",1,"Administracao",2, 2, 1, "",1 }
Private nLastKey   := 0
Private Cabec1	    := "No.Docto.            Valor do Frete         No.Docto.            Valor do Frete  "
Private Cabec2     := ""
Private cNomeProg  := "AMBR010"
Private m_pag      := 1
Private nLin       := 80
Default aDoctosFat := {}

//--- ARRAY aDoctos
//--- [1] No.Recno Titulo
//--- [2] ARRAY dos documentos da fatura
//--- [2,1] Filial Documento
//--- [2,2] Número Documento
//--- [2,3] Serie  Documento
//--- [2,4] Valor  Fatura

wnrel := SetPrint(cString,wnrel,cPerg,@ctitulo,cDesc1,cDesc2,cDesc3,.F.,,,nTamanho,,.F.)

If nLastKey = 27
	dbClearFilter()
	Return
Endif

SetDefault(aReturn,cString)

If nLastKey = 27
	dbClearFilter()
	Return
Endif

RptStatus({|lEnd| U_AM010Rel(@lEnd,wnRel,cTitulo,nTamanho,aDoctosFat)},cTitulo)

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍËÍÍÍÍÍÍÍÍÍÍ»±±
±±º Programa  º AM010Rel º Autor º  Richard Anderson    º Data º 05.08.09 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÍÎÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÊÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Programa  º Imprime relatorio                                         º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÍÎÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Sintaxe   º AM010Rel()                                                º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÍÎÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Retorno   º Nil                                                       º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÍÎÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Uso       º AMBIPAR                                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function AM010Rel(lEnd,wnRel,cTitulo,nTamanho,aDoctosFat)

Local aAreaAtu := GetArea()
Local nI       := 0
Local nCnt     := 0
Local aDoctos  := {}
Local nQtdDoc  := 1
Local cLinha   := ''
Local nSaldo   := 0

//--- ARRAY aDoctos
//--- [1] No.Recno Titulo
//--- [2] ARRAY dos documentos da fatura
//--- [2,1] Filial Documento
//--- [2,2] Número Documento
//--- [2,3] Serie  Documento
//--- [2,4] Valor  Fatura

//          1         2         3         4         5         6         7         8         9         0         1         2         3         4         5         6         7         8         9         0
//012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123
//CLIENTE..: 1234567890123456789012345678901234567890 CGC/CPF..: 54.491.717/0001-02
//No.FATURA: 123456789                                VL.FATURA: 999,999,999.99
//DT.VENCTO: 99/99/99                                 QTDE.DOCS: 999

//         1         2         3         4         5         6         7         8         9         0         1         2         3         4         5         6         7         8         9         0
//12345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123
//No.Docto.            Valor do Frete         No.Docto.            Valor do Frete
//99999-999999999      999,999,999.99         99999-999999999      999,999,999.99

For nCnt := 1 To Len(aDoctosFat)
	
	SE1->(dbGoTo(aDoctosFat[nCnt,1]))
	aDoctos := AClone(aDoctosFat[nCnt,2])
	nLin    := 80
	cLinha  := ''
	nQtdDoc := 1
	
	For nI  := 1 To Len(aDoctos)
		
		If nLin > 55
			Cabec(cTitulo,Cabec1,Cabec2,cNomeProg,nTamanho,IIF(aReturn[4]==1,15,18))
			nLin := 8
			@ nLin,000 Psay 'CLIENTE..: '+Posicione('SA1',1,xFilial('SA1')+SE1->(E1_CLIENTE+E1_LOJA),'A1_NOME')
			@ nLin,052 Psay 'CGC/CPF..: '+Transform(SA1->A1_CGC,PesqPict('SA1','A1_CGC'))
			nLin += 1
			
			//-- Monta o saldo do título
			nSaldo	:= SE1->E1_SALDO
			nSaldo	-= SomaAbat(SE1->E1_PREFIXO,SE1->E1_NUM,SE1->E1_PARCELA,"R",1,,SE1->E1_CLIENTE,SE1->E1_LOJA)
			nSaldo	-= SE1->E1_DECRESC
			
			If AllTrim(SE1->E1_TIPO) == 'FT'
				@ nLin,000 Psay 'No.FATURA: '+SE1->E1_NUM
				@ nLin,052 Psay 'VL.FATURA: '+Transform(nSaldo,'@E 9,999,999,999.99')
			Else
				@ nLin,000 Psay 'No.TITULO: '+SE1->E1_NUM
				@ nLin,052 Psay 'VL.TITULO: '+Transform(nSaldo,'@E 9,999,999,999.99')
			EndIf
			nLin += 1
			@ nLin,000 Psay 'DT.VENCTO: '+Dtoc(SE1->E1_VENCREA)
			@ nLin,052 Psay 'QTDE.DOCS: '+Transform(Len(aDoctosFat[nCnt,2]),'@E 9999,999,999,999')
			nLin += 2
		EndIf
		
		If nQtdDoc == 2
			cLinha  += Space(9)
		ElseIf nQtdDoc > 2
			@ nLin,000 Psay cLinha
			nLin    += 1
			nQtdDoc := 1
			cLinha  := ''
		EndIf
		
		cLinha  += aDoctos[nI,1]+'-'+aDoctos[nI,2]+Space(6)+Transform(aDoctos[nI,4],'@E 999,999,999.99')
		nQtdDoc += 1
		
	Next nI
	
	If !Empty(cLinha)
		@ nLin,000 Psay cLinha
	EndIf
	
Next nCnt

RestArea(aAreaAtu)

//-- Se impressao em disco, chama o gerenciador de impressao...
If aReturn[5] == 1
	SET PRINTER TO
	dbCommitAll()
	OurSpool(wnrel)
Endif

MS_FLUSH()

Return
