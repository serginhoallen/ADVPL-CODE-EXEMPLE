#include "protheus.ch"
#INCLUDE "colors.ch"
/*
//---------------Leef - Douglas - CH63310---------------------//
//----Função para alteração do conteúdo dos parâmetros--------//
//------------MV_DATAFIN , MV_DATAFIS , MV_ULMES--------------//
*/
User Function ALTMV()

Local _lRet	:= .T.
Local _cTitTela	:= "Alteração de parâmetros de Datas"

Private aarray  := pswret()                           
Private aHeader := {}
Private aCols   :=  {}   
Private cDescpar := ""
Private cDescpa1 := ""
Private cDescpa2 := ""              
Private _dDtnew := dDatabase
Private _dDtatu := ""

Private cAliasX6 := GetNextAlias()

	OpenSXs(Nil,Nil,Nil,Nil,cEmpAnt,cAliasX6,"SX6",Nil,.F.)

	dbSelectArea(cAliasX6)
	(cAliasX6)->(dbSetOrder(1))

	DbSeek(xFilial("SX6")+"MV_DATAFIN")

	cDescpar := (cAliasX6)->X6_DESCRIC
	cDescpa1 := (cAliasX6)->X6_DESC1
	cDescpa2 := (cAliasX6)->X6_DESC2
	_dDtatu  := GetMV("MV_DATAFIN")
    cUsr     := GetMV("LF_ALTMV")

   	aAdd(aHeader,{ "Parâmetro", "X6_VAR", "@E"	, 010,  0,  ".F." ,  " ",  "C",  " " ,    	,		,		,} )
 
	aAdd(aCols,{"MV_DATAFIN",.F.})
	aAdd(aCols,{"MV_DATAFIS",.F.})
	aAdd(aCols,{"MV_DBLQMOV",.F.})
	aAdd(aCols,{"MV_ULMES",  .F.})

n:=0


If RetCodUsr() $ cUsr //Se cód do usuário estiver contido no parâmetro

	DEFINE MSDIALOG oDlgConf TITLE _cTitTela FROM 001,001 TO 271,500 PIXEL
	 
	oGetVis  := MsNewGetDados():New(05, 05, 105, 105,1 , "AllwaysTrue","AllwaysTrue",;
								"",{},0,0,"AllwaysTrue","AllwaysFalse","AllwaysTrue",oDlgconf,aHeader,aCols) 
	 
	 oGetVis:oBrowse:LHSCROLL := .F.
	 oGetVis:oBrowse:LNOHSCROLL := .F.	

	@ 005,110 SAY "Data Atual" SIZE 050,010 PIXEL OF oDlgConf
	@ 005,150 SAY _dDtatu SIZE 050,010 PICTURE "@D 99/99/9999"  PIXEL OF oDlgConf
	@ 020,110 SAY "Informe a nova data" SIZE 050,010 PIXEL OF oDlgConf      
	@ 019,170 MSGET o_nMesAlt	VAR _dDtnew 	SIZE 040,8 PICTURE "@D 99/99/9999" WHEN .T. PIXEL OF oDlgConf 
	@ 034,110 SAY cDescpar SIZE 300,010    PIXEL OF oDlgConf
	@ 044,110 SAY cDescpa1 SIZE 300,010    PIXEL OF oDlgConf
	@ 054,110 SAY cDescpa2 SIZE 300,010    PIXEL OF oDlgConf                                         
	@ 115,015 Button "&Carrega !"	Size 030,012 PIXEL OF oDlgConf Action(CARREGA(oGetVis:oBrowse:NROWPOS))
	@ 115,065 Button "&Atualizar !"	Size 030,012 PIXEL OF oDlgConf Action(iIf(A101ALT(@_dDtnew,acols[oGetVis:oBrowse:NROWPOS][1],oGetVis:oBrowse:NROWPOS),(_lRet:=.T.),Nil))
	@ 115,115 Button "&Sair" 		Size 030,012 PIXEL OF oDlgConf Action(oDlgConf:End())
	
	ACTIVATE MSDIALOG oDlgConf CENTERED

Else
	ApMsgInfo("Seu usuáro não possui permissão para efetuar as alterações nos Parâmetros.","ATENÇÃO - "+ProcName())
EndIf

Return(_lRet)

static function CARREGA(nPos)

Private _aArea   	:= GetArea()
cDescpar := ""
oDlgConf:refresh()
	
	_dDtatu  := GetMV(acols[npos][1])
	cDescpar := (cAliasX6)->X6_DESCRIC
	cDescpa1 := (cAliasX6)->X6_DESC1
	cDescpa2 := (cAliasX6)->X6_DESC2

oDlgConf:refresh()
restarea(_aArea)
return

Static Function A101ALT(_dDtnew,_cpar,npos)

Local _lRet		:= .T.
Local _cIMD101	:= GetArea()

If ApMsgYesNo("Deseja confirmar a alteração do Parâmetros"+_cPAr,"ATENÇÃO - "+ProcName())    

	PutMV(_cPar,dtos(_dDtnew))//Data limite p/ realizacao de operacoes financeiras  
	
	Alert("Parametro Alterado com sucesso","Alteração")
	CARREGA(nPos)
	_dDtnew := dDatabase
	oDlgConf:refresh()
Else
	_lRet	:= .F.
EndIf
              
RestArea(_cIMD101)

Return (_lRet)
