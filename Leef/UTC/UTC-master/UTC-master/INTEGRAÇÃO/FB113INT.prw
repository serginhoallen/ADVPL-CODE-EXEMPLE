#INCLUDE "RWMake.ch"
#include "TBIConn.ch"
#Include "TopConn.ch"
#Include "Protheus.ch"
#Include 'fileio.ch'

/*
Integração Mobile Clientes
FB113INT

Fontes Utilizados:
U__Sem101FAT
U_OrdAuto
u_LeLogErro
//u_EnviaWF
*/
User Function FB113INT()

Local aCampos := {"A1_FILIAL", "A1_COD"}
Local aArea := GetArea()
Local cFilBk := ""
Local aNotCpo := {} 
Local aAux := {}
Local nX := 0
Local aSA1 := {}
Local cServInt := ''
Local nHdl := 0
Local cEnter := CHR(13) + CHR(10)
Local cMailLog := ''
Local cQuery := ''
Local aErro := {}

aadd(aNotCpo,"IMPDATA")
aadd(aNotCpo,"IMPHORA")
aadd(aNotCpo,"A1_TIDVIRTU")

If 'SCHEDULE' $ Upper(Alltrim(GetEnvServer()))
	conout("##Iniciando Processo de MANUTENÇÃO DE CLIENTES - FB113INT - " + DTOC(Date()) +' '+ Time() )
	PREPARE ENVIRONMENT EMPRESA '01' FILIAL '01' USER 'integracao' PASSWORD 'totvs@virtuallis' MODULO 'COM'  TABLES 'SF1,SD1,SA1,SA1,SCQ,SB1,SF4,SB8,SC7,SC5,SC6,SD5,SB2,SF8,SF2,SD2,SE1,SE2,SE3,SE4,SE5,SC1,STJ,CT1,SC2,SED,SEV,SB6,SX5'
EndIf

cFilBk := cFilant

conout("## FB113INT - Carregando parametro MV_BASEINT " + DTOC(Date()) +' '+ Time() )

If GetMV("MV_BASEINT") == "P"
	cServInt := "IntegracaoServer.dbo."
	nHdl := U__Sem101FAT("Geracao_CLIE_PROD")
	If nHdl == 0
		conout("GERACAO CLIENT - JA ESTA EM USO.")
		RESET ENVIRONMENT
		Return
	Endif
	
Else
	cServInt := "IntegracaoServer_Prototipo.dbo."
	nHdl := U__Sem101FAT("Geracao_CLIE_PROT")
	If nHdl == 0
		conout("GERACAO CLIENT - JA ESTA EM USO.")
		RESET ENVIRONMENT
		Return
	Endif
EndIf        

cQuery := " SELECT "
cQuery += " A1_COD,A1_NOME,A1_LOJA,A1_DTCAD,A1_HRCAD,A1_IMPORT,A1_METODO,A1_CGC,A1_INSCR,A1_NREDUZ,"
cQuery += " A1_END,A1_BAIRRO,A1_CEP,A1_CODPAIS,A1_COD_MUN,A1_EST,A1_TEL,A1_DDD,A1_FAX,A1_PFISICA,"
cQuery += " A1_INSCRM,A1_OBSERV,A1_DTNASC,A1_EMAIL,A1_HPAGE,A1_MSBLQL,A1_CONTRIB,A1_COMPLEM," //IMPDATA,IMPHORA,
cQuery += " A1_NR_END,A1_PAIS,A1_MUN,A1_CONTA,A1_NATUREZ,A1_PESSOA,A1_TIPO,A1_DDI,A1_TIDVIRTU "
cQuery += " FROM [SERVER4]." + cServInt + "CLIENTES SA1 "
cQuery += " WHERE  SA1.A1_IMPORT = 'X' "

TcQuery cQuery new alias "_TRB"

SX3->(dbSetOrder(2))
For nX := 1 to (_TRB->(FCount()))
	If aScan(aNotCpo,alltrim(_TRB->(FieldName(nX)))) == 0
		If SX3->(DbSeek(_TRB->(FieldName(nX)))) .and. SX3->X3_TIPO == "D"
			TcSetField("_TRB",SX3->X3_CAMPO,"D",8,0)
		Endif
	Endif
Next nX

_TRB->(dbGoTop())

dbSelectArea("SA1")
SA1->(dbSetOrder(1))

While !_TRB->(EoF())
	aAux := {}
	//cFilant := _TRB->A1_FILIAL
	cIdVirtu := ""
	lAlt := .F.
	
	cQuery := " SELECT A1_COD " + cEnter
	cQuery += " FROM " + RetSQLName("SA1") + " SA1 "  + cEnter
	cQuery += " WHERE SA1.A1_COD = '" + _TRB->A1_COD +  "'"
	TcQuery cQuery new alias "TRB2"
	
	// Verifica se o cliente ja existe
	If !(TRB2->(EoF()))
		lAlt := .T.
	Endif
	TRB2->(DbCloseArea())
	
	For nX :=  1 to _TRB->(FCount())
		If aScan(aNotCpo,alltrim(_TRB->(FieldName(nX)))) == 0
			If !Empty(&("_TRB->" + _TRB->(FieldName(nX))))
				if alltrim(_TRB->(FieldName(nX))) == 'A1_CODPAIS'
					aAdd(aAux,{ _TRB->(FieldName(nX)), &("_TRB->" + _TRB->(FieldName(nX))) ,'.T.'})
				Elseif alltrim(_TRB->(FieldName(nX))) == 'A1_COD'
					cIdVirtu := &("_TRB->" + _TRB->(FieldName(nX)))
					If lAlt
						aAdd(aAux,{ _TRB->(FieldName(nX)), &("_TRB->" + _TRB->(FieldName(nX))) ,NIL})
					Endif
				Else
					aAdd(aAux,{ _TRB->(FieldName(nX)), &("_TRB->" + _TRB->(FieldName(nX))) ,NIL})
				Endif
			Endif
		Endif
	Next nX
	aSA1 := aClone(U_OrdAuto(aAux))
	
	
	lMsErroAuto := .F.
	lMsHelpAuto := .F.
	
	conout("##MsExecAuto ...  - FB113PCP - CLIE")
	
	If AllTrim(_TRB->A1_METODO) == 'A'
		MsExecAuto({|x,y| mata030(x,y)}, aSA1, 4)
	ElseIf AllTrim(_TRB->A1_METODO) == 'E'
		MsExecAuto({|x,y| mata030(x,y)}, aSA1, 5)
	Elseif AllTrim(_TRB->A1_METODO) == 'I'
		MsExecAuto({|x,y| mata030(x,y)}, aSA1, 3)
	EndIf
	
	If lMsErroAuto
		MostraErro("\LogIntg\", "ErroIncCLIE.log")
		aErro := u_LeLogErro(1,"\LogIntg\ErroIncCLIE.log", aCampos )
		//u_EnviaWF("Inclusão de CLIENTs", aErro ,  Alltrim(GetMv("ML_EMSKA")) )
		
		cQuery := ""
		cQuery += " update  [SERVER4]." + cServInt + "CLIENTES " + cEnter
		cQuery += " set   A1_IMPORT   	= 'F' "
		cQuery += " where "
		cQuery += " A1_IMPORT  = 'X'"
		cQuery += " and   A1_COD   = '" + _TRB->A1_COD + "'"
		
		TCSQLExec (cQuery)
	Else
		if lAlt
			cQuery := ""
			cQuery += " update  [SERVER4]." + cServInt + "CLIENTES " + cEnter
			cQuery += " set   A1_IMPORT   	= 'V' "
			cQuery += " where "
			cQuery += " A1_IMPORT = 'X' "
			cQuery += " AND   A1_COD   = '" + _TRB->A1_COD + "'"
		Else
			cQuery := ""
			cQuery += " update  [SERVER4]." + cServInt + "CLIENTES " + cEnter
			cQuery += " set   A1_IMPORT   	= 'V', A1_TIDVIRTU = '"+ cIdVirtu +"' , A1_COD = '" + SA1->A1_COD +"' "
			cQuery += " where "
			cQuery += " A1_IMPORT  = 'X' "
			cQuery += " AND   A1_COD   = '" + _TRB->A1_COD + "'"
		Endif
		
		TCSQLExec (cQuery)
	EndIf
	
	_TRB->(Dbskip())
EndDo

_TRB->(dbCloseArea())

RestArea(aArea)
cFilAnt := cFilBk



If nHdl > 0
	//conout("LIBEROU")
	U__Sem101FAT(nHdl)
	nHdl := 0
Endif

Return

