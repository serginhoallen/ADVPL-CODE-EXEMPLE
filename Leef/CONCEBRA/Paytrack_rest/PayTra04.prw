#include "Totvs.ch"
#include "protheus.ch"
#include "rptdef.ch"
#include "tbiconn.ch"
#include "rwmake.ch"
#include "topconn.ch"  
#DEFINE EMP_USADA 2
#DEFINE FIL_USADA 6

/*/{Protheus.doc} PayTra04

Inclusao NFE

@type function
@author Katieli de Oliviera - BMTEC
@since 04/01/2022
@version P11,P12
@database SQL Server,Oracle

@history 04/01/2022, Liberacao inicial

@param oParseJSON, objeto, Objeto json com os dados enviados

@return caracter, Erro

@see WsPayTrac01
@see PayTra01
@see PayTra02
@see PayTra03
@see PayTra05
@see PayTra06

/*/

User Function PayTra04(oParseJSON) //execNF(oParseJSON)

  Local cErro  := ""
  Local aMsg   := {}
  Local nOpc   := 3
  Local aCab   := {}
  Local aItens := {}
  Local cNum   := ""
  Local nX     := 0
  
  Private lMsErroAuto    := .F.
	Private lAutoErrNoFile := .T.
	
//IIF(!ExisteSX6('ES_WSPAY01'),CriarSX6('ES_WSPAY01', 'C','Natureza - WsRest - Titulo Reembolso', '10114'),)
//IIF(!ExisteSX6('ES_WSPAY02'),CriarSX6('ES_WSPAY02', 'C','Codigo da TES fixo para nota fiscal - WSPayTrac', '999'),)
//IIF(!ExisteSX6('ES_WSPAY03'),CriarSX6('ES_WSPAY03', 'C','codigo da condicao de pagamento - WSPayTrac', '901'),)

  CONOUT('[WSPAYTRAC - '+TIME()+'] INICIO ROTINA NF REEMBOLSO')

  dbSelectArea("SA2")
	dbSetOrder(3)

	If !SA2->( dbSeek( xFilial("SA2") + PadR( ALLTRIM(oParseJSON:CGC), TamSX3("A2_CGC")[01] ) ) )
    lOk := .F.
    cErro := "Fornecedor nao cadastrado." 
    return cErro
		//SetRestFault( 2, "Fornecedor nao cadastrado." )
	EndIf
		
	dbSelectArea("SE4")
	dbSetOrder(1)
		
	If !SE4->( dbSeek( xFilial( "SE4" ) + PadR( '000'/*SUPERGETMV('ES_WSPAY03',.T.,'999',cFilAnt)*/, TamSX3("F1_COND")[01] ) ) )
    lOk := .F.
    cErro := "Condicao de pagamento nao cadastrada." 
    return cErro
		//SetRestFault( 3, "Condicao de pagamento nao cadastrada." )
  EndIf

  cNum := GetSxeNum("SF1","F1_DOC")
  SF1->(dbSetOrder(1))
  While SF1->(dbSeek(xFilial("SF1")+cNum))
    ConfirmSX8()
    cNum := GetSxeNum("SF1","F1_DOC")
  EndDo
    
  aadd(aCab,{"F1_FILIAL"  ,cFilAnt ,NIL})
  aadd(aCab,{"F1_TIPO"    ,"N" ,NIL})
  aadd(aCab,{"F1_FORMUL"  ,"N" ,NIL})
  aadd(aCab,{"F1_DOC"     ,cNum ,NIL})
  aadd(aCab,{"F1_SERIE"   ,oParseJSON:SERIE ,NIL})
  aadd(aCab,{"F1_EMISSAO" ,stod(oParseJSON:EMISSAO) ,NIL})
  aadd(aCab,{"F1_DTDIGIT" ,stod(oParseJSON:EMISSAO) ,NIL})
  aadd(aCab,{"F1_FORNECE" ,SA2->A2_COD ,NIL})
  aadd(aCab,{"F1_LOJA"    ,SA2->A2_LOJA ,NIL})
  aadd(aCab,{"F1_ESPECIE" ,oParseJSON:ESPECIE ,NIL})
  aadd(aCab,{"F1_COND"    ,SE4->E4_CODIGO ,NIL})
  aadd(aCab,{"E2_NATUREZ"	,'1503'/*SUPERGETMV('ES_WSPAY01',.T.,'10114',cFilAnt)*/		,Nil}) // alterado isabel

  For nX := 1 To Len( oParseJSON:itens )
      
    aItem := {}

    dbSelectArea("SB1")
	  dbSetOrder(1)
		
	  If !SB1->( dbSeek( xFilial( "SB1" ) + PadR(oParseJSON:itens[nX]:PRODUTO,TamSx3("D1_COD")[1])))
	  	lOk := .F.
      cErro := "Produto -> "+oParseJSON:itens[nX]:PRODUTO +" n�o encontrado" 
      //break
      //SetRestFault( 3, "Produto -> "+oParseJSON:itens[nX]:PRODUTO +" n�o encontrado" )
    EndIf

    aadd(aItem,{"D1_ITEM"    ,StrZero(nX,4) ,NIL})
    aadd(aItem,{"D1_COD"     ,SB1->B1_COD,NIL})
    aadd(aItem,{"D1_UM"      ,SB1->B1_UM,NIL})
    aadd(aItem,{"D1_LOCAL"   ,SB1->B1_LOCPAD ,NIL})
    aadd(aItem,{"D1_QUANT"   ,(oParseJSON:itens[nX]:QUANT) ,NIL})
    aadd(aItem,{"D1_VUNIT"   ,(oParseJSON:itens[nX]:PRECO),NIL})
    aadd(aItem,{"D1_TOTAL"   ,(oParseJSON:itens[nX]:TOTAL),NIL})
    aadd(aItem,{"D1_TES"     ,'999'/*SUPERGETMV('ES_WSPAY02',.T.,'999',cFilAnt)*/ ,NIL})
    aadd(aItem,{"D1_CC"      ,(oParseJSON:itens[nX]:CC),NIL})

    aAdd(aItens,aItem)

  Next nX

  if empty(cErro)
    lMsErroAuto    := .F.    
    lAutoErrNoFile := .T.
    cEmpAnt := LEFT(oParseJSON:Filial,EMP_USADA)
    cFilAnt := right(oParseJSON:Filial,FIL_USADA)
    MSExecAuto({ |x,y,z| MATA103(x,y,z,,,,,,,,)},aCab,aItens,nOpc,,)
            
    If lMsErroAuto
        aMsg := GetAutoGRLog()
        aEval(aMsg,{ |x| cErro += x + CRLF })
    endIf

  endIf
  CONOUT('[WSPAYTRAC - '+TIME()+'] FIM  ROTINA NF REEMBOLSO')
Return cErro

