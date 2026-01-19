#include "Totvs.ch"
#include "protheus.ch"
#include "rptdef.ch"
#include "tbiconn.ch"
#include "rwmake.ch"
#include "topconn.ch"  
#DEFINE EMP_USADA 2
#DEFINE FIL_USADA 6

/*/{Protheus.doc} PayTra05

Inclusao PC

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
@see PayTra04
@see PayTra06

/*/

User Function PayTra05(oParseJSON) //ExecPC(oParseJSON)

	Local aMsg		:= {}
	Local aCabec	:= {}
	Local aItens	:= {}
	Local aLinha	:= {}
	Local nX		  := 0
	Local cErro   := ""

	Private lMsErroAuto := .F.
	Private lAutoErrNoFile := .T.

  dbSelectArea("SA2")
	dbSetOrder(3)
  CONOUT('[WSPAYTRAC - '+TIME()+'] INICIO PROCESSO INCLUSAO DE PC.')
	
  If !SA2->( dbSeek( xFilial("SA2") + PadR( Alltrim(oParseJSON:C7_FORNECE), TamSX3("A2_CGC")[01] ) ) )
		lOk := .F.
		SetRestFault( 2, "Fornecedor nao cadastrado." )
    cErro := 'Fornecedor nao cadastrado.'
    CONOUT('[WSPAYTRAC - '+TIME()+'] Fornecedor nao cadastrado')
    Return cErro
	EndIf
		
	dbSelectArea("SE4")
	dbSetOrder(1)
		
	If !SE4->( dbSeek( xFilial( "SE4" ) + PadR( oParseJSON:C7_COND, TamSX3("C7_COND")[01] ) ) )
		lOk := .F.
		SetRestFault( 3, "Condicao de pagamento nao cadastrada." )
    cErro := 'Condicao de pagamento nao cadastrada.'
    CONOUT('[WSPAYTRAC - '+TIME()+'] Condicao de pagamento nao cadastrada.')
    Return cErro
	EndIf

	aAdd(aCabec,{"C7_EMISSAO" , dDataBase})
	aAdd(aCabec,{"C7_FORNECE" , SA2->A2_COD})
	aAdd(aCabec,{"C7_LOJA"    , SA2->A2_LOJA})
	aAdd(aCabec,{"C7_COND"    , SE4->E4_CODIGO})
	aAdd(aCabec,{"C7_CONTATO" , oParseJSON:C7_CONTATO})
	aAdd(aCabec,{"C7_FILENT"  , cFilAnt})
		
	For nX := 1 To Len( oParseJSON:itens )
			
		aLinha := {}
		aAdd(aLinha,{"C7_PRODUTO"	, oParseJSON:itens[nX]:C7_PRODUTO		      , Nil})
		aAdd(aLinha,{"C7_QUANT"		, oParseJSON:itens[nX]:C7_QUANT			      , Nil})
		aAdd(aLinha,{"C7_PRECO"		, oParseJSON:itens[nX]:C7_PRECO		  	    , Nil})
    aAdd(aLinha,{"C7_OBS"		  , DecodeUTF8(oParseJSON:itens[nX]:C7_OBS)	, Nil})	
    aAdd(aLinha,{"C7_CC"		  , oParseJSON:itens[nX]:C7_CC 			        , Nil})	
    
    
		
    /*
		aAdd(aLinha,{"C7_NUMSC"		, oParseJSON:itens[nX]:C7_NUMSC			, Nil})
		aAdd(aLinha,{"C7_ITEMSC"	, oParseJSON:itens[nX]:C7_ITEMSC			, Nil})
		aAdd(aLinha,{"C7_QTSOL"		, oParseJSON:itens[nX]:C7_QTSOL			, Nil})
		aAdd(aLinha,{"C7_OBS"		, oParseJSON:itens[nX]:C7_OBS			, Nil})		
    */

		aAdd(aItens,aLinha)
			
	Next nX                             
	cEmpAnt := LEFT(oParseJSON:Filial,EMP_USADA)
  cFilAnt := right(oParseJSON:Filial,FIL_USADA)	
	MSExecAuto( {|v,x,y,z| MATA120(v,x,y,z)}, 1, aCabec, aItens, 3 )
 				 	
	If lMsErroAuto
		CONOUT('[WSPAYTRAC - '+TIME()+'] ERRO NO EXECAUTO DO PC.')
		aMsg := GetAutoGRLog()
		aEval(aMsg,{|x| cErro += x + CRLF })

  else
    dbSelectArea("SC7")
    dbSetOrder(1)
    MsSeek(xFilial("SC7")+"zzzzzz",.T.)
    dbSkip(-1)
    cDoc := SC7->C7_NUM
    CONOUT('[WSPAYTRAC - '+TIME()+'] CHAMA ROTINA PARA LIBERAR O PC ->'+cDoc)
    liberaPC(cDoc)		
	
  EndIf
	 	 		
  CONOUT('[WSPAYTRAC - '+TIME()+'] FIM PROCESSO INCLUSAO DE PC.')
Return cErro

/*/{Protheus.doc} liberaPC

Funcao estatica para liberacao do pedido de compra

@type function
@author Katieli de Oliviera - BMTEC
@since 04/01/2022
@version P11,P12
@database SQL Server,Oracle

@history 04/01/2022, Liberacao inicial

@param cDoc, caracter, numero do pedido a ser liberado

@see PayTra05

/*/
Static Function liberaPC(cDoc)
  Local cUpd     := ""
  Local nRetorno := 0

  CONOUT('[WSPAYTRAC - '+TIME()+'] INICIO LIBERA  PC.')

  cUpd := "UPDATE "+RETSQLNAME('SCR')+" SET CR_STATUS='03',CR_USERLIB=CR_USER,CR_DATALIB='"+DTOS(DDATABASE)+"',CR_OBS=CONVERT(VARBINARY(max),'APROV AUTO PAYTRAC') "
  cUpd += "WHERE CR_NUM='"+cDoc+"' AND CR_TIPO='IP' AND D_E_L_E_T_ <> '*' "

  nRetorno := TCSQLEXEC(cUpd)
  If nRetorno <> 0              //se n�o conseguiu executar a SQL, mostra mensagem
    CONOUT("N�o foi poss�vel atualizar  - tabela SCR")
    conout("TCSQLError() " + TCSQLError())
  End If

  cUpd := ""
  cUpd := "UPDATE "+RETSQLNAME('SC7')+" SET C7_CONAPRO='L' WHERE C7_NUM='"+cDoc+"' AND D_E_L_E_T_ <> '*' "
  nRetorno := TCSQLEXEC(cUpd)
  If nRetorno <> 0              //se n�o conseguiu executar a SQL, mostra mensagem
    CONOUT("N�o foi poss�vel atualizar  - tabela SC7")
    conout("TCSQLError() " + TCSQLError())
  End If

  CONOUT('[WSPAYTRAC - '+TIME()+'] FIM LIBERA PC.')

Return
  