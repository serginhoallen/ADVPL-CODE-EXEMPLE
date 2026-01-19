#include "protheus.ch"
#include "rwmake.ch"
#include "topconn.ch"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ PURCPYT  บ Autor ณ Josue Valente      บ Data ณ 05/FEV/2016 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Programa para Copia de TES                                 บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ SCHALTER Ltda.                                             บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/

User Function PURCPYT()

//	Private _aBotao

	Private _cAliasAtual	:= Alias()
	Private _nOdermAtual	:= IndexOrd()
	Private _nRecnoAtual	:= RecNo()

//	SetKey(VK_F10,Nil)
	
//	_aBotao := {}

//	AAdd( _aBotao, { "COPIAR TES"	, { || PURCTES()}, "Copiar TES"})

//	SetKey( VK_F10, { || PURCTES() } )
	
//Return(_aBotao)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณPURCTES   บAutor  ณJOSUE VALENTE       บ Data ณ 04/FEV/14   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Rotina para Copia de TES                                   บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ SINDUS ANDRITZ LTDA.                                       บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

//Static Function PURCTES()

//SetPrvt("oDlg","cTES","oTES")

If !INCLUI
	MsgAlert("Opcao Disponivel somente na Inclusao!","ATENCAO")
	Return()
EndIf

cTES	:= CRIAVAR("F4_CODIGO")
cQuery	:= ""

Private oDlg

DEFINE MSDIALOG oDlg TITLE "TES Origem" FROM  178,181 TO  215,420 PIXEL

	// Cria Componentes Padroes do Sistema
	@  006,010 Say "TES" Size  030,008 COLOR CLR_BLACK PIXEL OF oDlg
	@  005,035 MsGet oTES Var cTES F3 "SF4" Size  015,008 COLOR CLR_BLACK PIXEL OF oDlg
	@  003,085 Button "Confirma" Size  025,012 PIXEL OF oDlg ACTION COPIATES()

ACTIVATE MSDIALOG oDlg CENTERED

Return("N")

Static Function COPIATES

	If Select("TMP") <> 0
		TMP->(dbCloseArea())
	Endif

	cSQL := "SELECT * FROM " + RetSQLName("SF4") +  " SF4 "

	cSQL += "WHERE SF4.F4_FILIAL = '" + xFilial("SF4") + "' "
	cSQL += "AND   SF4.D_E_L_E_T_ <> '*' "

	cSQL += "AND   SF4.F4_CODIGO = '" + cTES + "' "
	
	cSQL := ChangeQuery(cSQL)
	TCQUERY cSQL NEW ALIAS "TMP"
	
	dbSelectArea("TMP")
	
//	If Eof()	//Empty(TMP->F4_COD)

//		MsgAlert("TES origem nao Localizado!","ATENCAO")
//		TMP->(dbCloseArea())

//		Return .F.

//	EndIf

	dbSelectArea(_cAliasAtual)
	dbSetOrder(_nOdermAtual)
	dbGoTo(_nRecnoAtual)

	M->F4_AFRMM		:= TMP->F4_AFRMM
	M->F4_AGRCOF	:= TMP->F4_AGRCOF
	M->F4_AGRDRED	:= TMP->F4_AGRDRED
	M->F4_AGREG		:= TMP->F4_AGREG
	M->F4_AGREGCP	:= TMP->F4_AGREGCP
	M->F4_AGRPIS	:= TMP->F4_AGRPIS
	M->F4_AGRRETC	:= TMP->F4_AGRRETC
	M->F4_AJUSTE	:= TMP->F4_AJUSTE
	M->F4_ALICRST	:= TMP->F4_ALICRST
	M->F4_ALSENAR	:= TMP->F4_ALSENAR
	M->F4_ANTICMS	:= TMP->F4_ANTICMS
	M->F4_APLIIVA	:= TMP->F4_APLIIVA
	M->F4_APLIRED	:= TMP->F4_APLIRED
	M->F4_APLREDP	:= TMP->F4_APLREDP
	M->F4_APSCFST	:= TMP->F4_APSCFST
	M->F4_ART274	:= TMP->F4_ART274
	M->F4_ATACVAR	:= TMP->F4_ATACVAR
	M->F4_ATUATF	:= TMP->F4_ATUATF
	M->F4_ATUTEC	:= TMP->F4_ATUTEC
	M->F4_BASECOF	:= TMP->F4_BASECOF
	M->F4_BASEICM	:= TMP->F4_BASEICM
	M->F4_BASEIPI	:= TMP->F4_BASEIPI
	M->F4_BASEISS	:= TMP->F4_BASEISS
	M->F4_BASEPIS	:= TMP->F4_BASEPIS
	M->F4_BCPCST	:= TMP->F4_BCPCST
	M->F4_BCRDCOF	:= TMP->F4_BCRDCOF
	M->F4_BCRDPIS	:= TMP->F4_BCRDPIS
	M->F4_BENDUB	:= TMP->F4_BENDUB
	M->F4_BENSATF	:= TMP->F4_BENSATF
	M->F4_BONIF		:= TMP->F4_BONIF
	M->F4_BSICMRE	:= TMP->F4_BSICMRE
	M->F4_BSICMST	:= TMP->F4_BSICMST
	M->F4_BSRDICM	:= TMP->F4_BSRDICM
	M->F4_BSRURAL	:= TMP->F4_BSRURAL
	M->F4_CALCCPB	:= TMP->F4_CALCCPB
	M->F4_CALCFET	:= TMP->F4_CALCFET
	M->F4_CF		:= TMP->F4_CF
	M->F4_CFABOV	:= TMP->F4_CFABOV
	M->F4_CFACS		:= TMP->F4_CFACS
	M->F4_CFAMAD	:= TMP->F4_CFAMAD
//	M->F4_CFEXT		:= TMP->F4_CFEXT
//	M->F4_CFNOVO	:= TMP->F4_CFNOVO
	M->F4_CFPS		:= TMP->F4_CFPS
	M->F4_CIAP		:= TMP->F4_CIAP
	M->F4_CIAPTRB	:= TMP->F4_CIAPTRB
	M->F4_CLFDSUL	:= TMP->F4_CLFDSUL
	M->F4_CNATREC	:= TMP->F4_CNATREC
	M->F4_CODBCC	:= TMP->F4_CODBCC
	M->F4_CODDET	:= TMP->F4_CODDET
//	M->F4_CODIGO	:= TMP->F4_CODIGO
	M->F4_CODLAN	:= TMP->F4_CODLAN
	M->F4_CODLEG	:= TMP->F4_CODLEG
	M->F4_CODOBSE	:= TMP->F4_CODOBSE
	M->F4_CODPAG	:= TMP->F4_CODPAG
	M->F4_COFBRUT	:= TMP->F4_COFBRUT
	M->F4_COFDSZF	:= TMP->F4_COFDSZF
	M->F4_COFMIN	:= TMP->F4_COFMIN
	M->F4_COMPL		:= TMP->F4_COMPL
	M->F4_COMPONE	:= TMP->F4_COMPONE
	M->F4_COMPRED	:= TMP->F4_COMPRED
//	M->F4_CONSIND	:= TMP->F4_CONSIND
	M->F4_CONSUMO	:= TMP->F4_CONSUMO
	M->F4_CONTSOC	:= TMP->F4_CONTSOC
	M->F4_COP		:= TMP->F4_COP
	M->F4_COPTES	:= TMP->F4_COPTES
	M->F4_CPPRODE	:= TMP->F4_CPPRODE
	M->F4_CPRECTR	:= TMP->F4_CPRECTR
	M->F4_CPRESPR	:= TMP->F4_CPRESPR
	M->F4_CRDACUM	:= TMP->F4_CRDACUM
	M->F4_CRDEST	:= TMP->F4_CRDEST
	M->F4_CRDPRES	:= TMP->F4_CRDPRES
	M->F4_CRDTRAN	:= TMP->F4_CRDTRAN
	M->F4_CREDACU	:= TMP->F4_CREDACU
	M->F4_CREDICM	:= TMP->F4_CREDICM
	M->F4_CREDIPI	:= TMP->F4_CREDIPI
	M->F4_CREDPRE	:= TMP->F4_CREDPRE
	M->F4_CREDST	:= TMP->F4_CREDST
	M->F4_CRICMS	:= TMP->F4_CRICMS
	M->F4_CRICMST	:= TMP->F4_CRICMST
	M->F4_CRLEIT	:= TMP->F4_CRLEIT
	M->F4_CROUTGO	:= TMP->F4_CROUTGO
	M->F4_CROUTSP	:= TMP->F4_CROUTSP
	M->F4_CRPRELE	:= TMP->F4_CRPRELE
	M->F4_CRPREPE	:= TMP->F4_CRPREPE
	M->F4_CRPREPR	:= TMP->F4_CRPREPR
	M->F4_CRPRERO	:= TMP->F4_CRPRERO
	M->F4_CRPRESP	:= TMP->F4_CRPRESP
	M->F4_CRPRSIM	:= TMP->F4_CRPRSIM
	M->F4_CRPRST	:= TMP->F4_CRPRST
	M->F4_CSBHISS	:= TMP->F4_CSBHISS
	M->F4_CSOSN		:= TMP->F4_CSOSN
	M->F4_CSTCOF	:= TMP->F4_CSTCOF
	M->F4_CSTISS	:= TMP->F4_CSTISS
	M->F4_CSTPIS	:= TMP->F4_CSTPIS
	M->F4_CTBHISS	:= TMP->F4_CTBHISS
	M->F4_CTIPI		:= TMP->F4_CTIPI
	M->F4_CUSENTR	:= TMP->F4_CUSENTR
	M->F4_CV139		:= TMP->F4_CV139
	M->F4_DBSTCSL	:= TMP->F4_DBSTCSL
	M->F4_DBSTIRR	:= TMP->F4_DBSTIRR
//	M->F4_DESC		:= TMP->F4_DESC
	M->F4_DESCISS	:= TMP->F4_DESCISS
//	M->F4_DESCOND	:= TMP->F4_DESCOND
	M->F4_DESPCOF	:= TMP->F4_DESPCOF
	M->F4_DESPICM	:= TMP->F4_DESPICM
	M->F4_DESPIPI	:= TMP->F4_DESPIPI
	M->F4_DESPPIS	:= TMP->F4_DESPPIS
	M->F4_DESTACA	:= TMP->F4_DESTACA
	M->F4_DESTRUI	:= TMP->F4_DESTRUI
	M->F4_DEVPARC	:= TMP->F4_DEVPARC
	M->F4_DEVZERO	:= TMP->F4_DEVZERO
	M->F4_DICMFUN	:= TMP->F4_DICMFUN
	M->F4_DIFAL		:= TMP->F4_DIFAL
	M->F4_DSPRDIC	:= TMP->F4_DSPRDIC
	M->F4_DTFIMNT	:= TMP->F4_DTFIMNT
	M->F4_DUPLIC	:= TMP->F4_DUPLIC
	M->F4_DUPLIST	:= TMP->F4_DUPLIST
	M->F4_ENQLEG	:= TMP->F4_ENQLEG
	M->F4_ESCRDPR	:= TMP->F4_ESCRDPR
	M->F4_ESTCRED	:= TMP->F4_ESTCRED
	M->F4_ESTOQUE	:= TMP->F4_ESTOQUE
	M->F4_FILIAL	:= TMP->F4_FILIAL
	M->F4_FINALID	:= TMP->F4_FINALID
	M->F4_FORMULA	:= TMP->F4_FORMULA
	M->F4_FRETAUT	:= TMP->F4_FRETAUT
	M->F4_FRETISS	:= TMP->F4_FRETISS
	M->F4_FTATUSC	:= TMP->F4_FTATUSC
	M->F4_GRPCST	:= TMP->F4_GRPCST
	M->F4_GRPNATR	:= TMP->F4_GRPNATR
	M->F4_ICM		:= TMP->F4_ICM
	M->F4_ICMSDIF	:= TMP->F4_ICMSDIF
	M->F4_ICMSST	:= TMP->F4_ICMSST
	M->F4_ICMSTMT	:= TMP->F4_ICMSTMT
	M->F4_IDHIST	:= TMP->F4_IDHIST
	M->F4_IMPIND	:= TMP->F4_IMPIND
	M->F4_INCIDE	:= TMP->F4_INCIDE
	M->F4_INCSOL	:= TMP->F4_INCSOL
	M->F4_INDDET	:= TMP->F4_INDDET
	M->F4_INDNTFR	:= TMP->F4_INDNTFR
	M->F4_INOVAUT	:= TMP->F4_INOVAUT
//	M->F4_INSS		:= TMP->F4_INSS
	M->F4_INTBSIC	:= TMP->F4_INTBSIC
	M->F4_IPI		:= TMP->F4_IPI
	M->F4_IPIANT	:= TMP->F4_IPIANT
	M->F4_IPIFRET	:= TMP->F4_IPIFRET
	M->F4_IPILICM	:= TMP->F4_IPILICM
	M->F4_IPIMIN	:= TMP->F4_IPIMIN
	M->F4_IPIOBS	:= TMP->F4_IPIOBS
	M->F4_IPIPC		:= TMP->F4_IPIPC
	M->F4_IPIPECR	:= TMP->F4_IPIPECR
	M->F4_IPIVFCF	:= TMP->F4_IPIVFCF
	M->F4_IPMMG		:= TMP->F4_IPMMG
	M->F4_IPMSP		:= TMP->F4_IPMSP
	M->F4_ISEFECP	:= TMP->F4_ISEFECP
	M->F4_ISEFEMG	:= TMP->F4_ISEFEMG
	M->F4_ISEFEMT	:= TMP->F4_ISEFEMT
	M->F4_ISEFERN	:= TMP->F4_ISEFERN
	M->F4_ISS		:= TMP->F4_ISS
	M->F4_ISSST		:= TMP->F4_ISSST
	M->F4_IVAUTIL	:= TMP->F4_IVAUTIL
//	M->F4_LANCA		:= TMP->F4_LANCA
	M->F4_LFICM		:= TMP->F4_LFICM
	M->F4_LFICMST	:= TMP->F4_LFICMST
	M->F4_LFIPI		:= TMP->F4_LFIPI
	M->F4_LFISS		:= TMP->F4_LFISS
	M->F4_LIVRO		:= TMP->F4_LIVRO
	M->F4_MALQCOF	:= TMP->F4_MALQCOF
	M->F4_MALQPIS	:= TMP->F4_MALQPIS
	M->F4_MKPCMP	:= TMP->F4_MKPCMP
	M->F4_MKPSOL	:= TMP->F4_MKPSOL
	M->F4_MOTICMS	:= TMP->F4_MOTICMS
	M->F4_MOVFIS	:= TMP->F4_MOVFIS
	M->F4_MOVPRJ	:= TMP->F4_MOVPRJ
	M->F4_MSBLQL	:= TMP->F4_MSBLQL
	M->F4_MSGLT		:= TMP->F4_MSGLT
	M->F4_MTRTBH	:= TMP->F4_MTRTBH
	M->F4_NATOPER	:= TMP->F4_NATOPER
	M->F4_NORESP	:= TMP->F4_NORESP
	M->F4_NRLIVRO	:= TMP->F4_NRLIVRO
	M->F4_NUMDUB	:= TMP->F4_NUMDUB
	M->F4_OBSICM	:= TMP->F4_OBSICM
	M->F4_OBSSOL	:= TMP->F4_OBSSOL
	M->F4_OPEMOV	:= TMP->F4_OPEMOV
	M->F4_OPERGAR	:= TMP->F4_OPERGAR
	M->F4_OPERSUC	:= TMP->F4_OPERSUC
	M->F4_OUTPERC	:= TMP->F4_OUTPERC
	M->F4_PAGCOM	:= TMP->F4_PAGCOM
	M->F4_PARTICM	:= TMP->F4_PARTICM
	M->F4_PAUTICM	:= TMP->F4_PAUTICM
	M->F4_PCREDAC	:= TMP->F4_PCREDAC
	M->F4_PERCATM	:= TMP->F4_PERCATM
	M->F4_PERCMED	:= TMP->F4_PERCMED
	M->F4_PICMDIF	:= TMP->F4_PICMDIF
	M->F4_PISBRUT	:= TMP->F4_PISBRUT
	M->F4_PISCOF	:= TMP->F4_PISCOF
	M->F4_PISCRED	:= TMP->F4_PISCRED
	M->F4_PISDSZF	:= TMP->F4_PISDSZF
	M->F4_PISFISC	:= TMP->F4_PISFISC
	M->F4_PISMIN	:= TMP->F4_PISMIN
	M->F4_PODER3	:= TMP->F4_PODER3
	M->F4_PR35701	:= TMP->F4_PR35701
	M->F4_PRZESP	:= TMP->F4_PRZESP
	M->F4_PSCFST	:= TMP->F4_PSCFST
	M->F4_QTDZERO	:= TMP->F4_QTDZERO
	M->F4_RDBSICM	:= TMP->F4_RDBSICM
	M->F4_RECDAC	:= TMP->F4_RECDAC
	M->F4_REDANT	:= TMP->F4_REDANT
	M->F4_REDBCCE	:= TMP->F4_REDBCCE
	M->F4_REFATAN	:= TMP->F4_REFATAN
	M->F4_REGDSTA	:= TMP->F4_REGDSTA
	M->F4_REGESP	:= TMP->F4_REGESP
	M->F4_RESSARC	:= TMP->F4_RESSARC
	M->F4_RETISS	:= TMP->F4_RETISS
	M->F4_RFETALG	:= TMP->F4_RFETALG
	M->F4_RGESPCI	:= TMP->F4_RGESPCI
	M->F4_RGESPST	:= TMP->F4_RGESPST
	M->F4_SELO		:= TMP->F4_SELO
//	M->F4_SINBI		:= TMP->F4_SINBI
//	M->F4_SINRECC	:= TMP->F4_SINRECC
	M->F4_SITTRIB	:= TMP->F4_SITTRIB
	M->F4_SLDNPT	:= TMP->F4_SLDNPT
	M->F4_SOMAIPI	:= TMP->F4_SOMAIPI
	M->F4_STCONF	:= TMP->F4_STCONF
	M->F4_STDESC	:= TMP->F4_STDESC
	M->F4_STLIQ		:= TMP->F4_STLIQ
	M->F4_TABGIAC	:= TMP->F4_TABGIAC
	M->F4_TABGIAI	:= TMP->F4_TABGIAI
	M->F4_TABGIAO	:= TMP->F4_TABGIAO
	M->F4_TEMDOCS	:= TMP->F4_TEMDOCS
	M->F4_TESDV		:= TMP->F4_TESDV
	M->F4_TESE3		:= TMP->F4_TESE3
	M->F4_TESENV	:= TMP->F4_TESENV
	M->F4_TESP3		:= TMP->F4_TESP3
	M->F4_TEXTO		:= TMP->F4_TEXTO
	M->F4_TIPO		:= TMP->F4_TIPO
	M->F4_TIPODUB	:= TMP->F4_TIPODUB
	M->F4_TIPOPER	:= TMP->F4_TIPOPER
	M->F4_TIPOTES	:= TMP->F4_TIPOTES
	M->F4_TNATREC	:= TMP->F4_TNATREC
	M->F4_TPCPRES	:= TMP->F4_TPCPRES
	M->F4_TPDUP		:= TMP->F4_TPDUP
	M->F4_TPIPI		:= TMP->F4_TPIPI
//	M->F4_TPMOV		:= TMP->F4_TPMOV
	M->F4_TPPRODE	:= TMP->F4_TPPRODE
	M->F4_TPREG		:= TMP->F4_TPREG
	M->F4_TPRSPL	:= TMP->F4_TPRSPL
	M->F4_TRAFILI	:= TMP->F4_TRAFILI
	M->F4_TRANFIL	:= TMP->F4_TRANFIL
	M->F4_TRANSIT	:= TMP->F4_TRANSIT
	M->F4_TREGDMA	:= TMP->F4_TREGDMA
	M->F4_TRFICM	:= TMP->F4_TRFICM
	M->F4_TRFICST	:= TMP->F4_TRFICST
	M->F4_TXAPIPI	:= TMP->F4_TXAPIPI
	M->F4_UPRC		:= TMP->F4_UPRC
//	M->F4_USERLGA	:= TMP->F4_USERLGA
//	M->F4_USERLGI	:= TMP->F4_USERLGI
	M->F4_VARATAC	:= TMP->F4_VARATAC
	M->F4_VDASOFT	:= TMP->F4_VDASOFT
	M->F4_VENPRES	:= TMP->F4_VENPRES
	M->F4_VLAGREG	:= TMP->F4_VLAGREG
	M->F4_VLRZERO	:= TMP->F4_VLRZERO
	
	TMP->(DbCloseArea())

	Close(oDlg)
	
	MsgInfo("Campos Copiados do TES Informado.","AVISO")

Return()