#include "Topconn.ch"
#include "Protheus.ch"
#include "rwmake.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณINTWORD   บAutor  ณSamuel Schneider    บ Data ณ  10/23/13   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Integra o protheus com o Word                              บฑฑ
ฑฑบ          ณ Rotina customziada do PQA                                  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Quisvi          SOSYS                                           บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function intword()

	Local _cPerg := 'WORDPEG'

	CriaSx1(_cPerg)

	@ 96,012 TO 250,400 DIALOG oDlg TITLE OemToAnsi("Integracao com MS-Word")
	@ 08,005 TO 048,190
	@ 18,010 SAY OemToAnsi("Esta rotina ira imprimir os PQA conforme os parametros digitados.")

	@ 56,080 BMPBUTTON TYPE 1 ACTION WordImp()
	@ 56,120 BMPBUTTON TYPE 5 ACTION _Pergunte(_cPerg)
	@ 56,160 BMPBUTTON TYPE 2 ACTION Close(oDlg)

	ACTIVATE DIALOG oDlg CENTERED

Return()

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ_Pergunte   บAutor  ณSamuel Schneider  บ Data ณ  10/23/13   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ  Abre tela de perguntas para informar o parametro a ser    บฑฑ
ฑฑบ          ณ  considerado na consulta                                   บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function _Pergunte(_cPerg)

	Pergunte(_cPerg,.T.)
                   
Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณWordImp   บAutor  ณSamuel Schneider    บ Data ณ  10/23/13   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Importa dados do Portheus para o Word                      บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Quisvi                                                     บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function WordImp()
	Local wcOrcam, wcData, wcCliente, wcNroLinha
	Local waCod		:= {}
	Local waDescr	:= {}
	Local waVTot	:= {}
	Local nAuxTot	:= 0
	Local nK
	Local cPathDot		:= "C:\bla\PQA.DOT"//GetSrvProfString("Startpath","") +"PQA.DOT"
	Local cQryZP2 := ""
	Local _aItens := {}
	Private	hWord

	Close(oDlg)    

	DbSelectArea("ZP1")
	ZP1->(DbSetOrder(3))
	If DbSeek(xFilial("ZP1")+MV_PAR01)

		wcProd	:= ZP1->ZP1_COD 
		wcLote	:= ZP1->ZP1_LOTE 
		wcDtaFa	:= DTOC(ZP1->ZP1_DATA)
		wcPrazo	:= ZP1->ZP1_PRAZO
		wcQuant	:= Transform(ZP1->ZP1_QUANT,"@E 999,999,999.99")
		wcEmbal	:= ZP1->ZP1_EMBALA
		wcDocFi	:= ZP1->ZP1_NOTA
		wcPedCo	:= ZP1->ZP1_PEDIDO
		//wcMsg   := ZP1->ZP1_MSG    
		
		cQry := " SELECT * FROM "+ RetSqlName("ZP2") +" "
		cQry += " WHERE ZP2_FILIAL = '"+ ZP1->ZP1_FILIAL +"' "
		cQry += " AND ZP2_NUM = '"+ ZP1->ZP1_NUM +"' "
		cQry += " AND D_E_L_E_T_ = '' "
		cQry += " ORDER BY ZP2_ITEM "

		If Select("TMPZP2") <> 0
			TMPZP2->(DbCloseArea())
		EndIf	

		TcQuery cQry New Alias "TMPZP2"

		DbSelectArea("TMPZP2")
		TMPZP2->(DbGoTop())
		Do While TMPZP2->(!Eof())
    		Aadd(_aItens,{TMPZP2->ZP2_DESC,;
    	    IIF(TMPZP2->ZP2_PARAM = '000001',TMPZP2->ZP2_RESULT,TMPZP2->ZP2_MEDIA),;
    	    IIF(TMPZP2->ZP2_PARAM = '000001',TMPZP2->ZP2_TEXTO,TMPZP2->ZP2_UNIDES)})
			TMPZP2->(DbSkip())
		EndDo

		TMPZP2->(DbCloseArea())
		//cTipo := Posicione("SB1",1,xFilial("SB1")+ZP1->ZP1_COD,'B1_TIPO')

		//If cTipo = 'PA'

			//Conecta ao word
			hWord	:= OLE_CreateLink()
			OLE_NewFile(hWord, cPathDot )

			//Montagem das variaveis do cabecalho		
			OLE_SetDocumentVar(hWord, 'prt_codpro', wcProd)
			OLE_SetDocumentVar(hWord, 'prt_lote', wcLote)
			OLE_SetDocumentVar(hWord, 'prt_dta', wcDtaFa)
			OLE_SetDocumentVar(hWord, 'prt_prazo', wcPrazo)
			OLE_SetDocumentVar(hWord, 'prt_qtd', wcQuant)
			OLE_SetDocumentVar(hWord, 'prt_embalagem', wcEmbal)
			OLE_SetDocumentVar(hWord, 'prt_nf', wcDocFi)
			OLE_SetDocumentVar(hWord, 'prt_pc', wcPedCo)
			//OLE_SetDocumentVar(hWord, 'prt_msg',wcMsg)
			If Len(_aItens) > 0
				OLE_SetDocumentVar(hWord, 'Prt_nroitens',str(Len(_aItens)))	

				for nK := 1 to Len(_aItens)
					OLE_SetDocumentVar(hWord,"prt_cod"+AllTrim(Str(nK)),_aItens[nK][1])
					OLE_SetDocumentVar(hWord,"prt_descr"+AllTrim(Str(nK)),_aItens[nK][2])
					OLE_SetDocumentVar(hWord,"prt_tot"+AllTrim(Str(nK)),_aItens[nK][3])
				next
				OLE_ExecuteMacro(hWord,"tabitens")
			EndIf

			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณ Atualizando as variaveis do documento do Word                         ณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			OLE_UpdateFields(hWord)

			If MsgYesNo("Fecha o Word e Corta o Link ?")
				OLE_CloseFile( hWord )
				OLE_CloseLink( hWord )
			Endif	
		//Else
		//	MsgInfo('O produto informado no lote nใo ้ um PA','Aten็ใo')
		//EndIf
	EndIf
Return()



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณCriaSx1   บAutor  ณSamuel Schneider     บ Data ณ  10/22/13  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณCria as perguntas no dicionario                             บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Quisvi                                                     บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function CriaSx1(cPerg)

Local aP    := {}
Local i     := 0
Local aHelp := {}
Local cSeq
Local cMvCh
Local cMvPar


AADD(aP,{"Numero do Lote? ","C",08,0,"G","","","","","","","",""})

AADD(aHelp,{"Numero do lote a ser considerado a consulta"})


For i:=1 To Len(aP)
	cSeq := StrZero(i,2,0)
	cMvPar := "mv_par" + cSeq
	cMvCh  := "mv_ch"  + IIF(i<=9,Chr(i+48),Chr(i+87))
	PutSx1(cPerg,;
	cSeq,;
	aP[i,1],aP[i,1],aP[i,1],;
	cMvCh,;
	aP[i,2],aP[i,3],aP[i,4],;
	0,;
	aP[i,5],aP[i,6],aP[i,7],;
	"",;
	"",;
	cMvPar,;
	aP[i,8],aP[i,8],aP[i,8],;
	"",;
	aP[i,9], aP[i,9], aP[i,9],;
	"","","",;
	"","","",;
	"","","",;
	aHelp[i],aHelp[i],aHelp[i],;
	"")
Next i

Return
