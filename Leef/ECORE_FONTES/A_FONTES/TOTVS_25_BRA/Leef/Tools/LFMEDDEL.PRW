#include 'protheus.ch'
#include 'topconn.ch'
User Function LFMEDDEL
	Private cAliasQry 	:= getnextalias()
	Private aMedEst 	:= {}
	Private aArZ2 		:= `{}
	Private cNumMed		:=''
	Private nNRecno		:= 0
	Private nRegQry		:= 0
	Private cQry 		:= ''
	MsAguarde( {||Z2Fill()},"Aguarde","Gerando dados para a Planilha",.F.)
	( cAliasQry )->( dbCloseArea() )
	if len(aArZ2) > 0
		ToExcel(aArZ2)
	endif
Return


static function Z2Fill
	Processa({||GeraQry()},"Aguarde","Montando Query  Abrindo Tabela Temporaria..",.F.)
Return


static function GeraQry()
	cQry := " SELECT SZ21.Z2_WORKLOG,SZ21.Z2_MEDICAO,SZ21.R_E_C_N_O_ RECSZ, SZ21.Z2_DATA ,'01' EMPRESA ,SZ21.Z2_FILIAL "
	cQry += " FROM  SZ2010  SZ21 "
	cQry += " WHERE  SZ21.D_E_L_E_T_<>'*' AND SZ21.Z2_MEDICAO <> '' "
	cQry += " AND LEFT(SZ21.Z2_EC10,6) <> '000000' "
	cQry += " AND SZ21.Z2_DATA >= '20230101' "
	cQry += " AND NOT EXISTS ( "
	cQry += " SELECT R_E_C_N_O_ RECCND FROM  CND010  CND1 "
	cQry += " WHERE CND1.CND_NUMMED = SZ21.Z2_MEDICAO AND CND1.D_E_L_E_T_<>'*') "	

	cQry += " Union "
 	cQry += " SELECT SZ22.Z2_WORKLOG,SZ22.Z2_MEDICAO,SZ22.R_E_C_N_O_ RECSZ, SZ22.Z2_DATA,'02' EMPRESA ,SZ22.Z2_FILIAL "
	cQry += " FROM  SZ2020 SZ22 "
	cQry += " WHERE  SZ22.D_E_L_E_T_<>'*' AND SZ22.Z2_MEDICAO <> ''"
	cQry += " AND LEFT(SZ22.Z2_EC10,6) <> '000000' "
	cQry += " AND SZ22.Z2_DATA >= '20230101' "
	cQry += " AND NOT EXISTS ( "
	cQry += " SELECT R_E_C_N_O_ RECCND FROM  CND020  CND2 "
	cQry += " WHERE CND2.CND_NUMMED = SZ22.Z2_MEDICAO AND CND2.D_E_L_E_T_<>'*') "	

	cQry += " Union "
	cQry += " SELECT SZ25.Z2_WORKLOG,SZ25.Z2_MEDICAO,SZ25.R_E_C_N_O_ RECSZ, SZ25.Z2_DATA,'05' EMPRESA  ,SZ25.Z2_FILIAL "
	cQry += " FROM  SZ2050 SZ25 "
	cQry += " WHERE  SZ25.D_E_L_E_T_<>'*' AND SZ25.Z2_MEDICAO <> ''"
	cQry += " AND LEFT(SZ25.Z2_EC10,6) <> '000000' "
	cQry += " AND SZ25.Z2_DATA >= '20230101' "
	cQry += " AND NOT EXISTS ( "
	cQry += " SELECT R_E_C_N_O_ RECCND FROM  CND050  CND5 "
	cQry += " WHERE CND5.CND_NUMMED = SZ25.Z2_MEDICAO AND CND5.D_E_L_E_T_<>'*') "	
	cQry += " ORDER BY Z2_WORKLOG "

	dbUseArea( .T.,"TOPCONN",TcGenQry(,,cQry),cAliasQry,.F.,.T. )
	Count To nRegQry
	dbSelectArea(cAliasQry)
	( cAliasQry )->(DbGotop())
	if nRegQry > 0
		nRegQry += nRegQry
		ProcRegua(nRegQry)
		( cAliasQry )->(DbGotop())
		While !(( cAliasQry )->(eof()))
			cNumMed:= ( cAliasQry )->Z2_MEDICAO
			cNRecno:= ( cAliasQry )->RECSZ
			IncProc("procurando medicao "+cvaltochar(cNumMed)  + ' WorkLog->' + ( cAliasQry )->Z2_WORKLOG)
			conout("procurando medicao "+cvaltochar(cNumMed)  + ' WorkLog->' + ( cAliasQry )->Z2_WORKLOG)
			dbSelectArea("CND")
			dbSetOrder(4)
			if !(dbSeek(xFilial("CND")+ cNumMed))
				conout("não existe medicao "+cvaltochar(cNumMed))
				SZ2->(DbGoto(cNRecno))
				aadd(aArZ2,{SZ2->Z2_WORKLOG,SZ2->Z2_MEDICAO,SZ2->Z2_HORAS,SZ2->Z2_EC10,SZ2->Z2_CONTRAT,SZ2->Z2_DATA,SZ2->Z2_PEDIDO,( cAliasQry )->EMPRESA,( cAliasQry )->Z2_FILIAL})
				conout("agregou "+cvaltochar(cNumMed))
				// 	RecLock("SZ2",.f.)
				// 	SZ2->Z2_MEDICAO := Space(1)
				// 	SZ2->Z2_PEDIDO  := Space(1)
				// 	SZ2->Z2_HRSOVER := 0
				// 	MsUnLock()
			ENDIF
			dbSelectArea(cAliasQry)
			( cAliasQry )->(DbSkip())
		ENDDO
	endif
return

static Function ToExcel(aArZ2)
	local cPasta  :=  GetTempPath()
	Local cArquivo 	:= 'SZ2_'+cEmpAnt+'_'+cFilAnt+'_'+FWTimeStamp(1)+".CSV"
	Local cPath		:= "C:\leef\"
	Local nHandle
	Local cSepX     :=  ";"
	Local cCrLf 	:= Chr(13) + Chr(10)
	Local _ni
	Local nZ2_WORKLOG     := 1
	Local nZ2_MEDICAO     := 2
	Local nZ2_HORAS       := 3
	Local nZ2_EC10        := 4
	Local nZ2_CONTRAT     := 5
	Local nZ2_DATA        := 6
	Local nZ2_PEDIDO      := 7
	Local nZ2_EMPRESA      := 8
	Local nZ2_FILIAL      := 9
	If SubStr(cPasta, Len(cPasta), 1) != "\"
		cPasta += "\"
	EndIf

	cNomCSV := cPasta+cArquivo
	cTxtDIG := ''
cCampos:= ''

	//fWrite(nHandle,'Z2_WORKLOG'+cSepX+'Z2_MEDICAO'+cSepX+'Z2_HORAS'+cSepX+'AcountId_Z2_EC10'+cSepX+'Z2_CONTRAT' +cSepX+'Z2_DATA' +cSepX+'Z2_PEDIDO'  )
	//Write(nHandle, cCrLf ) // Pula linha
	for _ni := 1 to len(aArZ2)
		IncProc("Gerando CSV  WorkLog->" + aArZ2[_ni,nZ2_WORKLOG] + ' , Código Medicao :'+ aArZ2[_ni,nZ2_MEDICAO])
		cCampos+= 	cvaltochar(aArZ2[_ni,nZ2_WORKLOG]) + cSepX + cvaltochar(aArZ2[_ni,nZ2_MEDICAO]) + cSepX + cvaltochar(aArZ2[_ni,nZ2_HORAS]) + cSepX +;
			cvaltochar(aArZ2[_ni,nZ2_EC10]) + cSepX + cvaltochar(aArZ2[_ni,nZ2_CONTRAT]) + cSepX +	cvaltochar(aArZ2[_ni,nZ2_DATA])	+ cSepX +;
			cvaltochar(aArZ2[_ni,nZ2_PEDIDO]) + cSepX + cvaltochar(aArZ2[_ni,nZ2_EMPRESA]) + cSepX + cvaltochar(aArZ2[_ni,nZ2_EMPRESA])+ cCrLf // Pula linha
	NExt
	oWriter := FWFileWriter():New( cNomCSV, .T.)
	If oWriter:Exists()
		oWriter:Erase()
	EndIf
	If !oWriter:Create()
		MsgAlert('Erro ao criar o arquivo, problema de escrita', "WorkLog com medição estornada")
		Return
	Endif
	If !oWriter:Write(cDePara)
		MsgAlert('Erro ao criar o arquivo, problema de escrita', "WorkLog com medição estornada")
		Return
	Endif
	oWriter:Close()
	lRetCpy:=__CopyFile( cNomCSV, cPath+Arquivo )
	
	Alert( "Arquivo salvo em "+cPath+cArquivo+".CSV")
	If ! ApOleClient( 'MsExcel' )
		MsgAlert( 'MsExcel nao instalado')
	else
		oExcelApp := MsExcel():New()
		oExcelApp:WorkBooks:Open( cPath+cArquivo+".CSV" ) // Abre uma planilha
		oExcelApp:SetVisible(.T.)
	endif

return

	//  cQry += "Union "
	//  cQry += "SELECT SZ22.Z2_WORKLOG,SZ22.Z2_MEDICAO,R_E_C_N_O_ RECSZ2, SZ22.Z2_DATA,'02' EMPRESA "
	//  cQry += "FROM  SZ2020 SZ22 "
	//  cQry += " WHERE  AND SZ22.D_E_L_E_T_<>'*' AND SZ22.Z2_MEDICAO <> ''"
	//  cQry += "Union "
	//  cQry += "SELECT SZ25.Z2_WORKLOG,SZ25.Z2_MEDICAO,R_E_C_N_O_ RECSZ2, SZ25.Z2_DATA,'05' EMPRESA "
	//  cQry += "FROM  SZ2050 SZ25 "
	//  cQry += " WHERE  SZ25.D_E_L_E_T_<>'*' AND SZ25.Z2_MEDICAO <> ''"
