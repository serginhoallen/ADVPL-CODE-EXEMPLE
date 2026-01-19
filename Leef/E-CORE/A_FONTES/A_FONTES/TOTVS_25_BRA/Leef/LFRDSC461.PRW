#INCLUDE 'PROTHEUS.CH'
#INCLUDE 'RWMAKE.CH'
#INCLUDE 'FONT.CH'
#INCLUDE 'COLORS.CH'
#Include "Topconn.ch"


User Function RDSC461(_la_marca,_linvert)
	local nx :=1
/************ LEEF ************************/
	Private lSaiRot := .F.   // Varial para definir saida antes da Tela
	Private cQuery	:= ""
	Private _cAlias	:=GetNextAlias()
	Private aCampos	:= {}
/***** Variaveis da Tabela Temporaria ****/
	Private oTable as object
	Private aFields as array
	Private nConnect as numeric
	Private lCloseConnect as logical
	Private oTable2 as object
	Private aFields2 as array
	Private nConnect2 as numeric
	Private lCloseConnect2 as logical
	Private DcAlias as char
	Private PcAlias as char
	Private I_PcAlias as char
	Private cTableName as char
	Private cAreaQuery as char
	Private cQuerySQL as char
/********** Desenvolvimento  - Testes *****/
	Private lCheckRot := .F.  // Para analise da rotina gerando TXTs na Pasta C:\leef
/************ LEEF ************************/
	Private aCoBrw1 := {}
	Private aHoBrw1 := {}
	Private aCoBrw2 := {}
	Private aHoBrw2 := {}
	Private cInfClient
	Private nNDesconto := 0
	Private noBrw1  := 0
	private cIteMark := _la_marca
	Private lInvert  := _linvert
	private lJuntaPed := .F.
	private lJtemDesc := .F.
	Private nTotalNF  :=0
	Private nTotalNFMrk  :=0
	Private nDesconNF  :=0
	Private	cMarca := "OK
	Private wnTotIPI  := 0
	Private wnTotICM   := 0
	Private wnTotNF    := 0
	Private wnTotFrete := 0
	Private wnTotISS   := 0
	Private wnTotMerc  := 0 


	SetPrvt("oDlg1","oSay1","oNDesconto","oBrw1","oBrw2","oPanel1","oInfCliente","oBtn1","oBtn2","oBtn3","cInfCliente")

	cInfCliente:=''
// Alert("LFRDSC461 ThisMark " + ThisMark() + " e cIteMark = " + cIteMark + " e LA_MARCA = "+ _la_marca )
	if !(CriaQuery())
		Alert("Erro query")
		lSaiRot:=.T.
	endif
	if !(lSaiRot)
		DbSelectArea(_cAlias)
		DbGoTop()
		lJuntaPed := JntPedido()
		if lJuntaPed
			// lSaiRot:=.T.
		endif
	endif
	if !(lSaiRot)

		// Tab Temp. dos Produtos
		aKmp :={"C9_PRODUTO","B1_DESC","C6_VALDESC"}  // ,"C6_DESCONT"
		aInd :={{"C9_PRODUTO"},{"B1_DESC"}}
		aCampos:={}
		Aadd(aHoBrw2,{"C9_OK"       ,,"OK",""})
		Aadd(aHoBrw2,{"C9_PRODUTO"  ,,"Cod.Recurso",PesqPict('SC9',"C9_PRODUTO")})
		Aadd(aHoBrw2,{"B1_DESC"     ,,"Recurso"    ,PesqPict('SB1',"B1_DESC")})
		Aadd(aHoBrw2,{"C6_VALDESC"  ,,"Desconto"   ,"@E 999,999.99"})
		// Aadd(aHoBrw2,{"C6_DESCONT"  ,,"%Desc."   ,"@E 99.99999999"})
		aAdd(aCampos,{"C9_OK", "C", 2 ,0})
		For nx:=1 to len(aKmp)
			nTamCmp := iif(Alltrim(aKmp[nx])="B1_DESC",15,TamSx3(aKmp[nx])[1])
			nDecCmp := iif(Alltrim(aKmp[nx])="C6_VALDESC",2,TamSx3(aKmp[nx])[2])
			aAdd(aCampos,{ aKmp[nx], TamSx3(aKmp[nx])[3] , nTamCmp ,nDecCmp})
		Next nx
		PcAlias:=U_LfNwTb(aCampos,aInd,2)
		// Tab Temp. dos Pedidos
		aCampos:={}
		aHoBrw1:={}
		Aadd(aHoBrw1,{"C9_PEDIDO"   ,,"PEDIDO"     ,PesqPict('SC9',"C9_PEDIDO" )})
		Aadd(aHoBrw1,{"C9_PRODUTO"  ,,"Cod.Recurso",PesqPict('SC9',"C9_PRODUTO")})
		Aadd(aHoBrw1,{"B1_DESC"     ,,"Recurso"    ,PesqPict('SB1',"B1_DESC"   )})
		Aadd(aHoBrw1,{"C6_VALOR"    ,,"Total"   ,"@E 999,999.99"})
		Aadd(aHoBrw1,{"C6_VALDESC"  ,,"Desconto"   ,"@E 999,999.99"})
		Aadd(aHoBrw1,{"C6_DESCONT"  ,,"%Desc."   ,"@E 99.99999999"})
		aKmp :={"C9_PEDIDO","C9_PRODUTO","B1_DESC","C9_ITEM","C9_SEQUEN","C9_QTDLIB","C9_PRCVEN","C9_LOTECTL","C5_CONDPAG","C5_TRANSP","C5_CLIENTE","C6_VALDESC","C6_DESCONT","C6_VALOR","C6_PRCVEN" }
		For nx:=1 to len(aKmp)
			nTamCmp := iif(Alltrim(aKmp[nx])="B1_DESC",15,TamSx3(aKmp[nx])[1])
			nDecCmp := iif(Alltrim(aKmp[nx])="C6_VALDESC",2,TamSx3(aKmp[nx])[2])
			aadd(aCampos,{ aKmp[nx], TamSx3(aKmp[nx])[3] , nTamCmp ,nDecCmp})
		Next nx
		aAdd(aCampos,{ "C9RECNO","N" , 10,  0})
		aAdd(aCampos,{ "C6RECNO","N" , 10,  0})
		DcAlias:=U_LfNwTb(aCampos,,1)
		FillTmp(aCampos)
		(_cAlias)->(DbCloseArea())
		ZeraRec()
		DbSelectArea(DcAlias)
		DbGoTop()
		aREtNF:=ECalcNF()
		DbSelectArea(DcAlias)
		DbGoTop()
		JanDsc()
		fTabTem("DcAlias",oTable)
		fTabTem("PcAlias",oTable2)
	endif
Return

Static Function JanDsc
	/*AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA
	 Definicao do Dialog e todos os seus componentes.                        
	AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA*/
	oDlg1      := MSDialog():New( 142,235,577,1055,"Tela de desconto em Nota Fiscal",,,.F.,,,,,,.T.,,,.T. )
	oSay1      := TSay():New( 052,009,{||"Vlr Desconto"},oDlg1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,044,008)
	//Assis - Alterei a mascara(pict) para sem decimal no nNDesconto (variavel  do valor para rateio) - 22/02/21 1651
	oNDesconto := TGet():New( 050,056,{|u| If(PCount()>0,nNDesconto:=u,nNDesconto)},oDlg1,060,008,'@E 999,999.99',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"","nNDesconto",,)
    oBrw1  := MsSelect():New( DcAlias,""     ,"",aHoBrw1,.F.,      ,{068,008,184,396},,, oDlg1,,aCoBrw1)
    oBrw2  := MsSelect():New( PcAlias,"C9_OK","",aHoBrw2,,cMarca,{004,216,064,396},,, oDlg1)
	oBrw2:bAval := { || ( fGetMkA( cMarca ), oBrw2:oBrowse:Refresh() ) }
	oBrw2:oBrowse:lHasMark := .T. 
	oBrw2:oBrowse:lCanAllMark := .F. 
//   Assis 00:28 090920	
	oInfClient := TMultiGet():New( 004,008,{|u| If(PCount()>0,cInfCliente:=u,cInfCliente)},oDlg1,200,040,,,CLR_BLACK,CLR_WHITE,,.T.,"",,,.F.,.F.,.F.,,,.F.,,  )
	oBtn1      := TButton():New( 051,124,"Simular Rateio do Desconto",oDlg1 ,{||SmlRat(nNDesconto)}  ,084,010,,,,.T.,,"",,,,.F. )
	oBtn2      := TButton():New( 192,360,"Sair",oDlg1,{||oDlg1:End()},037,012,,,,.T.,,"",,,,.F. )
	oBtn3      := TButton():New( 192,008,"Aplicar Rateio do desconto nos Pedidos",oDlg1,{||ExeCRat(),oDlg1:End()},120,012,,,,.T.,,"",,,,.F. )
	oNDesconto:SetFocus()
	oDlg1:Activate(,,,.T.,/*{||msgstop('validou!'),.T.}*/,,{||/*msgstop('Acumulando dados'),*/AcmDados()/*,msgstop('Terminou o acumulo')*/,lfRefresh()} )
return Nil 

static Function SmlRat(nNDesconto)
Local cProduto := ''
Local SnNDesconto := 0.00
	Local nDifDesconto := 0.00
	ZeraRec()
	AcmDados()
    ACSelec()  // 
	if nNDesconto < 1
		MsgAlert('Valor de Desconto tem que ser maior que 1' ,'Atenção') 
		return(Nil)
	endif
	if !(TRecMar())
		MsgAlert('Nenhum, Produto/Recurso Marcado para poder ratear o Desconto ' ,'Atenção') 
		return(Nil)
	endif
	DbSelectArea(DcAlias)
	DbGoTop()
	While (DcAlias)->(!Eof())
        cProduto := (DcAlias)->(C9_PRODUTO)
		if !(TaNaLista(cProduto))
     	    (DcAlias)->(dBskip())
     	    loop
		endif
        PercProp   := ((DcAlias)->(C9_QTDLIB*C9_PRCVEN) /  nTotalNFMrk )
		VlrDescC6  := Round((nNDesconto * PercProp),9)
		nVlrDescC6 := ( VlrDescC6 / (DcAlias)->(C9_QTDLIB) )
		SnNDesconto += VlrDescC6
		// ITEM DO PEDIDO 
        reclock(DcAlias,.F.)
  		(DcAlias)->C6_VALDESC := nVlrDescC6
		(DcAlias)->C9_PRCVEN  := ((DcAlias)->(C6_PRCVEN) - nVlrDescC6)
		(DcAlias)->C6_VALOR   := (DcAlias)->(C9_QTDLIB*C9_PRCVEN)
	   	Msunlock()
		// RECURSO 
		DbSelectArea(PcAlias)
		(PcAlias)->(DbGotop())
		While (PcAlias)->(!Eof())
			if ((PcAlias)->(C9_PRODUTO) = cProduto)
				reclock(PcAlias,.F.)
				(PcAlias)->C6_VALDESC :=((PcAlias)->C6_VALDESC+VlrDescC6)
				Msunlock()
			endif
			(PcAlias)->(dBskip())
		enddo
		DbSelectArea(DcAlias)
       (DcAlias)->(dBskip())
	EndDo
	if nNDesconto <> SnNDesconto
   		nDifDesconto:= nNDesconto - SnNDesconto
   		Alert("Difereça de "+ transform(nDifDesconto,"@E 999,999.9999"))
	endif
	SomaDesc()
	ECalcNF()	
	AcmDados()
    ACSelec()  // 
	lfRefresh()
Return(Nil)

static Function ZeraRec()
	DbSelectArea(PcAlias)
	(PcAlias)->(DbGotop())
	While (PcAlias)->(!Eof())
		reclock(PcAlias,.F.)
		(PcAlias)->C6_VALDESC := 0
		Msunlock()
		(PcAlias)->(dBskip())
	enddo
	DbSelectArea(DcAlias)
	(DcAlias)->(DbGotop())
	While (DcAlias)->(!Eof())
		reclock(DcAlias,.F.)
		(DcAlias)->C6_DESCONT := 0
		(DcAlias)->C6_VALDESC := 0
		Msunlock()
		(DcAlias)->(dBskip())
	enddo
Return(Nil)

static Function SomaDesc()
	Local nDesOBr1 := 0
	Local nDesOBr2 := 0
	DbSelectArea(PcAlias)
	(PcAlias)->(DbGotop())
	While (PcAlias)->(!Eof())
		nDesOBr2 += (PcAlias)->C6_VALDESC
		(PcAlias)->(dBskip())
	enddo
	DbSelectArea(DcAlias)
	(DcAlias)->(DbGotop())
	While (DcAlias)->(!Eof())
		nDesOBr1 += (DcAlias)->(C6_VALDESC * C9_QTDLIB)
		(DcAlias)->(dBskip())
	enddo
	cInfCliente+="Desconto distribuido no pedidos   R$ " + transform( nDesOBr1 ,"@E 999,999.99") + CRLF
	cInfCliente+="Desconto distribuido nos Recursos R$ " + transform( nDesOBr2 ,"@E 999,999.99") + CRLF
Return(Nil)

static Function TRecMar()
	local lRetTRM := .F.
	Local cAreaTNL := GetArea()
	DbSelectArea(PcAlias)
	DbGoTop()
	While (PcAlias)->(!Eof())
		if (PcAlias)->(C9_OK) =  "OK"
			lRetTRM := .T.
		endif
		(PcAlias)->(dBskip())
	EndDo
	if (lRetTRM)
	    ACSelec()  // 
		// cInfCliente+="Selecionados/Base Calculo Proporção R$ " + transform( nTotalNFMrk ,"@E 999,999.99") + CRLF
	endif
	restArea(cAreaTNL )
	lfRefresh()
return(lRetTRM)

Static Function  ACSelec()
    nTotalNFMrk:=0
	DbSelectArea(DcAlias)
	DbGoTop()
	While (DcAlias)->(!Eof())
		if !(TaNaLista((DcAlias)->(C9_PRODUTO)))
			(DcAlias)->(dBskip())
			loop
		endif
		nTotalNFMrk += (DcAlias)->(C9_QTDLIB*C9_PRCVEN)
		(DcAlias)->(dBskip())
	EndDo
Return

static Function lfRefresh()
	DbSelectArea(PcAlias)
	DbGoTop()
	DbSelectArea(DcAlias)
	DbGoTop()
	oBrw1:oBrowse:Refresh()
	oBrw2:oBrowse:Refresh()
	oInfClient:Refresh()
Return(NIL)

Static Function TaNaLista(cProduto)
	Local cAreaTNL := GetArea()
	Local lTNL     := .F.
	DbSelectArea(PcAlias)
	(PcAlias)->(DbGotop())
	While (PcAlias)->(!Eof())
		if ((PcAlias)->(C9_PRODUTO) = cProduto)
			if (PcAlias)->(C9_OK)<>space(2)
				lTNL:=.T.
				// Alert(cProduto+" Tá na Lista!")
			endif
		endif
		(PcAlias)->(DbSkip())
	enddo
	restArea(cAreaTNL )
Return(lTNL)

static Function AcmDados
	Local Nrecurso := 0
	Local cAreaACM := GetArea()
	cInfCliente:=''
	nDesconNF:=0.00
	nTotalNF:=0.00
	DbSelectArea(DcAlias)
	DbGoTop()
	While (DcAlias)->(!Eof())
		nTotalNF += (DcAlias)->(C9_QTDLIB*C9_PRCVEN)
		(DcAlias)->(dBskip())
	EndDo
	cInfCliente+="Previsao Valor de Mercad.  R$  " + transform(wnTotMerc,"@E 999,999.99") + CRLF
	cInfCliente+="Previsao Valor do ISS      R$  " + transform(wnTotISS,"@E 999,999.99") + CRLF
	cInfCliente+="Previsao Valor Total da NF R$  " + transform(wnTotNF,"@E 999,999.99") + CRLF
	DbSelectArea(PcAlias)
	DbGoTop()
	While (PcAlias)->(!Eof())
		Nrecurso++
		(PcAlias)->(dBskip())
	EndDo
	cInfCliente+="Com ("+str(Nrecurso,3)+")Produto(s)/Recurso(s) para Ratear o desconto  " + CRLF
	DbGoTop()
	RestArea(cAreaACM)
Return(Nil)

static Function FillTmp(aCampos)  // Funçao para preencher Tabela temporario com os dados da Query
	Local nPosProduto := 0
	Local CProduto    :=""
	Local ccCampos    :={"C9_PRODUTO","B1_DESC","C6_VALDESC","C6_DESCONT"}
	local nx :=1
	DbSelectArea(_cAlias)
	DbGoTop()
	While (_cAlias)->(!Eof())
		nPosProduto :=ascan(aCampos,{|x| x[1]=="C9_PRODUTO"})
		CProduto:="(_cAlias)->("+aCampos[nPosProduto,1]+")"
		CProduto := &CProduto
		(DcAlias)->(DBAppend())
		For nx:=1 to Len(aCampos)
			OCampo:="(_cAlias)->("+aCampos[nx,1]+")"
			DCampo:="(DcAlias)->("+aCampos[nx,1]+")"
//		 Alert(str(nx)+"-Campo ->"+aCampos[nx,1])
			&DCampo:=iif(Alltrim(aCampos[nx,1])="B1_DESC",left(&OCampo,15),&OCampo)

		Next nx
		(DcAlias)->(DBCommit())
		DbSelectArea(PcAlias)
		DbSetOrder(1)
		if !(Dbseek(CProduto) )
			(PcAlias)->(DBAppend())
			(PcAlias)->(C9_OK):= "OK"
			For nx:=1 to Len(ccCampos)
				OCampo:="(_cAlias)->("+ccCampos[nx]+")"
				DCampo:="(PcAlias)->("+ccCampos[nx]+")"
				&DCampo:=iif(Alltrim(ccCampos[nx])="B1_DESC",left(&OCampo,15),&OCampo)
			Next nx
			(PcAlias)->(DBCommit())
		endif
		DbSelectArea(_cAlias)
		(_cAlias)->(dBskip())
	EndDo
	(PcAlias)->(DbGoTop())
	(DcAlias)->(DbGoTop())
Return Nil



Static Function  CriaQuery
	Local lOkRet :=.T.
	Local cQuery := ""
	cQuery := " SELECT DISTINCT SC9.C9_PEDIDO,SC9.C9_PRODUTO,SC9.C9_ITEM,SC9.C9_SEQUEN,SC9.C9_QTDLIB,SC9.C9_PRCVEN,SC6.C6_PRCVEN,(SC9.C9_PRCVEN * SC9.C9_QTDLIB) AS C6_VALOR,SC9.C9_LOTECTL,SC9.R_E_C_N_O_ AS C9RECNO,SC9.C9_OK,"
	cQuery += " SC6.C6_VALDESC,SC6.C6_TES, SC6.R_E_C_N_O_ AS C6RECNO,SC6.C6_DESCONT,"
	cQuery += " SC5.C5_FRETE,SC5.C5_CONDPAG,SC5.C5_TRANSP,SC5.C5_CLIENTE,SB1.B1_DESC "
	cQuery += " FROM "+RetSqlName('SC9')+" AS SC9 "
	cQuery += " INNER JOIN "+RetSqlName('SC5')+" AS SC5 ON SC9.C9_PEDIDO = SC5.C5_NUM "
	cQuery += " INNER JOIN "+RetSqlName('SC6')+" AS SC6 ON (SC6.C6_ITEM = SC9.C9_ITEM) AND (SC6.C6_PRODUTO = SC9.C9_PRODUTO) AND (SC6.C6_NUM = SC9.C9_PEDIDO) "
	cQuery += " INNER JOIN "+RetSqlName('SB1')+" AS SB1 ON SC9.C9_PRODUTO = SB1.B1_COD "
	cQuery += " WHERE SC9.C9_FILIAL = '"+xFilial("SC9")+"' "
	cQuery += "   AND SC9.C9_NFISCAL = '         ' "
	If ( lInvert )
		cQuery += "  AND SC9.C9_OK<>'"+cIteMark+"' "
	Else
		cQuery += "  AND SC9.C9_OK='"+cIteMark+"' "
	EndIf
	cQuery += " AND  SC9.C9_OK <> '' "
	cQuery += " AND  SC9.C9_BLEST<>'10' "
	cQuery += " AND  SC9.C9_BLEST<>'ZZ' "
	cQuery += " AND  SC9.C9_BLCRED<>'10' "
	cQuery += " AND  SC9.C9_BLCRED<>'ZZ' "
// novo  
	cQuery += "   AND SC9.D_E_L_E_T_ <> '*' "
	cQuery += "   AND SC5.D_E_L_E_T_ <> '*' "
	cQuery += "   AND SC6.D_E_L_E_T_ <> '*' "
	cQuery += "   ORDER BY SC9.C9_PEDIDO,SC9.C9_ITEM"
	TCQUERY cQuery NEW ALIAS (_cAlias)
	if lCheckRot
		MemoWrit( "C:\Temp\LFRDSC461.TXT" , cQuery )
	endif
	if TstVazio(_cAlias)
		lOkRet :=.F.
	endif
return(lOkRet)

static Function TstVazio(_cAlias)
	Local lRetVaz:=.F.
	if (Select(_cAlias)) > 0
		DbSelectArea(_cAlias)
		DbGoTop()
		lRetVaz:= iif(((_cAlias)->(Eof())),.T.,.F.)
	else
		lRetVaz:=.T.
	endif
	if lRetVaz
		MsgAlert('Problemas ao gerar consulta dos pedidos Selecionados a mrc na SC9 é '+ SC9->C9_OK +  ' e o cIteMark é = ' + cIteMark + '  Selcione os pedidos novamente' ,'Ateno')
	endif
Return(lRetVaz)

static Function JntPedido
	Local _NAOJUNTA  := .F.
	DbSelectArea(_cAlias)
	DbGoTop()
	_XCOMP:= (_cAlias)->C5_CONDPAG+(_cAlias)->C5_TRANSP+(_cAlias)->C5_CLIENTE
	While (_cAlias)->(!Eof())
		if  ((_cAlias)->C5_CONDPAG+(_cAlias)->C5_TRANSP+(_cAlias)->C5_CLIENTE) <> _XCOMP
			_NAOJUNTA  := .T.
		endif
		nTotalNF += (_cAlias)->C6_VALOR
		(_cAlias)->(dBskip())
	EndDo
	if _NAOJUNTA
		MsgAlert('Os Peedidos Não Serão Agçutinados em Unica Nota. - VERIFIQUE  (CLIENT,TRANSP,COND) ' ,' Atençao')
	endif
Return(_NAOJUNTA)

//********************************************************************************//
//****************************** Funoes da Tabela Temporaria ********************//
//********************************************************************************//

User function LfNwTb(_LfaCmp,_LfaInd,_nTAbela) // Função para criar Tabela temporaria
// _nTabela - Numero da tabela usada(1- Tabela dos pedidos selecionados /  2 - tabela dos produtos  )
// _LfaCmp - Parametro array com os Array mutlidimensinal de 4 posições - NOM_CAMPO,TIPO,TAMANHO,DECIMAL
// _LfaInd - Parametro array com os ccampos para indices 
// Esse bloco efetua a conexo com o DBAccess caso a mesma ainda no exista
	Local TmpAlias as char
	Local x:= 0
	Default _LfaInd :={}
	if TCIsConnected()
		if _nTAbela =1
			nConnect := TCGetConn()
			lCloseConnect := .F.
		else
			nConnect2 := TCGetConn()
			lCloseConnect2 := .F.
		endif
	else
		if _nTAbela =1
			nConnect := TCLink()
			lCloseConnect := .T.
		else
			nConnect2 := TCGetConn()
			lCloseConnect2 := .T.
		endif
	endif
	if _nTAbela =1
		if nConnect >= 0
			oTable := FWTemporaryTable():New( /*cAlias*/, /*aFields*/)
			aIndices := _LfaInd
			aFields := _LfaCmp
			oTable:SetFields(aFields)
			if Len(aIndices)>0  //Criao dos ndices
				for x:= 1 to  Len(aIndices)
					cIndice:= aIndices[x]
					oTable:AddIndex(strzero(x,2),cIndice )
				Next x
			endif
			oTable:Create()
			TmpAlias := oTable:GetAlias()
		endif
	else
		if nConnect2 >= 0  //S podemos continuar com a gerao da tabela temporria caso exista conexo com o DBAccess
			oTable2 := FWTemporaryTable():New( /*cAlias*/, /*aFields*/)
			aIndices := _LfaInd
			aFields := _LfaCmp
			oTable2:SetFields(aFields)
			if Len(aIndices)>0  //Criao dos ndices
				for x:= 1 to  Len(aIndices)
					cIndice:= aIndices[x]
					oTable2:AddIndex(strzero(x,2),cIndice )
				Next x
			endif
			oTable2:Create()
			TmpAlias := oTable2:GetAlias()
		endif
	endif
return(TmpAlias)


Static Function fTabTem(xxcAlias,xxoTable)
	(&xxcAlias)->(DBCloseArea())
	xxoTable:Delete()
	if lCloseConnect
		TCUnLink()
	endif
return nil


Static Function fGetMkA(cMarca)
	Local lChecado:= .F.
	Local lFalhou := .F.
	DbSelectArea(PcAlias)
	lChecado:=alltrim(C9_OK) <> "OK"
	//Se não houve falhas // Caso precise...
	If !lFalhou
		//Gravando a marca
		RecLock( PcAlias, .F. )
		C9_OK := IIF( lChecado, "OK",space(2) )
		&(PcAlias)->(MsUnlock())
	EndIf
Return


static Function ExeCRat()
	Local cTArea:=GETAREA()
	Local La_difer:=0.0000

	DbSelectArea(DcAlias)
	DbGoTop()
	La_difer:=0.0000
	While (DcAlias)->(!Eof())
		DbSelectArea('SC6')
		SC6->(DbGoTo((DcAlias)->C6RECNO))
		if SC6->(recno())=(DcAlias)->C6RECNO
			reclock('SC6',.F.)
			SC6->C6_VALDESC := 0
			SC6->C6_DESCONT := 0
			Msunlock()
			if (DcAlias)->C6_VALDESC > 0.0001
				VLDESCUNIT:=((DcAlias)->C6_VALDESC / (DcAlias)->C9_QTDLIB)
				// Verifica se tm diferença no arredondamento
				if (VLDESCUNIT * (DcAlias)->C9_QTDLIB) > (DcAlias)->C6_VALDESC
					La_difer-= (VLDESCUNIT * (DcAlias)->C9_QTDLIB) -  (DcAlias)->C6_VALDESC
				else
					La_difer+= (VLDESCUNIT * (DcAlias)->C9_QTDLIB) -  (DcAlias)->C6_VALDESC
				endif
				reclock('SC6',.F.)
				if SC6->C6_PRUNIT <> SC6->C6_PRCVEN
					SC6->C6_PRUNIT :=  SC6->C6_PRCVEN
				Endif
				NPRCVEN := (SC6->C6_PRCVEN - VLDESCUNIT)
				SC6->C6_PRCVEN := NPRCVEN
				SC6->C6_VALDESC := (DcAlias)->C6_VALDESC
				C6Perc     := ((SC6->C6_PRCVEN /  SC6->C6_PRUNIT ) * 100)
				PerDescC6  := (100 - C6Perc)
				SC6->C6_DESCONT := PerDescC6
				SC6->C6_VALOR := (NPRCVEN * (DcAlias)->C9_QTDLIB)
				Msunlock()
				DbSelectArea('SC9')
				SC9->(DbGoTo((DcAlias)->C9RECNO))
				if SC9->(recno())=(DcAlias)->C9RECNO
					reclock('SC9',.F.)
					SC9->C9_PRCVEN := NPRCVEN
					Msunlock()
				endif
			endif
		endif
		DbSelectArea(DcAlias)
		(DcAlias)->(dBskip())
	EndDo
	if 	La_difer <> 0
		Alert("Diferença " + transf(La_difer,"@E 999,999.99"))
	endif
	restarea(cTArea)
return


Static Function ECalcNF
Private aItemC9:={}
Private nTotIPI   := 0
Private nTotICM   := 0 
Private nTotNF    := 0 
Private nTotFrete := 0 
Private nTotISS   := 0
Private nTotMerc  := 0
  	wnTotIPI  := 0
	wnTotICM   := 0 
	wnTotNF    := 0 
	wnTotFrete := 0 
	wnTotISS   := 0
	wnTotMerc  := 0
	(DcAlias)->(DbGoTop())
    cNumPed:=(DcAlias)->(C9_PEDIDO)
	nNritem:=0
	While (DcAlias)->(!Eof())
	    if (DcAlias)->(C9_PEDIDO)<>cNumPed
		    C9CalcNF(cNumPed,aItemC9,nNritem)
	    	cNumPed	:= (DcAlias)->(C9_PEDIDO)
    		nNritem := 0
			aItemC9 := {}
		endif	
        aADD(aItemC9,{(DcAlias)->C9_PRODUTO,(DcAlias)->C9_ITEM,(DcAlias)->C9_QTDLIB,(DcAlias)->C9_PRCVEN,(DcAlias)->C6_VALDESC,(DcAlias)->C6RECNO,(DcAlias)->C6_VALOR})
//		                           1                      2                 3                       4                  5                     6             7                    
 		nNritem++
		(DcAlias)->(dBskip())
	EndDo
    C9CalcNF(cNumPed,aItemC9,nNritem)
Return({wnTotIPI,wnTotICM,wnTotNF,wnTotFrete,wnTotISS,wnTotMerc})

static Function C9CalcNF(cNumPed,aItensNF,nNritem)
Local _nL := 1
//      "C9_PEDIDO","C9_PRODUTO","B1_DESC","C9_ITEM","C9_SEQUEN","C9_QTDLIB","C9_PRCVEN","C9_LOTECTL","C5_CONDPAG","C5_TRANSP","C5_CLIENTE","C6_VALDESC","C6_DESCONT","C6_VALOR" 
		DbSelectArea('SC5')
		SC5->(DbSetOrder(1))
		SC5->(DbSeek(FWxFilial('SC5') + cNumPed))
		MaFisIni(SC5->C5_CLIENTE,;					// 1-Codigo Cliente/Fornecedor
			SC5->C5_LOJACLI,;			        // 2-Loja do Cliente/Fornecedor
			If(SC5->C5_TIPO$'DB',"F","C"),;       	    // 3-C:Cliente , F:Fornecedor
			SC5->C5_TIPO,;			                    // 4-Tipo da NF
			SC5->C5_TIPOCLI,;           				// 5-Tipo do Cliente/Fornecedor
			MaFisRelImp("MT100",{"SF2","SD2"}),;		// 6-Relacao de Impostos que suportados no arquivo
			,;						   					// 7-Tipo de complemento
			,;											// 8-Permite Incluir Impostos no Rodape .T./.F.
			"SB1",;					    				// 9-Alias do Cadastro de Produtos - ("SBI" P/ Front Loja)
			"MATA461")									// 10-Nome da rotina que esta utilizando a funcao
		
		//Pega o total de itens
       //  aADD(aItemC9,{(DcAlias)->C9_PRODUTO,(DcAlias)->C9_ITEM,(DcAlias)->C9_QTDLIB,(DcAlias)->C9_PRCVEN,(DcAlias)->C6_VALDESC,(DcAlias)->C6RECNO})
       //                               1                   2                   3                 4                       5                 6           
		For _nL :=1 to len(aItensNF)
			SB1->(DbSeek(FWxFilial("SB1")+aItensNF[_nL,1]))
			SC6->(DbGoto(aItensNF[_nL,6]))
			MaFisAdd(	SC6->C6_PRODUTO,;                 	// 1-Codigo do Produto 				( Obrigatorio )
						SC6->C6_TES,;                     	// 2-Codigo do TES 					( Opcional )
						aItensNF[_nL,3],;		          	// 3-Quantidade 					( Obrigatorio )
						aItensNF[_nL,4],;	              	// 4-Preco Unitario 				( Obrigatorio )
						aItensNF[_nL,5],;					// 5 desconto
						SC6->C6_NFORI,;                     // 6-Numero da NF Original 			( Devolucao/Benef )
						SC6->C6_SERIORI,;		            // 7-Serie da NF Original 			( Devolucao/Benef )
						0,;			                        // 8-RecNo da NF Original no arq SD1/SD2
						SC5->C5_FRETE/nNritem,;            	// 9-Valor do Frete do Item 		( Opcional )
						SC5->C5_DESPESA/nNritem,;	        // 10-Valor da Despesa do item	 	( Opcional )
						SC5->C5_SEGURO/nNritem,;	        // 11-Valor do Seguro do item 		( Opcional )
						0,;							        // 12-Valor do Frete Autonomo 		( Opcional )
						aItensNF[_nL,7],;                   // 13-Valor da Mercadoria 			( Obrigatorio )
						0,;							        // 14-Valor da Embalagem 			( Opcional )
						0,;		     				        // 15-RecNo do SB1
						0) 							        // 16-RecNo do SF4
        NExt _nL 			
	nTotIPI   := MaFisRet(,'NF_VALIPI')
	nTotICM   := MaFisRet(,'NF_VALICM')
	nTotNF    := MaFisRet(,'NF_TOTAL')
	nTotFrete := MaFisRet(,'NF_FRETE')
	nTotISS   := MaFisRet(,'NF_VALISS')
	nTotMerc  := MaFisRet(,'NF_VALMERC')  //Total de Mercadorias
	// ver este ???  NF_IMPOSTOS - Retorna ma array 
	/*
	NF_IMPOSTOS
	IMP_DESC //Descricao do imposto no Array NF_IMPOSTOS
	IMP_BASE //Base de Calculo do Imposto no Array NF_IMPOSTOS
	IMP_ALIQ //Aliquota de calculo do imposto
	IMP_VAL //Valor do Imposto no Array NF_IMPOSTOS
	IMP_NOME //Nome de referencia aos Impostos do cabecalho
	*/ 
   	wnTotIPI   += nTotIPI 
	wnTotICM   += nTotICM  
	wnTotNF    += nTotNF   
	wnTotFrete += nTotFrete
	wnTotISS   += nTotISS  
	wnTotMerc  += nTotMerc
	MaFisEnd()
Return





/*
	Local lPrima := .T.
	
	lPrima := .T.
	DbSelectArea(DcAlias)
	DbGoTop()
	While (DcAlias)->(!Eof())
        cProduto := (DcAlias)->(C9_PRODUTO)
		if !(TaNaLista(cProduto))
     	    (DcAlias)->(dBskip())
     	    loop
		endif
        PercProp   := ((DcAlias)->(C9_QTDLIB*C9_PRCVEN) /  nTotalNFMrk )
		VlrDescC6  := (nNDesconto * PercProp)
		// ITEM DO PEDIDO 
		if lPrima
		   VlrDescC6 := VlrDescC6 + nDifDesconto
		   lPrima:= .F.
		endif
		nDesconNF += VlrDescC6
		//  Assis 17:25  - inicio novo em 05/02/21
		SC6->(DbGoTo((DcAlias)->C6RECNO))
		PerDescC6:=0.0
		if  VlrDescC6 > 0.0001
	        VLDESCUNIT:=(VlrDescC6 / (DcAlias)->C9_QTDLIB)
			if (VLDESCUNIT * (DcAlias)->C9_QTDLIB) >VlrDescC6
		    	La_difer-= (VLDESCUNIT * (DcAlias)->C9_QTDLIB) - VlrDescC6
			else
		    	La_difer+= (VLDESCUNIT * (DcAlias)->C9_QTDLIB) - VlrDescC6
			endif
			VLRUNIT := iif((SC6->C6_PRUNIT <> SC6->C6_PRCVEN),SC6->C6_PRCVEN,SC6->C6_PRUNIT)
			C6Perc     := (((SC6->C6_PRCVEN - VLDESCUNIT) /VLRUNIT) * 100)
			PerDescC6  := (100 - C6Perc)
		endif
		//  Assis 17:50 - Fim em 05/02/21
		reclock(DcAlias,.F.)
		(DcAlias)->C6_VALDESC := VLDESCUNIT   // VlrDescC6
		(DcAlias)->C6_DESCONT := 0  // PerDescC6
		(DcAlias)->C6_VALOR   := (DcAlias)->(C9_PRCVEN * C9_QTDLIB)
		(DcAlias)->C6_VALOR   := ((DcAlias)->C6_VALOR - VlrDescC6) // Assis 17:54 22/02/21
		Msunlock()

*/
