#include "Totvs.ch"
#include "protheus.ch"
#include "rptdef.ch"
#include "tbiconn.ch"
#include "rwmake.ch"
#include "topconn.ch"  
#DEFINE EMP_USADA 2
#DEFINE FIL_USADA 4

/*/{Protheus.doc} PayTra03

Inclusao titulo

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
@see PayTra04
@see PayTra05
@see PayTra06

/*/

User Function PayTra03(oParseJSON) //execTitulo(oParseJSON)

Local aArray := {}
Local aAuxEv := {}
Local aAuxEz := {}
Local aRatEz := {}
Local aRatEvEz := {}
Local cErro  := ""
Local aMsg   := {}
Local _a      := 0
Local _n      := 0
Local _c      := 0
//CHAVE SE2
Local cPre := ""
Local cNum   := ""
Local cIdPay := ""
Local cPar := ""
Local cTip := ""
Local cFor := ""
Local cLoj := ""
Local cNatureza := ""//SUPERGETMV('ES_WSPAY01',.T.,'10114',cFilAnt)
Local cAliasPay	:= ""//GetNextAlias()
Private lMsErroAuto    := .F.
Private lAutoErrNoFile := .T.
Private nFilial
  
IIF(!ExisteSX6('ES_WSPAY01'),CriarSX6('ES_WSPAY01', 'C','Natureza - WsRest - Titulo Reembolso', '10114'),)
IIF(!ExisteSX6('ES_WSPAY02'),CriarSX6('ES_WSPAY02', 'C','Codigo da TES fixo para nota fiscal - WSPayTrac', '999'),)
IIF(!ExisteSX6('ES_WSPAY03'),CriarSX6('ES_WSPAY03', 'C','codigo da condicao de pagamento - WSPayTrac', '901'),)
  
CONOUT('[WSPAYTRAC - '+TIME()+'] INICIO ROTINA TITULO REEMBOLSO')
CONOUT('[WSPAYTRAC - '+TIME()+'] cEmpAnt '+cEmpAnt)
CONOUT('[WSPAYTRAC - '+TIME()+'] cEmpJson '+LEFT(oParseJSON:Filial,EMP_USADA))
CONOUT('[WSPAYTRAC - '+TIME()+'] cFilJson '+right(oParseJSON:Filial,FIL_USADA))
cEmpAnt := ALLTRIM(LEFT(oParseJSON:Filial,EMP_USADA))
CONOUT('[WSPAYTRAC - '+TIME()+'] cEmpAnt '+cEmpAnt)
IF ALLTRIM(cEmpAnt) ==  ALLTRIM(LEFT(oParseJSON:Filial,EMP_USADA))
  If !Empty(oParseJSON:Titulos)
    
    dbSelectArea("SA2")
    dbSetOrder(3)
 
    For _a := 1 To len(oParseJSON:Titulos)
 
      If !SA2->( dbSeek( xFilial("SA2") + PadR( ALLTRIM(oParseJSON:Titulos[_a]:CGC), TamSX3("A2_CGC")[01] ) ) )
        lOk := .F.
        cErro := "Fornecedor nao cadastrado." 
        CONOUT('[WSPAYTRAC - '+TIME()+'] Fornecedor nao cadastrado -->CGC: '+PadR( ALLTRIM(oParseJSON:Titulos[_a]:CGC), TamSX3("A2_CGC")[01] ))
        //BREAK
        return cErro
        //SetRestFault( 2, "Fornecedor nao cadastrado." )
      EndIf
	    if alltrim(oParseJSON:Titulos[_a]:TIPO)=='PA'
		    IF !SA6->( dbSeek( xFilial("SA6") + PadR( ALLTRIM(oParseJSON:Titulos[_a]:BANCO), TamSX3("A6_COD")[01] )+ PadR( ALLTRIM(oParseJSON:Titulos[_a]:AGENCIA), TamSX3("A6_AGENCIA")[01] )+ PadR( ALLTRIM(oParseJSON:Titulos[_a]:CONTA), TamSX3("A6_NUMCON")[01] ) ) )
			    lOk := .F.
			    cErro := "Banco nao cadastrado." 
			    CONOUT('[WSPAYTRAC - '+TIME()+'] Banco nao cadastrado -->Banco: '+PadR( ALLTRIM(oParseJSON:Titulos[_a]:BANCO), TamSX3("A6_COD")[01] )+" - "+PadR( ALLTRIM(oParseJSON:Titulos[_a]:AGENCIA), TamSX3("A6_AGENCIA")[01] )+" - "+PadR( ALLTRIM(oParseJSON:Titulos[_a]:CONTA), TamSX3("A6_NUMCON")[01] ))
			    //BREAK
			    return cErro
		    endIf
	    endIf
      cPre := padr(alltrim(oParseJSON:Titulos[_a]:PREFIXO),tamSx3('E2_PREFIXO')[1])
      cNum := padr(alltrim(oParseJSON:Titulos[_a]:NUMERO),tamSx3('E2_NUM')[1])
      cIdPay := padr(alltrim(oParseJSON:Titulos[_a]:NUMERO),tamSx3('E2_IDPAYTR')[1])
      cPar := padr(alltrim(oParseJSON:Titulos[_a]:PARCELA),tamSx3('E2_PARCELA')[1])
      cTip := padr(alltrim(oParseJSON:Titulos[_a]:TIPO),tamSx3('E2_TIPO')[1])
      cNatureza := padr(alltrim(oParseJSON:Titulos[_a]:NATUREZA),tamSx3('E2_NATUREZ')[1])
      cFor := padr(alltrim(SA2->A2_COD),tamSx3('E2_FORNECE')[1])
      cLoj := padr(alltrim(SA2->A2_LOJA),tamSx3('E2_LOJA')[1])

      cQuery := "SELECT "+CRLF
	    cQuery += " E2_IDPAYTR "+CRLF
	    cQuery += "	FROM " + RetSqlName("SE2") + " SE2" +CRLF
	    cQuery += " WHERE SE2.D_E_L_E_T_ <> '*' AND E2_IDPAYTR = '" +cValToChar(oParseJSON:Titulos[_a]:NUMERO) + "' AND E2_TIPO = '" +cValToChar(oParseJSON:Titulos[_a]:TIPO) + "'  "
 	    If Select("cAliasPay") <> 0              
		    DbSelectArea("cAliasPay")
		    dbCloseArea("cAliasPay")
	    EndIf
      conout(cQuery)
	    cQuery := ChangeQuery(cQuery)
 
	    dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"cAliasPay",.T.,.T.)
	    DbSelectArea("cAliasPay")
      DbGoTop()	
      If cAliasPay->( EOF() )
        aArray := { {"E2_PREFIXO",oParseJSON:Titulos[_a]:PREFIXO ,NIL},;
                  {"E2_NUM"    ,oParseJSON:Titulos[_a]:NUMERO ,NIL},;
                  {"E2_PARCELA",oParseJSON:Titulos[_a]:PARCELA ,NIL},;
                  {"E2_TIPO"   ,oParseJSON:Titulos[_a]:TIPO ,NIL},;
                  {"E2_NATUREZ",cNatureza,NIL},;
                  {"E2_FORNECE",SA2->A2_COD ,NIL},;
                  {"E2_LOJA"   ,SA2->A2_LOJA ,NIL},;
                  {"E2_EMISSAO",stod(oParseJSON:Titulos[_a]:EMISSAO) ,NIL},;
                  {"E2_VENCTO ",stod(oParseJSON:Titulos[_a]:VENCIMENTO) ,NIL},;
                  {"E2_VALOR"  ,oParseJSON:Titulos[_a]:VALOR,NIL},;
                  {"E2_HIST"   ,DecodeUTF8(oParseJSON:Titulos[_a]:HISTORICO,'cp1252'),NIL},;
                  {"E2_CONTAD" ,oParseJSON:Titulos[_a]:CONTACONTABIL,NIL},;
                  {"E2_CCUSTO" ,oParseJSON:Titulos[_a]:CENTROCUSTO,NIL},;
                  {"E2_ORIGEM" ,'PAYTRACK',NIL},;
                  {"E2_IDPAYTR",oParseJSON:Titulos[_a]:NUMERO,NIL},;
                  {"E2_CCD"    ,oParseJSON:Titulos[_a]:CENTROCUSTO,NIL},;
                  {"E2_MULTNAT",oParseJSON:Titulos[_a]:MULTINAT,NIL}}
		
		    ARatEvEz:={}
        IF oParseJSON:Titulos[_a]:MULTINAT == '1'
          for _n:=1 to len(oParseJSON:Titulos[_a]:RATNAT)
			      aAuxEv:={}
				    aRatEz := {}
    				//Adicionando o vetor da natureza
		    		aadd( aAuxEv ,{"EV_NATUREZ" , oParseJSON:Titulos[_a]:RATNAT[_n]:NATUREZA, Nil })//natureza a ser rateada
			    	aadd( aAuxEv ,{"EV_VALOR" ,   oParseJSON:Titulos[_a]:RATNAT[_n]:VALORRAT, Nil })//valor do rateio na natureza
				    aadd( aAuxEv ,{"EV_PERC" ,    oParseJSON:Titulos[_a]:RATNAT[_n]:PERRAT, Nil })//percentual do rateio na natureza
				    aadd( aAuxEv ,{"EV_RATEICC" , oParseJSON:Titulos[_a]:RATNAT[_n]:RATCC, Nil })//indicando que h� rateio por centro de custo
				    //Adicionando multiplos centros de custo
				    //primeiro centro de custo
				    if oParseJSON:Titulos[_a]:RATNAT[_n]:RATCC == '1'
				      for _c:=1 to len(oParseJSON:Titulos[_a]:RATNAT[_n]:ARATCC)
					      aAuxEz:={}
						    aadd( aAuxEz ,{"EZ_CCUSTO" , oParseJSON:Titulos[_a]:RATNAT[_n]:ARATCC[_c]:CC, Nil })//centro de custo da natureza
						    aadd( aAuxEz ,{"EZ_VALOR" ,  oParseJSON:Titulos[_a]:RATNAT[_n]:ARATCC[_c]:VALORRAT, Nil })//valor do rateio neste centro de custo
						    aadd( aAuxEz ,{"EZ_PERC" ,   oParseJSON:Titulos[_a]:RATNAT[_n]:ARATCC[_c]:PERRAT, Nil })//valor do rateio neste centro de custo
						    aadd(aRatEz,aAuxEz)
					    NEXT _c
  			    EndIf
	  		    aadd(aAuxEv,{"AUTRATEICC" , aRatEz, Nil })//recebendo dentro do array da natureza os multiplos centros de custo
		  	    aAdd(aRatEvEz,aAuxEv)//adicionando a natureza ao rateio de multiplas naturezas
			    Next _n
			    aAdd(aArray,{"AUTRATEEV",ARatEvEz,Nil})//adicionando ao vetor aCab o vetor do rateio
		    Else
			    if oParseJSON:Titulos[_a]:NATUREZA <> ''
			      aAdd(aArray,{ "E2_NATUREZ" , oParseJSON:Titulos[_a]:NATUREZA, NIL })
			    ENDIF
		    EndIf
		    if alltrim(oParseJSON:Titulos[_a]:TIPO)=='PA'
		      aAdd(aArray,{ "AUTBANCO" , oParseJSON:Titulos[_a]:BANCO, NIL })
			    aAdd(aArray,{ "AUTAGENCIA" , oParseJSON:Titulos[_a]:AGENCIA, NIL })
			    aAdd(aArray,{ "AUTCONTA" , oParseJSON:Titulos[_a]:CONTA, NIL })
		    endIf
    
        if !Empty(aArray)
          FwVetByDic(aArray,'SE2')
          lMsErroAuto    := .F.    
          lAutoErrNoFile := .T.
          
          // cEmpAnt := LEFT(oParseJSON:Filial,EMP_USADA)
          CONOUT('[WSPAYTRAC - '+TIME()+'] cEmp'+cEmpAnt)
          cFilAnt := right(oParseJSON:Filial,FIL_USADA)
          MsExecAuto( { |x,y,z| FINA050(x,y,z)}, aArray,, 3) 

          if lMsErroAuto
            CONOUT('[WSPAYTRAC - '+TIME()+'] ERRO ROTINA AUTOMATICA CADASTRO DE TITULO REEMBOLSO')
            aMsg := GetAutoGRLog()
            aEval(aMsg,{ |x| cErro += x + CRLF })
            return cErro
          else
            dbSelectArea('SE2')
  			    dbOrderNickname('PAYTRACK')
            if !SE2->(dbSeek(xFilial('SE2')+cIdPay))
              CONOUT('[WSPAYTRAC - '+TIME()+'] TITULO NAO CADASTRADO, INFORMAR O ADMINISTRADOR DO SISTEMA')
              cErro := " Nao foi possivel cadastrar o titulo, revisar os valores enviados."   
              exit
            endIf
          endIf
        endIf
      else
        CONOUT('[WSPAYTRAC - '+TIME()+'] TITULO REEMBOLSO JA CADASTRADO')
        cErro    := " Duplicidade de Registro. Titulo ja cadastrado."   
        exit
      endIf
 
    Next a 
  
  else   	  	
    cErro    := " Array vazio - execTitulo() "
  endIf
  //conout('[WSPAYTRAC - '+TIME()+'] outra empresa')
  //cErro    := " oUTRA EMPRESA "
endIf
CONOUT('[WSPAYTRAC - '+TIME()+'] FIM  ROTINA TITULO REEMBOLSO')

Return cErro
