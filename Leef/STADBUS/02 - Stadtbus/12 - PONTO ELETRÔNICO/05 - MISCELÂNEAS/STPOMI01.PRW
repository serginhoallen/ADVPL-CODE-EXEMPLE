#Include "Totvs.ch"
#Include "TopConn.ch"
#Include "Protheus.ch"
 
/*/{Protheus.doc} U_STPONMI01
Função que altera o Parâmetro RH_PERBH	Conforme conteúdo informado pelo usuário
@author	Dario Jr
@since	14/06/2018
@version 1.0
@type	function
/*/
 
USER FUNCTION	STPOMI01()
	Local	cPerg		:=	"RH_PERBH"
	Local	cContAt		:=	Space(17)
	Local	cContNv		:=	Space(17)
	Local	cParametro	:=	"RH_PERBHT"
	Local	cDescric	:=	"Periodo do BH na impressao do ponto               "
	Local	cDescri1	:=	"personalizado. AAAAMMDD;AAAAMMDD                  "
	Local	cCodiUsr	:=	RetCodUsr()
	Local	cNomeUsr	:=	UsrRetName(cCodiUsr)
	Local	cData		:=	DtoC( dDataBase )
	Local	cHora		:=	Time()
	Local	cLinLog		:=	""
	Local	aAreaSX6	:=	GetArea("SX6")
	//	Obtem conteúdo atual do parâmetro
	cContAt := GetNewPar(cParametro,SPACE(17))
	//
	//	Se o parâmetro não existe na filial, efetua a inclusão do mesmo
	dbSelectArea("SX6")
	dbSetOrder(1)
	dbGoTop()
	SET FILTER TO AllTrim(SX6->X6_VAR)	= AllTrim(cParametro)
	dbGoTop()
	While	!EOF("SX6")
		If	!dbSeek(cFilAnt + cParametro)
			Alert("Novo Param.")
			RecLock("SX6",.T.)
				SX6->X6_FIL		:=	cFilAnt
				SX6->X6_VAR		:=	cParametro
				SX6->X6_TIPO	:=	"C"
				SX6->X6_DESCRIC	:=	cDescric
				SX6->X6_DESC1	:=	cDescri1
				SX6->X6_CONTEUD	:=	cContNv
				SX6->X6_PROPRI	:=	"U"
			MsUnlock()
		Else
			Exit
		EndIf
	EndDo
	dbSelectArea("SX6")
	SET FILTER TO
	RestArea( aAreaSX6 )
	//
	If	!Pergunte(cPerg)
		Alert("Processo cancelado")
	Else
		cContNv	:=	DtoS(MV_PAR01) + ";" + DtoS(MV_PAR02)
		If	MSGYESNO("DE___: " + cContAt + CRLF + "PARA_: " + cContNv,"Confirma a Alteração do parâmetro 'RH_PERBH' ?")
			//	Alteração do conteúdo do parâmetro no SX6
			PutMV(cParametro, cContNv)
			PutMV("RH_PERBH", cContNv)
			MSGINFO("Processo concluído com êxito!","Alteração do parâmetro 'RH_PERBH'")
			//
			//	Gravação de Log da alteração
			cLinLog	:=	MemoRead("\data\logs\Alterações_RH_PERBH.txt")
			cLinLog	:=	cLinLog + "|" + Substr(cNomeUsr + Space(20),01,20)
			cLinLog	:=	cLinLog + "|" + SubStr(cData	+ Space(10),01,10) + "|" + SubsTr(cHora   + Space(08),01,08)
			cLinLog	:=	cLinLog + "|" + cFilAnt
			cLinLog	:=	cLinLog + "|" + cParametro
			cLinLog	:=	cLinLog + "|" + SubStr(cContAt	+ Space(17),01,17) + "|" + SubStr(cContNv + Space(17),01,17) + "|" + CRLF
			MemoWrite("\data\logs\Alterações_RH_PERBH.txt",cLinLog)
			//
		Else
			Alert("Processo cancelado")
		EndIf
	EndIf
RETURN