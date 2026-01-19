#INCLUDE "PROTHEUS.CH"
#INCLUDE "TOTVS.CH"
#INCLUDE "TBICONN.CH"
#INCLUDE "rwmake.ch"
#include "topconn.ch"

User Function P3gaJ5on(lExecA)
	Local cArqJson
	Local lPodeExc :=.T.
	Local oBjImp
	Local f1serie:='U  '
	Private _aLog := {}
	Default lExecA := .F.
	Private lMT101 :=.F.
	if (cModulo ='GCT'  .or. cModulo ='COM')   .and.  !(FWIsInCallStack("MATA140"))  .and. !(FWIsInCallStack("MATA103"))
		lExecA := .T.
		lMt101:=.T.
	endif
	if (cModulo ='GCT'  .or. cModulo ='COM') .and.  FWIsInCallStack("MATA101N")
		lExecA := .T.
		lMt101:=.T.
	endif
	if 	lMT101 .and. cEmpAnt= '02'
		Set(_SET_DATEFORMAT, 'mm/dd/yyyy')
	endif
	if !(lExecA)
		//if TYPE("CNFISCAL") == "U"
		//	lPodeExc :=.F.
		//	MsgAlert("Usar o Shift-F9 somente dentro do incluir", 'Importação de Json Ex' )
		//else
		//	if !(INCLUI)
		lPodeExc :=.F.
		MsgAlert("Origem da chamada desconhecida para esta rotina,", 'Importação de Json Ex' )
		//	endif
		//endif
	endif
	if lPodeExc
		cArqJson:= PegArq()
		if !(Empty(cArqJson))
			lRet:=.F.
			aD1Itens:={}
			oBjImp:= EcoNfePdv():New(cArqJson)
			if oBjImp:nRetErr <> 0
				MsgAlert(oBjImp:cMsgErr, 'Erro ao importar o Json !' )
			else
				if lMT101
					f1serie:=space(3)
				endif
				SF1->( dbSetOrder(1) ) // F1_FILIAL + F1_DOC + F1_SERIE + F1_FORNECE + F1_LOJA + F1_TIPO
				If !(SF1->( dbSeek(xFilial("SF1") + oBjImp:cCNFISCAL+f1serie+oBjImp:cCA100FOR+oBjImp:cCLOJA)))
					cRetAcc	:= PegaAcID()
					lRet:=.T.
					if empty(cRetAcc)
						lRet:= MSGBOX("AccountID está Vazio, Continuar ? ","Atenção","YESNO")
					endif
					if lRet
						aD1Itens:=oBjImp:aOItems
						MsgRun( OemToAnsi("Aguarde. Gerando Notafiscal de Entrada ..."),"Processando",{ || lRet:= ImpNfAut(oBjImp:cCA100FOR,oBjImp:cCLOJA,oBjImp:cCNFISCAL,oBjImp:dDDEMISSAO,oBjImp:cCESPECIE,oBjImp:aOItems,lExecA,cRetAcc)  })
						//	ImpNfAut(oBjImp:cCA100FOR,oBjImp:cCLOJA,oBjImp:cCNFISCAL,oBjImp:dDDEMISSAO,oBjImp:cCESPECIE,oBjImp:aOItems,lExecA)
					endif
				else
					cTxtAlert:="Nota Fiscal ja existente." + CRLF
					cTxtAlert+="Numero: " + oBjImp:cCNFISCAL+ CRLF
					cTxtAlert+="Serie: " + f1serie+ CRLF
					cTxtAlert+="Fornecedor: " + oBjImp:cCA100FOR+ CRLF
					cTxtAlert+="Loja: " + oBjImp:cCLOJA
					MsgAlert(cTxtAlert, "Nota Existente")
				endif
			endif
			FreeObj(oBjImp)
			if lRet .and. lMT101
				lRet:= MSGBOX("Nota (Factura) Gerada no MATA101N,  Gerar Pedido de Venda ?","Atenção","YESNO")
			endif
			if lRet
				if !(U_Json2PV(@_aLog,aD1Itens,cRetAcc,cArqJson))
					//	DisarmTransaction()
				endif
			endif
		endif
	endif
Return

static Function PegArq()
	Local cTipo		:= 'Arquivos .json |*.json'
	Local cNewArq	:= cGetFile( cTipo , 'Selecione o arquivo' )
	IF Empty( cNewArq )
		Return
	EndIf
Return(cNewArq)

static function ImpNfAut(cforn,cLoj,cNfisc,dEmiss,cEspec,aD1Itens,lExecA,cAccKey)
	Local lRetErr:=.F.
	Local cRetErr:=""
	Local aItens:={}
	Local aCab:={}
	Local nx,nY:=1
	Local lMt103 := .F.
	Local lPreNota := .F.
	Local nPosD1_ITNF := 0
	Local nPosD1_TES  := 0
	Local nPosD1_Prod := 0
	Local nPosD1_UM   := 0
	Local nPosD1_QUANT:= 0
	Local nPosD1_VUNIT:= 0
	Local nPosD1_TOTAL:= 0
	Local lRet:=.T.
	private lMSErroAuto   := .F. //-- variável que define que o help deve ser gravado no arquivo de log e que as informações estão vindo à partir da rotina automática.
	//private lMsHelpAuto   := .F. //-- força a gravação das informações de erro em array para manipulação da gravação ao invés de gravar direto no arquivo temporário
	//private lAutoErrNoFile:= .T.
	if empty(cforn)
		MsgAlert("Fornecedor não informado ", "Importador Json")
		return(.F.)
	endif
//	AEVAL(GetPrograms(), { | program | conout(program) } )	


//VEIFICAR DE ONDE VEM, 

	if !(FWIsInCallStack("MATA103")) .and.  !(FWIsInCallStack("MATA140"))  .and. !(lMT101)
		MsgAlert("Não pode ser chamado fora das rotinas MATA103/MATA140/MATA101N", "Chamada de rotina indevida")
		return(.F.)
	endif
	if !(FWIsInCallStack("MATA140")) .and. !(lMT101)
		lMt103 := .T.
		lPreNota := .F.
	endif
	if (FWIsInCallStack("MATA140")) .and. !(lMT101)
		lMt103 := .F.
		lPreNota := .T.
	endif

	if lExecA
		f1serie:='U '
		if lMT101
			f1serie:=space(3)
		endif
		SF1->( dbSetOrder(1) ) // F1_FILIAL + F1_DOC + F1_SERIE + F1_FORNECE + F1_LOJA + F1_TIPO
		If SF1->( dbSeek(xFilial("SF1") + cNfisc + f1serie + cforn + cLoj ))
			cTxtAlert:="Nota Fiscal ja existente." + CRLF
			cTxtAlert+="Numero: " + cNfisc+ CRLF
			cTxtAlert+="Serie: " + f1serie+ CRLF
			cTxtAlert+="Fornecedor: " + cforn+ CRLF
			cTxtAlert+="Loja: " + cLoj
			MsgAlert(cTxtAlert, "Nota Existente")
			return(.F.)
		endif
		if len(alltrim(cAccKey)) > 0
			SZ3->(dbsetorder(1))
			SZ3->(DbSeek( xFilial("SZ3") + cAccKey) )
		endif
		SA2->(dbsetorder(1))
		SA2->(dbseek(xFilial("SA2")+ cforn + cLoj))
		aCab:={}
		aItens:={}

/*
 AADD( aCab, { "F1_FILIAL"   , xFilial("SF1")    , Nil })
    AAdd( aCab, { "F1_FORNECE"  , "000001"          , Nil })    
    AAdd( aCab, { "F1_LOJA"     , "01"              , Nil })    
    AAdd( aCab, { "F1_SERIE"    , "A  "             , Nil })     
    AAdd( aCab, { "F1_DOC"      , cDoc              , Nil })
    AAdd( aCab, { "F1_TIPO"     , "N"               , Nil })
    AAdd( aCab, { "F1_FORMUL"   , "N"               , Nil })
    AAdd( aCab, { "F1_TIPODOC"  , "10"              , Nil })
    AAdd( aCab, { "F1_ESPECIE"  , "NF "             , Nil })
    AAdd( aCab, { "F1_EMISSAO"  , dDataBase         , Nil })
    AAdd( aCab, { "F1_DTDIGIT"  , dDataBase         , Nil })
    AAdd( aCab, { "F1_MOEDA"    , 1                 , Nil })
    AAdd( aCab, { "F1_TXMOEDA"  , 1                 , Nil })
    AAdd( aCab, { "F1_COND"     , "001"             , Nil })
    AAdd( aCab, { "F1_EST"      , "BA"              , Nil })
    AAdd( aCab, { "F1_DUPL"     , cDoc              , Nil })    // Informar título si hay integración financiera
    //AAdd( aCab, { "F1_RG1415" , "01 "             , Nil })    // Dato para localización Argentina
    //AAdd( aCab, { "F1_PROVENT"    , "BA"              , Nil })    // Dato para localización Argentina
    
    // Items    
    AADD( aLin, { "D1_FILIAL"   , xFilial("SD1")    , Nil })
    AADD( aLin, { "D1_ITEM"     , "0001"            , Nil })
    AAdd( aLin, { "D1_COD"      , "000000000000001" , Nil })
    AAdd( aLin, { "D1_UM"       , "UN"              , Nil })
    AAdd( aLin, { "D1_QUANT"    , 1                 , Nil })
    AAdd( aLin, { "D1_VUNIT"    , 10                , Nil })
    AAdd( aLin, { "D1_TOTAL"    , 10                , Nil })
    AAdd( aLin, { "D1_TES"      , "123"             , Nil })
    AAdd( aLin, { "D1_CF"       , "112"             , Nil })
    //AAdd( aLin, { "D1_PROVENT"  , "BA"                , Nil })    // Dato para localización Argentina

    AAdd( aItem, aLin)    

    // Ejecuta Rutina Automática
    MSExecAuto( { |x,y| MATA101N(x,y) }, aCab, aItem, 3 )    
*/



		AADD(aCab,{"F1_FILIAL" , xFilial("SF1") , Nil })
		aAdd(aCab,{"F1_FORNECE"	, cforn      	, Nil })
		aAdd(aCab,{"F1_LOJA"   	, cLoj       	, Nil })
		aAdd(aCab,{"F1_SERIE"  	, f1serie    	, Nil })
		aAdd(aCab,{"F1_DOC"   	, cNfisc     	, Nil })
		aAdd(aCab,{"F1_TIPO"   	, 'N'        	, Nil })
		aAdd(aCab,{"F1_FORMUL" 	, "N"        	, Nil })
		if lMT101
			aadd(aCab,{"F1_TIPODOC" ,"10"			, Nil })
		endif
		aAdd(aCab,{"F1_ESPECIE"	, cEspec     	, Nil })
		aAdd(aCab,{"F1_EMISSAO"	, dEmiss     	, Nil })
		aAdd(aCab,{"F1_DTDIGIT"	, date()      	, NIL })
		aadd(aCab,{"F1_COND"	, SA2->A2_COND	, NIL })
		aAdd(aCab,{"F1_EST"    	, SA2->A2_EST	, Nil })
		aAdd(aCab,{"F1_DUPL"   	, cNfisc     	, Nil })
		aAdd(aCab,{"cNatureza"	,iif((cEmpAnt=='01' .or. cEmpAnt=='05'),'203010086','203010023')	, Nil })
		if lMT101
			//aAdd(aCab,{"F1_MOEDA"   , 1 		, NIL })
			aAdd(aCab,{"F1_TXMOEDA"	, 1 			, NIL })
			
		else
			aAdd(aCab,{"F1_MOEDA"   , 2 		, NIL })
		endif
		aAdd(aCab,{"E2_NATUREZ"	,iif((cEmpAnt=='01' .or. cEmpAnt=='05'),'203010086','203010023')	, Nil })
		/// mv_2dupnat - > IIF(EMPTY(SA2->A2_NATUREZ),'203010023',SA2->A2_NATUREZ)
		for nx:=1 to len(aD1Itens)
			azD1:=aD1Itens[nx]
			aItem	:={}
			cCFOP := ''
			cProduto:= azD1[1,2]
			nValFrt	:= azD1[4,2]
			SB1->(dbSetOrder(1))
			SB1->(dbSeek(xFilial("SB1")+cProduto))
			AADD(aItem,{"D1_FILIAL"   	, xFilial("SD1")    , Nil })
			aAdd(aItem,{"D1_ITEM" 		, StrZero( nx,TamSx3("D1_ITEM")[1]) , NIL})
			aAdd(aItem,{"D1_COD"  		, cProduto    		, NIL})
			aAdd(aItem,{"D1_UM"  		, SB1->B1_UM   		, NIL})
			aAdd(aItem,{"D1_QUANT" 		, 1     			, NIL})
			aAdd(aItem,{"D1_VUNIT" 		, nValFrt    		, NIL})
			aAdd(aItem,{"D1_TOTAL" 		, nValFrt    		, NIL})
			If !lPreNota
				IF EMPTY(SB1->B1_TE)
					//aAdd(aItem,{"D1_TES", '002' , NIL})    // #RETIRAR TESTE MATA101N#
					//cCFOP := posicione('SF4',1,xFilial('SF4')+'002','F4_CF')
					lRetErr:=.T.
					cRetErr+="Produto "+cProduto+" Sem TES de entrada " + CRLF
					lRet:=.F.
				else
					aAdd(aItem,{"D1_TES", SB1->B1_TE , NIL})
					cCFOP := posicione('SF4',1,xFilial('SF4')+SB1->B1_TE,'F4_CF')
				endif
			EndIf
			if lMT101
				AAdd(aItem,{"D1_CF"       	, cCFOP         , Nil })
			endif
			aadd(aItem,{"D1_EC10D"		, cAccKey		, NIL})
			if !(lRetErr)
				aAdd(aItens, aItem)
			endif
		next
		if !(lRetErr) .and. len(aItens) >0
			Begin Transaction
				lMsErroAuto := .F.
				cFunNant:=FunName()
				If lprenota
					SetFunName("MATA140") // Nota Classificar
					CONOUT("PRE NOTA    "+cNfisc+"/"+f1serie)
					MSExecAuto({|x,y,z,w| MATA140(x,y,z,w)},aCab,aItens,3,.F.)
				elseif lMT101 .and. !(lprenota)
					SetFunName("MATA101N") // FActura
					MSExecAuto( { |x,y| MATA101N(x,y) }, aCab, aItens, 3 )
					CONOUT("NOTA NORMAL US MATA101N  "+cNfisc+"/"+f1serie)
				Else
					SetFunName("MATA103") // Nota Entrada Classificada.
					MSExecAuto({|x,y| mata103(x,y)},aCab,aItens)
					CONOUT("NOTA NORMAL "+cNfisc+"/"+f1serie)
					//				MSExecAuto({|x,y,z,w| MATA103(x,y,z,w)},aCab,aItens,3,.F.)
				EndIf
				If lMSErroAuto
					MostraErro()
					aMsg := GetAutoGRLog()
					cErro :=''
					for nx := 1 to len(aMsg)
						cErro += aMsg[nx] + CRLF
					next nx
					DisarmTransaction()
					lRet:=.f.
					MsgAlert(cErro, "Problemas na gravação !")
				endif
				SetFunName(cFunNant)
			End Transaction
		else
			MSGALERT(cRetErr,"Problemas com os dados!")
		endif
	else
		if FWIsInCallStack("MATA103") .or.  FWIsInCallStack("MATA140")
			nPosD1_ITNF :=  ascan(aHeader,{|x|Alltrim(x[2])=="D1_ITEM"})
			nPosD1_TES  :=  ascan(aHeader,{|x|Alltrim(x[2])=="D1_TES"})
			nPosD1_Prod :=  ascan(aHeader,{|x|Alltrim(x[2])=="D1_COD"})
			nPosD1_UM   :=  ascan(aHeader,{|x|Alltrim(x[2])=="D1_UM"})
			nPosD1_QUANT:=  ascan(aHeader,{|x|Alltrim(x[2])=="D1_QUANT"})
			nPosD1_VUNIT:=  ascan(aHeader,{|x|Alltrim(x[2])=="D1_VUNIT"})
			nPosD1_TOTAL:=  ascan(aHeader,{|x|Alltrim(x[2])=="D1_TOTAL"})
		endif
		if lMt103
			SA2->(dbsetorder(1))
			SA2->(dbseek(xFilial("SA2")+ cforn + cLoj))
			nUsado		:=Len(aHeader)
			CA100FOR	:=cforn
			CLOJA		:=cLOJ
			CUFORIG		:=SA2->A2_EST
			cNATUREZA	:=iif((cEmpAnt=='01' .or. cEmpAnt=='05'),'203010086','203010023')
			//cCondicao	:=SA2->A2_COND
			CNFISCAL	:=cNfisc
			DDEMISSAO	:=dEmiss
			CESPECIE	:=cEspec
			cTipo		:='N'
			cSerie  	:= 'U'
			for nx:=1 to len(aD1Itens)
				azD1:=aD1Itens[nx]
				aItem:={}
				cProduto:= azD1[1,2]
				nValFrt:= azD1[4,2]
				SB1->(dbSetOrder(1))
				SB1->(dbSeek(xFilial("SB1")+cProduto))
				if !(SB1->(eof()))
					For nY := 1 To Len(aHeader)
						If Trim(aHeader[nY][2]) == "D1_ITEM"
							aCols[Len(aCols)][nY] 	:= StrZero(nY,Len(SD1->D1_ITEM))
						Else
							If AllTrim(aHeader[nY,2]) == "D1_ALI_WT"
								aCols[Len(aCols)][nY] := "SD1"
							ElseIf AllTrim(aHeader[nY,2]) == "D1_REC_WT"
								aCols[Len(aCols)][nY] := 0
							Else
								aCols[Len(aCols)][nY] := CriaVar(aHeader[nY][2])
							EndIf
						EndIf
						aCols[Len(aCols)][nUsado+1] := .F.
					Next nY
					nPosLin:=len(aCols)
					aCols[nPosLin,nPosD1_Prod] 	:=  cProduto
					If ExistTrigger("D1_COD")
						RunTrigger(2,Len(aCols),,"D1_COD")
					EndIf
					aCols[nPosLin,nPosD1_UM]   	:=  SB1->B1_UM
					aCols[nPosLin,nPosD1_QUANT]	:=  1
					aCols[nPosLin,nPosD1_VUNIT]	:=  nValFrt
					aCols[nPosLin,nPosD1_TOTAL]	:=  nValFrt
					aCols[nPosLin,nPosD1_TES]	:=  SB1->B1_TE
					MaFisLoad("IT_TES","",Len(aCols))
					MaFisAlt("IT_TES",aCols[Len(aCols)][nPosD1_TES],Len(aCols))
					MaFisToCols(aHeader,aCols,Len(aCols),"MT100")
					If ExistTrigger("D1_TES")
						RunTrigger(2,Len(aCols),,"D1_TES")
					EndIf
					if A103LinOk()
						n:=nx
						aadd(aCols,Array(Len(aHeader)+1))
					else
						MostraErro()
						lRet:=.F.
					endif
				endif
			next
		endif
	endif
return(lRet)






User Function Json2PV(_aLog,aJsItem,cAccPDV,cStrJson)
	local cLog :=''
	local lRet := .T.
 	Default cStrJson := ''
	Private aReturn := { .f., "", "" }
	MsgRun( OemToAnsi("Aguarde. Gerando Pedido de Venda Avulso..."),"Processando",{ || aReturn := CriaPDV(aJsItem,cAccPDV,cStrJson ) })
	If aReturn[1] // Sucesso
		cLog := "Sucesso na geracao do pedido de venda avulso.  " + CRLF
		cLog += aReturn[2]
		cLog += "-----------------------------------------------" + CRLF
	else
		cLog := "Erro na geracao do pedido de venda avulso.     " + CRLF
		cLog += aReturn[2]+ CRLF
		cLog += "-----  Somente Nota foi incluida  -------------" + CRLF
		lRet:=.f.
	EndIf
	aAdd( _aLog, cLog )
	If Len( _aLog ) > 0
		MsgAlert(cLog, 'Geração do Pedido de Venda ' )
		aEval( _aLog, {|x| AutoGrLog( x ) } )
		//MostraErro()
	EndIf
return(lRet)


Static Function CriaPDV(aJsItem,cAccPDV,cStrJson)
	Local aCabPV := {}
	Local aItePedVen := {}
	Local nTamC6_ITE  := TamSx3("C6_ITEM")[1]	// Tamanho do campo item do pedido de venda
	Local nj := 1
	Local aXarea:= GETAREA()
	Local nModuloAnt := nModulo
	Local cLog       := ""
	local cCliente	:=left(cAccPDV,6)
//Local aLog       := {}
	Local nOpcao := 3 // Default operação incluir
	Default cStrJson := ''
	nModulo := 5
	SA1->(dbSetOrder(1))
	SA1->(DbSeek(xFilial("SA1")+cCliente))
// Definicao dos dados do cabecalho do pedido de venda
	cCndPgt:=iif(cEmpAnt=='01'.or. cEmpAnt == '02' .or. cEmpAnt =='05','013',SA1->A1_COND)
	aAdd(aCabPV , { "C5_TIPO"    	, "N",										Nil	} )
	aAdd(aCabPV , { "C5_CLIENTE" 	, SA1->A1_COD,		Nil	} )
	aAdd(aCabPV , { "C5_LOJACLI" 	, SA1->A1_LOJA,		Nil	} )
	aAdd(aCabPV , { "C5_CLIENT"  	, SA1->A1_COD,		Nil	} )
	aAdd(aCabPV , { "C5_LOJAENT" 	, SA1->A1_LOJA,		Nil	} )
	aAdd(aCabPV , { "C5_CONDPAG" 	, cCndPgt ,			Nil	} )
	aAdd(aCabPV , { "C5_NATUREZ"	, iif(cEmpAnt = '02','203010023','101010008'),	Nil	} )
	aAdd(aCabPV , { "C5_FLUXLIC" 	, "2",	Nil	} )
	if SC5->(FIELDPOS( "C5_TPACTIV" )) > 0
		aAdd(aCabPV , { "C5_TPACTIV" 	, SA1->A1_ATIVIDA,	Nil	} )
	endif
	if SC5->(FIELDPOS( "C5_EST" )) > 0
		aAdd(aCabPV , { "C5_EST" 	, SA1->A1_EST,	Nil	} )
	endif
	if SC5->(FIELDPOS( "C5_JSON" )) > 0 .and. len(alltrim(cStrJson)) >0 
		aAdd(aCabPV , { "C5_JSON" 	, cStrJson,	Nil	} )
	endif
	nItem:=0
	For nJ:=1 to len(aJsItem)
		nItem += 1
		aLinha := {}
		azD1	:= aJsItem[nJ]
		cDescri := azD1[2,2]
		cProduto:= azD1[1,2]
		nValFrt	:= azD1[4,2]
		SB1->(dbSetOrder(1))
		SB1->(dbSeek(xFilial("SB1")+cProduto))
		if !(Empty(SB1->B1_TS))
			aAdd( aLinha, { "C6_ITEM"	, StrZero(nItem, nTamC6_ITE),		Nil	} )
			aAdd( aLinha, { "C6_PRODUTO", cProduto		     		,		Nil	} )
			aAdd( aLinha, { "C6_DESCRI" , cDescri		     		,		Nil	} )
			aAdd( aLinha, { "C6_QTDVEN"	, 1        	        		,		Nil	} )
			aAdd( aLinha, { "C6_PRCVEN"	, nValFrt		 			,		Nil	} )
			aAdd( aLinha, { "C6_TES"	, SB1->B1_TS       			,		Nil	} )
			aAdd( aLinha, { "C6_LOCAL"	, SB1->B1_LOCPAD			,		Nil	} )
			aAdd( aLinha, { "C6_EC10C"	, cAccPDV 					,		Nil	} )
			aAdd( aItePedVen, aLinha )
		else

		endif
	Next nJ
	restarea(aXarea)

	if len(aItePedVen) >0
		Begin Transaction
			CfunNant:=FunName()
			SetFunName("MATA410") // Pedido de Venda

			//lAutoErrNoFile := .T.
			lMsErroAuto := .F.
			//lMsHelpAuto	:= .F.

			MSExecAuto({|x,y,z| MATA410(x,y,z)}, aCabPV, aItePedVen, nOpcao)

			If !lMsErroAuto

				If nOpcao == 3 // inclusao

					cLog := "Geracao Pedido de Venda concluido sob numero: " + SC5->C5_NUM + CRLF
				ElseIf nOpcao == 4 // alteracao

					cLog := "Alteracao do Pedido de Venda " + SC5->C5_NUM + " concluido com sucesso."
				ElseIf nOpcao == 5 // exclusao
					cLog := "Exclusao do Pedido de Venda " + SC5->C5_NUM + " concluido com sucesso."
				EndIf

				aReturn[1] := .t.
				aReturn[2] := cLog
				aReturn[3] := SC5->C5_NUM

				ConfirmSX8()
			Else


				//MostraErro()
				cLog := MostraErro("\","F1_DOC.log") // GetAutoGRLog()
				//aEval(aLog,{|x| cLog += x + CRLF})
				aReturn[1] := .f.
				aReturn[2] := cLog
				RollBackSX8()
				DisarmTransaction()
			EndIf
			SetFunname(CfunNant)
		End Transaction
	EndIf

	nModulo := nModuloAnt

	restarea(aXarea)
Return ( aReturn )


Static Function PegaAcID
	Local lSaiOk := .F.
	Private cAccKey := Space(TamSX3('Z3_CODIGO')[1])
	SetPrvt("oDlg2","oSay1","oGet1")
	oDlg2      := MSDialog():New( 100,229,221,656,"Busca Account ID",,,.F.,,,,,,.T.,,,.T. )
	oSay1      := TSay():New( 004,004,{||"Informe o Account ID:"},oDlg2,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,056,008)
	oGet1      := TGet():New( 016,004,{|u| If(PCount()>0,cAccKey:=u,cAccKey)},oDlg2,060,008,X3Picture('Z3_CODIGO'),/*{|| MsgRun( OemToAnsi("Validando AccountID"),"Validando... " +cAccKey ,{ || u_vldACCID(cAccKey) })}*/,,,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"SZ3","cAccKey",,,,)
	oBtn1      := TButton():New( 032,004,"OK",oDlg2,{|| lSaiOk:=.T., oDlg2:End()},037,012,,,,.T.,,"",,,,.F. )
	oBtn2      := TButton():New( 032,044,"Sair ",oDlg2,{|| cAccKey:='',lSaiOk:=.F., oDlg2:End()},037,012,,,,.T.,,"",,,,.F. )
	oDlg2:Activate(,,,.T.)
Return(iif(lSaiOk,cAccKey,Space(TamSX3('Z3_CODIGO')[1])))




	//Exemplo: Vinculando Pedido de Compras a Factura
	//Exemplo de Factura de Entrada - vinculando Pedido de Compras //
User Function EX001()
	Local _aCabec  		:= {}    //Array com dados do cabecalho
	Local _aItens  		:= {}    //Array com dados do item
	Local aLinha   		:= {}    //Array de trabalho
	Private aRecsSF1    := {}    //Array para vinculo de Notas
	Private lMsErroAuto := .f.   //Controle de execucao da Rotina
	//Prepara ambiente de Exemplo //
	PREPARE ENVIRONMENT EMPRESA "99" FILIAL "01" MODULO "COM" TABLES "SF1", "SD1"
	//Cabecalho
	aadd(_aCabec,{"F1_FILIAL","01"})
	aadd(_aCabec,{"F1_DOC","0111"})
	aadd(_aCabec,{"F1_SERIE","UN"})
	aadd(_aCabec,{"F1_FORNECE","1     "})
	aadd(_aCabec,{"F1_LOJA","01"})
	aadd(_aCabec,{"F1_TIPO","N"})
	aadd(_aCabec,{"F1_FORMUL","N"})
	aadd(_aCabec,{"F1_EMISSAO",dDataBase})
	aadd(_aCabec,{"F1_TXMOEDA",1})
	aadd(_aCabec,{"F1_COND","1  "})
	aadd(_aCabec,{"F1_TIPODOC","10"})
	//Itens
	aadd(_aItens,{"D1_COD","1",nil})
	aadd(_aItens,{"D1_QUANT",1,nil})
	aadd(_aItens,{"D1_VUNIT",10,nil})
	aadd(_aItens,{"D1_TOTAL",10,nil})
	aadd(_aItens,{"D1_PEDIDO","000001",nil})
	aadd(_aItens,{"D1_ITEMPC","0001",nil})
	aadd(_aItens,{"D1_TES","001",nil})
	aadd(aLinha,_aItens)
	//Executa rotina
	MsExecAuto({|x, y, z| Mata101N(x, y, z)}, _aCabec, aLinha, 3)
	//Finalizacao
	If lMsErroAuto
		MostraErro()
	Endif
	RESET ENVIRONMENT
Return

	//2a) Exemplo: Vinculando Remito de Compras a Factura
	//Exemplo de Factura de Entrada - vinculando a Remito //
User Function EX002()
	Local _aCabec  		:= {}    //Array com dados do cabecalho
	Local _aItens  		:= {}    //Array com dados do item
	Local aLinha   		:= {}    //Array de trabalho
	Private aRecsSF1    := {}    //Array para vinculo de Notas
	Private lMsErroAuto := .f.   //Controle de execucao da Rotina
	//Prepara ambiente de Exemplo //
	PREPARE ENVIRONMENT EMPRESA "99" FILIAL "01" MODULO "COM" TABLES "SF1", "SD1"
	//Cabecalho
	aadd(_aCabec,{"F1_FILIAL","01"})
	aadd(_aCabec,{"F1_DOC","0112"})
	aadd(_aCabec,{"F1_SERIE","UN"})
	aadd(_aCabec,{"F1_FORNECE","1     "})
	aadd(_aCabec,{"F1_LOJA","01"})
	aadd(_aCabec,{"F1_TIPO","N"})
	aadd(_aCabec,{"F1_FORMUL","N"})
	aadd(_aCabec,{"F1_EMISSAO",dDataBase})
	aadd(_aCabec,{"F1_TXMOEDA",1})
	aadd(_aCabec,{"F1_TIPODOC","10"})
	aadd(_aCabec,{"F1_COND","1  "})
	//Itens
	aadd(_aItens,{"D1_COD","1",nil})
	aadd(_aItens,{"D1_QUANT",1,nil})
	aadd(_aItens,{"D1_VUNIT",100,nil})
	aadd(_aItens,{"D1_TOTAL",100,nil})
	aadd(_aItens,{"D1_REMITO","REM-01       ",nil})
	aadd(_aItens,{"D1_SERIREM","UN ",nil})
	aadd(_aItens,{"D1_ITEMREM","0001",nil})
	aadd(_aItens,{"D1_TES","001",nil})
	aadd(aLinha,_aItens)
	//Executa rotina
	MsExecAuto({|x, y, z| Mata101N(x, y, z)}, _aCabec, aLinha, 3)
	//Finalizacao
	If lMsErroAuto
		MostraErro()
	Endif
	RESET ENVIRONMENT
Return

/*
						aAdd( aLinha, { "C6_CCUSTO"	, aPedVenda[nJ][PV_Z2_CC],				Nil	} )
						aAdd( aLinha, { "C6_ITEMCC"	, aPedVenda[nJ][PV_Z2_ITEM],			Nil	} )
						aAdd( aLinha, { "C6_EC05CR"	, aPedVenda[nJ][PV_Z2_EC05],			Nil	} )
						aAdd( aLinha, { "C6_EC06CR"	, aPedVenda[nJ][PV_Z2_EC06],			Nil	} )
						aAdd( aLinha, { "C6_EC08CR"	, aPedVenda[nJ][PV_Z2_EC08],			Nil	} )
						aAdd( aLinha, { "C6_EC09CR"	, aPedVenda[nJ][PV_Z2_EC09],			Nil	} )
						aAdd( aLinha, { "C6_EC10C"	, aPedVenda[nJ][PV_Z2_EC10],			Nil	} )
						aAdd( aLinha, { "C6_EC07CR"	, aPedVenda[nJ][PV_Z2_EC07],			Nil	} )
						aAdd( aLinha, { "C6_CLVL"	, aPedVenda[nJ][PV_Z2_CLASSE],			Nil	} )
						aAdd( aLinha, { "C6_CLORCD"	, aPedVenda[nJ][PV_Z2_CLORCD],			Nil	} )
						aAdd( aLinha, { "C6_CLORCC"	, aPedVenda[nJ][PV_Z2_CLORCC],			Nil	} )
						aAdd( aLinha, { "C6_OPERD"	, aPedVenda[nJ][PV_Z2_OPERD],			Nil	} )
						aAdd( aLinha, { "C6_OPERC"	, aPedVenda[nJ][PV_Z2_OPERC],			Nil	} )
						aAdd( aLinha, { "C6_UNIORC"	, aPedVenda[nJ][PV_Z2_UNIDORC],			Nil	} )
*/



/*
Exemplo do Json importação.

{
  "orderNumber" : "AT-185820382",
  "poNumber" : null,
  "createdDate" : "2022-05-27T14:44:59.891-0500",
  "dueDate" : "2022-08-02T12:04:20.903-0500",
  "billingContact" : {
    "companyName" : "e-Core USA",
    "firstName" : "Joana",
    "lastName" : "Agnoletto",
    "email" : "jo.agnoletto@e-core.com",
    "phone" : "53999997399",
    "taxId" : "34-2064420",
    "address" : {
      "address1" : "1 Barker Ave",
      "address2" : "Floor 1",
      "city" : "WHITE PLAINS",
      "postalCode" : "10601",
      "state" : "NY",
      "country" : "United States of America"
    }
  },
  "technicalContact" : {
    "companyName" : "Revelex Corporation",
    "firstName" : "Jose",
    "lastName" : "Almodovar",
    "email" : "jalmodovar@revelex.com",
    "phone" : "+1 561-988-5588 x 235",
    "taxId" : null,
    "address" : {
      "address1" : "6405 Congress Ave.",
      "address2" : "Suite 120",
      "city" : "Boca Raton",
      "postalCode" : "33487",
      "state" : "FL",
      "country" : "United States of America"
    }
  },
  "currency" : "USD",
  "partnerName" : "e-Core USA",
  "orderItems" : [ {
    "productName" : "Tempo Timesheets - Jira Time Tracking",
    "startDate" : "2022-08-31T00:00:00.000-0500",
    "endDate" : "2023-08-31T00:00:00.000-0500",
    "licensedTo" : "Revelex",
    "description" : "Tempo Timesheets - Jira Time Tracking for JIRA (Server) 250 Users: Commercial License Renewal",
    "edition" : null,
    "cloudSiteHostname" : null,
    "supportEntitlementNumber" : "SEN-3495620",
    "saleType" : "RENEWAL",
    "unitPrice" : 4250.00,
    "platform" : "SERVER",
    "taxExempt" : true,
    "licenseType" : "COMMERCIAL",
    "unitCount" : 250,
    "isTrialPeriod" : false,
    "isUnlimitedUsers" : false,
    "maintenanceMonths" : null,
    "priceAdjustment" : 213.00,
    "upgradeCredit" : 0.00,
    "partnerDiscountTotal" : 213.00,
    "loyaltyDiscountTotal" : 0,
    "discounts" : [ {
      "amount" : 213.00,
      "percentage" : 5.00,
      "reason" : "MPAC_PARTNER_DISCOUNT",
      "type" : "EXPERT"
    } ],
    "total" : 4037.00
  }, {
    "productName" : "draw.io Diagrams for Jira",
    "startDate" : "2022-09-03T00:00:00.000-0500",
    "endDate" : "2023-09-03T00:00:00.000-0500",
    "licensedTo" : "Revelex",
    "description" : "draw.io Diagrams for Jira for Jira Core (Server) 250 Users: Commercial License Renewal",
    "edition" : null,
    "cloudSiteHostname" : null,
    "supportEntitlementNumber" : "SEN-14604520",
    "saleType" : "RENEWAL",
    "unitPrice" : 5.00,
    "platform" : "SERVER",
    "taxExempt" : true,
    "licenseType" : "COMMERCIAL",
    "unitCount" : 250,
    "isTrialPeriod" : false,
    "isUnlimitedUsers" : false,
    "maintenanceMonths" : null,
    "priceAdjustment" : 1.00,
    "upgradeCredit" : 0.00,
    "partnerDiscountTotal" : 1.00,
    "loyaltyDiscountTotal" : 0,
    "discounts" : [ {
      "amount" : 1.00,
      "percentage" : 5.00,
      "reason" : "MPAC_PARTNER_DISCOUNT",
      "type" : "EXPERT"
    } ],
    "total" : 4.00
  }, {
    "productName" : "Hide Time Tracking for JIRA Server",
    "startDate" : "2022-08-10T00:00:00.000-0500",
    "endDate" : "2023-08-10T00:00:00.000-0500",
    "licensedTo" : "Revelex",
    "description" : "Hide Time Tracking for JIRA Server for JIRA (Server) 250 Users: Commercial License Renewal",
    "edition" : null,
    "cloudSiteHostname" : null,
    "supportEntitlementNumber" : "SEN-8080587",
    "saleType" : "RENEWAL",
    "unitPrice" : 200.00,
    "platform" : "SERVER",
    "taxExempt" : true,
    "licenseType" : "COMMERCIAL",
    "unitCount" : 250,
    "isTrialPeriod" : false,
    "isUnlimitedUsers" : false,
    "maintenanceMonths" : null,
    "priceAdjustment" : 10.00,
    "upgradeCredit" : 0.00,
    "partnerDiscountTotal" : 10.00,
    "loyaltyDiscountTotal" : 0,
    "discounts" : [ {
      "amount" : 10.00,
      "percentage" : 5.00,
      "reason" : "MPAC_PARTNER_DISCOUNT",
      "type" : "EXPERT"
    } ],
    "total" : 190.00
  }, {
    "productName" : "Jira Software (Server)",
    "startDate" : "2022-08-31T00:00:00.000-0500",
    "endDate" : "2023-08-31T00:00:00.000-0500",
    "licensedTo" : "Revelex",
    "description" : "Jira Software (Server) 250 Users: Commercial License Renewal",
    "edition" : null,
    "cloudSiteHostname" : null,
    "supportEntitlementNumber" : "SEN-2871011",
    "saleType" : "RENEWAL",
    "unitPrice" : 11990.00,
    "platform" : "SERVER",
    "taxExempt" : true,
    "licenseType" : "COMMERCIAL",
    "unitCount" : 250,
    "isTrialPeriod" : false,
    "isUnlimitedUsers" : false,
    "maintenanceMonths" : null,
    "priceAdjustment" : 600.00,
    "upgradeCredit" : 0.00,
    "partnerDiscountTotal" : 600.00,
    "loyaltyDiscountTotal" : 0,
    "discounts" : [ {
      "amount" : 600.00,
      "percentage" : 5.00,
      "reason" : "PARTNER_DISCOUNT",
      "type" : "EXPERT"
    } ],
    "total" : 11390.00
  }, {
    "productName" : "ScriptRunner for Jira",
    "startDate" : "2022-08-10T00:00:00.000-0500",
    "endDate" : "2023-08-10T00:00:00.000-0500",
    "licensedTo" : "Revelex",
    "description" : "ScriptRunner for Jira for JIRA (Server) 250 Users: Commercial License Renewal",
    "edition" : null,
    "cloudSiteHostname" : null,
    "supportEntitlementNumber" : "SEN-7838784",
    "saleType" : "RENEWAL",
    "unitPrice" : 825.00,
    "platform" : "SERVER",
    "taxExempt" : true,
    "licenseType" : "COMMERCIAL",
    "unitCount" : 250,
    "isTrialPeriod" : false,
    "isUnlimitedUsers" : false,
    "maintenanceMonths" : null,
    "priceAdjustment" : 0.00,
    "upgradeCredit" : 0.00,
    "partnerDiscountTotal" : 0.00,
    "loyaltyDiscountTotal" : 0,
    "discounts" : [ {
      "amount" : 0.00,
      "percentage" : 0.00,
      "reason" : "VENDOR_OPT_OUT",
      "type" : "EXPERT"
    } ],
    "total" : 825.00
  } ],
  "totalExTax" : 16446.00,
  "totalIncTax" : 16446.00,
  "totalTax" : 0.00
}


*/
