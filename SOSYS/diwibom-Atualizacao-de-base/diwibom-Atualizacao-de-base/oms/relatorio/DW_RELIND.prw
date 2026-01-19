#include "protheus.ch"
#include "report.ch"
#include "rwmake.ch"

// -------------------- FUNCAO PRINCIPAL
User Function DW_RELIND()

cPerg   := "DW_RELIND"
_ValidPerg()
Pergunte(cPerg,.F.)

oReport := ReportDef()
oReport:PrintDialog()

Return

// -------------------- FUNCAO INTERNA
Static Function ReportDef()

Local oReport
Local oSection
Local oBreak
Local cTitulo:='Relatório de Indenização'

oReport := TReport():New("DW_RELIND",cTitulo,cPerg,{|oReport| PrintReport(oReport)},"Este relatório trará informações de indenizações")
oReport:SetTotalInLine(.F.)
//oReport:SetPortrait()
oReport:SetLandscape()
oReport:ShowHeader()

oSection := TRSection():New(oReport,"INDENIZACOES",{""},,,,,,,.T.,,)
oSection:SetTotalInLine(.F.)

TRCell():New(oSection,"INDENIZACAO",,"Inde.",								 												 	 ,10,, {|| aInd[a,1]},"LEFT",.T.,,,,,,,.F.)
TRCell():New(oSection,"CLIENTE",    ,"Cli.",								 													 ,10,, {|| _cCodCli},"LEFT",.T.,,,,,,,.F.)
TRCell():New(oSection,"IND01",		,"01 Aguard. "+ chr(13) + chr(10)+ "Impressao",  											 ,20,, {|| aInd[a,2]},"LEFT",.T.,,,,,,,.F.)
TRCell():New(oSection,"IND02",		,"02 Recolhe "+ chr(13) + chr(10)+ "/Confere",  											 ,20,, {|| aInd[a,3]},"LEFT",.T.,,,,,,,.F.)
//TRCell():New(oSection,"IND03",		,"03 Confer. "+ chr(13) + chr(10)+ "Logistica",  											 ,20,, {|| aInd[a,4]},"LEFT",.T.,,,,,,,.F.)
TRCell():New(oSection,"IND04",		,"04 Liber.  "+ chr(13) + chr(10)+ "Setor"			+ chr(13) + chr(10)+ "Fiscal",  		 ,20,, {|| aInd[a,5]},"LEFT",.T.,,,,,,,.F.)
TRCell():New(oSection,"IND05",		,"05 Aguard. "+ chr(13) + chr(10)+ "Laudo",  												 ,20,, {|| aInd[a,6]},"LEFT",.T.,,,,,,,.F.)
TRCell():New(oSection,"IND06",		,"06 Aguard. "+ chr(13) + chr(10)+ "Carta" 			+ chr(13) + chr(10)+ "Correcao",  	 	 ,20,, {|| aInd[a,7]},"LEFT",.T.,,,,,,,.F.)
TRCell():New(oSection,"IND07",		,"07 Liber.  "+ chr(13) + chr(10)+ "Analista" 		+ chr(13) + chr(10)+ "de Vendas",  	 	 ,20,, {|| aInd[a,8]},"LEFT",.T.,,,,,,,.F.)
TRCell():New(oSection,"IND08",		,"08 Liber.  "+ chr(13) + chr(10)+ "Coordenador",  											 ,20,, {|| aInd[a,9]},"LEFT",.T.,,,,,,,.F.)
TRCell():New(oSection,"IND09",		,"09 Liber.  "+ chr(13) + chr(10)+ "Gerente" 		+ chr(13) + chr(10)+ "Comercial",  	 	 ,20,, {|| aInd[a,10]},"LEFT",.T.,,,,,,,.F.)
TRCell():New(oSection,"IND10",		,"10 Liber.  "+ chr(13) + chr(10)+ "Gerente " 		+ chr(13) + chr(10)+ "Geral",  		 	 ,20,, {|| aInd[a,11]},"LEFT",.T.,,,,,,,.F.)
TRCell():New(oSection,"IND11",		,"11 Liber.  "+ chr(13) + chr(10)+ "Pagamento",  			 								 ,20,, {|| aInd[a,12]},"LEFT",.T.,,,,,,,.F.)
TRCell():New(oSection,"IND12",		,"12 Pgto.   "+ chr(13) + chr(10)+ "Total",  					 							 ,20,, {|| aInd[a,13]},"LEFT",.T.,,,,,,,.F.)
TRCell():New(oSection,"IND13",		,"13 Não Aut."+ chr(13) + chr(10)+ "Gerente" 	  + chr(13) + chr(10)+ "Comercial",		 	 ,25,, {|| aInd[a,14]},"LEFT",.T.,,,,,,,.F.)
TRCell():New(oSection,"IND14",		,"14 Não Aut."+ chr(13) + chr(10)+ "Gerente"      + chr(13) + chr(10)+  "Geral",  		     ,25,, {|| aInd[a,15]},"LEFT",.T.,,,,,,,.F.)
TRCell():New(oSection,"IND15",		,"15 Indeniz."+ chr(13) + chr(10)+ "Cancelada"    + chr(13) + chr(10)+ "(Indevida)",	     ,20,, {|| aInd[a,16]},"LEFT",.T.,,,,,,,.F.)
TRCell():New(oSection,"IND90",		,"90 Baixa"+ chr(13) + chr(10)+ "Por" 	  + chr(13) + chr(10)+ "Inatividade",		 	 ,20,, {|| aInd[a,17]},"LEFT",.T.,,,,,,,.F.)
Return oReport

// -------------------- FUNCAO INTERNA
Static Function PrintReport(oReport)

Local aInd	:={}
oSection  	:= oReport:Section(1)
 
//CONSULTA DE INDENIZAÇÕES
//cQuery := " SELECT ZZK_CODIGO, MAX(ZZK_STATUS) ZZK_STATUS, ZZK_HORA, ZZK_DATA, ZZK_NOMUSR "
cQuery := " SELECT ZZK_CODIGO,  ZZK_STATUS, ZZK_HORA, ZZK_DATA, ZZK_NOMUSR "
cQuery += " FROM " + RetSqlName("ZZK") +" ZZK , " + RetSqlName("SZB") +" SZB "
cQuery += " WHERE ZZK.D_E_L_E_T_ = '' and SZB.D_E_L_E_T_ = ''"
cQuery += " AND ZZK.ZZK_FILIAL='"+ xFilial("ZZK") + "' "
cQuery += " AND SZB.ZB_FILIAL='"+ xFilial("SZB") + "' "
cQuery += " AND ZZK_DATA BETWEEN '"+DTOS(MV_PAR01)+"' AND '"+DTOS(MV_PAR02)+"' " 
cQuery += " AND ZZK_CODIGO BETWEEN '"+MV_PAR03+"' AND '"+MV_PAR04+"' "
cQuery += " AND ZB_CODIGO = ZZK_CODIGO "
//20181010
//cQuery += " AND ZB_SITUA <> '15'  " //20160114 - desconsidera indenizações canceladas
cQuery += " AND ZB_CLIENTE BETWEEN '"+MV_PAR05+"' AND '"+MV_PAR06+"' "
//cQuery += " GROUP BY ZZK_CODIGO, ZZK_HORA, ZZK_DATA, ZZK_NOMUSR "
//cQuery += " ORDER BY ZZK_CODIGO "
cQuery += " ORDER BY ZZK_CODIGO, ZZK_DATA, ZZK_HORA,  ZZK_NOMUSR "

DbUseArea(.T.,'TOPCONN',TCGENQRY(,,cQuery),'TRA',.F.,.F.)

Do While !Eof()
	_nPos := ascan(aInd , { |x| x[1] == TRA->ZZK_CODIGO } )
		
	If _nPos > 0 //existe
		If _nPos >= 90
			if Empty(aInd[_nPos][17])
				aInd[_nPos][17] := "-"+DtoC(StoD(TRA->ZZK_DATA)) + " "+CHR(10)+" " + TRA->ZZK_HORA+ " "+CHR(10)+" " +Alltrim(TRA->ZZK_NOMUSR)
			Else
				aInd[_nPos][17] += CHR(10)+"                  -"+ DtoC(StoD(TRA->ZZK_DATA)) + " "+CHR(10)+" " +TRA->ZZK_HORA+ " "+CHR(10)+" " +Alltrim(TRA->ZZK_NOMUSR)
			Endif
		Else
			_pos := 1+val(alltrim(TRA->ZZK_STATUS))
			If _pos >= 90
				if Empty(aInd[_nPos][17])
					aInd[_nPos][17] := "-"+DtoC(StoD(TRA->ZZK_DATA)) + " "+CHR(10)+" " + TRA->ZZK_HORA+ " "+CHR(10)+" " +Alltrim(TRA->ZZK_NOMUSR)
				Else
					aInd[_nPos][17] += CHR(10)+"                  -"+ DtoC(StoD(TRA->ZZK_DATA)) + " "+CHR(10)+" " +TRA->ZZK_HORA+ " "+CHR(10)+" " +Alltrim(TRA->ZZK_NOMUSR)
				Endif
			else				
				if Empty(aInd[_nPos][_pos])
					aInd[_nPos][_pos] := "-"+DtoC(StoD(TRA->ZZK_DATA)) + " "+CHR(10)+" " + TRA->ZZK_HORA+ " "+CHR(10)+" " +Alltrim(TRA->ZZK_NOMUSR)
				Else
					aInd[_nPos][_pos] += CHR(10)+"                  -"+ DtoC(StoD(TRA->ZZK_DATA)) + " "+CHR(10)+" " +TRA->ZZK_HORA+ " "+CHR(10)+" " +Alltrim(TRA->ZZK_NOMUSR)
				Endif
			EndIf
		EndIf
	else
		//aadd(aInd, {TRA->ZZK_CODIGO,"","","","","","","","","","","","","","",""}) - 20180703
		aadd(aInd, {TRA->ZZK_CODIGO,"","","","","","","","","","","","","","","","",""})
		
		_nPos1 := ascan(aInd , { |x| x[1] == TRA->ZZK_CODIGO } )
		
		//20180703
		If _nPos1 == 90
			aInd[_nPos1][17] := "-"+DtoC(StoD(TRA->ZZK_DATA)) + " "+CHR(10)+" " + TRA->ZZK_HORA+ " "+CHR(10)+" " +Alltrim(TRA->ZZK_NOMUSR)
		ElseIf _nPos1 > 0
			_pos1:= 1+val(alltrim(TRA->ZZK_STATUS))
			If _pos1 >= 90
				aInd[_nPos1][17] := "-"+DtoC(StoD(TRA->ZZK_DATA)) + " "+CHR(10)+" " + TRA->ZZK_HORA+ " "+CHR(10)+" " +Alltrim(TRA->ZZK_NOMUSR)
			else
				aInd[_nPos1][_pos1] := "-"+DtoC(StoD(TRA->ZZK_DATA)) + " "+CHR(10)+" " + TRA->ZZK_HORA+ " "+CHR(10)+" " +Alltrim(TRA->ZZK_NOMUSR)
			EndIf
		endif		
	Endif
	DbSelectArea("TRA")
	DbSkip()
	
EndDo		
	
For a:=1 to len(aInd)
		
	oSection:Init()
	oSection:SetHeaderSection(.T.)
	_cCodCli := FBuscaCpo("SZB",1,xFilial("SZB")+aInd[a,1],"ZB_CLIENTE")
	
	oSection:Cell("INDENIZACAO")  	:SetBlock({|| aInd[a,1]})
	oSection:Cell("CLIENTE")  	:SetBlock({|| _cCodCli})
	oSection:Cell("IND01") 			:SetBlock({|| aInd[a,2]})
	oSection:Cell("IND02") 			:SetBlock({|| aInd[a,3]})
	//oSection:Cell("IND03") 			:SetBlock({|| aInd[a,4]})
	oSection:Cell("IND04") 			:SetBlock({|| aInd[a,5]})
	oSection:Cell("IND05") 			:SetBlock({|| aInd[a,6]})
	oSection:Cell("IND06") 			:SetBlock({|| aInd[a,7]})
	oSection:Cell("IND07") 			:SetBlock({|| aInd[a,8]})
	oSection:Cell("IND08") 			:SetBlock({|| aInd[a,9]})
	oSection:Cell("IND09") 			:SetBlock({|| aInd[a,10]})
	oSection:Cell("IND10") 			:SetBlock({|| aInd[a,11]})
	oSection:Cell("IND11") 			:SetBlock({|| aInd[a,12]})
	oSection:Cell("IND12") 			:SetBlock({|| aInd[a,13]})
	oSection:Cell("IND13") 			:SetBlock({|| aInd[a,14]})
	oSection:Cell("IND14") 			:SetBlock({|| aInd[a,15]})
	oSection:Cell("IND15") 			:SetBlock({|| aInd[a,16]}) //20180703
	oSection:Cell("IND90") 			:SetBlock({|| aInd[a,17]}) //20180703
	oSection:PrintLine()
	oReport:ThinLine()
	
Next

oSection:Finish()
oReport:IncMeter()
Return

//---------------------- PERGUNTAS

Static Function _ValidPerg ()	
local _aRegsPerg := {}

//                     PERGUNT                           TIPO TAM DEC VALID F3     Opcoes                        Help
AADD(_aRegsPerg,{01,"Data de  ?"       , 	     			"D", 08, 0, "",   "   ", {},                           ""})
AADD(_aRegsPerg,{02,"Data ate ?"       ,	     			"D", 08, 0, "",   "   ", {},                           ""})
AADD(_aRegsPerg,{03,"Indenização de ?" , 	     			"C", 06, 0, "",   "SZB", {},                           ""})
AADD(_aRegsPerg,{04,"Indenização até ?",	     			"C", 06, 0, "",   "SZB", {},                           ""})
AADD(_aRegsPerg,{05,"Cliente  de ?" , 	     			"C", 06, 0, "",   "SZB", {},                           ""})
AADD(_aRegsPerg,{06,"Cliente até ?",	     			"C", 06, 0, "",   "SZB", {},                           ""})
U_ValPerg (cPerg, _aRegsPerg)

Return
