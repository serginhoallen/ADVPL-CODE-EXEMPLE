#include 'FileIO.ch'
#include 'protheus.ch'
#include 'parmtype.ch'

/*/{Protheus.doc} TMSMZ001
Gera arquivo para o Projeto Elementum da BASF
@author Fabio S. Assarice	
@since 30/10/2018
@version P12.1.17
@return N/A
@description - Atende o envio de eventos para BASF no projeto Elementum, para o FTP
@description UN/LOCODE
@description United Nations Economic Commission
@description https://www.unece.org/cefact/locode/service/location 
/*/

user function TMSMZ001()

	If ! Pergunte('TMSMZ001',.T.)
		Alert("Operação cancelada pelo Usuário!")
		RETURN()
	EndIf

	Processa( { || fProcess( ) } )

return()

static function fProcess()	
	Local	dDataDe		:=	StoD("")
	Local	dDataAte	:=	StoD("")
	Local	cClienteDe	:=	""
	Local	cClienteAte	:=	""
	Local	cTipoArq	:=	""
	Local	cIDRast		:=	""
	
	Private	cAliasQ		:= 	GetNextAlias()
	Private cDirArq		:=	"C:\TMSEDI\ELEMENTUM\"
	
	dDataDe		:=	MV_PAR01 //StoD("20190101") 
	dDataAte	:=	MV_PAR02 //StoD("20190131") 
	cClienteDe	:=	MV_PAR03 //"48539407" 
	cClienteAte	:=	MV_PAR04 //"48539407" 
	cTipoArq	:=	MV_PAR06 //"1" 
	cIDRast		:=	MV_PAR05 //"" 
	
	BeginSQL Alias cAliasQ
		SELECT 
			DTC_ZIDRAS AS REMESSA_NUMBER, 
			DTC_NUMNFC AS NOTA_FISCAL, 
			DA3_PLACA AS CONTAINER, 
			DTW_ATIVID AS ATIVIDADE, 
			DTW_DATREA AS DATA_EVENTO, 
			DTW_HORREA AS HORA_EVENTO, 
			DUYORI.DUY_ZUNLOC AS ORIGEM, 
			DUYDES.DUY_ZUNLOC AS DESTINO,
			DTC_ZDTELE AS PRENTR_DATA,
			DTC_ZHRELE AS PRENTR_HORA,
			SA1REM.A1_CGC AS shipfr_site_id,
			SA1REM.A1_NOME AS shipfr_site_name,
			SA1REM.A1_END AS shipfr_address,
			SA1REM.A1_MUN AS shipfr_locality_city,
			SA1REM.A1_EST AS shipfr_state_region,
			SA1REM.A1_CEP AS shipfr_postal_code,
			SYAREM.YA_SIGLA AS shipfr_country_code,
			SA1DES.A1_CGC AS shipto_site_id,
			SA1DES.A1_NOME AS shipto_site_name,
			SA1DES.A1_END AS shipto_address,
			SA1DES.A1_MUN AS shipto_locality_city,
			SA1DES.A1_EST AS shipto_state_region,
			SA1DES.A1_CEP AS shipto_postal_code,
			SYADES.YA_SIGLA AS shipto_country_code			
		FROM %TABLE:DT6% DT6
			INNER JOIN %TABLE:DTC% DTC ON DTC.%NOTDEL% AND DTC_FILDOC = DT6_FILDOC AND DTC_DOC = DT6_DOC AND DTC_SERIE = DT6_SERIE
			INNER JOIN %TABLE:DUY% DUYORI ON DUYORI.%NOTDEL% AND DUYORI.DUY_FILIAL = DT6_FILIAL AND DUYORI.DUY_GRPVEN = DT6_CDRORI
			INNER JOIN %TABLE:DUY% DUYDES ON DUYDES.%NOTDEL% AND DUYDES.DUY_FILIAL = DT6_FILIAL AND DUYDES.DUY_GRPVEN = DT6_CDRDES
			INNER JOIN %TABLE:DTA% DTA ON DTA.%NOTDEL% AND DTA_FILIAL = DT6_FILIAL AND DTA_FILDOC = DT6_FILDOC AND DTA_DOC = DT6_DOC AND DTA_SERIE = DT6_SERIE
			INNER JOIN %TABLE:DTR% DTR ON DTR.%NOTDEL% AND DTR_FILIAL = DTA_FILIAL AND DTR_FILORI = DTA_FILORI AND DTR_VIAGEM = DTA_VIAGEM
			INNER JOIN %TABLE:DA3% DA3 ON DA3.%NOTDEL% AND DA3_FILIAL = DTR_FILIAL AND DA3_COD = DTR_CODVEI
			INNER JOIN %TABLE:SA1% SA1REM ON SA1REM.%NOTDEL% AND SA1REM.A1_FILIAL = DT6_FILIAL AND SA1REM.A1_COD = DT6_CLIREM AND SA1REM.A1_LOJA = DT6_LOJREM
			INNER JOIN %TABLE:SYA% SYAREM ON SA1REM.%NOTDEL% AND SYAREM.YA_FILIAL = %xFILIAL:SYA% AND SYAREM.YA_CODGI = SA1REM.A1_PAIS
			INNER JOIN %TABLE:SA1% SA1DES ON SA1DES.%NOTDEL% AND SA1DES.A1_FILIAL = DT6_FILIAL AND SA1DES.A1_COD = DT6_CLIDES AND SA1DES.A1_LOJA = DT6_LOJDES
			INNER JOIN %TABLE:SYA% SYADES ON SYADES.%NOTDEL% AND SYADES.YA_FILIAL = %xFILIAL:SYA% AND SYADES.YA_CODGI = SA1DES.A1_PAIS
			LEFT JOIN %TABLE:DTW% DTW ON DTW.%NOTDEL% AND DTW_FILIAL = DTR_FILIAL AND DTW_FILORI = DTR_FILORI AND DTW_VIAGEM = DTR_VIAGEM
		WHERE
			//DT6.%NOTDEL%
			//AND DTC_ZIDRAS <> ''
			//AND ( DTW_DATREA >= %EXP:DtoS(dDataDe)% AND DTW_DATREA <= %EXP:DtoS(dDataAte)% )
			//AND ( DT6_CLIDEV >= %EXP:cClienteDe% AND DT6_CLIDEV <= %EXP:cClienteAte% )
			//AND ( DTW_ATIVID = '049' OR ( DTW_ATIVID = '050' AND DTC_ZDTELE <> '' ) )	
			
			DT6.D_E_L_E_T_ = ' '
			AND DTC_ZIDRAS <> ''
			AND ( DT6_CLIDEV >= %EXP:cClienteDe% AND DT6_CLIDEV <= %EXP:cClienteAte% )
			AND ((( DTW_DATREA >= %EXP:DtoS(dDataDe)% AND DTW_DATREA <= %EXP:DtoS(dDataAte)% ) AND ( DTW_ATIVID = '049'))
			 		OR ( DTW_ATIVID = '050' AND DTC_ZDTELE <> '' AND DTW_VIAGEM IN (  
			 																	SELECT DISTINCT
																							DTW_VIAGEM
																				FROM 
																							DT6000 as DT6
																							INNER JOIN DTC000 as DTC ON (DTC.D_E_L_E_T_ = ' ' AND DTC_FILDOC = DT6_FILDOC AND DTC_DOC = DT6_DOC AND DTC_SERIE = DT6_SERIE)
																							INNER JOIN DUY000 as DUYORI ON (DUYORI.D_E_L_E_T_ = ' ' AND DUYORI.DUY_FILIAL = DT6_FILIAL AND DUYORI.DUY_GRPVEN = DT6_CDRORI)
																							INNER JOIN DUY000 as DUYDES ON (DUYDES.D_E_L_E_T_ = ' ' AND DUYDES.DUY_FILIAL = DT6_FILIAL AND DUYDES.DUY_GRPVEN = DT6_CDRDES)
																							INNER JOIN DTA000 as DTA ON (DTA.D_E_L_E_T_ = ' ' AND DTA_FILIAL = DT6_FILIAL AND DTA_FILDOC = DT6_FILDOC AND DTA_DOC = DT6_DOC AND DTA_SERIE = DT6_SERIE)
																							INNER JOIN DTR000 as DTR ON (DTR.D_E_L_E_T_ = ' ' AND DTR_FILIAL = DTA_FILIAL AND DTR_FILORI = DTA_FILORI AND DTR_VIAGEM = DTA_VIAGEM)
																							INNER JOIN DA3000 as DA3 ON (DA3.D_E_L_E_T_ = ' ' AND DA3_FILIAL = DTR_FILIAL AND DA3_COD = DTR_CODVEI)
																							INNER JOIN SA1000 as SA1REM ON (SA1REM.D_E_L_E_T_ = ' ' AND SA1REM.A1_FILIAL = DT6_FILIAL AND SA1REM.A1_COD = DT6_CLIREM AND SA1REM.A1_LOJA = DT6_LOJREM)
																							INNER JOIN SYA000 as SYAREM ON (SA1REM.D_E_L_E_T_ = ' ' AND SYAREM.YA_CODGI = SA1REM.A1_PAIS)
																							INNER JOIN SA1000 as SA1DES ON (SA1DES.D_E_L_E_T_ = ' ' AND SA1DES.A1_FILIAL = DT6_FILIAL AND SA1DES.A1_COD = DT6_CLIDES AND SA1DES.A1_LOJA = DT6_LOJDES)
																							INNER JOIN SYA000 as SYADES ON (SYADES.D_E_L_E_T_ = ' ' AND SYADES.YA_CODGI = SA1DES.A1_PAIS)
																							LEFT JOIN DTW000 as DTW ON (DTW.D_E_L_E_T_ = ' ' AND DTW_FILIAL = DTR_FILIAL AND DTW_FILORI = DTR_FILORI AND DTW_VIAGEM = DTR_VIAGEM)
																						WHERE
																							DT6.D_E_L_E_T_ = ' '
																							AND DTC_ZIDRAS <> ''
																							AND  DT6_CLIDEV >= %EXP:cClienteDe% AND DT6_CLIDEV <= %EXP:cClienteAte% 
																							AND  DTW_DATREA >= %EXP:DtoS(dDataDe)% AND DTW_DATREA <= %EXP:DtoS(dDataAte)%  AND  DTW_ATIVID = '049'
				)))	

		UNION ALL
		
		SELECT  
			DTC_ZIDRAS AS REMESSA_NUMBER, 
			DTC_NUMNFC AS NOTA_FISCAL, 
			DA3_PLACA AS CONTAINER, 
			DUA_CODOCO AS ATIVIDADE, 
			DUA_DATOCO AS DATA_EVENTO, 
			DUA_HOROCO AS HORA_EVENTO, 
			DUYORI.DUY_ZUNLOC AS ORIGEM, 
			DUYDES.DUY_ZUNLOC AS DESTINO,
			DTC_ZDTELE AS PRENTR_DATA,
			DTC_ZHRELE AS PRENTR_HORA,
			SA1REM.A1_CGC AS shipfr_site_id,
			SA1REM.A1_NOME AS shipfr_site_name,
			SA1REM.A1_END AS shipfr_address,
			SA1REM.A1_MUN AS shipfr_locality_city,
			SA1REM.A1_EST AS shipfr_state_region,
			SA1REM.A1_CEP AS shipfr_postal_code,
			SYAREM.YA_SIGLA AS shipfr_country_code,
			SA1DES.A1_CGC AS shipto_site_id,
			SA1DES.A1_NOME AS shipto_site_name,
			SA1DES.A1_END AS shipto_address,
			SA1DES.A1_MUN AS shipto_locality_city,
			SA1DES.A1_EST AS shipto_state_region,
			SA1DES.A1_CEP AS shipto_postal_code,
			SYADES.YA_SIGLA AS shipto_country_code			
		FROM %TABLE:DUA% DUA
			INNER JOIN %TABLE:DTC% DTC ON DTC.%NOTDEL% AND DTC_FILDOC = DUA_FILDOC AND DTC_DOC = DUA_DOC AND DTC_SERIE = DUA_SERIE
			INNER JOIN %TABLE:DUY% DUYORI ON DUYORI.%NOTDEL% AND DUYORI.DUY_FILIAL = DTC_FILIAL AND DUYORI.DUY_GRPVEN = DTC_CDRORI
			INNER JOIN %TABLE:DUY% DUYDES ON DUYDES.%NOTDEL% AND DUYDES.DUY_FILIAL = DTC_FILIAL AND DUYDES.DUY_GRPVEN = DTC_CDRDES
			INNER JOIN %TABLE:DTA% DTA ON DTA.%NOTDEL% AND DTA_FILIAL = DTC_FILIAL AND DTA_FILDOC = DTC_FILDOC AND DTA_DOC = DTC_DOC AND DTA_SERIE = DTC_SERIE
			INNER JOIN %TABLE:DTR% DTR ON DTR.%NOTDEL% AND DTR_FILIAL = DTA_FILIAL AND DTR_FILORI = DTA_FILORI AND DTR_VIAGEM = DTA_VIAGEM
			INNER JOIN %TABLE:DA3% DA3 ON DA3.%NOTDEL% AND DA3_FILIAL = DTR_FILIAL AND DA3_COD = DTR_CODVEI
			INNER JOIN %TABLE:SA1% SA1REM ON SA1REM.%NOTDEL% AND SA1REM.A1_FILIAL = DTC_FILIAL AND SA1REM.A1_COD = DTC_CLIREM AND SA1REM.A1_LOJA = DTC_LOJREM
			INNER JOIN %TABLE:SYA% SYAREM ON SA1REM.%NOTDEL% AND SYAREM.YA_FILIAL = %xFILIAL:SYA% AND SYAREM.YA_CODGI = SA1REM.A1_PAIS
			INNER JOIN %TABLE:SA1% SA1DES ON SA1DES.%NOTDEL% AND SA1DES.A1_FILIAL = DTC_FILIAL AND SA1DES.A1_COD = DTC_CLIDES AND SA1DES.A1_LOJA = DTC_LOJDES
			INNER JOIN %TABLE:SYA% SYADES ON SYADES.%NOTDEL% AND SYADES.YA_FILIAL = %xFILIAL:SYA% AND SYADES.YA_CODGI = SA1DES.A1_PAIS
		WHERE
			DUA.%NOTDEL%
			AND DTC_ZIDRAS <> ''
			AND ( DUA_DATOCO >= %EXP:DtoS(dDataDe)% AND DUA_DATOCO <= %EXP:DtoS(dDataAte)% )
			AND DUA_DOC <> ''
			AND DUA_CODOCO = '01'			
	EndSQL
	
			//DTC_DTENTR AS PRENTR_DATA, LINHAS SUBSTITUIDAS POR CAMPOS PERSONALIZADOS
			//DTC_HORENT AS PRENTR_HORA, VIDE QUERY ACIMA
			//AND ( DTW_ATIVID = '049' OR ( DTW_ATIVID = '050' AND DTC_DTENTR <> '' ) )	
	
	While !(cAliasQ)->(EOF())
		IncProc('Processando eventos do dia: ' + DtoC(StoD((cAliasQ)->DATA_EVENTO)) )
		fDirect()	
		(cAliasQ)->(dbSkip())
	EndDo
	
	(cAliasQ)->(dbCloseArea())

	Aviso("Export Basf Elementum","Arquivos gerados na pasta: " + cDirArq,{'Ok'})
return

//DIRECT Moves – Modelo Envio EVENTOS
static function fDirect()
	Local	cFilename	:=	cDirArq + "BASF_Getel_Direct_" + DtoS(Date()) + "_" + STRTRAN(TIME(),":","") +".XML"
	Local	cXml		:= 	""	
	Local 	nHandle    	:= 	0
	
	If !( nHandle := FCreate( cFilename, FC_NORMAL ) ) != -1
	    MsgAlert("Não foi possivel criar o arquivo [" + cFileName + "]. Por favor, verifique se existe espaço em disco ou você possui pemissão de escrita.", "Erro de criação de arquivo")
	    Return Nil
	EndIf
	
	cXml += "<root>"
	cXml += "	<CarrieName>Getel</CarrieName>"
	cXml += "	<Customer>BASF</Customer>"
	cXml += "	<StatusHeader>"
	cXml += "		<ShipFrom>"
	cXml += "			<shipfrom_site_id></shipfrom_site_id>"
	cXml += "			<shipfrom_site_name>" + AllTrim((cAliasQ)->shipfr_site_name) + "</shipfrom_site_name>"
	cXml += "			<shipfrom_address>" + AllTrim((cAliasQ)->shipfr_address) + "</shipfrom_address>"
	cXml += "			<shipfrom_state_region>" + AllTrim((cAliasQ)->shipfr_state_region) + "</shipfrom_state_region>"
	cXml += "			<shipfrom_postal_code>" + AllTrim((cAliasQ)->shipfr_postal_code) + "</shipfrom_postal_code>"
	cXml += "			<shipfrom_country_code>" + AllTrim((cAliasQ)->shipfr_country_code) + "</shipfrom_country_code>"
	cXml += "		</ShipFrom>"
	cXml += "		<ShipTo>"
	cXml += "			<shipto_site_id></shipto_site_id>"
	cXml += "			<shipto_site_name>" + AllTrim((cAliasQ)->shipto_site_name) + "</shipto_site_name>"
	cXml += "			<shipto_address>" + AllTrim((cAliasQ)->shipto_address) + "</shipto_address>"
	cXml += "			<shipto_locality_city>" + AllTrim((cAliasQ)->shipto_locality_city) + "</shipto_locality_city>"
	cXml += "			<shipto_state_region>" + AllTrim((cAliasQ)->shipto_state_region) + "</shipto_state_region>"
	cXml += "			<shipto_postal_code>" + AllTrim((cAliasQ)->shipto_postal_code) + "</shipto_postal_code>"
	cXml += "			<shipto_country_code>" + AllTrim((cAliasQ)->shipto_country_code) + "</shipto_country_code>"
	cXml += "		</ShipTo>"
	//cXml += "	<Shipment>"
	cXml += "		<RemessaNumber>" + AllTrim((cAliasQ)->REMESSA_NUMBER) + "</RemessaNumber>"
	//cXml += "		<Shipment Number>4114567900</ShipmentNumber>"
	cXml += "		<NotaFiscal>" + (cAliasQ)->NOTA_FISCAL + "</NotaFiscal>"
	cXml += "		<ContainerNumber>" + AllTrim((cAliasQ)->CONTAINER) + "</ContainerNumber>"
	//cXml += "	</Shipment>"		
	cXml += "</StatusHeader>" 
	
/*
Events / StatusDetail
AF- Picked up at Origin – Data/hora da coleta do material;
X5 - Arrived at Final Location – Data/hora de chegada no cliente final (data Entrega);
X2 - ETA to Final Location – Data/hora da previsão de chegada no cliente final;
*/
	cXml += "	<StatusDetail>"
	If AllTrim((cAliasQ)->ATIVIDADE) == "049"
		cXml += "		<EventCode>AF</EventCode>"
		cXml += "		<Unlocode>" + AllTrim((cAliasQ)->ORIGEM) + "</Unlocode>"
		cXml += "		<Date>" + SubStr((cAliasQ)->DATA_EVENTO,1,4) + "-" + SubStr((cAliasQ)->DATA_EVENTO,5,2) + "-" + SubStr((cAliasQ)->DATA_EVENTO,7,2) + "</Date>"
		cXml += "		<Time>" + LEFT((cAliasQ)->HORA_EVENTO,2) + ":" + RIGHT((cAliasQ)->HORA_EVENTO,2) + ":00</Time>"
	ElseIf AllTrim((cAliasQ)->ATIVIDADE) == "050" .AND. ! Empty((cAliasQ)->PRENTR_DATA)
		cXml += "		<EventCode>X2</EventCode>"
		cXml += "		<Unlocode>" + AllTrim((cAliasQ)->ORIGEM) + "</Unlocode>"
		cXml += "		<Date>" + SubStr((cAliasQ)->PRENTR_DATA,1,4) + "-" + SubStr((cAliasQ)->PRENTR_DATA,5,2) + "-" + SubStr((cAliasQ)->PRENTR_DATA,7,2) + "</Date>"
		cXml += "		<Time>" + LEFT((cAliasQ)->PRENTR_HORA,2) + ":" + RIGHT((cAliasQ)->PRENTR_HORA,2) + ":00</Time>"		
	ElseIf AllTrim((cAliasQ)->ATIVIDADE) == "01"
		cXml += "		<EventCode>X5</EventCode>"
		cXml += "		<Unlocode>" + AllTrim((cAliasQ)->DESTINO) + "</Unlocode>"
		cXml += "		<Date>" + SubStr((cAliasQ)->DATA_EVENTO,1,4) + "-" + SubStr((cAliasQ)->DATA_EVENTO,5,2) + "-" + SubStr((cAliasQ)->DATA_EVENTO,7,2) + "</Date>"
		cXml += "		<Time>" + LEFT((cAliasQ)->HORA_EVENTO,2) + ":" + RIGHT((cAliasQ)->HORA_EVENTO,2) + ":00</Time>"		
	EndIf
	
	cXml += "		<Mode>ROAD</Mode>"
	cXml += "	</StatusDetail>"
	cXml += "</root>"
	
	cXml := Replace(cXml, '	','')
	
	FWrite(nHandle, cXml)
	
	fClose(nHandle)
	
	//manter o sleep para que a geração do nome do arquivo não seja sobreposta 
	Sleep( 1000 )
return


