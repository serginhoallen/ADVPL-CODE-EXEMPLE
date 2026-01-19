#include "protheus.ch"
#include "apwebsrv.ch"
#include "TOTVSWebSrv.ch"
#include "TBICONN.ch"
#include "Totvs.ch"

WSSTRUCT _Retorno
	WSDATA _sStatus  AS String
ENDWSSTRUCT

WSSTRUCT phone
	WSDATA phoneTp 		AS Float // Tipo 1 = Comercial 2 = Celular
	WSDATA areaCd 		AS String // DDD
	WSDATA phoneNr 		AS Float // Número de Telefone
ENDWSSTRUCT


WSSTRUCT address
	WSDATA recipientNm 		AS String // Nome do Destinatário
	WSDATA address 			AS String // Logradouro
	WSDATA addressNr 		AS String // Número
	WSDATA additionalInfo 	AS String // COmplemento
	WSDATA quarter  		AS String // Bairro
	WSDATA city  			AS String // Cidade
	WSDATA state  			AS String // UF
	WSDATA postalCd  		AS String  //CEP
ENDWSSTRUCT

WSSTRUCT Customer
	WSDATA name  			 AS String  // Nome do Cliente
	WSDATA email 			 AS String optional // Email
	WSDATA documentNr 		 AS String optional // CGC
	WSDATA stateSubscription AS String optional // Inscrição Estadual
	WSDATA representativeNm  AS String optional // Nome do Vendedor
	WSDATA createDate 		 AS Date   optional // Data de Criação
    WSDATA addressList  	 AS ARRAY OF address
    WSDATA phoneList  		 AS ARRAY OF phone // Array de Telefones
ENDWSSTRUCT

WSSTRUCT Customers
	WSDATA Customer AS Customer
ENDWSSTRUCT
  
WSSERVICE WSCUSTOMERSERVICES DESCRIPTION "Webservice de Clientes" // NAMESPACE 'xmlns:cus="http://www.accurate.com/acec/CustomerServices"'
  //Propriedades
  WSDATA notifyCustomerCreationRequest  As Customers

  WSDATA _status    AS String
  //WSDATA oCustomer as notifyCustomerCreationRequest
   //conout("Entrou no WSSERVICE  -->> " + HTTPOtherContent() )
  //Métodos
  WSMETHOD notifyCustomerCreation //DESCRIPTION "Método de Criação de Clientes"
  
 
ENDWSSERVICE


WSMETHOD notifyCustomerCreation WSRECEIVE notifyCustomerCreationRequest WSSEND _status WSSERVICE WSCUSTOMERSERVICES  
  Local _nX 	  := 0
  Local _aCadCli := {}
  Local _aEndereco := {}
  Local _aTelefone := {}
  Local _sCGC 	  := ""
  Local _sNome 	  := ""
  Local _sEmail   := ""
  Local _sInscEst := ""
  Local _sDtCad   := ""  
  Local _sNomeDest := ""
  Local _sRua     := ""
  Local _sNumero  := ""
  Local _sCompl   := ""
  Local _sBairro  := ""
  Local _sUF      := ""
  Local _CEP      := ""
  Local _sTpFone  := ""
  Local _sDDD     := ""
  Local _sNrFone  := ""
  Local _nLimCred := 0
  
   conout("vvvvvvvvvvvvvvvvvvvvvvvvvvvvv  Entrou no Metodo   gggggggggggggggggggggggggggggggg")
  
  _sCGC := notifyCustomerCreationRequest:Customer:documentNr
  conout("_sCGC =====>>>>>>>>  " + _sCGC)
  /*
  If !Empty(Posicione ("SA1", 3, xFilial("SA1")+_sCGC, "A1_NOME"))
  	_nLimCred := Posicione ("SA1", 3, xFilial("SA1")+_sCGC, "A1_LC")
  	If _nLimCred > 1
  		::_status := "APV"
  	Else
  		::_status := "REP"
  	EndIf
  
  Else
  _sNome  	:= LEFT(notifyCustomerCreationRequest:Customer:name,40)
  _sEmail   := notifyCustomerCreationRequest:Customer:email
  _sInscEst := notifyCustomerCreationRequest:Customer:stateSubscription
  _sVended  := notifyCustomerCreationRequest:Customer:representativeNm
  _sDtCad   := DTOS(notifyCustomerCreationRequest:Customer:createDate)
  
  For _nX := 1 to Len (notifyCustomerCreationRequest:Customer:addressList)
     _sNomeDest := notifyCustomerCreationRequest:Customer:addressList[_nX]:recipientNm
     _sRua      := notifyCustomerCreationRequest:Customer:addressList[_nX]:address
     _sNumero   := notifyCustomerCreationRequest:Customer:addressList[_nX]:addressNr
     _sCompl    := notifyCustomerCreationRequest:Customer:addressList[_nX]:additionalInfo
     _sBairro   := notifyCustomerCreationRequest:Customer:addressList[_nX]:quarter
     _sCidade   := notifyCustomerCreationRequest:Customer:addressList[_nX]:city
     _sUF       := notifyCustomerCreationRequest:Customer:addressList[_nX]:state
     _sCEP      := notifyCustomerCreationRequest:Customer:addressList[_nX]:postalCd
  	
     aAdd(_aEndereco,{_sNomeDest,; //1
  	 				  _sRua,;      //2
  					  _sNumero,;   //3
  					  _sCompl,;    //4
  					  _sBairro,;   //5
  					  _sCidade,;   //6
  					  _sUF,;       //7
  					  _sCEP })     //8
  
  Next
  
  For _nX := 1 to Len (notifyCustomerCreationRequest:Customer:phoneList)
    _sTpFone := cValToChar(notifyCustomerCreationRequest:Customer:phoneList[_nX]:phoneTp)
  	_sDDD    := notifyCustomerCreationRequest:Customer:phoneList[_nX]:areaCd
  	_sNrFone := cValToChar(notifyCustomerCreationRequest:Customer:phoneList[_nX]:phoneNr)
  	
  	aAdd(_aTelefone,{_sTpFone,;  //1
  					 _sDDD,;     //2
  					 _sNrFone})  //3
  Next
  
  	aAdd(_aCadCli,{_sCGC,;        //1
  				   _sNome,;       //2 
  				   _sEmail,;      //3
  				   _sInscEst,;    //4
  				   _sVended,;     //5
  				   _sDtCad,;      //6
  				   _aEndereco,;   //7
  				   _aTelefone})   //8
  	
  	PreCadCli(_aCadCli)//Efetua o pré-cadastro do cliente
  	::_status := "PEN"
  
  EndIf
 */
Return .T.
  
 Static Function PreCadCli(_aCadCli)
 	Local aSA1Auto := {}
 	Local _nI := 0
 	Local _nJ := 0
 	Local _nAux := 0
 	Local _sCodigo := ""
 	Local _sQuery  := ""
 	Local _sLogTxt := ""
 	Local _aLogAuto := {}
 	
 	
 	
 	_sCodigo := RetProxCod()
 	
 	_sCodMun := RetCodMun(_aCadCli[1][7][1][6],_aCadCli[1][7][1][7]) //(CIDADE, UF)
 	
 	For _nI := 1 to len(_aCadCli)
 		
	    aAdd(aSA1Auto,{"A1_COD"     ,_sCodigo 		        ,Nil})
	    aAdd(aSA1Auto,{"A1_LOJA"    ,"01"                   ,Nil})
	    aAdd(aSA1Auto,{"A1_NOME"    ,_aCadCli[_nI][2]	    ,Nil})
	    aAdd(aSA1Auto,{"A1_NREDUZ"  ,LEFT(_aCadCli[_nI][2],25) ,Nil}) 
	    aAdd(aSA1Auto,{"A1_PESSOA"  ,Iif(len(alltrim(_aCadCli[_nI][1]))>=14,"J","F")       ,Nil})
	    aAdd(aSA1Auto,{"A1_END"     ,_aCadCli[_nI][7][1][2]    ,Nil}) 
	    aAdd(aSA1Auto,{"A1_BAIRRO"  ,_aCadCli[_nI][7][1][5]    ,Nil}) 
	    aAdd(aSA1Auto,{"A1_EST"     ,_aCadCli[_nI][7][1][7]    ,Nil})
	    aAdd(aSA1Auto,{"A1_MUN"     ,_aCadCli[_nI][7][1][6]    ,Nil})
	    aAdd(aSA1Auto,{"A1_CEP"     ,_aCadCli[_nI][7][1][8]    ,Nil})
	    
	    For _nJ := 1 to Len (_aCadCli[_nI][8])
		    If (_aCadCli[_nI][8][_nJ][1] == "1")
		       aAdd(aSA1Auto,{"A1_DDD"     ,_aCadCli[_nI][8][_nJ][2]    ,Nil})
		       aAdd(aSA1Auto,{"A1_TEL"     ,_aCadCli[_nI][8][_nJ][2] + "-" +_aCadCli[_nI][8][_nJ][3]    ,Nil})		
		    ElseIf (_aCadCli[_nI][8][_nJ][1] == "2")
		       aAdd(aSA1Auto,{"A1_CELULAR" ,_aCadCli[_nI][8][_nJ][2] + "-" +_aCadCli[_nI][8][_nJ][3]    ,Nil}) 
		    EndIf
	    Next
	    
	    aAdd(aSA1Auto,{"A1_TIPO"    ,"R"                    ,Nil}) // Verificar com Diogo qual será o tipo de cliente que será colocado como padrão
	    aAdd(aSA1Auto,{"A1_CGC"     ,_aCadCli[_nI][1]       ,Nil})
	    aAdd(aSA1Auto,{"A1_INSCR"   ,Iif(Empty(_aCadCli[_nI][4]),"ISENTO",_aCadCli[_nI][4]) ,Nil})
	    aAdd(aSA1Auto,{"A1_NATUREZ" ,"10201"                ,Nil})
	    aAdd(aSA1Auto,{"A1_COD_MUN" ,_sCodMun               ,Nil})
	    aAdd(aSA1Auto,{"A1_EMAIL"   ,Iif(empty(_aCadCli[_nI][3]),"diwibom@diwibom.com.br",_aCadCli[_nI][3]) ,Nil})
	    aAdd(aSA1Auto,{"A1_VEND"    ,"001"                  ,Nil}) //Verificar com Diogo qual Vendedor será utilizado
	    aAdd(aSA1Auto,{"A1_DTCAD"   ,STOD(_aCadCli[_nI][6]) ,Nil}) 	    
	    aAdd(aSA1Auto,{"A1_LC"      , 1                     ,Nil})
	    aAdd(aSA1Auto,{"A1_VENCLC"  ,STOD("20501231")       ,Nil})
	    aAdd(aSA1Auto,{"A1_COORDE"  ,"203"                  ,Nil}) //Verificar com Diogo qual Coordenador será utilizado
	    aAdd(aSA1Auto,{"A1_DLINCOM" ,"A DEFINIR"            ,Nil}) //Verificar com Diogo qual Coordenador será utilizado
	    aAdd(aSA1Auto,{"A1_COND"    ,"000"                  ,Nil}) //Verificar com Diogo qual Condição de Pagamento será utilizada  //000 = À VISTA
	    aAdd(aSA1Auto,{"A1_TABELA"  ,"354"                  ,Nil}) //Verificar com Diogo qual Tabela de Preço será utilizada  // 354 = ROTA
	    aAdd(aSA1Auto,{"A1_POSFREG" ,"N"                    ,Nil}) //Verificar com Diogo qual Possui Freguesia será utilizada //N = Não
	    aAdd(aSA1Auto,{"A1_EXCLUSI" ,"K"                    ,Nil}) //Verificar com Diogo qual Exclusivo  será utilizada  //K = Exclusivo
	    aAdd(aSA1Auto,{"A1_CODCANC" ,"01"                   ,Nil}) //Verificar com Diogo qual Cod.Mvt Canc será utilizada //01 = Ativo
	    aAdd(aSA1Auto,{"A1_FREQUEN" ,"5"                    ,Nil}) //Verificar com Diogo qual Frequência será utilizada  // 5 = Outros
	    aAdd(aSA1Auto,{"A1_CODCONC" ,"000000"               ,Nil}) //Verificar com Diogo qual Concorrente será utilizada  // 000000 = Kibon
	    aAdd(aSA1Auto,{"A1_PRAZO"   ,"08"                   ,Nil}) //Verificar com Diogo qual Prazo de Entrega será utilizada  // 08 = Pré Venda 168hrs
	    aAdd(aSA1Auto,{"A1_CODDIV"  ,"99"                   ,Nil}) //Verificar com Diogo qual Divisão será utilizada  // 99 = Outros
	    aAdd(aSA1Auto,{"A1_CODCAN"  ,"B3"                   ,Nil}) //Verificar com Diogo qual Canal será utilizada  // B3 = BI PEQUENO VAREJO
	    aAdd(aSA1Auto,{"A1_WTIPNEG" ,"BN"                   ,Nil}) //Verificar com Diogo qual Segmento será utilizada  // BN = BI OUTROS PV
	    aAdd(aSA1Auto,{"A1_CANAL"   ,"221"                  ,Nil}) //Verificar com Diogo qual Tipo Negocio será utilizada  // 221 = BI OUTROS
	    aAdd(aSA1Auto,{"A1_WCLASVI" ,"35"                   ,Nil}) //Verificar com Diogo qual Classe Visib será utilizada  // 35 = BI OUTROS
	    aAdd(aSA1Auto,{"A1_WLOCALI" ,"006"                  ,Nil}) //Verificar com Diogo qual Localizacao será utilizada  // 006 = Outros
	    aAdd(aSA1Auto,{"A1_DESDMS"  ,"2"                    ,Nil}) //Verificar com Diogo qual Ignora DMS será utilizada  // 2 = Não
	    aAdd(aSA1Auto,{"A1_DLATI"   ,-29.1546               ,Nil}) //Verificar com Diogo qual Latitude será utilizada
	    aAdd(aSA1Auto,{"A1_DLONG"   ,-51.1933               ,Nil}) //Verificar com Diogo qual Latitude será utilizada
	    
	    lMsErroAuto := .F.	    
	    
	    MSExecAuto({|x,y| Mata030(x,y)},aSA1Auto,3)
		//MSExecAuto({|x,y| CRMA980(x,y)},aSA1Auto,3)
		
	   
	    If lMsErroAuto  
	        //Pegando log do ExecAuto
			_aLogAuto := GetAutoGRLog()
			 
			//Percorrendo o Log e incrementando o texto (para usar o CRLF você deve usar a include "Protheus.ch")
			For _nAux := 1 To Len(_aLogAuto)
			_sLogTxt += _aLogAuto[_nAux] + CRLF
			Next
			 conout("Log ==> " + _sLogTxt)
		Else
		  conout("Cliente inserido com Sucesso! ==> "+ _sCodigo)
	    EndIf
	 Next	
              
Return 

Static Function RetProxCod()
	Local _sNextCod := ""
	
	_sQuery := "SELECT MAX(A1_COD) COD      "      + CRLF
	_sQuery += "  FROM "+RetSqlName("SA1")+" SA1"  + CRLF
	_sQuery += " WHERE "+RetSqlCond("SA1")         + CRLF
	_sQuery += "   AND A1_COD < '999980' "         + CRLF
	//MemoWrite("\Memowrite\marchi.txt", _sQuery)
	DbUseArea(.T., 'TOPCONN', TcGenQry (,, _sQuery), 'CODCLI', .F., .T.)
    If !CODCLI->(Eof())
       _sNextCod := SOMA1(CODCLI->COD)
    EndIf
    CODCLI->(dbclosearea())
    
Return _sNextCod
 	
Static Function  RetCodMun(_sCid,_sUF)
	Local _sQuery := ""
    Local _sCodMun := ""    
      
	_sQuery := " SELECT CC2_CODMUN "                           + CRLF
	_sQuery += "   FROM " + RetSqlName("CC2") + " CC2 "        + CRLF
	_sQuery += "  WHERE " + RetSqlCond("CC2")                  + CRLF
	_sQuery += "    AND RTRIM(CC2_MUN) = '" + ALLTRIM(UPPER(_sCid)) + "'"  + CRLF
	_sQuery += "    AND CC2_EST = '"+_sUF+"' "  + CRLF
	
	DbUseArea(.t.,'TOPCONN',TcGenQry(,,_sQuery), 'CODMUN',.F.,.T.)
	DbGoTop()
	
	If	!Empty(CODMUN->CC2_CODMUN)
	  _sCodMun := CODMUN->CC2_CODMUN
	Else
		_sCodMun := "05108"
	Endif 

	CODMUN->(DbCloseArea())
	
Return _sCodMun




	
 	/*	conout("A1_COD = " +_sCodigo )
 		conout("A1_LOJA = " +"01" )
 		conout("A1_NOME = " +_aCadCli[_nI][2] )
 		conout("A1_PESSOA = " + Iif(len(alltrim(_aCadCli[_nI][1]))>=14,"J","F") )
 		conout("A1_END = " +_aCadCli[_nI][7][1][2] )
 		conout("A1_BAIRRO = " +_aCadCli[_nI][7][1][5] )
 		conout("A1_EST = " + _aCadCli[_nI][7][1][7])
 		conout("A1_MUN = " + _aCadCli[_nI][7][1][6])
 		conout("A1_CEP = " + _aCadCli[_nI][7][1][8])
 		conout("A1_TIPO = " + "R" )
 		conout("A1_CGC = " + _aCadCli[_nI][1])
 		conout("A1_INSCR = " + _aCadCli[_nI][4])
 		conout("A1_NATUREZ = " + "10201")
 		conout("A1_COD_MUN = " + _sCodMun)
 		conout("A1_EMAIL = " + Iif(empty(_aCadCli[_nI][3]),"diwibom@diwibom.com.br",_aCadCli[_nI][3]))
 		conout("A1_VEND = " + "001")
 		conout("A1_DTCAD = " + _aCadCli[_nI][6])*/
 
 
  
 
    
/*  

  conout("Nome: " + _sNome)
  conout("E-mail: " + _sEmail)
  conout("CGC: " + _sCGC)
  conout("Insc. Estadual: " + _sInscEst)
  conout("Data Criação: " + _sDtCad)
  conout("Rua: " + _sRua) 
  conout("Telefone 1: " + _aTelefone[1][3])
  conout("Telefone 2: " + _aTelefone[2][3])
  
 
  */
