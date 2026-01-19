#INCLUDE "TOTVS.CH"
#INCLUDE "PROTHEUS.CH"  

#include "rwmake.ch"
#include "Topconn.ch"

/*************************************************************************************************************************	
	CRISTIANO OLIVEIRA E MAURICIO POHLMANN | SOLUCAO PALIATIVA NO SPED FISCAL PARA GERAR O REGISTRO C113 | 25/01/2021
			 
	QUANDO FOR TIPO COMPLEMENTO E CFOP 1603 ALTERA O FORMULARIO PARA GERAR C113 COM CODIGO FORNECEDOR, DEPOIS RETORNA
*************************************************************************************************************************/

User Function SPEDREGD()

	Local	cAlias		:=	PARAMIXB[1]
	Local   aFiliais    :=  PARAMIXB[2]
	Local	aAreaSM0	:=	SM0->(GetArea ())
	Local	nPos		:= 0
	Local	cAliasSFT	:=	"SFT"
	Local   nPos110	    :=	0
	Local   aRegD110	:=	{}
	Local   ccMens      := Replicate("X",200)
	Local   lTemMC      := .F. 
    Local   cLinC113    := ""
    Local   cKey        := ""
    Local   cForC113    := ""
    LOcal   cLojC113    := ""

//	MSGALERT("SPEDREGD INICIO")

	_cArqGeral  := PARAMIXB[1]
	
	If FunName() <> "SPEDFISCAL"
	   Return
	Endif
	
	Dbselectarea(_cArqGeral)
	
	Dbgotop()
	
	//Do while .not. eof()
    Do while !eof()

		If  TRB_TPREG = 'C113'

			cKey     := SUBSTRING(TRB_CONT, 50,44) // INDICE 8 // PEGAR FORNECEDOR
			ccRec 	 := TRB_RELAC
			ccES  	 := Substr(TRB_CONT,07,01)
			ccCliFor := Substr(TRB_CONT,16,08)
			ccSerie  := Padr(Substr(TRB_CONT,31,01),3)
			ccDoc    := Padr(Substr(TRB_CONT,33,06),9)
			nnRec    := Recno()
			cLinC113 := TRB_CONT //SUBSTRING(TRB_CONT, 14,6) // SUBSTRING(TRB_CONT, 20,2)

            DbSelectArea("SF1")
            DbSetOrder(8)
            If DbSeek(xFilial("SF1") + cKey)
                cForC113 := SF1->F1_FORNECE
                cLojC113 := SF1->F1_LOJA
            EndIf

            cLinC113 := SUBSTRING(cLinC113, 1,13) + cForC113 + cLojC113 + SUBSTRING(cLinC113, 22,73)

			Dbselectarea(_cArqGeral)			
			
			If Alltrim(cKey) <> ""
	            RecLock(_cArqGeral,.F.)
			//	RecLock(_cArqGeral,.T.)
				Replace TRB_TPREG With 'C113'
				Replace TRB_RELAC With ccRec
				Replace TRB_FLAG  With ''
				Replace TRB_CONT  With cLinC113
				//Replace TRB_ITEM  With 0
				MsUnLock()
			Endif

		Endif

        Dbselectarea(_cArqGeral)
		Dbskip()
	//	Loop
	Enddo
	Dbselectarea(_cArqGeral)

/*	
	RecLock(_cArqGeral,.T.)
	Replace TRB_TPREG With '0450'
	Replace TRB_RELAC With ''
	Replace TRB_FLAG  With ''
	Replace TRB_CONT  With '|0450'  + '|0001|' + 'INFORMACOES FISCAIS|'
	Replace TRB_ITEM  With 0
	MsUnLock()
*/

//	MSGALERT("SPEDREGD FIM")

Return(Nil)
