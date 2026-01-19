//programa para atualização do potencial

#Include "Fileio.ch"
#Include "RWMAKE.ch"
#INCLUDE "TBICONN.CH"
#include "topconn.ch"

User Function DW_CSVPTN

Local _cErros := ""
Local _cFim   :=  CHR(13)+CHR(10)

cFile:= cGetFile("Arquivos CSV (*.CSV) |*csv|", "")

IF Empty(cFile)
	Return
Endif

Processa({|| Importa(cFile) ,"Importando lista de Potenciais..."})

Return


Static Function Importa(cFile)
    lPrim	:= .T.
	cLinha  := ""
	aDados  := {}
	 
	aErro := {}
	 
	If !File(cFile)
		MsgStop("Arquivo não encontrado.","ATENCAO")
		Return
	EndIf
	 
	FT_FUSE(cFile)
	ProcRegua(FT_FLASTREC())
	FT_FGOTOP()
	While !FT_FEOF()
	 
		IncProc("Lendo arquivo texto...")
	 
		cLinha := FT_FREADLN()
	 
		If lPrim
			aCampos := Separa(cLinha,";",.T.)
			lPrim := .F.
		Else
			AADD(aDados,Separa(cLinha,";",.T.))
		EndIf
	 
		FT_FSKIP()
	EndDo

	Begin Transaction
		ProcRegua(Len(aDados))
		For i:=1 to Len(aDados)
	 
			IncProc("Importando Bonificações...")
	 
			dbSelectArea("SA1")
			dbSetOrder(1)
			dbGoTop()
			If dbSeek(xFilial("SA1")+aDados[i,1]+aDados[i,2])
				Reclock("SA1",.F.)
					SA1->A1_KNVPOTE := aDados[i,4]
				SA1->(MsUnlock())
			EndIf
		Next i
	End Transaction
	FT_FUSE()

Return



Static Function AltCli (aCampos)
Local Ret     := ""
Local _nTotal := 0  

vazio:=Empty(aCampos)

if vazio==.T.
	Return
endif
 _cCodCli :=  Alltrim(aCampos[1]) 
 _cCanal  :=  Alltrim(aCampos[4]) 
 _cPoten  := Alltrim(aCampos[7]) 
                              

//Cód. do Cliente;CNPJ / CPF;Razão Social;Canal;Segmento;Tipo de Negócio;Potencial
//000001;97320451001543;COOP TRITICOLA SARANDI LTDA;BI AUTOSERVIÇO;BI DISTRITAL;BI SUPERMERCADOS;C
//000003;72511736000135;PADARIA E CONFEITARIA ALGO MAIS LTDA;BI PEQUENO VAREJO;BI PADARIAS;BI PADARIAS/CONFEITARIAS;C
//000004;01633482000180;ESTACAO RODOVIARIA DE PAIM FILHO LTDA;BI FOOD SERVICE;BI LANCHONETES;BI LANCHONETES;C


  
_cCodCli:= PADL (alltrim(_cCodCli),6,"0")        


//Pesquisa SA1 com o _cCodCLi
DBSELECTAREA('SA1')
DBSETORDER(1)//A1_FILIAL+A1_COD+A1_LOJA
DbSeek(xFilial('SA1') + _cCodCli)

If Found()
	RECLOCK("SA1",.F.)
	Do Case
		Case _cPoten = 'Bronze'
			SA1->A1_KNVPOTE := "B"
		Case _cPoten = 'Silver'
			SA1->A1_KNVPOTE := "S"
		Case _cPoten = 'Gold'
			SA1->A1_KNVPOTE := "G"
		Case _cPoten = 'Platinum'
			SA1->A1_KNVPOTE := "P"
	Endcase
	MsUnlock()	
		
Endif

/*
If Found()
	If _cCanal == 'BI PEQUENO VAREJO' .or. _cCanal ==  'BI FOOD SERVICE'
		RECLOCK("SA1",.F.)
			SA1->A1_KPOTEN1 := _cPoten
			SA1->A1_KPOTEN2 :=  ' '
		MsUnlock()
	Elseif _cCanal == 'BI AUTOSERVIÇO' .or. _cCanal ==  'BI MOBILE'
		 RECLOCK("SA1",.F.)
		 	SA1->A1_KPOTEN1 :=' '
			SA1->A1_KPOTEN2 := _cPoten
		MsUnlock()
	Endif
Endif
*/
Return