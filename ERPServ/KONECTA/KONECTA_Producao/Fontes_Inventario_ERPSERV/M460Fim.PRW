#include "protheus.ch"        // incluido pelo assistente de conversao do AP5 IDE em 13/03/01
// -------------------------------------------------------------------------------------
/*/{Protheus.doc} M460FIM
Gravação valores de Rateio pedido no Rateio da Nota AGG x AGH
@param: Nil
@author: MBarros
@since: 16/08/2021
@Uso: KONECTA
/*/
// -------------------------------------------------------------------------------------
User Function M460FIM

Local aAreaAtu   := GetArea()
Local aAreaSD2   := SD2->(GetArea())
Local aAreaSF2   := SF2->(GetArea())
Local cChaveSD2  := SF2->( F2_FILIAL+F2_DOC+F2_SERIE+F2_CLIENTE+F2_LOJA )
Local cFilAGG    := xFilial("AGG")
Local cFilAGH    := xFilial("AGH")

AGG->(DbSetORder(1))
AGH->(DbSetORder(1))
IF AGH->( FieldPos("AGH_XTOTAL") > 0 )
    SD2->(DbSetOrder(3))
    SD2->(DbSeek( cChaveSD2,.F.))
    While ! SD2->(Eof()) .AND. cChaveSD2 == SD2->( D2_FILIAL+D2_DOC+D2_SERIE+D2_CLIENTE+D2_LOJA )
        AGG->(dbSeek(cFilAGG+SD2->D2_PEDIDO+SD2->D2_CLIENTE+SD2->D2_LOJA+SD2->D2_ITEMPV))
        While AGG->(!EOF()) .AND. AGG->(AGG_FILIAL+AGG_PEDIDO+AGG_FORNEC+AGG_LOJA+AGG_ITEMPD) == cFilAGG + SD2->D2_PEDIDO + SD2->D2_CLIENTE + SD2->D2_LOJA + SD2->D2_ITEMPV
            IF AGH->(DbSeek(cFilAGH+SD2->D2_DOC+SD2->D2_SERIE+SD2->D2_CLIENTE + SD2->D2_LOJA+AGG->AGG_ITEMPD+AGG->AGG_ITEM)) //AGH_FILIAL+AGH_NUM+AGH_SERIE+AGH_FORNEC+AGH_LOJA+AGH_ITEMPD+AGH_ITEM
				RecLock("AGH",.F.) 
				AGH->AGH_XTOTAL := AGG->AGG_XTOTAL
				AGH->(MsUnlock())
            ENDIF   
            AGG->(DbSkip(+1))
        End
        SD2->(DbSkip(+1))
    END    
ENDIF
RestArea(aAreaSF2)
RestArea(aAreaSD2)
RestArea(aAreaAtu)
Return .T.


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³XF2460I   ºAutor  ³ALCINEI DE OLIVEIRA º Data ³  15/05/07   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³P.E. PARA GRAVAR ACRESCIMO NOS FATURAMENTOS                 º±±
±±º          ³BAIXA TITULOS REF. DESPESAS ACESSORIAS                      º±±
±±º2018-01-29³ESSA PARTE DO PE, SUBSTITUIU O PE SF2460I POIS HAVIA INDICI-º±±
±±º          ³CIOS DE QUE ESTAVA TRAVANDO DURANTE EXECUCAO                º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ MP 8.11 - LANIGER                                          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function xF2460I()

Local _Area     := GetArea()
Local aPedidos  := {}
Local cPvVertico:= Space(Len(SF2->F2_XPVSITE))
Local nIxbMb    := 0
Local nX        := 0 


IF IsInCallStack("MANFS2NFS")  // Rotina de importacao XML nao tem pedidos
   Return .T.
Endif

// Verifica e baixa as despesas acessorias agregadas ao pedido
IF cEmpAnt == "01" //Somente para a empresa LNG
	// remove campo utilizado para tratamento de MT
	If SF2->F2_EST == "MT"
		RecLock("SF2",.F.)
		SF2->F2_SEQCAR := ""
		SF2->(msUnlock())
	EndIf
Endif

IF cEmpAnt $ "01/07/06/08" //Somente para a empresa LNG e FHG e TGF
	
	DBSelectArea("SZM")
	DBSetOrder(1)
	_cQuery := "SELECT D2_PEDIDO FROM "+RetSqlName("SD2")+" WHERE D_E_L_E_T_ = '' "
	_cQuery += "AND D2_DOC = '"+SF2->F2_DOC+"' AND D2_SERIE = '"+SF2->F2_SERIE+"' "
	_cQuery += "AND D2_CLIENTE = '"+SF2->F2_CLIENTE+"' AND D2_LOJA = '"+SF2->F2_LOJA+"' "
	_cQuery := ChangeQuery(_cQuery)
	
	if Select("TRBSD2") > 0
		TRBSD2->(DBCloseArea())
	Endif
	
	DBUseArea(.T.,"TOPCONN",TCGenQry(,,_cQuery),"TRBSD2",.t.,.t.)
	
	DBSelectArea("TRBSD2")
	aPedidos := {}
	While !Eof()
		IF ASCAN(aPedidos,TRBSD2->D2_PEDIDO) == 0
			AADD(aPedidos,TRBSD2->D2_PEDIDO)
		ENDIF
		DBSelectArea("TRBSD2")
		DBSkip()
	Enddo
	if Select("TRBSD2") > 0
		TRBSD2->(DBCloseArea())
	Endif
	
	For nIxbMB := 1 To Len(aPedidos)
			
		SUA->(DBSetOrder(8))
		IF SUA->(FieldPos("UA_X_STPV")) > 0 .AND. SUA->(DBSeek(xFilial("SUA")+aPedidos[nIxbMB],.F.))
			//Grava Status Pedido no Vertico
			IF SUA->(FieldPos("UA_XPVSITE")) > 0 .AND. ! Empty(SUA->UA_XPVSITE)
				cPvVertico := SUA->UA_XPVSITE
				U_GrvStVer(StrZero(Val(SUA->UA_XPVSITE),15,0),301,"Efetuado Faturamento em: "+DTOC(dDataBase)+" "+Time()+" hs.")  //301 Faturado
			ENDIF
		ENDIF
			/*
		DBSelectArea("SZM")
		DBSetOrder(1)
		IF DBSeek(xFilial("SZM")+aPedidos[nIxbMB],.F.)
			While ! Eof() .AND. aPedidos[nIxbMB]==SZM->ZM_PEDIDO
				RecLock("SZM",.F.)
				SZM->ZM_SERIE := SF2->F2_SERIE
				SZM->ZM_DOC   := SF2->F2_DOC
				IF SZM->ZM_TIPO == "F"  // Frete
					SZM->ZM_TRANSP  := SF2->F2_TRANSP
					IF SF2->F2_FRETE > 0.00
						SZM->ZM_VALFRE  := SF2->F2_FRETE
					ENDIF
				ENDIF
				MsUnLock()
				DBSelectArea("SZM")
				DBSkip(+1)
			END
		ENDIF
		*/
	NEXT
	
	RestArea(_Area)
	
	if cEmpAnt == "01"	// somente LNG
		_fVerifDSP()
	Endif
	
	// Incluido em 02-09-10 por R.Almeida para tratamento dos dado do volume
	// esse tratamento foi excluido do ponto M460MARK
	
	If SF2->F2_SERIE <> "TST"
		
		//Calcula a quantidade de volumes embalados.
		aVolume  := {}
		nVolume  := fCalcDadosNF(SF2->F2_DOC,SF2->F2_SERIE)
		
		DEFINE MSDIALOG odlg TITLE "Dados do Pedido" FROM 0,0 TO 404,450 /*OF odlg*/ PIXEL //STYLE DS_MODALFRAME STATUS
		@ 0.5,0.5 TO 12.9,28 LABEL "Informe os dados"
		
		@ 020,010  SAY "Pedido"		  OF odlg PIXEL
		@ 020,082  SAY "Emissão" 	  OF odlg PIXEL
		@ 035,010  SAY "Cliente"	   	  OF odlg PIXEL
		@ 052,010  SAY "Tp.Frete" 	  OF odlg PIXEL
		@ 067,010  SAY "Peso Líquido"  OF odlg PIXEL
		@ 087,010  SAY "Peso Bruto" 	  OF odlg PIXEL
		@ 107,010  SAY "Volume"+IIF(nVolume>1,"s","") OF odlg PIXEL
		@ 127,010  SAY "Espécie" 	  OF odlg PIXEL
		@ 147,010  SAY "Mens.Padrão 1" OF oDlg PIXEL
		@ 167,010  SAY "Mens.Padrão 2" OF oDlg PIXEL
		
		cNumPed := SC5->C5_NUM
		cTpfrete:= SC5->C5_TPFRETE
		nPesol  := SC5->C5_PESOL
		nPesoBr := SC5->C5_PBRUTO
		nVolume := IIF(nVolume==0,SC5->C5_VOLUME1,nVolume)
		cEspecie:= SC5->C5_ESPECI1
		dEmissao:= SC5->C5_EMISSAO
		cCliente:= SC5->C5_CLIENTE
		cMenPad1:= Space(03)
		cMenPad2:= Space(03)
		
		@ 018,030  MSGET oNumPed  VAR cNumPed   SIZE 035,10 OF odlg PIXEL COLOR CLR_HRED WHEN .F.
		@ 018,110  MSGET oEmissao VAR dEmissao  SIZE 035,10 OF odlg PIXEL COLOR CLR_HRED WHEN .F.
		@ 033,030  MSGET oCliente VAR cCliente  SIZE 150,10 OF odlg PIXEL COLOR CLR_HRED WHEN .F.
		@ 048,050  MSGET oTpFrete VAR cTpFrete  SIZE 020,10 OF odlg PIXEL COLOR CLR_HRED WHEN .F. // Valid Pertence("CFTS")
		@ 065,050  MSGET oPesoL   VAR nPesoL    SIZE 050,10 OF odlg PIXEL COLOR CLR_HRED  Picture "@E 999,999.99" VALID Positivo()
		@ 085,050  MSGET oPesoBr  VAR nPesoBr   SIZE 050,10 OF odlg PIXEL COLOR CLR_HRED  Picture "@E 999,999.99" VALID Positivo()
		@ 105,050  MSGET oVolume  VAR nVolume   SIZE 040,10 OF odlg PIXEL COLOR CLR_HRED  Picture "99999" VALID Positivo()
		@ 125,050  MSGET oEspecie VAR cEspecie  SIZE 150,10 OF odlg PIXEL COLOR CLR_HRED  picture "@X"
		@ 145,050  MSGET oMenPad1 VAR cMenPad1  F3 "SM4"  SIZE 050,10 OF oDlg PIXEL COLOR CLR_HRED  picture "@!" VALID Vazio() .Or. ExistCpo("SM4")
		@ 165,050  MSGET oMenPad2 VAR cMenPad2  F3 "SM4"  SIZE 050,10 OF oDlg PIXEL COLOR CLR_HRED  picture "@!"  VALID Vazio() .Or. ExistCpo("SM4")
		@ 18.2,024 BUTTON "Confirma"   SIZE 34,15 ACTION( allwaysTrue(),odlg:End())
		@ 18.2,045 BUTTON "Vis.Pedido" SIZE 34,15 ACTION( U_PlanFin(cNumPed))
		ACTIVATE DIALOG odlg CENTERED
		
		DBSelectArea("SF2")
		RecLock("SF2",.F.)
		SF2->F2_PLIQUI  := nPesoL
		SF2->F2_PBRUTO  := nPesoBr
		SF2->F2_VOLUME1 := nVolume
		SF2->F2_ESPECI1 := cEspecie
		SF2->F2_XPVSITE := cPvVertico  // Grava Numero do Pedido Vertico
		SF2->F2_PERCATM	:= Posicione("SA1",1,xFilial("SA1") + SF2->(F2_CLIENTE+F2_LOJA),"A1_PERCATM")
		MsUnlock()
		
		If SF2->F2_EST == "MT" .And. nPesoL == 0 .And. cEmpAnt == "01"
			For nX := 1 to len(aVolume)
				CB6->(DBSetOrder(1))
				CB6->(DBSeek(xFilial("CB6")+aVolume[nX]))
				RecLock("CB6",.F.)
				CB6->CB6_NOTA	:= _cDoc
				CB6->CB6_SERIE	:= _cSerie
				CB6->(MsUnlock())
			Next
		EndIf
		
		DBSelectArea("SD2")
		DBSetOrder(3) // Filial + Doc + Serie
		If DBSeek(xFilial("SD2")+SF2->(F2_DOC+F2_SERIE),.f.)
			DBSelectArea("SC5")
			DBSetOrder(1)
			If DBSeek(xFilial("SC5")+SD2->D2_PEDIDO,.F.)
				If Empty(SC5->C5_MENPAD) .and. !Empty(cMenPad1)
					RecLock("SC5",.F.)
					SC5->C5_MENPAD := cMenPad1
					msUnlock()
				EndIf
				If Empty(SC5->C5_MENPAD1) .and. !Empty(cMenPad2)
					RecLock("SC5",.F.)
					SC5->C5_MENPAD1 := cMenPad2
					msUnlock()
				EndIf
			EndIf
		EndIf
		
	EndIf
	
Endif

DBSelectArea("SE1")
DBSetOrder(2)
DBSeek(xFilial("SE1")+SF2->F2_CLIENTE+SF2->F2_LOJA+SF2->F2_PREFIXO+SF2->F2_DOC)

SA1->(DBSetOrder(1))
SA1->(DBSeek(XFilial("SA1")+SF2->(F2_CLIENTE+F2_LOJA)))

IF SA1->A1_TRFBOLE <> "1"
	RestArea(_Area)
	Return()
Endif

While !Eof() .AND. SE1->E1_CLIENTE+SE1->E1_LOJA+SE1->E1_PREFIXO+SE1->E1_NUM == SF2->F2_CLIENTE+SF2->F2_LOJA+SF2->F2_PREFIXO+SF2->F2_DOC .AND. SE1->E1_FILIAL == XFILIAL("SE1")
	
	IF Alltrim(SE1->E1_TIPO) <> "NF"
		DBSkip()
		Loop
	Endif
	
	RecLock("SE1",.F.)
	SE1->E1_ACRESC   :=GetMV("MV_LNGBOLE")
	SE1->E1_SDACRESC :=GetMV("MV_LNGBOLE")
	msUnlock()
	
	DBSkip()
Enddo

RestArea(_Area)

Return()


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³SF2460I   ºAutor  ³Microsiga           º Data ³  10/27/10   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function _fVerifDSP()
Local _cArea   := GetArea()

/// Verifica se o cliente tem despesas acessorias em aberto no financeiro
SUA->(DBSetOrder(2))
IF !SUA->(DBSeek(XFilial("SUA")+SF2->(F2_SERIE+F2_DOC)))
	Return()
ENDIF

_cQuery  := ""
_cArqTRB := CriaTrab(nil,.f.)

_cQuery := "SELECT * FROM "+RetSqlName("SE1")+" WHERE D_E_L_E_T_ = '' AND E1_FILIAL = '"+XFilial("SE1")+"' AND E1_NUMTLV = '"+SUA->UA_NUM+"' "
_cQuery += "AND E1_SALDO > 0 AND E1_EMISSAO <= '"+Dtos(dDataBase)+"' "
_cQuery := ChangeQuery(_cQuery)

DBUseArea(.T.,"TOPCONN",TCGenQry(,,_cQuery),_cArqTRB,.t.,.t.)

While !(_cArqTRB)->(Eof())
	
	_fBaixa((_cArqTRB)->E1_PREFIXO,(_cArqTRB)->E1_NUM,(_cArqTRB)->E1_PARCELA,(_cArqTRB)->E1_TIPO,(_cArqTRB)->E1_CLIENTE,(_cArqTRB)->E1_LOJA,(_cArqTRB)->E1_SALDO,SF2->F2_DOC)
	
	(_cArqTRB)->(DBSkip())
Enddo

(_cArqTRB)->(DBCloseArea())

RestArea(_cArea)
Return()

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³SF2460I   ºAutor  ³Microsiga           º Data ³  10/27/10   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function _fBaixa(_cPref,_cNum,_cParc,_cTipo,_cCliente,_cLoja,_nValor,_cDoc)

Local aTit     := {}
Local _lRet    := .T.
Local aAreaAtu := GetArea()
Local aAreaSE1 := SE1->(GetArea())                

Private cArqLog   := "\WorkFlow\SF2460I_Baixa_DSP_"+Substr(DTOS(MSDATE()),1,6)+".Log"

// 10/03/2016 - MBARROS Posiciono no Titulo SE1 da DSP pois mesmo informando o titulo correto na Execauto ele esta baixando a ultima parcela do Cliente no Faturamento.

Console(Replicate("=",80))
Console("Usuario: "+UsrFullName( RetCodusr() )+" Data: "+DTOC(dDataBase) +" Hora: "+Time() )
Console("Posicao do SE1 Antes     => Prefixo: "+SE1->E1_PREFIXO+" Numero: "+SE1->E1_NUM+" Parcela: "+SE1->E1_PARCELA+" Tipo: "+SE1->E1_TIPO+" Cliente: "+SE1->E1_CLIENTE+" Loja: "+SE1->E1_LOJA )

SE1->( DBSetorder(1))
SE1->( DBSeek(xFilial("SE1")+_cPref+_cNum+_cParc+_cTipo+_cCliente+_cLoja))

Console("Dados Passado na Execauto=> Prefixo: "+_cPref+" Numero: "+_cNum+" Parcela: "+_cParc+" Tipo: "+_cTipo+" Cliente: "+_cCliente+" Loja: "+_cLoja )
Console("Posicao do SE1 Depois    => Prefixo: "+SE1->E1_PREFIXO+" Numero: "+SE1->E1_NUM+" Parcela: "+SE1->E1_PARCELA+" Tipo: "+SE1->E1_TIPO+" Cliente: "+SE1->E1_CLIENTE+" Loja: "+SE1->E1_LOJA )

AADD(aTit , {"E1_PREFIXO"	, _cPref	, NIL})
AADD(aTit , {"E1_NUM"		, _cNum		, NIL})
AADD(aTit , {"E1_PARCELA"	, _cParc	, NIL})
AADD(aTit , {"E1_TIPO"		, _cTipo	, NIL})
AADD(aTit , {"E1_CLIENTE"	, _cCliente	, NIL})
AADD(aTit , {"E1_LOJA"		, _cLoja	, NIL})
AADD(aTit , {"AUTMOTBX"		, "DSP"		, NIL})
AADD(aTit , {"AUTDTBAIXA"	, dDataBase	, NIL})
AADD(aTit , {"AUTDTCREDITO" , dDataBase	, NIL})
AADD(aTit , {"AUTHIST"		, "Desp. Faturadas na NF "+_cDoc ,NIL})
AADD(aTit , {"AUTVALREC"	, _nValor	, NIL })

Pergunte("FIN070",.F.)

INCLUI         := .T.
lMsErroAuto    := .F.
lMsHelpAuto    := .T.

Begin Transaction
MSExecAuto({|x, y| FINA070(x, y)}, aTit, 3)

If lMsErroAuto
	Console("HOUVE ERRO NA MSEXECAUTO")
	If (__lSX8)
		RollBackSX8()
	EndIf
	_lRet := .F.
	MostraErro()
	DisarmTransaction()
	Break
Else
	If (__lSX8)
		ConfirmSX8()
	EndIf
	Console("TITULO DSP BAIXADO")
EndIf

End Transaction

RestArea(aAreaSE1)
RestArea(aAreaAtu)
Return(_lRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ Console  ºAutor  ³Mauricio de Barros  º Data ³ 23/05/2005  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Efetua a Gravacao do Log WorkFlow - P3                     º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function Console(ctxt)

Local nHdl2    := 0
Local cLogBody := ""

if ctxt == NIL
	ctxt := '-'
endif

nHdl2:= FOPEN(cArqLog,2)

IIF(nHdl2 > 0,,nHdl2:=MSFCREATE(cArqLog,0))

FSeek(nHdl2,0,2)

IF cTxt == "-"
	cLogBody := Replicate("-",080)+chr(13) + chr(10)
Else
	cLogBody := DTOC(MSDATE())+"|"+Time()+"|Thread: "+Str(ThreadID())+"|Usuario: "+UsrFullName(RetCodUsr())+"|MT460FIM - "+cTxt + chr(13) + chr(10)
Endif

Fwrite(nHdl2,cLogBody,len(cLogBody))
FCLOSE(nHdl2)

Return


//////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
Static Function fCalcDadosNF(cDoc,cSerie)
//////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
Local aArea    := GetArea()
Local cOrdSep := ""
Local nTotVol := 0

cQuery := " SELECT DISTINCT C9_ORDSEP FROM "+RetSqlName('SC9')+" SC9"
cQuery += " WHERE C9_FILIAL='"+xFilial("SC9")+"' AND SC9.D_E_L_E_T_=' '"
cQuery += " AND C9_NFISCAL='"+cDoc+"'AND C9_SERIENF='"+cSerie+"'"
cQuery := ChangeQuery(cQuery)
DBUseArea(.T.,'TOPCONN',TCGENQRY(,,cQuery),"QrySC9",.F.,.T.)
While !Eof()
  cOrdSep += IIF(Empty(cOrdSep),"'"+QrySC9->C9_ORDSEP+"'",",'"+QrySC9->C9_ORDSEP+"'")
  DBSkip()
Enddo
DBCloseArea()
        
IF !Empty(cOrdSep)
   aVolumes := {}
   cQuery  := " SELECT DISTINCT CB9_VOLUME FROM "+RetSqlName('CB9')+" CB9"
   cQuery  += " WHERE CB9_FILIAL='"+xFilial("CB9")+"' AND CB9.D_E_L_E_T_=' '"
   cQuery  += " AND CB9_ORDSEP IN ("+cOrdSep+")"
   cQuery  := ChangeQuery(cQuery)
   DBUseArea(.T.,'TOPCONN',TCGENQRY(,,cQuery),"QryCB9",.F.,.T.)
   While !Eof()
     AAdd(aVolumes,QryCB9->CB9_VOLUME)
     DBSkip()
   Enddo
   DBCloseArea()
   nTotVol := Len(aVolumes)
Endif

RestArea(aArea)

Return(nTotVol)
