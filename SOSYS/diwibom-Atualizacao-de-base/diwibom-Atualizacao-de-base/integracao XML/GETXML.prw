#INCLUDE "PROTHEUS.CH"
#INCLUDE "TOPCONN.CH"
#INCLUDE "FILEIO.CH"
#INCLUDE "RWMAKE.CH"
#INCLUDE "TBICONN.CH"


/*бббббббббббббббббббббббббббббббббббббббббббббббббббббббббб*/
/*б FUNгцO PARA PEGAR OS XML   							   б*/
/*бббббббббббббббббббббббббббббббббббббббббббббббббббббббббб*/
User Function GETXML( sJson )
	
	LOCAL  	CompToken	:=   ALLTRIM( GETMV( "DW_CMPTOKE" ) ) //COMPANY TOKEN
	LOCAL 	AppToken	:= 	 ALLTRIM( GETMV( "DW_APPTOKE" ) ) //APLICATION TOKEN
	LOCAL 	sHost		:=   "http://172.16.1.249:8181"  	  //ENDEREгO
	LOCAL   	sMsg  	:= ""
	LOCAL    oRetorno
	PRIVATE   aHeader  	:=  {}
	PRIVATE  _RetHTTP	:= ""
	
	if IsBlind()
		RpcSetType( 3 )
		RPCSetEnv("01","00",,,"COM",,)
	Endif
	
	//бббббббббббббббббббббббббббб
	//б MONTA CABEгALHO DO GET  б
	//бббббббббббббббббббббббббббб
	AADD(aHeader,"CompanyToken:" + CompToken )
	AADD(aHeader,"ApplicationToken:" + AppToken )
	AADD(aHeader,"Content-Type:application/json" )
	AADD(aHeader,"Cache-Control:no-cache")
	
	//бббббббббббббббббббббббббббббббббббббббббб
	//б INICIALIZANDO A CLASSE REST      б
	//бббббббббббббббббббббббббббббббббббббббббб
	oRClient  :=  FWRest():New( sHost )
	
	//бббббббббббббббббббббббббббббббббббббббббб
	//б SETA O CAMINHO DO GET        б
	//бббббббббббббббббббббббббббббббббббббббббб
	//oRClient:setPath("/Flex/")
	oRClient:setPath("/wsdwt/")
	
	//бббббббббббббббббббббббббббббббббббббббббб
	//б REALIZA O GET           б
	//бббббббббббббббббббббббббббббббббббббббббб

	IF oRClient:Get(aHeader)
		//бббббббббббббббббббббббббббббббббббббббббб
		//б SECESSO            б
		//бббббббббббббббббббббббббббббббббббббббббб
		_RetHTTP := oRClient:GetResult()
		//_RetHTTP := SubStr(_RetHTTP, 10)
		
		//conout(_RetHTTP)
		If FWJsonDeserialize(_RetHTTP,@oRetorno)
		ELSE
			MsgAlert("NЦo foi possМvel ler os arquivos", "Aviso do sistema!")
			Return
		ENDIF
	ELSE
		//бббббббббббббббббббббббббббббббббббббббббб
		//б ERROR            					   б
		//бббббббббббббббббббббббббббббббббббббббббб
		_RetHTTP := oRClient:GetLastError()
		conout(_RetHTTP)
		//sMsg  := "["+ DTOS(  DATE() )+" - "+TIME()+"] FALHA AO BUSCAR AS TABELAS DE PREгO NO MEUS PEDIDOS "
		//ErrorLog( sMsg , "TABELA_PRECO" )
		conout("Erro")
	ENDIF
	
	
	//бббббббббббббббббббббббббббббббббббббббб
	//б INSERE CABEгALHO DA NOTA NO BANCO    б
	//бббббббббббббббббббббббббббббббббббббббб
	DBSELECTAREA("ZS1")
	
	IF oRetorno != Nil
		
		IF Len(oRetorno) > 0
			FOR i := 1 TO LEN(oRetorno)
				
				IF RECLOCK("ZS1", .T.)
					
					ZS1->ZS1_FILIAL := ALLTRIM( oRetorno[i]:CAB_FILIAL )
					ZS1->ZS1_ARQXML := ALLTRIM( OemToAnsi(oRetorno[i]:CAB_ARQXML) )
					//ZS1->ZS1_XML	:= ALLTRIM( oRetorno[i]:CAB_XML )
					ZS1->ZS1_TPDOC  := ALLTRIM( oRetorno[i]:CAB_TPDOC )
					ZS1->ZS1_CHNFE  := ALLTRIM( oRetorno[i]:CAB_CHNFE )
					ZS1->ZS1_DOC    := ALLTRIM( oRetorno[i]:CAB_DOC )
					ZS1->ZS1_SERIE  := ALLTRIM( oRetorno[i]:CAB_SERIE )
					ZS1->ZS1_VERSAO := ALLTRIM( oRetorno[i]:CAB_VERSAO )
					ZS1->ZS1_EMISS  := 	  STOD( oRetorno[i]:CAB_EMISS )
					ZS1->ZS1_TIPO   := ALLTRIM( oRetorno[i]:CAB_TIPO )
					ZS1->ZS1_DIGVAL := ALLTRIM( oRetorno[i]:CAB_DIGVAL )
					ZS1->ZS1_FINDOC := ALLTRIM( oRetorno[i]:CAB_FINDOC )
					ZS1->ZS1_UFEMIT := ALLTRIM( oRetorno[i]:CAB_UFEMIT )
					ZS1->ZS1_CNPJE  := ALLTRIM( oRetorno[i]:CAB_CNPJE )
					ZS1->ZS1_NMEMIT := ALLTRIM( oRetorno[i]:CAB_NMEMIT )
					ZS1->ZS1_IEEMIT := ALLTRIM( oRetorno[i]:CAB_IEEMIT )
					ZS1->ZS1_CNPJD  := ALLTRIM( oRetorno[i]:CAB_CNPJD )
					ZS1->ZS1_NMDEST := ALLTRIM( oRetorno[i]:CAB_NMDEST )
					ZS1->ZS1_CFOP   := ALLTRIM( oRetorno[i]:CAB_CFOP )
					ZS1->ZS1_EMICTE := ALLTRIM( oRetorno[i]:CAB_EMICTE )
					ZS1->ZS1_NMECTE := ALLTRIM( oRetorno[i]:CAB_NMECTE )
					ZS1->ZS1_REMCTE := ALLTRIM( oRetorno[i]:CAB_REMCTE )
					ZS1->ZS1_NMRCTE := ALLTRIM( oRetorno[i]:CAB_NMRCTE )
					ZS1->ZS1_DESCTE := ALLTRIM( oRetorno[i]:CAB_DESCTE )
					ZS1->ZS1_NMDCTE := ALLTRIM( oRetorno[i]:CAB_NMDCTE )
					ZS1->ZS1_VLICMS := 	   VAL( oRetorno[i]:CAB_VALICMS )
					ZS1->ZS1_BCCTE  := 	   VAL( oRetorno[i]:CAB_BCCTE )
					ZS1->ZS1_ALQCTE := 	   VAL( oRetorno[i]:CAB_ALQCTE )
					ZS1->ZS1_VTCTE  := ALLTRIM( oRetorno[i]:CAB_VTCTE )
					ZS1->ZS1_VTRCTE := ALLTRIM( oRetorno[i]:CAB_VTRCTE )
					ZS1->ZS1_TPIMP  := ALLTRIM( oRetorno[i]:CAB_TPIMP )
					ZS1->ZS1_STATUS := ALLTRIM( oRetorno[i]:CAB_STATUS )
					ZS1->ZS1_TNFOR  := ALLTRIM( oRetorno[i]:CAB_TNFOR )
					ZS1->ZS1_TIPOS  := ALLTRIM( oRetorno[i]:CAB_TIPOS )
					ZS1->ZS1_CHNFOR := ALLTRIM( oRetorno[i]:CAB_CHNFOR )
					ZS1->ZS1_NFORIG := ALLTRIM( oRetorno[i]:CAB_NFORIG )
					ZS1->ZS1_SEORIG := ALLTRIM( oRetorno[i]:CAB_SEORIG )
					ZS1->ZS1_EMORIG := 	  STOD( oRetorno[i]:CAB_EMORIG )
					ZS1->ZS1_VLORIG := 	   VAL( oRetorno[i]:CAB_VLORIG )
					//CAMPOS NцO UTILIZADOS
					//oRetorno[i]:CAB_ID
					//oRetorno[i]:CAB_EMPCOD
					//oRetorno[i]:U_C
					//oRetorno[i]:U_U
					//oRetorno[i]:DT_C
					//oRetorno[i]:HR_C
					//oRetorno[i]:DT_U
					//oRetorno[i]:HR_U
					//oRetorno[i]:EMPRESA_NOME
					//oRetorno[i]:EMPRESA_CPTOKEN
					//oRetorno[i]:EMPRESA_APPTOKEN
					
					
					//ббббббббббббббббббббббббббббббббббб
					//б INSERE ITENS DA NOTA NO BANCO   б
					//ббббббббббббббббббббббббббббббббббб
					DBSELECTAREA("ZS2")
					
					FOR x := 1 TO LEN(oRetorno[i]:ITENS)
						
						IF RECLOCK("ZS2", .T.)
							
							ZS2->ZS2_FILIAL := ALLTRIM( oRetorno[i]:ITENS[x]:ITEM_FILIAL )
							ZS2->ZS2_CODDOC := ALLTRIM( oRetorno[i]:ITENS[x]:ITEM_CODDOC )
							ZS2->ZS2_CODFOR	:= ALLTRIM( oRetorno[i]:ITENS[x]:ITEM_CODFOR )
							ZS2->ZS2_SERIE  := ALLTRIM( oRetorno[i]:ITENS[x]:ITEM_SERIE )
							ZS2->ZS2_ITEM   := ALLTRIM( oRetorno[i]:ITENS[x]:ITEM_ITEM )
							ZS2->ZS2_CODPRO := ALLTRIM( oRetorno[i]:ITENS[x]:ITEM_CODPROD )
							ZS2->ZS2_NMPROD := ALLTRIM( oRetorno[i]:ITENS[x]:ITEM_NMPROD )
							ZS2->ZS2_NCM    := ALLTRIM( oRetorno[i]:ITENS[x]:ITEM_NCM )
							ZS2->ZS2_CFOP   := ALLTRIM( oRetorno[i]:ITENS[x]:ITEM_CFOP )
							ZS2->ZS2_UC     := ALLTRIM( oRetorno[i]:ITENS[x]:ITEM_UC )
							ZS2->ZS2_QTDCOM := ALLTRIM( oRetorno[i]:ITENS[x]:ITEM_QTDCOM )
							ZS2->ZS2_VLUNCO := 			oRetorno[i]:ITENS[x]:ITEM_VLUNCO
							ZS2->ZS2_VLTBRU := 			oRetorno[i]:ITENS[x]:ITEM_VLTBRU
							ZS2->ZS2_UNTRIB := ALLTRIM( oRetorno[i]:ITENS[x]:ITEM_UNTRIB )
							ZS2->ZS2_QTDTRI := ALLTRIM( oRetorno[i]:ITENS[x]:ITEM_QTDTRIB )
							ZS2->ZS2_VLTRIB := 			oRetorno[i]:ITENS[x]:ITEM_VLTRIB
							ZS2->ZS2_VALFRE := 			oRetorno[i]:ITENS[x]:ITEM_VALFRE
							ZS2->ZS2_VALSEG := 			oRetorno[i]:ITENS[x]:ITEM_VALSEG
							ZS2->ZS2_VALDES := 			oRetorno[i]:ITENS[x]:ITEM_VALDES
							//ZS2->ZS2_VLDESP := 			oRetorno[i]:ITENS[x]:ITEM_
							ZS2->ZS2_INDTOT := ALLTRIM( oRetorno[i]:ITENS[x]:ITEM_INDTOT )
							
							
							//Acrescentar xPed e xItemPed
							
							
							//CAMPOS NцO UTILIZADOS
							//oRetorno[i]:ITENS[x]:ITEM_ID
							//oRetorno[i]:ITENS[x]:U_C
							//oRetorno[i]:ITENS[x]:U_U
							//oRetorno[i]:ITENS[x]:DT_C
							//oRetorno[i]:ITENS[x]:HR_C
							//oRetorno[i]:ITENS[x]:DT_U
							//oRetorno[i]:ITENS[x]:HR_U
							
							MSUNLOCK()
							DBSKIP()
						ENDIF
					NEXT
					
					MSUNLOCK()
					DBSKIP()
				ENDIF
			NEXT
		EndIf
	ELSE
		Conout("Retorno nulo")
	ENDIF
	
	//if Blind()
		RpcClearEnv()
	
	//Endif
RETURN .T.




//бббббббббббббббббббббббббббббббббббб
//б FUNCAO QUE GRAVA UM LOG DE ERRO  б
//бббббббббббббббббббббббббббббббббббб
/*STATIC FUNCTION ErrorLog( _sTexto , _Entidade )

local _nHdl    := 0
local _sArqLog := "\\192.168.1.24\d\Totvs\ERP\Protheus11\Protheus_Data\INTEGRACAO\LOGS\" +_Entidade+".LOG"

If file (_sArqLog)
	_nHdl = fOpen(_sArqLog, 1)
Else
	_nHdl = fCreate(_sArqLog, 0)
Endif

fSeek(_nHdl, 0, 2)      // Encontra final do arquivo
fWrite(_nHdl, _sTexto + chr (13) + chr (10))
fClose(_nHdl)
ReturN   */

