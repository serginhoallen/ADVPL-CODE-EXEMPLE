#include "rwmake.ch"
#INCLUDE "TOPCONN.CH"
#INCLUDE "protheus.ch"
#INCLUDE "totvs.ch"
#INCLUDE "tbiconn.CH"

/*--------------------------------------------------------------------------------------------------*
| Func:  WBPWMW04()                                                     							|
| Autor: Valmor Marchi                                              								|
| Data:  25/111/2020                                                   								|
| Desc:  Rotina de importação de clientes do WMW para a WB Congelados					            |
|																									|
| Alterações .:  /                                                            						|
*--------------------------------------------------------------------------------------------------*/

User Function WBPWMW04()
	Local _aVetor := {}
	Local _aLogAuto := {}
	Local _sLogTxt := ""
    Local _sCampo := ""
	Local _nAux := 0
	Local _sQry := ""
	Local _sProxCod := ""
	Local _lMenu := .f.
	Local _nTotal := 0
	Local _nAtual := 0
	Local _nCount := 0
	Local _sDiasEntr := ""
	Local _sPeriEnt := ""
	Local _sPeriAlt := ""
	Local _aEntregas := {}
	Local _aProspect := {}

	Private lMsErroAuto := .F.
	Private lMSHelpAuto := .T.
	Private lAutoErrNoFile := .T.
	
	_GeraLog("Iniciando importação de clientes do WMW...")
	
	If Select("SX2") <> 0
		_lMenu := .t.
	Endif
	
	If !_lMenu	
		RPCSetType(3)
		PREPARE ENVIRONMENT EMPRESA "03" FILIAL "00" MODULO "SIGATMK"
	EndIf
	
	_sQuery := "SELECT ISNULL(CDNOVOCLIENTE,'') AS CDNOVOCLIENTE          "
	_sQuery += "	 , ISNULL(NMRAZAOSOCIAL,'') AS NMRAZAOSOCIAL         "
	_sQuery += "     , ISNULL(NMFANTASIA,'')    AS NMFANTASIA        "
	_sQuery += "     , ISNULL(FLTIPOPESSOA,'')  AS FLTIPOPESSOA         "
	_sQuery += "     , ISNULL(REPLACE(DSLOGRADOUROCOMERCIAL,'AVENIDA','AV'),'')  AS LOGRADOURO "
	_sQuery += "     , ISNULL(DSNUMEROLOGRADOUROCOMERCIAL,'') AS NUMERO     "
	_sQuery += "     , ISNULL(DSBAIRROCOMERCIAL,'') AS DSBAIRROCOMERCIAL     "
	_sQuery += "     , ISNULL(DSCIDADECOMERCIAL,'') AS DSCIDADECOMERCIAL     "
	_sQuery += "     , ISNULL(CDUFCOMERCIAL,'') AS CDUFCOMERCIAL         "
	_sQuery += "     , ISNULL(NUFONE,'')  AS NUFONE               "
	_sQuery += "     , ISNULL(NUINSCRICAOESTADUAL,'') AS NUINSCRICAOESTADUAL     "
	_sQuery += "     , ISNULL(NUCNPJ,'') AS NUCNPJ                "
	_sQuery += "     , ISNULL(CDCONDICAOPAGAMENTO,'') AS CDCONDICAOPAGAMENTO   "
	_sQuery += "     , ISNULL(DSEMAIL,'') AS DSEMAIL     "
	_sQuery += "     , ISNULL(DSCEPCOMERCIAL,'') AS DSCEPCOMERCIAL         "
	_sQuery += "     , ISNULL(NUCELULAR,'')  AS NUCELULAR            "
	//_sQuery += "     --, INSCRICAO MUNICIPAL  "
	_sQuery += "     , ISNULL(FLTIPOFREQUENCIA,'') AS FLTIPOFREQUENCIA      "
	_sQuery += "     , ISNULL(CDREPRESENTANTE,'') AS CDREPRESENTANTE       "
	_sQuery += "     , ISNULL(CDSEGMENTO,'') CDSEGMENTO            "
	_sQuery += "     , ISNULL(DSDIAENTREGACLI,'DOM;SEG;TER;QUA;QUI;SEX;SAB') DSDIAENTREGACLI            "
	_sQuery += "     , ISNULL(DSPERIODOENTREGACLI,'08:00-12:00') PERIENTR    "
	_sQuery += "     , ISNULL(DSPERIODOENTREGAALTERNATIVOCLI,'13:00-18:00') PERIENTRALT    "
	_sQuery += "  FROM ERPINTNOVOCLIENTE      "
	_sQuery += "  WHERE CDCLIENTEERP IS NULL  "
	_sQuery += "    AND FLPRECADASTROERP IS NULL  "
	//_sQuery += "    AND CDNOVOCLIENTE IN ('477421909')  "
	_sQuery := ChangeQuery(_sQuery)
	DbUseArea(.T.,'TOPCONN',TcGenQry(,,_sQuery),'SQL_NOVOCLI',.F.,.F.)
	
	Count to _nTotal
	ProcRegua(_nTotal)
	
	SQL_NOVOCLI->(DbGoTop())
	While !SQL_NOVOCLI->(EOF())
	
		//Incrementa a mensagem na régua
        _nAtual++
        IncProc("Importando registro " + cValToChar(_nAtual) + " de " + cValToChar(_nTotal) + "...")
        
		_aEntregas := FormatEntr(Alltrim(SQL_NOVOCLI->DSDIAENTREGACLI),Alltrim(SQL_NOVOCLI->PERIENTR),Alltrim(SQL_NOVOCLI->PERIENTRALT))

		_sDiasEntr := _aEntregas[1]
		_sPeriEnt  := _aEntregas[2]
		_sPeriAlt  := _aEntregas[3]
		
		_sProxCod  := RetProxCod()

		_sEnd := LEFT(ALLTRIM(SQL_NOVOCLI->LOGRADOURO),34) // Limitar a quantidade de caracteres para não estourar a capacidade do campo US_END

		_aVetor:={{"US_COD"     ,_sProxCod ,Nil},; //GETSXENUM("SUS", "US_COD") ,Nil},;
				  {"US_LOJA"    ,"01" ,Nil},;
				  {"US_NOME"    ,LEFT(U_NoCharEs(ALLTRIM(SQL_NOVOCLI->NMRAZAOSOCIAL)),40) ,Nil},;
				  {"US_NREDUZ"  ,U_NoCharEs(ALLTRIM(SQL_NOVOCLI->NMFANTASIA)) ,Nil},;
				  {"US_PESSOA"  ,ALLTRIM(SQL_NOVOCLI->FLTIPOPESSOA) ,Nil},; //F OU J
				  {"US_TIPO"    ,"R",Nil},;
				  {"US_END"     ,U_NoCharEs(_sEnd)+","+U_NoCharEs(ALLTRIM(SQL_NOVOCLI->NUMERO)) ,Nil},;
				  {"US_BAIRRO"  ,U_NoCharEs(ALLTRIM(SQL_NOVOCLI->DSBAIRROCOMERCIAL)) ,Nil},;
				  {"US_MUN"     ,ALLTRIM(SQL_NOVOCLI->DSCIDADECOMERCIAL) ,Nil},;
				  {"US_EST"     ,ALLTRIM(SQL_NOVOCLI->CDUFCOMERCIAL) ,Nil},;
				  {"US_TEL"     ,Transform('0'+SQL_NOVOCLI->NUFONE,"@R 999-99999999999 ") ,Nil},;
				  {"US_INSCR"   ,ALLTRIM(SQL_NOVOCLI->NUINSCRICAOESTADUAL) ,Nil},;
				  {"US_CGC"     ,ALLTRIM(SQL_NOVOCLI->NUCNPJ) ,Nil},;
				  {"US_COND"    ,ALLTRIM(SQL_NOVOCLI->CDCONDICAOPAGAMENTO) ,Nil},;
				  {"US_EMAIL"   ,LOWER(ALLTRIM(SQL_NOVOCLI->DSEMAIL)) ,Nil},;
				  {"US_CEP"     ,ALLTRIM(SQL_NOVOCLI->DSCEPCOMERCIAL) ,Nil},;
				  {"US_CELULAR" ,ALLTRIM(SQL_NOVOCLI->NUCELULAR) ,Nil},;
				  {"US_FREQUEN" ,ALLTRIM(SQL_NOVOCLI->FLTIPOFREQUENCIA) ,Nil},;
				  {"US_VEND"    ,ALLTRIM(SQL_NOVOCLI->CDREPRESENTANTE) ,Nil},;
				  {"US_CODSEG"  ,ALLTRIM(SQL_NOVOCLI->CDSEGMENTO) ,Nil},;
				  {"US_WMWID"   ,ALLTRIM(SQL_NOVOCLI->CDNOVOCLIENTE) ,Nil},;
				  {"US_DIASENT" ,ALLTRIM(_sDiasEntr) ,Nil},;
				  {"US_PERIENT" ,ALLTRIM(_sPeriEnt) ,Nil},;
				  {"US_PERIALT" ,ALLTRIM(_sPeriAlt) ,Nil}}
				  
		lMsErroAuto := .F.
		lMSHelpAuto := .T.
		lAutoErrNoFile := .T.
	  
		Begin Transaction
			_GeraLog("Inserindo CGC => "+_aVetor[13][2])
			MSExecAuto({|x,y| TMKA260(x,y)},_aVetor,3)
		   
		    If lMsErroAuto  
		        //Pegando log do ExecAuto
				_aLogAuto := GetAutoGRLog()
				 
				//Percorrendo o Log e incrementando o texto (para usar o CRLF deve-se usar a include "Protheus.ch")
				For _nAux := 1 To Len(_aLogAuto)
					_sLogTxt += _aLogAuto[_nAux] + CRLF
					If "< -- INVALIDO" $ upper(_aLogAuto[_nAux])
						_sCampo := Alltrim(Substr(_aLogAuto[_nAux],1,At("- US",_aLogAuto[_nAux])-1))
					EndIf
				Next
				
				_GeraLog("Erro ao inserir CGC => "+_aVetor[13][2]+" Erro: "+_aLogAuto[1]+" - "+_sCampo)
				
				DisarmTransaction()
			Else
				_GeraLog("Cliente inserido com sucesso!")
				
				_sQry := " UPDATE ERPINTNOVOCLIENTE "
				_sQry += " SET FLPRECADASTROERP = 'S'
				_sQry += " WHERE CDNOVOCLIENTE = '"+SQL_NOVOCLI->CDNOVOCLIENTE+"'"

				TCSQLEXEC(_sQry)
				
				_nCount++
				
				AADD(_aProspect, {_aVetor[1][2],;  //cód. do Prospect
								  _aVetor[3][2]}) // Nome do Prospect
				
				_GeraLog("Atualizada tabela ERPINTNOVOVLIENTE...")
				
		    EndIf
	    end Transaction
	    SQL_NOVOCLI->(dbSkip())
	end
	SQL_NOVOCLI->(dbCloseArea())
	
	Processa({|| EnvMail(_aProspect)}, 'Enviando email...')
	
	_GeraLog("Fim importação de clientes do WMW.")
	If !_lMenu
		RESET ENVIRONMENT
	Else
		MsgAlert("Processo Concluído. Foram importados "+cValToChar(_nCount)+" novo(s) registro(s)")
	Endif
Return


Static Function _GeraLog(_sTexto)
    Local _nHdl    := 0
    Local _sDir    := "\logs\"+DTOS(DATE())
    Local _sArqLog := _sDir+"\impCliWMW.log"  
           
    If !ExistDir(_sDir,nil,.F.)
        MakeDir(_sDir)
    EndIf 
    
    Conout(_sTexto)
    If file(_sArqLog)         
        _nHdl = fOpen(_sArqLog, 1)     
    Else         
        _nHdl = fCreate(_sArqLog, 0)     
    Endif    
    
    fSeek(_nHdl, 0, 2)      // Encontra final do arquivo     
    fWrite(_nHdl, DTOS(Date())+" - "+Time()+" - " + _sTexto + chr (13) + chr (10))    
    fClose(_nHdl)

Return

Static Function EnvMail(_aPedImp) 
    Local _nI := 0
	Local _cDest := SuperGetMv("DW_WMWCTO") //faturamento@diwibom.com.br"//
	
	_cNomeFrom := "WB Congelados - Importação de Prospects do WMW"
	_cFrom     := SuperGetMv("DW_MEDIFRO")
	_aFiles    := {}

	If Len (_aPedImp) > 0
		oProcess := Nil
		oProcess := TWFProcess():New( "WMW", "Importação de Prospects do WMW" )
		oProcess:NewTask("WMW", "\workflow\fontes\wmwimpprospect.html") 
		oHtml := oProcess:oHTML

		oProcess:cSubject := "WB CONGELADOS - Prospects Importados do WMW"

		For _nI = 1 To Len(_aPedImp)		
		
			AAdd( (oHtml:ValByName( "p.numprosp"  )), _aPedImp[_nI][1])	
			AAdd( (oHtml:ValByName( "p.nomeprosp" )), _aPedImp[_nI][2]) 
			//AAdd( (oHtml:ValByName( "p.totalpedido"  )),_aPedImp[i][4] )
		Next
		
		oProcess:cFromName:= _cNomeFrom
		oProcess:cFromAddr:= _cFrom
		oProcess:cTo      := _cDest
		oProcess:Start()

		oProcess:Free() 

	EndIf
Return


/*--------------------------------------------------------------------------------------------------*
| Func:  FormatEntr()                                                     							|
| Autor: Valmor Marchi                                              								|
| Data:  07/01/2021                                                   								|
| Desc:  Função responsável por formatar os dados de entrega do cliente						        |
|																									|
| Alterações .:  /                                                            						|
*--------------------------------------------------------------------------------------------------*/

Static Function FormatEntr(_sDiasEntr,_sPeriEnt,_sPeriAlt)
	Local _aRet := {}
	Local _sDias := ""
	Local _nI := 0

	_aRet := SEPARA(_sDiasEntr,';',.T.) 

	For _nI = 1 to Len(_aRet)

		
		Do Case
		Case  _nI = 1 .And.  _aRet[_nI] == 'S'
			_sDias += "DOM;"
		
		Case _nI = 2 .And.  _aRet[_nI] == 'S'
			_sDias += "SEG;"

		Case _nI = 3 .And.  _aRet[_nI] == 'S'
			_sDias += "TER;"

		Case _nI = 4 .And.  _aRet[_nI] == 'S'
			_sDias += "QUA;"

		Case _nI = 5 .And.  _aRet[_nI] == 'S'
			_sDias += "QUI;"

		Case _nI = 6 .And.  _aRet[_nI] == 'S'
			_sDias += "SEX;"									
			
		Case _nI = 7 .And.  _aRet[_nI] == 'S'
			_sDias += "SAB;"		

		EndCase
		
	Next

	If RIGHT(_sDias,1) == ";"
		_sDias := LEFT(_sDias, RAT(";", _sDias) - 1) 
	Endif

	_sPeriEnt := StrTran(_sPeriEnt,";","-")
	_sPeriEnt := Stuff (_sPeriEnt, 3, 0, ":")
	_sPeriEnt := Stuff (_sPeriEnt, 9, 0, ":")

	_sPeriAlt := StrTran(_sPeriAlt,";","-")
	_sPeriAlt := Stuff (_sPeriAlt, 3, 0, ":")
	_sPeriAlt := Stuff (_sPeriAlt, 9, 0, ":")

	_aRet := {_sDias,_sPeriEnt,_sPeriAlt}
	
Return _aRet

/*--------------------------------------------------------------------------------------------------*
| Func:  RetProxCod()                                                     							|
| Autor: Valmor Marchi                                              								|
| Data:  09/01/2021                                                   								|
| Desc:  Função responsável por retornar o próximo código do prospect						        |
|																									|
| Alterações .:  /                                                            						|
*--------------------------------------------------------------------------------------------------*/

Static Function RetProxCod()
	Local _sNextCod := ""
	
	_sQuery := "SELECT ISNULL(MAX(US_COD),'000000') AS COD "    + CRLF
	_sQuery += "  FROM "+RetSqlName("SUS")+" SUS" 		 + CRLF
	_sQuery += " WHERE "+RetSqlCond("SUS")         + CRLF
	_sQuery += "   AND US_COD < '999980' "         + CRLF	
	DbUseArea(.T., 'TOPCONN', TcGenQry (,, _sQuery), 'CODPROS', .F., .T.)
    If !CODPROS->(Eof())
       _sNextCod := SOMA1(CODPROS->COD)
    EndIf
    CODPROS->(dbclosearea())

Return _sNextCod
