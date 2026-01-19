#include 'protheus.ch'
#include 'parmtype.ch'

user function MDFEMENU()


	Local aRotina := {}
	aRotina := {{ "Pesquisar", "PesqBrw" ,0,1,0,.F.},; 
	{ "Visualizar", "MDFeVisual" ,0,2,0,.F.},; 
	{ "Incluir", "MDFeInclui" ,0,3,0,.F.},; 
	{ "Alterar", "MDFeAltera" ,0,4,0,.F.},; 
	{ "Excluir" , "MDFeExclui" ,0,5,0,.F.},; 
	{ "Parâmetros", "MDFeParam" ,0,3,0,.F.},; 
	{ "Gerenciar MDFe", "MDFeManage" ,0,6,0,.F.},; 
	{ "Damdfe", "MDFeDamDfe" ,0,2,0,.F.},; 
	{ "Legenda", "MDFeLegend" ,0,3,0,.F.},;
	{ "Edita MDFe", "U_DWPMDF01()" ,0,4,0,.F.}}

Return aRotina


//funçaõ para manipular um MDF já existente e incluir um série de notas fiscais automaticamente
User function DWPMDF01()

	Local cXmlMdfe := CC0->CC0_XMLMDF
	Local _cInfDoc := ""
	Local _cTotais := ""

	Private cPerg := "DWPMDF01"
	Private aUF	:= {}
	
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Preenchimento do Array de UF                                            ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aadd(aUF,{"RO","11"})
	aadd(aUF,{"AC","12"})
	aadd(aUF,{"AM","13"})
	aadd(aUF,{"RR","14"})
	aadd(aUF,{"PA","15"})
	aadd(aUF,{"AP","16"})
	aadd(aUF,{"TO","17"})
	aadd(aUF,{"MA","21"})
	aadd(aUF,{"PI","22"})
	aadd(aUF,{"CE","23"})
	aadd(aUF,{"RN","24"})
	aadd(aUF,{"PB","25"})
	aadd(aUF,{"PE","26"})
	aadd(aUF,{"AL","27"})
	aadd(aUF,{"MG","31"})
	aadd(aUF,{"ES","32"})
	aadd(aUF,{"RJ","33"})
	aadd(aUF,{"SP","35"})
	aadd(aUF,{"PR","41"})
	aadd(aUF,{"SC","42"})
	aadd(aUF,{"RS","43"})
	aadd(aUF,{"MS","50"})
	aadd(aUF,{"MT","51"})
	aadd(aUF,{"GO","52"})
	aadd(aUF,{"DF","53"})
	aadd(aUF,{"SE","28"})
	aadd(aUF,{"BA","29"})
	aadd(aUF,{"EX","99"})
	
	If !MsgYesNo("Editar Mdf-e incluindo notas.","Atenção")
		Return
	Endif
	
	If !CC0->CC0_STATUS $ '1/2/4' //ver status
		MsgAlert("MDF-e não pode ser alterado")
		Return
	Endif
	
 	_validPerg()
	if !(Pergunte(cPerg,.T.))
		return()
	endif

	
	
	
	//Msgalert(CC0->CC0_NUMMDF)
	
	//TODO Validar se estar notas não estão vinculadas a outra MDFe
		
		
	//Fazer consulta na SF2, para buscar chaves e municipios. Order por municpio
	_cQuery := " select A1_COD_MUN, A1_MUN, A1_EST, F2_DOC, F2_SERIE, F2_CHVNFE,  F2_SERMDF, F2_NUMMDF , F2_VEICUL1,  SF2.R_E_C_N_O_ Recno "
	_cQuery += " from "+RetSqlName("SF2")+" SF2, "+RetSqlName("SA1")+" SA1 "
	_cQuery += " where SF2.D_E_L_E_T_ = ' ' "
	_cQuery += " and SA1.D_E_L_E_T_ = ''  "
	_cQuery += " and SA1.A1_COD = SF2.F2_CLIENTE " 
	_cQuery += " and SA1.A1_LOJA = SF2.F2_LOJA "
	//_cQuery += " and SF2.F2_NUMMDF <> '"+CC0->CC0_NUMMDF+"' " //não considera aqueles que já estão incluidas
	_cQuery += " and ((SF2.F2_DOC BETWEEN '"+mv_par01+"' and '"+mv_par02+"' "
	_cQuery += " and SF2.F2_SERIE = '"+mv_par03+"' ) or SF2.F2_NUMMDF = '"+CC0->CC0_NUMMDF+"'  )"
	_cQuery += " and (SF2.F2_NUMMDF = '' or (SF2.F2_NUMMDF <> '' and SF2.F2_NUMMDF = '"+CC0->CC0_NUMMDF+"') )"		
	_cQuery += " and SF2.F2_VEICUL1 = '"+CC0->CC0_VEICUL+"' "
	_cQuery += " order by A1_COD_MUN, A1_MUN, F2_DOC "
	
	DbUseArea(.t.,'TOPCONN',TcGenQry(,,_cQuery),"TRB1",.F.,.F.)
	
	//Nó modelo. com municipio de descarga e 1 nota
/*	<infMunDescarga>
		<cMunDescarga>4308201</cMunDescarga>
		<xMunDescarga>FLORES DA CUNHA</xMunDescarga>
		<infNFe>
			<chNFe>43170387831020000192550000006254731009652786</chNFe>
		</infNFe>
	</infMunDescarga>*/
	
	
	//Cria outro infDoc	
	cString := '<infDoc>'	
	While !TRB1->(Eof())
	
			//Cria outro infDoc
			cCodMun := TRB1->A1_COD_MUN
			
			cUfCode := GetUfCode(TRB1->A1_EST)
			
			cString += '<infMunDescarga>'
			cString += '<cMunDescarga>'+ alltrim(cUfCode) + alltrim(TRB1->A1_COD_MUN) +'</cMunDescarga>'
			cString += '<xMunDescarga>'+ alltrim(TRB1->A1_MUN) +'</xMunDescarga>'
			
			While TRB1->(!Eof()) .and. cCodMun == TRB1->A1_COD_MUN

				cString += '<infNFe>'
				cString += '<chNFe>'+ TRB1->F2_CHVNFE +'</chNFe>'
				cString += '</infNFe>'					
			
				TRB1->(dbSkip())
			EndDo
		
		cString += '</infMunDescarga>'
		If TRB1->(!Eof()) .and. cCodMun == TRB1->A1_COD_MUN
			TRB1->(DbSkip())
		Endif
	Enddo
	
	cString += '</infDoc>'
	_cInfDoc := cString
	
	//Gravar em todas as notas, o numero do MDF - F2_NUMMDF e F2_SERMDF
	TRB1->(DbGotop())
	While !TRB1->(Eof())
		
		DbSelectArea("SF2")
		DbGoTo(TRB1->Recno)
		Reclock("SF2")
			SF2->F2_NUMMDF := CC0->CC0_NUMMDF
			SF2->F2_SERMDF := CC0->CC0_SERMDF
		MsUnlock()
			
		TRB1->(DbSkip())
	Enddo
	
	TRB1->(DbCloseArea())
	
	//alterar xml
	_cTemp1 := Substring(cXmlMdfe,1,At("<infDoc>",cXmlMdfe)-1)
	_cTemp2 := Substring(cXmlMdfe,At("</infDoc>",cXmlMdfe)+9,Len(cXmlMdfe))
	cXmlMdfe := _cTemp1+_cInfDoc+_cTemp2
	
	//Alterar totais
	_cQuery := " select COUNT(F2_DOC) QTD_NF, SUM(F2_VALBRUT) as VCARGA, SUM(F2_PBRUTO) As PBRUTO "
	_cQuery += " from "+RetSqlName("SF2")
	_cQuery += " where F2_NUMMDF = '"+CC0->CC0_NUMMDF+"' " 
	_cQuery += " and D_E_L_E_T_ = ' '"
	
	DbUseArea(.t.,'TOPCONN',TcGenQry(,,_cQuery),"TRB1",.F.,.F.)
	
	if TRB1->QTD_NF > 0
		
		cString := "<tot>"
		cString += "<qNFe>" + ConvType(TRB1->QTD_NF,0)   + "</qNFe>"
		cString += "<vCarga>" + ConvType(TRB1->VCARGA,15,2) + "</vCarga>"
		cString += "<cUnid>01</cUnid>"
		cString += "<qCarga>" + ConvType(TRB1->PBRUTO,15,4) + "</qCarga>"
		cString += "</tot>"
		
		
		_cTotais := cString
		
		_cTemp1 := Substring(cXmlMdfe,1,At("<tot>",cXmlMdfe)-1)
		_cTemp2 := Substring(cXmlMdfe,At("</tot>",cXmlMdfe)+6,Len(cXmlMdfe))
		cXmlMdfe := _cTemp1+_cTotais+_cTemp2
		
	
		//Substitui trechos do xml
		Reclock("CC0")
			CC0->CC0_QTDNFE := TRB1->QTD_NF
			CC0->CC0_VTOTAL := TRB1->VCARGA
			CC0->CC0_PESOB := TRB1->PBRUTO
			CC0->CC0_XMLMDF := cXmlMdfe //Gravar novo xml
		MsUnlock()
		
	Endif
	
	TRB1->(DbCloseArea())
	
	
	
	

Return

Static Function GetUfCode(cUf)
	Local nPos := 0	
	Local cNroUf := ""
	
	nPos := aScan(aUF,{|x| x[1] == Alltrim(cUf) })
	If nPos > 0
		cNroUf	:= aUf[nPos,2]
	EndIf
Return cNroUf




Static Function ConvType(xValor,nTam,nDec)

Local cNovo	:= ""
DEFAULT nDec	:= 0
Do Case
	Case ValType(xValor)=="N"
		If xValor <> 0
			cNovo := AllTrim(Str(xValor,nTam,nDec))	
		Else
			cNovo := "0"
		EndIf
	Case ValType(xValor)=="D"
		cNovo := FsDateConv(xValor,"YYYYMMDD")
		cNovo := SubStr(cNovo,1,4)+"-"+SubStr(cNovo,5,2)+"-"+SubStr(cNovo,7)
	Case ValType(xValor)=="C"
		If nTam==Nil
			xValor := AllTrim(xValor)
		EndIf
		DEFAULT nTam := 60
		cNovo := AllTrim(EnCodeUtf8(NoAcento(SubStr(xValor,1,nTam))))
EndCase

Return(cNovo)

Static Function _ValidPerg ()
	local _aRegsPerg := {}
	//                     PERGUNT                           _Tipo TAM DEC VALID F3     Opcoes                        Help
	aadd (_aRegsPerg, {01, "Nota de                      ?", "C", 09, 0,  "",   "SF2", {},                           ""})
	aadd (_aRegsPerg, {02, "Nota ate                     ?", "C", 09, 0,  "",   "SF2", {},                           ""})
	aadd (_aRegsPerg, {03, "Serie                        ?", "C", 03, 0,  "",   "   ", {},                           ""})
	
	U_ValPerg (cPerg, _aRegsPerg)
Return