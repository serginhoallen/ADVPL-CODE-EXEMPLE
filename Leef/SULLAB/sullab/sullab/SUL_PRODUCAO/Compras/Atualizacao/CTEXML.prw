#INCLUDE "PROTHEUS.CH"
#include "RWMAKE.ch"
#include "COLORS.CH"
#include "Font.ch"
#Include "HBUTTON.CH"
#include "Topconn.ch"
#INCLUDE "AP5MAIL.CH"
#DEFINE CRLF Chr( 13)+Chr( 10)

User Function LerCteXml
	Static aTpCT := {}
	Static aTpCT2 := {}
	Static aTpCT1 := {}
	Static aFiles := {} // O array receberá os nomes dos arquivos e do diretório
	static a_campo:= {}
	Static wnX
	Static nCount 
	Static lFim
	Static _kk_w
	Static cAbMes := ""
	Local ncontames := 0
	Local cMeses := "JANFEVMARABRMAIJUNJULAGOSETOUTNOVDEZ"

	Private TpCTE := GetNextAlias() //Alias Tabela Temporária
	Private TpCT1 := GetNextAlias() //Alias Tabela Temporária
	Private TpCT2 := GetNextAlias() //Alias Tabela Temporária
	Private TpCT3 := GetNextAlias() //Alias Tabela Temporária

	// Local cArquivo	:= 'G:\XML\CTE\mes\JAN\jan.xml'

	//for ncontames:= 1 to 12 
	//	cAbMes := subs(cMeses,((ncontames*3)-2),3)
	//	aFiles := Directory("G:\XML\CTE\mes\"+cAbMes+"\*.XML", "D",nil,.F.,2)
	//	aFiles := Directory("G:\XML\CTE\mes\JAN\*.XML", "D",nil,.F.,2)
	aFiles := Directory("G:\XML\CTE\11170318\2018\*.XML", "D",nil,.F.,2)
	nCount := Len( aFiles )
	wnX := 1
	lFim = .F.

	aTpCT := {}
	aTpCT2 := {}
	aTpCT1 := {}
	AADD(aTpCT,{ "NUMCTE"  ,"C", 8, 0 })
	AADD(aTpCT,{ "TRANSP"  ,"C", 40,0 })
	AADD(aTpCT,{ "TRCNPJ"  ,"C", 14,0 })
	AADD(aTpCT,{ "DATACT"  ,"D", 8, 0 })
	AADD(aTpCT,{ "REMETE"  ,"C", 40,0 })
	AADD(aTpCT,{ "RECNPJ"  ,"C", 14,0 })  
	AADD(aTpCT,{ "RECEP"   ,"C", 8, 0 })
	AADD(aTpCT,{ "RECIDADE","C", 40, 0 })
	AADD(aTpCT,{ "DESTINA" ,"C", 40, 0 })
	AADD(aTpCT,{ "DECNPJ"  ,"C", 14, 0 })
	AADD(aTpCT,{ "DECEP"   ,"C", 8, 0 })
	AADD(aTpCT,{ "DECIDADE","C", 40, 0 })
	AADD(aTpCT,{ "VALSERV" ,"N", 10, 2 })
	AADD(aTpCT,{ "VALMERC" ,"N", 10, 2 })
	AADD(aTpCT,{ "NFISCAL" ,"C", 9,0 })
	AADD(aTpCT,{ "CHAVENFE","C", 44,0 })
	AADD(aTpCT,{ "F2_FRETE","N", 10,2 })
	AADD(aTpCT,{ "F2_VALMERC","N", 10,2 })
	AADD(aTpCT,{ "F2_VALBRUT","N", 10,2 })
	AADD(aTpCT,{ "F2_TRANSP","C", 6,0 })
	AADD(aTpCT,{ "F2_VALFAT","N", 10,2 })
	AADD(aTpCT,{ "F2_TOTIMP","N", 10,2 })
	AADD(aTpCT,{ "F2_VOLUME1","N", 10,2 })
	AADD(aTpCT,{ "F2_PLIQUI","N", 10,2 })
	AADD(aTpCT,{ "F2_PBRUTO","N", 10,2 })
	AADD(aTpCT,{ "F2_TIPO","C", 1,0 })
	AADD(aTpCT,{ "TRANSPNF","C", 40,0 })
	AADD(aTpCT,{ "TRCNPJNF","C", 14,0 })
	AADD(aTpCT,{ "CHAVECTE","C", 44,0 })
	AADD(aTpCT,{ "CTXML","M", 1,0 })


	AADD(aTpCT2,{ "NUMCTE"  ,"C", 8, 0 })
	AADD(aTpCT2,{ "XNOME"   ,"C", 10,0 })
	AADD(aTpCT2,{ "XCONTE"  ,"C", 15,0 })

	AADD(aTpCT1,{ "NUMCTE"  ,"C", 8, 0 })
	AADD(aTpCT1,{ "XNOME"   ,"C", 10,0 })
	AADD(aTpCT1,{ "XCONTE"  ,"C", 15,0 })

	//cArqDBF0 := CriaTrab( aTpCT, .T. )
	//cArqNTX0 := CriaTrab( NIL, .F. )
	//Use &cArqDBF0 Alias "TpCTE" Exclusive New
	//indregua("TpCTE",cArqNTX0,"CHAVECTE",,,"Selecionando registros ...")
	//SET INDEX TO &cArqNTX0
	
	//-------------------
	//Criação do objeto
	//-------------------
	If (Select(TpCTE) > 0)
		oTpCTE:Delete()
	EndIf
	oTpCTE := FWTemporaryTable():New( TpCTE, aTpCT )
	oTpCTE:AddIndex("01", { "CHAVECTE" } )	
	oTpCTE:Create()


	//cArqDBF2 := CriaTrab( aTpCT2, .T. )
	//cArqNTX2 := CriaTrab( NIL, .F. )
	//Use &cArqDBF2 Alias "TpCT2" Exclusive New
	//indregua("TpCT2",cArqNTX2,"NUMCTE",,,"Selecionando registros ...")
	//SET INDEX TO &cArqNTX2

	//-------------------
	//Criação do objeto
	//-------------------
	If (Select(TpCT2) > 0)
		oTpCT2:Delete()
	EndIf
	oTpCT2 := FWTemporaryTable():New( TpCT2, aTpCT2 )
	oTpCT2:AddIndex("01", { "NUMCTE" } )	
	oTpCT2:Create()	
	

	//cArqDBF1 := CriaTrab( aTpCT1, .T. )
	//cArqNTX1 := CriaTrab( NIL, .F. )
	//Use &cArqDBF1 Alias "TpCT1" Exclusive New
	//indregua("TpCT1",cArqNTX1,"NUMCTE",,,"Selecionando registros ...")
	//SET INDEX TO &cArqNTX1
	
	//-------------------
	//Criação do objeto
	//-------------------
	If (Select(TpCT1) > 0)
		oTpCT1:Delete()
	EndIf
	oTpCT1 := FWTemporaryTable():New( TpCT1, aTpCT1 )
	oTpCT1:AddIndex("01", { "NUMCTE" } )	
	oTpCT1:Create()


	//  <xNome>FRETE PESO</xNome>
	//  <xNome>FRETE VALOR</xNome>
	//  <xNome>DESPACHO</xNome>
	//  <xNome>TASP</xNome>
	//  <xNome>PEDAGIO</xNome>
	//  <xNome>GRIS</xNome>
	//  <xNome>OUTROS</xNome>
	//  <xNome>TDA/TDE</xNome>
	//  FRETEVALOR


	// Cconteudo:="NCTE;TRANSPORTADORA;CNPJ_TRANSP;DATACTE;REMETENTE;CNPJ_REMETENTE;CEP_REMETENTE;DESTINATARIO;CNPJ_DESTINATARIO;CEP_DESTINATARIO;VALOR_SERVICO;VALOR_MERCADORIA;CHAVE NFE"
	// _geralog("CTELOG",Cconteudo,"_abretxt")				




	MsAguarde({|lFim| LXMLCTE(@lFim)},"Processamento","Aguarde a finalização do processamento...",.T.)
	(TpCTE)->(DbCloseArea())
	(TpCT1)->(DbCloseArea())
	(TpCT2)->(DbCloseArea())
	// Next ncontames
Return


Static Function LXMLCTE
	Local nX
	Local kk 
	local _kk_w
	While (wnX<=nCount)
		if (lFim)
			Cconteudo:= "Encerrado pelo usuario no XML ->"+cFile+ " wnX = " + str(wnX,5)
			_geralog("XMLCTE_erro",Cconteudo,"_abretxt")				
			Return
		endif
		//	cFile := "G:\XML\CTE\mes\"+cAbMes+"\"+aFiles[wnX,1]
		cFile := "G:\XML\CTE\11170318\2018\"+aFiles[wnX,1]
		Private nHdl    := fOpen(cFile,0)
		If nHdl == -1
			Cconteudo:= "NF PROBLEMA ->"+cFile+ " wnX = " + str(wnX,5)
			_geralog("XMLCTE_erro",Cconteudo,"_abretxt")				
			MsProcTxt(" Problema com "+ trim(aFiles[wnX,1]))
			wnX++
			MsProcTxt("ERRO AO Abrir XML ")
			loop
		Endif
		nTamFile := fSeek(nHdl,0,2)
		fSeek(nHdl,0,0)
		cBuffer  := Space(nTamFile)                // Variavel para criacao da linha do registro para leitura
		nBtLidos := fRead(nHdl,@cBuffer,nTamFile)  // Leitura  do arquivo XML
		fClose(nHdl)
		cAviso := ""
		cErro  := "" 
		cTipoXML := ""
		cArqxml := cBuffer
		cBuffer := StrTran(cBuffer,"nm:","") //retira o 'nm:' do cbuffer. variavel que armazena a leitura do xml - david j g paiva 01/02/16
		oCte := XmlParser(cBuffer,"_",@cAviso,@cErro)
		MsProcTxt(left(aFiles[wnX,1],15) + ' Arq->' + str(wnX,5))
		Private oCT
		Private oCTChv
		If &("Type('oCte:_cteProc')<> 'U'")
			oCT := oCTe:_cteProc:_CTe
		Else
			//		If Type("oCTe:_CTe")<>"U"
			//			oCT := oCTe:_CTe
			//		else
			wnX++
			MsProcTxt("XML-> BUGADO ")
			loop
			//		endif
		Endif
		// Chave do Conhecimento
		Cconteudo:= "Abrindo ->"+cFile+ " wnX = " + str(wnX,5)
		_geralog("XMLCTE_LOG",Cconteudo,"_abretxt")				
		oCTChv := oCTe:_CTeProc:_protCTe
		Private cChvCTE    := oCTChv:_INFPROT:_CHCTE:TEXT
		Private oIdent     := oCT:_InfCte:_IDE
		if &("type('oCT:_InfCte:_Emit') == 'U'")
			wnX++
			loop
		endif
		Private oEmitente  := oCT:_InfCte:_Emit
		if &("type('oCT:_InfCte:_Rem') == 'U'")
			wnX++
			loop
		endif
		Private oRemessa   := oCT:_InfCte:_Rem
		Private oExped     := iif(&("Type('oCT:_InfCte:_Exped')<> 'U'"),oCT:_InfCte:_Exped,Nil)
		Private oReceb     := iif(&("Type('oCT:_InfCte:_Receb')<> 'U'"),oCT:_InfCte:_Receb,Nil)
		Private oDestino   := oCT:_InfCte:_Dest
		Private oVServico  := oCT:_InfCte:_vPrest
		Private oVSerComp  := Nil
		Private oVMerca    := oCT:_InfCte:_infCTeNorm:_infCarga
		if &("type('oCT:_InfCte:_infCTeNorm:_infDoc:_infNFe') == 'U'")
			wnX++
			loop
		endif
		Private oDMerca    := oCT:_InfCte:_infCTeNorm:_infDoc:_infNFe
		Private oVMerInfo  := Nil 
		//	Cconteudo:= "Leu As Tags ->"+cFile+ " wnX = " + str(wnX,5)
		//	_geralog("XMLCTE_LOG",Cconteudo,"_abretxt")				

		(TpCTE)->( DbSetOrder(1) )
		(TpCTE)->( DbGotop())
		if ((TpCTE)->( DbSeek(cChvCTE) ))
			wnX++
			loop
		endif
		// CTE - DADOS 
		cCT := OIdent:_cCT:TEXT    // cCT com o numero do CT mas tem o nCT que tb pode ser.
		if &("Type('OIdent:_dhEmi')<> 'U'")
			cData:=Alltrim(OIdent:_dhEmi:TEXT)
			dData:=CTOD(Substr(cData,9,2)+'/'+Substr(cData,6,2)+'/'+left(cData,4))
		elseif &("Type('OIdent:_dEmi')<> 'U'")
			cData:=Alltrim(OIdent:_dEmi:TEXT)
			dData:=CTOD(Substr(cData,9,2)+'/'+Substr(cData,6,2)+'/'+left(cData,4))
		endif

		// Transportadora - DADOS 
		cTraCgc  := AllTrim(IIf(&("Type('oEmitente:_CPF')=='U'"),oEmitente:_CNPJ:TEXT,oEmitente:_CPF:TEXT))
		cTraNome := upper(AllTrim(oEmitente:_XNOME:TEXT))

		// Remetente
		cRemCgc  := AllTrim(IIf(&("Type('oRemessa:_CPF')=='U'"),oRemessa:_CNPJ:TEXT,oRemessa:_CPF:TEXT))
		cRemNome := AllTrim(oRemessa:_XNOME:TEXT)
		cRemNome :=  STRTRAN(cRemNome,'&amp;','')
		cRemNome :=  STRTRAN(cRemNome,'&AMP;','')
		cRemNome :=  STRTRAN(cRemNome,'AMP;','')
		cRemNome :=  upper(STRTRAN(cRemNome,'amp;',''))
		cRemNome :=  STRTRAN(cRemNome,';','')
		cRemCidade := upper(AllTrim(oRemessa:_EnderReme:_XMun:TEXT))
		cRemCep   := AllTrim(oRemessa:_EnderReme:_CEP:TEXT)

		// Destinno
		cDestCgc  := AllTrim(IIf(&("Type('oDestino:_CPF')=='U'"),oDestino:_CNPJ:TEXT,oDestino:_CPF:TEXT))
		cDestNome := AllTrim(oDestino:_XNOME:TEXT)
		cDestNome :=  STRTRAN(cDestNome,'&amp;','')
		cDestNome :=  STRTRAN(cDestNome,'&AMP;','')
		cDestNome :=  STRTRAN(cDestNome,'AMP;','')
		cDestNome :=  upper(STRTRAN(cDestNome,'amp;',''))
		cDestNome :=  STRTRAN(cDestNome,';','')
		cDestCidade := upper(AllTrim(oDestino:_EnderDest:_XMun:TEXT))
		cDestCep   := AllTrim(oDestino:_EnderDest:_CEP:TEXT)

		// VALOR SERVICO COBRADO
		cValServi   := val(oVServico:_vTPrest:TEXT)

		// Composicao do Valor cobrado
		// CompSvPt:= {'FRETE PESO','FRETE VALOR','DESPACHO','TASP','PEDAGIO','GRIS','OUTROS','TDA/TDE','FRETEVALOR'}
		oVSerComp := IIf(&("Type('oVServico:_Comp')<>'U'"),oVServico:_Comp,oVSerComp)
		oVSerComp := IIf(&("(ValType(oVSerComp)=='O'"),{oVSerComp},oVSerComp)
		If &("Type('oVSerComp')<>'U'") 
			For kk:= 1 to len(oVSerComp)
				_wcampo:=alltrim(upper(oVSerComp[kk]:_xNome:TEXT))
				_wcampo :=  STRTRAN(_wcampo," ",'')
				_wcampo :=  STRTRAN(_wcampo,"/",'')
				_wcampo :=  STRTRAN(_wcampo,".",'')
				_wcampo :=  STRTRAN(_wcampo,"_",'')
				_wcampo :=  left(_wcampo,10)
				_wcampo :=  upper(FwNoAccent(_wcampo))
				tmptem:=.F.
				DbSelectarea(TpCT2)
				(TpCT2)->( DbSetOrder(1) )
				(TpCT2)->(dbGoTop())
				(TpCT2)->( DbSeek(cCT) )
				While !((TpCT2)->(EoF()))
					if ((TpCT2)->NUMCTE <> cCT)
						(TpCT2)->(dbGoBottom())
						exit
					endif
					if _wcampo = alltrim((TpCT2)->XNOME) .AND. ((TpCT2)->NUMCTE = cCT)    // VOLUMES
						tmptem := .T.
					endif	
					(TpCT2)->(DbSkip())
				Enddo
				nPos := ASCAN(a_campo,_wcampo)			
				if nPos == 0
					aadd(a_campo,_wcampo)
				endif
				if !(tmptem)
					(TpCT2)->(DBAppend()) //RECLOCK( "TpCT2", .T. )
					(TpCT2)->NUMCTE := cCT
					(TpCT2)->XNOME  := upper(_wcampo)
					(TpCT2)->XCONTE := oVSerComp[kk]:_vComp:TEXT
					(TpCT2)->(DBCommit()) //MSUNLOCK()
				endif
			next kk 	 
		endif			 
		//InfoQ:= {'PESO','PESO DECLARADO','PESO_DECLARADO'}
		// VALOR MERCADORIA TRANSPORTADA
		cValMerca  := val(oVMerca:_vCarga:TEXT)
		oVMerInfo := IIf(&("Type('oVMerca:_infQ')<>'U'"),oVMerca:_infQ,oVMerInfo)
		oVMerInfo := IIf(ValType(oVMerInfo)=="O",{oVMerInfo},oVMerInfo)
		If &("Type('oVMerInfo')<>'U'") 
			For kk:= 1 to len(oVMerInfo)
				_wcampo:=alltrim(upper(oVMerInfo[kk]:_tpMed:TEXT))
				_wcampo :=  STRTRAN(_wcampo," ",'')
				_wcampo :=  STRTRAN(_wcampo,"/",'')
				_wcampo :=  STRTRAN(_wcampo,".",'')
				_wcampo :=  STRTRAN(_wcampo,"_",'')
				_wcampo :=  left(_wcampo,10)
				_wcampo :=  upper(FwNoAccent(_wcampo))
				tmptem:=.F.
				DbSelectarea(TpCT1)
				(TpCT1)->( DbSetOrder(1) )
				(TpCT1)->(dbGoTop())
				(TpCT1)->( DbSeek(cCT) )
				While !((TpCT1)->(EoF()))
					if ((TpCT1)->NUMCTE <> cCT)
						(TpCT1)->(dbGoBottom())
						exit
					endif
					if _wcampo = alltrim((TpCT1)->XNOME) .AND. ((TpCT1)->NUMCTE = cCT)    // VOLUMES
						tmptem := .T.
					endif	
					(TpCT1)->(DbSkip())
				Enddo
				nPos := ASCAN(a_campo,_wcampo)			
				if nPos == 0
					aadd(a_campo,_wcampo)
				endif
				if !(tmptem)
					(TpCT1)->(DBAppend()) //RECLOCK( TpCT1, .T. )
					(TpCT1)->NUMCTE := cCT
					(TpCT1)->XNOME  := upper(_wcampo)
					(TpCT1)->XCONTE := oVMerInfo[kk]:_qCarga:TEXT
					(TpCT1)->(DBCommit()) //MSUNLOCK()
				endif
			next kk 	 
		endif			 
		// INFORMACAO DOS DOC´s DA MERCADORIA TRANSPORTADA
		oDMerca := IIf(&("Type('oVMerca:_infQ')<>'U'"),oDMerca,Nil)
		oDMerca := IIf(ValType(oDMerca)=="O",{oDMerca},oDMerca)
		If &("Type('oDMerca')<>'U'") 
			For kk:= 1 to len(oDMerca)
				cNFisca:=subs(oDMerca[kk]:_CHAVE:TEXT,26,9)
				cNFSeri:='1  '  // subs(oDMerca[kk]:_CHAVE:TEXT,23,3)
				F2cFRETE   	:= 0
				F2cTIPO    	:= " "
				F2cVALMERC 	:= 0
				F2cVALBRUT 	:= 0
				F2cTRANSP  	:= space(6)
				F2cVALFAT  	:= 0
				F2cTOTIMP  	:= 0
				F2cVOLUME1 	:= 0
				F2cPLIQUI  	:= 0
				F2cPBRUTO  	:= 0
				cTRANSPNF	:=""
				cTRCNPJNF	:=""
				DbSelectArea("SF2")       
				SF2->( DbSetOrder(1) )
				SF2->( DbGotop())
				if SF2->( DbSeek(xFilial("SF2")+cNFisca+cNFSeri) )
					F2cFRETE   := SF2->F2_FRETE  
					F2cVALMERC := SF2->F2_VALMERC
					F2cVALBRUT := SF2->F2_VALBRUT
					F2cTRANSP  := SF2->F2_TRANSP 
					F2cVALFAT  := SF2->F2_VALFAT 
					F2cTOTIMP  := SF2->F2_TOTIMP 
					F2cVOLUME1 := SF2->F2_VOLUME1
					F2cPLIQUI  := SF2->F2_PLIQUI 
					F2cPBRUTO  := SF2->F2_PBRUTO 
					F2cTIPO    := SF2->F2_TIPO 
				else
					// MsgInfo("Na AHAHAHAH  F2 nao achou " + chr(13) + chr(10) + " Chave= :'" +xFilial("SF2")+cNFisca+cNFSeri + "'" ,cCadastro)
				endif
				dbSelectArea("SA4")       
				SA4->(dbSetOrder(1))
				SA4->(dbGotop())
				if (SA4->(dbSeek(xFilial("SA4")+F2cTRANSP)))
					cTRANSPNF	:= SA4->A4_NOME
					cTRCNPJNF	:= SA4->A4_CGC
				endif
				DbSelectarea(TpCTE)
				(TpCTE)->(DBAppend())  //RECLOCK( "TpCTE", .T. )
				(TpCTE)->NUMCTE    := cCT 
				(TpCTE)->TRANSP    := cTraNome 
				(TpCTE)->TRCNPJ    := cTraCgc  
				(TpCTE)->DATACT    := dData
				(TpCTE)->REMETE    := cRemNome
				(TpCTE)->RECNPJ    := cRemCgc
				(TpCTE)->RECEP     := cRemCep
				(TpCTE)->RECIDADE := cRemCidade
				(TpCTE)->DESTINA   := cDestNome
				(TpCTE)->DECNPJ    := cDestCgc
				(TpCTE)->DECEP     := cDestCep
				(TpCTE)->DECIDADE :=  cDestCidade
				(TpCTE)->VALSERV   := cValServi
				(TpCTE)->VALMERC   := cValMerca
				(TpCTE)->NFISCAL   := cNFisca
				(TpCTE)->CHAVENFE  := oDMerca[kk]:_CHAVE:TEXT
				(TpCTE)->F2_FRETE  := F2cFRETE   
				(TpCTE)->F2_VALMERC:= F2cVALMERC 
				(TpCTE)->F2_VALBRUT:= F2cVALBRUT 
				(TpCTE)->F2_TRANSP := F2cTRANSP  
				(TpCTE)->F2_VALFAT := F2cVALFAT  
				(TpCTE)->F2_TOTIMP := F2cTOTIMP  
				(TpCTE)->F2_VOLUME1:= F2cVOLUME1 
				(TpCTE)->F2_PLIQUI := F2cPLIQUI  
				(TpCTE)->F2_PBRUTO := F2cPBRUTO  
				(TpCTE)->F2_TIPO 	 := F2cTIPO  
				(TpCTE)->TRANSPNF  := cTRANSPNF
				(TpCTE)->TRCNPJNF  := cTRCNPJNF
				(TpCTE)->CHAVECTE  := cChvCTE
				(TpCTE)->CTXML	 := cArqxml
				(TpCTE)->(DBCommit()) //MSUNLOCK()
			next kk 	 
		endif			 
		wnX++
	Enddo
	MsProcTxt("FINAL DE LEITURA DE XML")
	dbSelectArea("TpCTE")
	dbGoTop()
	COUNT TO nRecCTT
	If nRecCTT > 0
		MsProcTxt("Analisando novos campos - com "+str(nRecCTT) + "Reg.")
		if len(a_campo) >0
			For _kk_w:= 1 to len(a_campo)
				AADD(aTpCT,{ a_campo[_kk_w] ,"C", 15,0 })
			Next _kk_w	
		endif
		//	u_zArrToTxt(aTpCT, .T., "E:\aTpCT.txt")
		//cArqDBF3 := CriaTrab( aTpCT, .T. )
		//cArqNTX3 := CriaTrab( NIL, .F. )
		//Use &cArqDBF3 Alias "TpCT3" Exclusive New
		
		//-------------------
		//Criação do objeto
		//-------------------
		If (Select(TpCT3) > 0)
			TpCT3:Delete()
		EndIf
		oTpCT3 := FWTemporaryTable():New( TpCT3, aTpCT )
		oTpCT3:AddIndex("01", { "NUMCTE" } )	
		oTpCT3:Create()	
		
		DbSelectarea(TpCTE)
		(TpCTE)->(dbSetOrder(1)) //0 
		(TpCTE)->(dbGoTop())
		While !((TpCTE)->(EoF()))
			MsProcTxt("Gerando registro " + str((TpCTE)->(recno())))
			DbSelectarea(TpCT3)
			(TpCT3)->(DBAppend()) //RECLOCK( "TpCT3", .T. )
			(TpCT3)->NUMCTE  		:= (TpCTE)->NUMCTE     
			(TpCT3)->TRANSP  		:= (TpCTE)->TRANSP     
			(TpCT3)->TRCNPJ  		:= (TpCTE)->TRCNPJ     
			(TpCT3)->DATACT  		:= (TpCTE)->DATACT     
			(TpCT3)->REMETE  		:= (TpCTE)->REMETE     
			(TpCT3)->RECNPJ  		:= (TpCTE)->RECNPJ     
			(TpCT3)->RECEP   		:= (TpCTE)->RECEP       
			(TpCT3)->RECIDADE		:= (TpCTE)->RECIDADE
			(TpCT3)->DESTINA 		:= (TpCTE)->DESTINA   
			(TpCT3)->DECNPJ  		:= (TpCTE)->DECNPJ     
			(TpCT3)->DECEP   		:= (TpCTE)->DECEP       
			(TpCT3)->DECIDADE		:= (TpCTE)->DECIDADE
			(TpCT3)->VALSERV 		:= (TpCTE)->VALSERV   
			(TpCT3)->VALMERC 		:= (TpCTE)->VALMERC   
			(TpCT3)->NFISCAL 		:= (TpCTE)->NFISCAL     
			(TpCT3)->CHAVENFE		:= (TpCTE)->CHAVENFE 
			(TpCT3)->F2_FRETE  		:= (TpCTE)->F2_FRETE  
			(TpCT3)->F2_VALMERC		:= (TpCTE)->F2_VALMERC
			(TpCT3)->F2_VALBRUT		:= (TpCTE)->F2_VALBRUT
			(TpCT3)->F2_TRANSP 		:= (TpCTE)->F2_TRANSP 
			(TpCT3)->F2_VALFAT 		:= (TpCTE)->F2_VALFAT 
			(TpCT3)->F2_TOTIMP 		:= (TpCTE)->F2_TOTIMP 
			(TpCT3)->F2_VOLUME1		:= (TpCTE)->F2_VOLUME1
			(TpCT3)->F2_PLIQUI 		:= (TpCTE)->F2_PLIQUI 
			(TpCT3)->F2_PBRUTO 		:= (TpCTE)->F2_PBRUTO 
			(TpCT3)->F2_TIPO 	 	:= (TpCTE)->F2_TIPO 	 
			(TpCT3)->TRANSPNF  		:= (TpCTE)->TRANSPNF  
			(TpCT3)->TRCNPJNF  		:= (TpCTE)->TRCNPJNF  
			(TpCT3)->CHAVECTE     	:= (TpCTE)->CHAVECTE 
			(TpCT3)->CTXML 			:= (TpCTE)->CTXML			
			For _kk_w:= 1 to len(a_campo)
				n_Valor:=0
				_setem:=.f.
				MsProcTxt("Gerando registro Campos Variaveis 1" )
				DbSelectarea(TpCT1)
				(TpCT1)->( DbSetOrder(1) )
				(TpCT1)->(dbGoTop())
				(TpCT1)->( DbSeek((TpCTE)->NUMCTE) )
				While !((TpCT1)->(EoF()))
					if ((TpCT1)->NUMCTE <> (TpCTE)->NUMCTE)
						(TpCT1)->(dbGoBottom())
						exit
					endif
					if a_campo[_kk_w] = alltrim((TpCT1)->XNOME) .AND. ((TpCT1)->NUMCTE = (TpCTE)->NUMCTE)    
						_setem := .T.
						n_Valor += val((TpCT1)->XCONTE)
					endif	
					(TpCT1)->(DbSkip())
				Enddo
				if _setem
					_MCRCAMPO:=a_campo[_kk_w]
					cValor := str(n_Valor,10,2)
					cValor := STRTRAN(cValor,'.',',')
					(TpCT3)->(&_MCRCAMPO):= cValor
				endif
				_setem := .F.
				n_Valor:=0
				MsProcTxt("Gerando registro Campos Variaveis 2" )
				DbSelectarea(TpCT2)
				(TpCT2)->( DbSetOrder(1) )
				(TpCT2)->(dbGoTop())
				(TpCT2)->( DbSeek((TpCTE)->NUMCTE) )
				While !((TpCT2)->(EoF()))
					if ((TpCT2)->NUMCTE <> (TpCTE)->NUMCTE)
						(TpCT2)->(dbGoBottom())
						exit
					endif
					if a_campo[_kk_w] = alltrim((TpCT2)->XNOME) .AND. ((TpCT2)->NUMCTE = (TpCTE)->NUMCTE)    
						_setem := .T.
						n_Valor += val((TpCT2)->XCONTE)
					endif	
					(TpCT2)->(DbSkip())
				Enddo
				if _setem
					_MCRCAMPO:=a_campo[_kk_w]
					cValor := str(n_Valor,10,2)
					cValor := STRTRAN(cValor,'.',',')
					(TpCT3)->(&_MCRCAMPO):=cValor
				endif
			Next _kk_w	
			MsProcTxt("Unlock do Registro" )

			(TpCT3)->(DBCommit()) //(TpCT3)->(MSUNLOCK())
			DbSelectarea(TpCTE)
			MsProcTxt("Skip do TpCTE" )
			(TpCTE)->(DbSkip())
		Enddo
		DbSelectarea(TpCT3)
		nRet := (TpCT3)->(FCount())	
		Lina:=""
		For _kk_w := 1 to  nRet
			locampo := TpCT3->(FieldName( _kk_w ))
			Lina+=locampo + ";"
		Next _kk_w	 
		Lina:=left(Lina,(len(Lina)-1))
		//	_geralog("CTE"+cAbMes,Lina,"_abretxt")				
		_geralog("CTETOTAL",Lina,"_abretxt")				
		(TpCT3)->(dbGoTop())
		While !(TpCT3->(EoF()))
			Lina:=""
			For _kk_w := 1 to  (nRet-1)
				locampo := (TpCT3)->(FieldName( _kk_w ))
				cValor  := (TpCT3)->(&locampo)
				if VALTYPE((TpCT3)->(&locampo)) = 'N'
					cValor := str((TpCT3)->(&locampo),10,4)
					cValor := STRTRAN(cValor,'.',',')
				elseif VALTYPE((TpCT3)->(&locampo)) = 'D'
					cValor := dtoc(cValor)
				endif	
				Lina+= cValor + ";"
			Next _kk_w	 
			Lina:=left(Lina,(len(Lina)-1))
			//		_geralog("CTE"+cAbMes,Lina,"_abretxt")				
			_geralog("CTETOTAL",Lina,"_abretxt")				
			(TpCT3)->(DbSkip())
		Enddo

		////  	// EXEMPLO DE CRIACAO DO EXCEL
		////  	oFWMsExcel := FWMSExcel():New()
		////  	//Aba 01 - Teste
		////  		oFWMsExcel:AddworkSheet("Aba 1 Teste") //Não utilizar número junto com sinal de menos. Ex.: 1-
		////  		//Criando a Tabela
		////  		oFWMsExcel:AddTable("Aba 1 Teste","Titulo Tabela")
		////  		//Criando Colunas
		////  		oFWMsExcel:AddColumn("Aba 1 Teste","Titulo Tabela","Col1",1,1) //1 = Modo Texto
		////  		oFWMsExcel:AddColumn("Aba 1 Teste","Titulo Tabela","Col2",2,2) //2 = Valor sem R$
		////  //		oFWMsExcel:AddColumn("Aba 1 Teste","Titulo Tabela","Col3",3,3) //3 = Valor com R$
		////  //		oFWMsExcel:AddColumn("Aba 1 Teste","Titulo Tabela","Col4",1,1)
		////  		//Criando as Linhas
		////  		oFWMsExcel:AddRow("Aba 1 Teste","Titulo Tabela",{11,22})
		////  //		oFWMsExcel:AddRow("Aba 1 Teste","Titulo Tabela",{21,22,23,sToD('20140217')})
		////  //		oFWMsExcel:AddRow("Aba 1 Teste","Titulo Tabela",{31,32,33,sToD('20140117')})
		////  //		oFWMsExcel:AddRow("Aba 1 Teste","Titulo Tabela",{41,42,43,sToD('20131217')})
		////  	
		////  	
		////  	
		////  	
		////  	//Criando a ABA
		////  	oFWMsExcel:AddworkSheet("CTE_SULLAB") //Não utilizar número junto com sinal de menos. Ex.: 1-
		////  	//Criando a Tabela
		////  	oFWMsExcel:AddTable("CTE_SULLAB","CTe")
		////      nRet := TpCT3->(FCount())	
		////      For _kk_w := 1 to  nRet
		////  		  locampo := TpCT3->(FieldName( _kk_w ))
		////  		 if VALTYPE(TpCT3->(&locampo)) = 'N'
		////  			oFWMsExcel:AddColumn("CTE_SULLAB","CTe",locampo,3,2,.F.)
		////  		 elseif VALTYPE(TpCT3->(&locampo)) = 'C'
		////  			oFWMsExcel:AddColumn("CTE_SULLAB","CTe",locampo,1,1,.F.)
		////  		 elseif VALTYPE(TpCT3->(&locampo)) = 'D'
		////  			oFWMsExcel:AddColumn("CTE_SULLAB","CTe",locampo,1,4,.F.)
		////  		 else
		////  			oFWMsExcel:AddColumn("CTE_SULLAB","CTe",locampo,1,1,.F.)
		////  		 endif
		////  	Next _kk_w	 
		////  	//Criando as Linhas... Enquanto não for fim da query
		////  	TpCT3->(dbGoTop())
		////  	While !(TpCT3->(EoF()))
		////  		_cmpxml:={}
		////  		For _kk_w := 1 to  nRet
		////  			locampo := TpCT3->(FieldName( _kk_w ))
		////  			cValor  := TpCT3->(&locampo)
		////  			if VALTYPE(TpCT3->(&locampo)) = 'N'
		////  				cValor := str(TpCT3->(&locampo),10,2)
		////  //				cValor := STRTRAN(cValor,'.',',')
		////  			endif	
		////  			AADD(_cmpxml,cValor)
		////  		Next _kk_w	 
		////  		oFWMsExcel:AddRow("CTE_SULLAB","CTe",_cmpxml)
		////  		TpCT3->(DbSkip())
		////  	Enddo
		////  
		////  ////   Conmposicao do frete e outros 
		////  	oFWMsExcel:AddworkSheet("CTE_COMPFRETE") //Não utilizar número junto com sinal de menos. Ex.: 1-
		////  	 oFWMsExcel:AddTable("CTE_COMPFRETE","CTe")
		////  	oFWMsExcel:AddColumn("CTE_COMPFRETE","CTe","NCTE",1,1,.F.)
		////  	oFWMsExcel:AddColumn("CTE_COMPFRETE","CTe","NOME_COMP",1,1,.F.)
		////  	oFWMsExcel:AddColumn("CTE_COMPFRETE","CTe","CONTEUDO_COMP",1,1,.F.)
		////  	TpCT2->(dbGoTop())
		////  	While !(TpCT2->(EoF()))
		////  		oFWMsExcel:AddRow("CTE_COMPFRETE","CTe",{;
		////  		TpCT2->NUMCTE,;
		////  		TpCT2->XNOME,; 
		////  		TpCT2->XCONTE;
		////  		})
		////  		//Pulando Registro
		////  		TpCT2->(DbSkip())
		////  	Enddo
		////  /// fim composicao
		////  
		////  ////   volumes e pesos 
		////  	oFWMsExcel:AddworkSheet("CTE_INFQ") //Não utilizar número junto com sinal de menos. Ex.: 1-
		////  	 oFWMsExcel:AddTable("CTE_INFQ","CTe")
		////  	oFWMsExcel:AddColumn("CTE_INFQ","CTe","NCTE",1,1,.F.)
		////  	oFWMsExcel:AddColumn("CTE_INFQ","CTe","NOME_INFQ",1,1,.F.)
		////  	oFWMsExcel:AddColumn("CTE_INFQ","CTe","CONTEUDO_INFQ",1,1,.F.)
		////  	TpCT1->(dbGoTop())
		////  	While !(TpCT1->(EoF()))
		////  		oFWMsExcel:AddRow("CTE_INFQ","CTe",{;
		////  		TpCT1->NUMCTE,;
		////  		TpCT1->XNOME,; 
		////  		TpCT1->XCONTE;
		////  		})
		////  		//Pulando Registro
		////  		TpCT1->(DbSkip())
		////  	Enddo
		////  /// fim composicao
		////  
		////  	oFWMsExcel:Activate()
		////  	oFWMsExcel:GetXMLFile(cArquivo)
		////  	//Abrindo o excel e abrindo o arquivo xml
		////  	oExcel := MsExcel():New() 			//Abre uma nova conexão com Excel
		////  	oExcel:WorkBooks:Open(cArquivo) 	//Abre uma planilha
		////  	oExcel:SetVisible(.T.) 				//Visualiza a planilha
		////  	oExcel:Destroy()
		//Encerra o processo do gerenciador de tarefas
		DbSelectarea(TpCT3)
		////_cArquivo := "ctes.dbf"	
		&("Copy to &_cArquivo VIA 'DBFCDXADS'")//////////////// 
		(TpCT3)->(DbCloseArea())
	endif	
return

static Function _geralog(_C_tipo,_Cconteudo,_lvarret)
	Local _Dec_Grv 	:= Upper(alltrim(IIf(ValType(_C_tipo)=="U","Ixml_G",_C_tipo)) + ".TXT")
	Local _Dir_Grv  := "C:\TEMP"
	Local _Arq_Grv  := _Dir_Grv + "\" + _Dec_Grv
	if valtype(_Cconteudo) == "U"
		MsgInfo( "Falta parametro com conteudo para Gravar no log" )
		Return
	elseif len(alltrim(_Cconteudo))<=0
		MsgInfo( "Falta Dados no conteudo para Gravar no log" )
		Return
	endif
	If File(_Arq_Grv)
		hdl := FOpen(_Arq_Grv, 1)
		FSeek(hdl,0,2)
	Else
		if ! ExistDir(_Dir_Grv)  
			nRet := MakeDir( _Dir_Grv)
			if nRet != 0
				MsgInfo( "Não foi possível criar o diretório "+_Dir_Grv+" . Erro: " + cValToChar( FError() ) )
				Return
			endif
		endif     
		hdl := FCreate(_Arq_Grv, 0)
	Endif
	FWrite(hdl,_Cconteudo+CRLF)
	FClose(hdl)
	if valtype(_lvarret) <> "U"
		&_lvarret := .T.
	endif	
Return

