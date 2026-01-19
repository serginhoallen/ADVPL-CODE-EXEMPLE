#include "TOTVS.CH"
#INCLUDE 'PROTHEUS.CH'
#Include 'TopConn.ch'
#Include "FileIo.ch"
#INCLUDE 'RWMAKE.CH'
#INCLUDE 'FONT.CH'
#INCLUDE 'COLORS.CH'
#Include 'FWMVCDef.ch'
#INCLUDE 'DBTREE.CH'
#INCLUDE "TBICONN.CH"

STATIC lPCPREVATU	:= FindFunction('PCPREVATU')  .AND.  SuperGetMv("MV_REVFIL",.F.,.F.)

User Function LFESCPZ
	Private cProdutoA  := space(TamSX3("B1_COD")[1])
	Private nQuantPA   := 1
	Private cRevPA     := Space(3)
	SetPrvt("oDlg1","oSay1","oSay2","oGet1","oGet2","oBtn1","oBtn2","oGet3")
	oDlg1      := MSDialog():New( 217,388,364,660,"Estrutura de Produto Acabado.",,,.F.,,,,,,.T.,,,.T. )
	oSay1      := TSay():New( 004,004,{||"Cod. Produto "},oDlg1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,032,008)
	oSay2      := TSay():New( 015,004,{||"Quantidade"},oDlg1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,032,008)
	oSay3      := TSay():New( 028,004,{||"Revisão"},oDlg1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,032,008)
	oGet1      := TGet():New( 001,040,{|u| If(PCount()>0,cProdutoA:=u,cProdutoA)},oDlg1,059,008,'@X',{||lfGetRv(cProdutoA,@cRevPA)},CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"SB1SG1","cProdutoA",,)
	oGet2      := TGet():New( 014,039,{|u| If(PCount()>0,nQuantPA:=u,nQuantPA)},oDlg1,025,008,'@E 99999',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"","nQuantPA",,)
	oGet3      := TGet():New( 027,039,{|u| If(PCount()>0,cRevPA:=u,cRevPA)},oDlg1,025,008,'',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"","cRevPA",,)
	oBtn1      := TButton():New( 046,004,"&Explodir",oDlg1,{||u_LFStrucW(cProdutoA,,nQuantPA,cRevPA) },056,012,,,,.T.,,"",,,,.F. )
	oBtn2      := TButton():New( 046,072,"Sair",oDlg1,{||oDlg1:end()},055,012,,,,.T.,,"",,,,.F. )
	oDlg1:Activate(,,,.T.)
Return


static function lfGetRv(cProduto,cRevAtu)
	SB1->(DbSetorder(1))
	if SB1->(dbSeek(xFilial("SB1")+cProduto))
		cRevAtu := IIF(lPCPREVATU , PCPREVATU(SB1->B1_COD), SB1->B1_REVATU )
	endif
return(.t.)

User function Leefer()
return(('LEEF'$Upper(usrFullName (RetCodUsr ( ) ))  .or. 'LEEF'$Upper(usrRetMail (RetCodUsr ( ) ))))

User Function LFeXStr(cProAcab,nQtdAcab,cRevisao)
	Local  cPerg   	:= PADR(("MTR820"),10," ")
//	Private aEscFil	:=u_zCCHFil()
	Private cPosPer	:= ''
	Private aRet 	:= {}
	Private aPeriod := {}
	Private cArquivo:= GetTempPath() + 'PA_'+alltrim(cProAcab)+'_REV_'+alltrim(cRevisao)+'_QTD_'+alltrim(cvaltochar(nQtdAcab))+'_'+FwTimestamp(1) +'.xml' // '.xml'
	Private wsheet  := "OP"
	Private ctable   := "PA"
	Private cNomeArq    := ""
	Private lTEmTudo:=.T.
	Private cRetJson
	Private oExcel
	Private lNegEstr:=GETMV("MV_NEGESTR")
	Default cProAcab := "-NOPA-"
	Default nQtdAcab := 1
	if cProAcab == "-NOPA-"
		if !Pergunte(cPerg, .T.)
			Return
		endif
	endif
	MsAguarde({|| lfEstrX(cProAcab,cRevisao,nQtdAcab)}, "Aguarde...", "Processando Registros...")
return

static function lfEstrX(cProAc,cRevisao,nQtdAcab)
	Local nRegTmp :=0
	Local nNivel   	:= 0
	Local cB1DesPRD:=''
	local aRetOpe := {}
	local aRetOps := {}
	local Knx := 0
	Default cProAc := "-NOPA-"
	Private aArray      := {}
	Private lItemNeg := GetMv("MV_NEGESTR") .And. mv_par11 == 1
	Private lTemEst := .F.
	if cProAc == "-NOPA-"
		dbSelectArea("SC2")
		cAliasTop := GetNextAlias()
		cQuery := "SELECT SC2.C2_FILIAL, SC2.C2_NUM, SC2.C2_ITEM, SC2.C2_SEQUEN, SC2.C2_ITEMGRD, SC2.C2_DATPRF, "
		cQuery += "SC2.C2_DATRF, SC2.C2_PRODUTO, SC2.C2_DESTINA, SC2.C2_PEDIDO, SC2.C2_ROTEIRO, SC2.C2_QUJE, "
		cQuery += "SC2.C2_PERDA, SC2.C2_QUANT, SC2.C2_DATPRI, SC2.C2_CC, SC2.C2_DATAJI, SC2.C2_DATAJF,SC2.C2_EMISSAO,  "
		cQuery += "SC2.C2_STATUS, SC2.C2_OBS, SC2.C2_TPOP, "
		cQuery += "SC2.R_E_C_N_O_  SC2RECNO FROM "+RetSqlName("SC2")+" SC2 WHERE "
		cQuery += "SC2.C2_FILIAL='"+xFilial("SC2")+"' AND SC2.D_E_L_E_T_=' ' AND "
		If	Upper(TcGetDb()) $ 'ORACLE,DB2,POSTGRES,INFORMIX'
			cQuery += "SC2.C2_NUM || SC2.C2_ITEM || SC2.C2_SEQUEN || SC2.C2_ITEMGRD >= '" + AllTrim(mv_par01) + "' AND "
			cQuery += "SC2.C2_NUM || SC2.C2_ITEM || SC2.C2_SEQUEN || SC2.C2_ITEMGRD <= '" + AllTrim(mv_par02) + "' AND "
		else
			cQuery += "(SC2.C2_NUM + SC2.C2_ITEM + SC2.C2_SEQUEN + SC2.C2_ITEMGRD) >= '" + AllTrim(mv_par01) + "' AND "
			cQuery += "(SC2.C2_NUM + SC2.C2_ITEM + SC2.C2_SEQUEN + SC2.C2_ITEMGRD) <= '" + AllTrim(mv_par02) + "' AND "

		Endif
		cQuery += "SC2.C2_DATPRF BETWEEN '" + Dtos(mv_par03) + "' AND '" + Dtos(mv_par04) + "' "
		If mv_par08 == 2
			cQuery += "AND SC2.C2_DATRF = ' '"
		Endif
		cQuery += "ORDER BY SC2.C2_FILIAL, SC2.C2_DATPRF"
		cQuery := ChangeQuery(cQuery)
		dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasTop,.T.,.T.)
		aEval(SC2->(dbStruct()), {|x| If(x[2] <> "C" .And. FieldPos(x[1]) > 0, TcSetField(cAliasTop,x[1],x[2],x[3],x[4]),Nil)})
		count to nRegTMP
		//SetRegua(nRegTMP)
		if nRegTmp>0
			oExcel:=FWMsExcelEx():New()

			nAtual:=1
			dbSelectArea(cAliasTop)
			dBgOTOP()
			While !((cAliasTop)->(Eof()))
				MsProcTxt(PadR("Registro Query : " + cValToChar(nAtual) + " de " + cValToChar(nRegTMP) + "...",50))
				If (cAliasTop)->(C2_FILIAL+C2_NUM+C2_ITEM+C2_SEQUEN+C2_ITEMGRD) < xFilial( 'SC2' )+mv_par01 .or. (cAliasTop)->(C2_FILIAL+C2_NUM+C2_ITEM+C2_SEQUEN+C2_ITEMGRD) > xFilial( 'SC2' )+mv_par02
					(cAliasTop)->(dbSkip())
					Loop
				EndIf
				nAtual++
				cProduto    := (cAliasTop)->C2_PRODUTO
				nQuant      := aSC2Sld(cAliasTop)
				wsheet  	:= "OP: " + (cAliasTop)->(C2_FILIAL+C2_NUM+C2_ITEM+C2_SEQUEN+C2_ITEMGRD) + "/ Qtd: " + alltrim(cvaltochar(nQuant))
				aQTDB1		:= SB1PST(cProduto)
				SB1->(DbSetorder(1))
				SB1->(dbSeek(xFilial("SB1")+cProduto))
				cRevEst 	:= IIF(lPCPREVATU , PCPREVATU(SB1->B1_COD), SB1->B1_REVATU )
				cB1DesPRD	:= SB1->B1_DESC
				ctable  	:= '(Rev: '+alltrim(cvaltochar(cRevEst))+') ['+alltrim(SB1->B1_TIPO)+'] '+ cProduto+ ' ' +alltrim(cB1DesPRD) + " / Estoque: " + alltrim(cvaltochar(aQTDB1[1,1])) + "/" + alltrim(cvaltochar(nQuant))
				aRetOpe     := {}
				if aQTDB1[1,1] < nQuant
					aRetOpe:= LGgtRet(cProduto,cProduto)
				endif
				LFMkPA(cProduto,nQuant,wsheet,ctable,nNivel,cRevEst)
				(cAliasTop)->(DbSkip())
				nAtual++
			enddo
			(cAliasTop)->(dbCloseArea())
			oExcel:Activate()
			oExcel:GetXMLFile(cArquivo)
			If ApOleClient("MSExcel") // TESTE INTEGRACAO COM EXCEL
				oExcel:=MsExcel():New()
				oExcel:WorkBooks:Open(cArquivo)
				oExcel:SetVisible(.T.)
				oExcel:Destroy()
			else
				MSGINFO("Este computador não tem o Excel para abrir o arquivo:"+ CRLF + cArquivo)
			EndIf
			Freeobj(oExcel)
		endif
	else
		oExcel:=FWMsExcelEx():New()
		//oExcel:=FwMsExcelXlsx():New()
		cProduto    := cProAc
		nQuant      := nQtdAcab
		dbSelectArea("SB1")
		dbSeek(xFilial("SB1")+cProduto)
		aQTDB1:=SB1PST(cProduto)
		cB1DesPRD	:=SB1->B1_DESC
		wsheet  	:= "Previsão Qtd: " + alltrim(cvaltochar(nQuant))
		ctable  	:= '(Rev: '+alltrim(cvaltochar(cRevisao))+') ['+alltrim(SB1->B1_TIPO)+'] '+ cProduto+ ' ' +alltrim(cB1DesPRD) + " / Estoque: " + alltrim(cvaltochar(aQTDB1[1,1])) + "/" + alltrim(cvaltochar(nQuant))
		aRetOpe     := {}
		if aQTDB1[1,1] < nQuant
			aRetOpe:= LGgtRet(cProduto,cProduto)
			lTemEst := .F.    // Novo - Assis se tem Qtd de PA, nem testar - 130223 10:25
			lTEmTudo := .F.
		else
			lTemEst := .T.   // Novo - Assis se tem Qtd de PA, nem testar - 130223 10:25
		endif
		cOPStr:=''
		if !(lTemEst)    // Novo - Assis se tem Qtd de PA, nem testar - 130223 10:25
			aRetOps:=LFGetOP(cProduto)
			if len(aRetOps) > 0
				For Knx:=1  to len(aRetOps)
					cOPStr+=aRetOps[Knx]+iif(Knx == len(aRetOps),'',',')
				Next Knx
			endif
		endif   // Novo - Assis se tem Qtd de PA, nem testar - 130223 10:25
		MsProcTxt(PADR("Processando Estrutura 'PAI' : "+ cProduto , 50)	)
		LFMkPA(cProduto,nQuant,wsheet,ctable,nNivel,cRevisao)
		if len(aRetOpe) > 0
			xColuna:={}
			aadd(xColuna,'')
			aadd(xColuna,'')
			aadd(xColuna,'')
			aadd(xColuna,'') //cDescComp)
			aadd(xColuna,0)
			aadd(xColuna,0)
			aadd(xColuna,0)
			aadd(xColuna,0)
			aadd(xColuna,'')
			aadd(xColuna,'')
			aadd(xColuna,'')
			aadd(xColuna,'')
			aadd(xColuna,'')
			aadd(xColuna,'')
			aadd(xColuna,'')
			aadd(xColuna,'')
			oExcel:AddRow(wsheet,ctable,xColuna)
			For Knx:=1  to len(aRetOpe)
				xColuna:={}
				aadd(xColuna,'00000')
				aadd(xColuna,cProAc)
				aadd(xColuna,'')
				aadd(xColuna,'') //cDescComp)
				aadd(xColuna,0)
				aadd(xColuna,0)
				aadd(xColuna,0)
				aadd(xColuna,0)
				aadd(xColuna,'')
				aadd(xColuna,'')
				aadd(xColuna,aRetOpe[Knx,4])
				aadd(xColuna,aRetOpe[Knx,1])
				aadd(xColuna,aRetOpe[Knx,5])
				aadd(xColuna,aRetOpe[Knx,2])
				aadd(xColuna,aRetOpe[Knx,3])
				if Knx == 1 .and. len(cOPStr) > 0
					aadd(xColuna,cOPStr)
				else
					aadd(xColuna,'')
				endif

				oExcel:AddRow(wsheet,ctable,xColuna,{9})
			Next Knx
		endif
		oExcel:Activate()
		oExcel:GetXMLFile(cArquivo)
		If ApOleClient("MSExcel") // TESTE INTEGRACAO COM EXCEL
			oExcel:=MsExcel():New()
			oExcel:WorkBooks:Open(cArquivo)
			oExcel:SetVisible(.T.)
			oExcel:Destroy()
		else
			MSGINFO("Este computador não tem o Excel para abrir o arquivo:"+ CRLF + cArquivo)
		EndIf
		Freeobj(oExcel)
	endif
return

static function LFMkPA(zcProduto,znQuant,zwsheet,zctable,znNivel,zcRevEst)
	Local aAreaGer:=GETAREA()
	Local cAliasTmp:=GetNextAlias()
	Local oTempTable := NIL
	Private nEstru := 0
	oExcel:AddworkSheet(zwsheet)
	oExcel:AddTable(zwsheet,zctable)
	oExcel:AddColumn(zwsheet,zctable,'Nivel'			,1,1)  // 2    	1
	oExcel:AddColumn(zwsheet,zctable,'Componente'		,1,1)  // 1    	2
	oExcel:AddColumn(zwsheet,zctable,'Tipo'			,1,1)  // 2        	3
	oExcel:AddColumn(zwsheet,zctable,'Descrição'		,1,1)  // 2    	4
	oExcel:AddColumn(zwsheet,zctable,'Qtd.Estrutura'	,3,2)  // 3		5
	oExcel:AddColumn(zwsheet,zctable,'Qtd.Total'		,3,2)  // 4		6
	oExcel:AddColumn(zwsheet,zctable,'Estoque(SB2)'	,3,2)  // 6			7
	oExcel:AddColumn(zwsheet,zctable,'A Endereçar'	,3,2)  // 7			8
	oExcel:AddColumn(zwsheet,zctable,'Status'			,1,1)  // 7		9
	oExcel:AddColumn(zwsheet,zctable,'Endereços'		,1,1)  // 7		10
	oExcel:AddColumn(zwsheet,zctable,'Operação'		,1,1)  // 7			11
	oExcel:AddColumn(zwsheet,zctable,'Cod.Recurso'		,1,1)  // 7		12
	oExcel:AddColumn(zwsheet,zctable,'Descricao'		,1,1)  // 71	13
	oExcel:AddColumn(zwsheet,zctable,'Setup'		,1,1)  // 7			14
	oExcel:AddColumn(zwsheet,zctable,'Tempo'		,1,1)  // 7			15
	oExcel:AddColumn(zwsheet,zctable,'OPs'		,1,1)  // 7			15

//oExcel:SetFont("arial")
//oExcel:SetFontSize(10)
//oExcel:SetBold(.T.)
//oExcel:SetUnderline(.T.)	
	oExcel:SetCelBold(.T.)
	oExcel:SetCelFont('Arial')
	oExcel:SetCelUnderLine(.T.)
	oExcel:SetCelSizeFont(10)
	//oExcel:SetCelFrColor("#FFFFFF")
	//oExcel:SetCelBgColor("#008000")
	oExcel:SetCelFrColor('#FF0000')
	oExcel:SetCelBgColor('#FFFF00')

	cAliasTmp:="EsTMP"
	Estrut2(zcProduto, znQuant, @cAliasTmp, @oTempTable,.T.,.F.,.T.)
	dbSelectArea(cAliasTmp)
	(cAliasTmp)->(dbGotop())
	(cAliasTmp)->(dbSetOrder(0))
	(cAliasTmp)->(dbGotop())
	LFXpld(cAliasTmp,zwsheet,zctable)
	//While ! (cAliasTmp)->(EoF())
	//Alert("Produto: " + (cAliasTmp)->CODIGO + ", Componente: " + (cAliasTmp)->COMP + ", Quantidade: " + cValToChar((cAliasTmp)->QUANT))
	//   (cAliasTmp)->(DbSkip())
	//EndDo
	FimEstrut2(cAliasTmp,oTempTable)
	//MR225ExplG(zcProduto,znQuant,znNivel,RetFldProd(SB1->B1_COD,"B1_OPC"),IIf(RetFldProd(SB1->B1_COD,"B1_QB")==0,1,RetFldProd(SB1->B1_COD,"B1_QB")),zcRevEst)
	//Ma200Exc(cProduto, cCodSim, cRevisao, nOpcX, cCargo, cTRTPai, lZeraStatic, lOpc)
	restarea(aAreaGer)
return

Static Function LFXpld(cAliasTmp,zwsheet,zctable)
	Local nReg 		  	:= 0
	Local nQuantItem  	:= 0
	Local Knx			:= 0
	Local cTempRet		:= ''
	Local aRetOps		:= {}
	Local aQTDB1 		:= {}
	Local cOPStr		:= ''

	(cAliasTmp)->(dbGotop())
	cTxt:="NÍVEL ;CÓDIGO		  ;COMP			  ; QUANT; TRT	 ; GROPC; OPC ;REGISTRO"+CRLF
	if !(lTEmTudo)
		While !((cAliasTmp)->(Eof()))
			cTempRet:=''
			cTxt+=cValtochar((cAliasTmp)->(NIVEL))+';'+cValtochar((cAliasTmp)->(CODIGO))+';'+cValtochar((cAliasTmp)->(COMP))+';'+cValtochar((cAliasTmp)->(QUANT))+';'+cValtochar((cAliasTmp)->(TRT))+';'+cValtochar((cAliasTmp)->(GROPC))+';'+cValtochar((cAliasTmp)->(OPC))+';'+cValtochar((cAliasTmp)->(REGISTRO)) + CRLF
			aQTDB1:={}
			SG1->(dbGoto((cAliasTmp)->REGISTRO))
			nReg       := SG1->(Recno())
			nQuantItem := ((cAliasTmp)->QUANT)
			SB1->(dbSetOrder(1))
			SB1->(DbSeek(xFilial('SB1')+SG1->G1_COMP))
			cDescComp:=SB1->B1_DESC
			cTipoB1:=SB1->B1_TIPO
			MsProcTxt(PADR("Analise dos Saldos,EnItem " +(cAliasTmp)->COMP,50) )
			if !(lTemEst)  // Novo - Assis se tem Qtd de PA, nem testar - 130223 10:25
				aQTDB1:=SB1PST(SG1->G1_COMP)
			endif
			aRetOpe     := {}
			aRetOps		:= {}
			cOPStr:=''
			if alltrim(cTipoB1) $ "PA%PI%"
				if !(lTemEst)  // Novo - Assis se tem Qtd de PA, nem testar - 130223 10:25
					if nQuantItem > aQTDB1[1,1]
						aRetOpe := LGgtRet((cAliasTmp)->COMP,(cAliasTmp)->COMP/*SG1->G1_COD,SG1->G1_COMP*/)
//				cTempRet := aRetOpe[1]
//				aRetOpe := aRetOpe[2]
					endif
					aRetOps:=LFGetOP((cAliasTmp)->COMP)
				endif // Novo - Assis se tem Qtd de PA, nem testar - 130223 10:25
			endif
			SG1->(DbGoto(nReg))
			if len(aRetOps) > 0
				For Knx:=1  to len(aRetOps)
					cOPStr+=aRetOps[Knx]+iif(Knx == len(aRetOps),'',',')
				Next Knx
			endif
			xColuna:={}
			aadd(xColuna,((cAliasTmp)->NIVEL))
			aadd(xColuna,SG1->G1_COMP)
			aadd(xColuna,cTipoB1)
			aadd(xColuna,cDescComp)
			aadd(xColuna,SG1->G1_QUANT)
			aadd(xColuna,nQuantItem)
			if !(lTemEst)  // Novo - Assis se tem Qtd de PA, nem testar - 130223 10:25
				aadd(xColuna,aQTDB1[1,1])
				aadd(xColuna,aQTDB1[1,2])
				aadd(xColuna,iif(aQTDB1[1,1]<nQuantItem,aQTDB1[1,1]-nQuantItem, aQTDB1[1,3]))
				aadd(xColuna,aQTDB1[1,4])
			else
				aadd(xColuna,0)
				aadd(xColuna,0)
				aadd(xColuna,0)
				aadd(xColuna,0)
			endif

			if len(aRetOpe) >0
				For Knx:=1  to len(aRetOpe)
					if  Knx > 1
						xColuna:={}
						aadd(xColuna,((cAliasTmp)->NIVEL))
						aadd(xColuna,SG1->G1_COMP)
						aadd(xColuna,'')
						aadd(xColuna,'') //cDescComp)
						aadd(xColuna,0)
						aadd(xColuna,0)
						aadd(xColuna,0)
						aadd(xColuna,0)
						aadd(xColuna,'')
						aadd(xColuna,'')
					endif
					aadd(xColuna,aRetOpe[Knx,4])
					aadd(xColuna,aRetOpe[Knx,1])
					aadd(xColuna,aRetOpe[Knx,5])
					aadd(xColuna,aRetOpe[Knx,2])
					aadd(xColuna,aRetOpe[Knx,3])
					if Knx == 1
						aadd(xColuna,cOPStr)
					else
						aadd(xColuna,'')
					endif
					if aQTDB1[1,1]<nQuantItem
						oExcel:AddRow(zwsheet,zctable,xColuna,{9})
						oExcel:SetCelFrColor('#FF0000')
						oExcel:SetCelBgColor('#FFFF00')
					else
						oExcel:AddRow(zwsheet,zctable,xColuna)
					endif
				Next Knx
			else
				aadd(xColuna,'')
				aadd(xColuna,'')
				aadd(xColuna,'')
				aadd(xColuna,'')
				aadd(xColuna,'')
				aadd(xColuna,cOPStr)
				if aQTDB1[1,1]<nQuantItem
					oExcel:AddRow(zwsheet,zctable,xColuna,{9})
					oExcel:SetCelFrColor('#FF0000')
					oExcel:SetCelBgColor('#FFFF00')
				else
					oExcel:AddRow(zwsheet,zctable,xColuna)
				endif
			endif
			(cAliasTmp)->(dbSkip())
		EndDo
		// MEMOWRITE( "C:\TEMP\ESTRUT2.TXT", cTXT )
	endif
return



//  Static Function MR225ExplG(cProduto,nQuantPai,nNivel,cOpcionais,nQtdBase,cRevisao)
//  	Local nReg 		  := 0
//  	Local nQuantItem  := 0
//  	Local nPrintNivel := 0
//  	Local cAteNiv     := "999"
//  	SG1->(DbSetorder(1))
//  	SG1->(dbSeek(xFilial("SG1")+cProduto))
//  	While !(SG1->(Eof())) .And. SG1->(G1_FILIAL+G1_COD) == xFilial('SG1')+cProduto
//  		nReg       := SG1->(Recno())
//  		nQuantItem := ExplEstr(nQuantPai,,cOpcionais,cRevisao)
//  		SB1->(dbSetOrder(1))
//  		SB1->(DbSeek(xFilial('SB1')+SG1->G1_COMP))
//  		cDescComp:=SB1->B1_DESC
//  		cTipoB1:=SB1->B1_TIPO
//  		//cB1Oper:=SB1->B1_OPERAD
//  		//cRevEst := IIF(lPCPREVATU , PCPREVATU(SB1->B1_COD), SB1->B1_REVATU )
//  		dbSelectArea('SG1')
//  		If nNivel <= Val(cAteNiv) // Verifica ate qual Nivel devera ser impresso
//  			//If (lNegEstr .Or. (!lNegEstr .And. QtdComp(nQuantItem,.T.) > QtdComp(0) )) .And. (QtdComp(nQuantItem,.T.) # QtdComp(0,.T.))
//  			nPrintNivel:=IIf(nNivel>17,17,nNivel-2)
//  			if SG1->(DbSeek(xFilial('SG1')+SG1->(G1_COMP)))
//  //				If Found()
//  				MR225ExplG(SG1->G1_COMP,nQuantItem,nNivel+1,cOpcionais,IIf(RetFldProd(SB1->B1_COD,"B1_QB")==0,1,RetFldProd(SB1->B1_COD,"B1_QB")),cRevisao)
//  			EndIf
//  			SG1->(dbGoto(nReg))
//  			aQTDB1:=SB1PST(SG1->G1_COMP)
//  			xColuna:={}
//  			aadd(xColuna,StrZero(nNivel,3))
//  			aadd(xColuna,SG1->G1_COMP)
//  			aadd(xColuna,cTipoB1)
//  			aadd(xColuna,cDescComp)
//  			aadd(xColuna,SG1->G1_QUANT)
//  			aadd(xColuna,nQuantItem)
//  			aadd(xColuna,aQTDB1[1,1])
//  			aadd(xColuna,aQTDB1[1,2])
//  			aadd(xColuna,iif(aQTDB1[1,1]<nQuantItem,aQTDB1[1,1]-nQuantItem,aQTDB1[1,3]))
//  			aadd(xColuna,aQTDB1[1,4])
//  			if aQTDB1[1,1]<nQuantItem
//  				oExcel:AddRow(wsheet,ctable,xColuna,{9})
//  			else
//  				oExcel:AddRow(wsheet,ctable,xColuna)
//  			endif
//  			// EndIf
//  		EndIf
//  		SG1->(dbSkip())
//  	EndDo
//  return
//0799186X02     
// 1465021401     componente
static  Function SB1PST(cCodB1,cCodLoc)
	Local lLocal   := .F.
	local LLocaliza:= .F.
	Local LRastro  := .F.
	Local cStatus  := ''
	Local nQtdSB2  := 0
	Local nQtdSB2T := 0
	Local nQtdSBK  := 0
	Local nQtdSBJ  := 0
	Local nQtdSDA  := 0
	Local aAreaSld := GetArea()
	Local aItemB1 :={}
	local nRegSB2 := 0
	Local cEndB7 := ''
	Default  cCodLoc := ''
	lLocal := iif(!Empty(cCodLoc),.T.,.F.)
	cAliasSB2 := GetNextAlias()
	cQuery :=  " SELECT SB2.B2_FILIAL,SB2.B2_COD,SB2.B2_LOCAL,SB2.B2_QATU,SB2.B2_QFIM,SB2.R_E_C_N_O_ RECNOSB2 "
	cQuery +=  "FROM " + RetSqlName("SB2")	+ " SB2 (NOLOCK) "
	cQuery +=  " WHERE SB2.B2_FILIAL = '"	+ xFilial('SB2')	+ "' AND "
	cQuery +=  " SB2.B2_COD = '"		+ cCodB1		 	+ "' AND "
	if lLocal
		cQuery +=       " SB2.B2_LOCAL = '"	+ cCodLoc			+ "' AND "
	endif
	cQuery +=       " SB2.D_E_L_E_T_ = ' ' "
	cQuery:=ChangeQuery(cQuery)
	dbUseArea(.T.,"TOPCONN",TCGenQry(,,cQuery),cAliasSB2,.F.,.T.)
	aTamSB2 := TamSX3("B2_QATU")
	TcSetField( cAliasSB2, "B2_QATU","N", aTamSB2[1],aTamSB2[2] )
	aTamSB2 := TamSX3("B2_QFIM")
	TcSetField( cAliasSB2, "B2_QFIM","N", aTamSB2[1],aTamSB2[2] )
	(cAliasSB2)->(DbGotop())
	count to nRegSB2
	dbSelectArea(cAliasSB2)
	dBgOTOP()
//0599006X01     
// 3299012X07     
	if nRegSB2<=0
		aadd(aItemB1,{0,0,"Sem Estoque",""})
	endif
	cStatus := 'OK'
	Do While !((cAliasSB2)->(Eof()))
		If (cAliasSB2)->B2_COD <> cCodB1
			(cAliasSB2)->(dbSkip())
			Loop
		EndIf
		nQtdSB2  := 0
		nQtdSBK  := 0
		nQtdSBJ  := 0
		nQtdSDA  := 0
		// Processa somente produtos nos locais informados
		if lLocal
			If (cAliasSB2)->B2_LOCAL <> cCodLoc
				(cAliasSB2)->(dbSkip())
				Loop
			EndIf
		endif
		cSeek := (cAliasSB2)->B2_FILIAL+(cAliasSB2)->B2_COD+(cAliasSB2)->B2_LOCAL
		// Verificar se utiliza Rastro ou Localizacao
		lRastro   := Rastro((cAliasSB2)->B2_COD)
		lLocaliza := Localiza((cAliasSB2)->B2_COD)
		// Processa somente se o produto possuir controle de endereco ou lote
		//If !lLocaliza .And. !lRastro
		//	(cAliasSB2)->(dbSkip())
		//	Loop
		//EndIf
		// Nao processar produto Mao-de-Obra
		If IsProdMod((cAliasSB2)->B2_COD)
			(cAliasSB2)->(dbSkip())
			Loop
		EndIf
		nQtdSB2 :=  (cAliasSB2)->B2_QATU
		nQtdSB2T +=  (cAliasSB2)->B2_QATU

		If lRastro
			dbSelectArea('SB8')
			dbSetOrder(3)
			lQuery    := .T.
			cAliasSB8 := GetNextAlias()
			cQuery := "SELECT B8_SALDO "
			cQuery +=   "FROM " + RetSqlName("SB8") + " SB8 (NOLOCK) "
			cQuery +=  "WHERE SB8.B8_FILIAL = '"      + xFilial('SB8') 			+ "' AND "
			cQuery +=       " SB8.B8_PRODUTO = '"     + (cAliasSB2)->B2_COD		+ "' AND "
			cQuery +=       " SB8.B8_LOCAL = '"       + (cAliasSB2)->B2_LOCAL	+ "' AND "
			cQuery +=       " SB8.D_E_L_E_T_ = ' ' "
			cQuery:=ChangeQuery(cQuery)
			dbUseArea(.T.,"TOPCONN",TCGenQry(,,cQuery),cAliasSB8,.F.,.T.)
			aTamSB8 := TamSX3("B8_SALDO")
			TcSetField( cAliasSB8, "B8_SALDO","N", aTamSB8[1],aTamSB8[2] )
			dbSelectArea(cAliasSB8)
			Do While !Eof() .And. IIf(lQuery,.T.,B8_FILIAL + B8_PRODUTO + B8_LOCAL == cSeek)
				nQtdSBJ += (cAliasSB8)->B8_SALDO
				dbSkip()
			EndDo
			If lQuery
				dbSelectArea(cAliasSB8)
				dbCloseArea()
			EndIf
		EndIf
		If lLocaliza
			dbSelectArea('SBF')
			dbSetOrder(2)
			lQuery    := .T.
			cAliasSBF := GetNextAlias()
			cQuery := "SELECT BF_QUANT,BF_LOCALIZ "
			cQuery +=   "FROM " + RetSqlName("SBF") + " SBF (NOLOCK) "
			cQuery +=  "WHERE SBF.BF_FILIAL = '"      + xFilial('SBF') 			+ "' AND "
			cQuery +=       " SBF.BF_PRODUTO = '"     + (cAliasSB2)->B2_COD    + "' AND "
			cQuery +=       " SBF.BF_LOCAL = '"       + (cAliasSB2)->B2_LOCAL  + "' AND "
			cQuery +=       " SBF.D_E_L_E_T_ = ' ' "
			cQuery:=ChangeQuery(cQuery)
			dbUseArea(.T.,"TOPCONN",TCGenQry(,,cQuery),cAliasSBF,.F.,.T.)
			aTamSBF := TamSX3("BF_QUANT")
			TcSetField( cAliasSBF, "BF_QUANT","N", aTamSBF[1],aTamSBF[2] )
			dbSelectArea(cAliasSBF)
			Do While !Eof() .And. IIf(lQuery,.T.,BF_FILIAL + BF_PRODUTO + BF_LOCAL == cSeek)
				nQtdSBK += (cAliasSBF)->BF_QUANT
				cEndB7  += "End : "+ (cAliasSBF)->BF_LOCALIZ + " QTD-> " + alltrim(cvaltochar((cAliasSBF)->BF_QUANT)) + CRLF
				dbSkip()
			EndDo
			If lQuery
				dbSelectArea(cAliasSBF)
				dbCloseArea()
			EndIf
			dbSelectArea('SDA')
			dbSetOrder(1)
			lQuery    := .T.
			cAliasSDA := GetNextAlias()
			cQuery := "SELECT DA_SALDO "
			cQuery +=   "FROM " + RetSqlName("SDA") + " SDA (NOLOCK) "
			cQuery +=  "WHERE SDA.DA_FILIAL = '"      + xFilial('SDA')			+ "' AND "
			cQuery +=       " SDA.DA_PRODUTO = '"     + (cAliasSB2)->B2_COD		+ "' AND "
			cQuery +=       " SDA.DA_LOCAL = '"       + (cAliasSB2)->B2_LOCAL	+ "' AND "
			cQuery +=       " SDA.D_E_L_E_T_ = ' ' "
			cQuery:=ChangeQuery(cQuery)
			dbUseArea(.T.,"TOPCONN",TCGenQry(,,cQuery),cAliasSDA,.F.,.T.)
			aTamSDA := TamSX3("DA_SALDO")
			TcSetField( cAliasSDA, "DA_SALDO","N", aTamSDA[1],aTamSDA[2] )
			dbSelectArea(cAliasSDA)
			Do While !Eof() .And. IIf(lQuery,.T.,SDA->DA_FILIAL + SDA->DA_PRODUTO + SDA->DA_LOCAL == cSeek)
				If QtdComp((cAliasSDA)->DA_SALDO) > QtdComp(0)
					nQtdSDA += (cAliasSDA)->DA_SALDO
				EndIf
				dbSkip()
			EndDo
			If lQuery
				dbSelectArea(cAliasSDA)
				dbCloseArea()
			EndIf
		EndIf
		// Posiciona na tabela SB1
		// Impressao do item
		// aadd(aItemB1,{(cAliasSB2)->B2_COD,;
			// (cAliasSB2)->B2_LOCAL,;
			// IIf(RetFldProd(SB1->B1_COD,"B1_LOCALIZ")=='S',"SIM","NAO"),;
			// IIf(SB1->B1_RASTRO=='L',"LOTE",IIf(SB1->B1_RASTRO=='S',"SUBLOTE","NAO")),;
			// nQtdSB2,;
			// nQtdSB2,;
			// nQtdSDA,;
			// nQtdSBJ,;
			// cStatus)
		//" FL PRODUTO                                    | AMZ    | CONTROLE | CONTROLE     |         QUANTIDADE |         QUANTIDADE |         QUANTIDADE |         QUANTIDADE | STATUS    "
		//"                                               |        | ENDERECO | LOTE/SUBLOTE |             FISICA |       POR ENDERECO |        A ENDERECAR |   POR LOTE/SUBLOTE |           "
		//  123456789012 | 123456789012345678901234567890 | 123456 | 12345678 | 1234567890   | 123456789012345678 | 123456789012345678 | 123456789012345678 | 123456789012345678 | 1234567890
		//  1234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678
		//           1         2         3         4         5         6         7         8         9        10        11        12        13        14        15        16        17
		dbSelectArea(cAliasSB2)
		dbSkip()
	EndDo
	dbSelectArea('SB1')
	dbSetOrder(1)
	dbSeek(xFilial('SB1')+(cAliasSB2)->B2_COD)
	// Verifica o Status da Conferencia de Saldos
	If lLocaliza .And. lRastro
		If QtdComp(nQtdSB2t)==QtdComp(nQtdSBK) .And. QtdComp(nQtdSB2t)==QtdComp(nQtdSBJ) .And. QtdComp(nQtdSDA)==QtdComp(0)
			cStatus := 'OK'
		ElseIf QtdComp(nQtdSDA) > QtdComp(0)
			cStatus := 'ENDEREÇAR(SDA=PENDENTE)'
		ElseIf QtdComp(nQtdSB2t)<>QtdComp(nQtdSBK) .And. QtdComp(nQtdSB2t)<>QtdComp(nQtdSBJ)
			cStatus := 'DIFERENÇA(SB2xSBFxSB8)'
		ElseIf QtdComp(nQtdSB2t)<>QtdComp(nQtdSBK)
			cStatus := 'DIFERENÇA(SB2xSBF)'
		ElseIf QtdComp(nQtdSB2t)<>QtdComp(nQtdSBJ)
			cStatus := 'DIFERENÇA(SB2xSB8)'
		EndIf
	ElseIf lLocaliza
		If QtdComp(nQtdSB2t)==QtdComp(nQtdSBK) .And. QtdComp(nQtdSDA)==QtdComp(0)
			cStatus := 'OK'
		ElseIf QtdComp(nQtdSDA) > 0
			cStatus := 'ENDEREÇAR(SDA=PENDENTE)'
		Else
			cStatus := 'DIFERENÇA(SB2xSBF)'
		EndIf
	ElseIf lRastro
		If nQtdSB2t == nQtdSBJ
			cStatus := 'OK'
		Else
			cStatus := 'DIFERENÇA(SB2xSB8)'
		EndIf
	EndIf
	(cAliasSB2)->(dbCloseArea())
	cStatus:=B1STATUS(cCodB1)
	aadd(aItemB1,{nQtdSB2T,nQtdSDA,cStatus,cEndB7})
	restarea(aAreaSld)
REturn(aItemB1)




static Function B1STATUS(cCodB1)
	Local cStatus  := ''

	Local nQtdSB2T := 0
	Local nQtdSBK  := 0
	Local nQtdSBJ  := 0
	Local nQtdSDA  := 0
	Local aAreaSld := GetArea()
	local nRegSB2 := 0
	cAliasSB2 := GetNextAlias()
	cQuery :=  " SELECT SB2.B2_COD,SB2.B2_FILIAL,SUM(SB2.B2_QATU) B2_QATU "
	cQuery +=  "FROM " + RetSqlName("SB2")	+ " SB2 (NOLOCK) "
	cQuery +=  " WHERE SB2.B2_FILIAL = '"	+ xFilial('SB2') + "' AND "
	cQuery +=  " SB2.B2_COD = '"		+ cCodB1             + "' AND "
	cQuery +=  " SB2.D_E_L_E_T_ = ' ' "
	cQuery +=  " GROUP BY SB2.B2_COD,SB2.B2_FILIAL"
	cQuery:=ChangeQuery(cQuery)
	dbUseArea(.T.,"TOPCONN",TCGenQry(,,cQuery),cAliasSB2,.F.,.T.)
	(cAliasSB2)->(DbGotop())
	count to nRegSB2
	dbSelectArea(cAliasSB2)
	dBgOTOP()
	cStatus := 'OK'
	if nRegSB2<=0
		cStatus := "SEM ESTOQUE"
	endif
	Do While !((cAliasSB2)->(Eof()))
		//cSeek := (cAliasSB2)->B2_FILIAL+(cAliasSB2)->B2_COD+(cAliasSB2)->B2_LOCAL
		// Verificar se utiliza Rastro ou Localizacao
		lRastro   := Rastro((cAliasSB2)->B2_COD)
		lLocaliza := Localiza((cAliasSB2)->B2_COD)
		If IsProdMod((cAliasSB2)->B2_COD)
			(cAliasSB2)->(dbSkip())
			Loop
		EndIf
		nQtdSB2T +=  (cAliasSB2)->B2_QATU
		If lRastro
			dbSelectArea('SB8')
			dbSetOrder(3)
			lQuery    := .T.
			cAliasSB8 := GetNextAlias()
			cQuery := "SELECT B8_PRODUTO,SUM(B8_SALDO) B8_SALDO "
			cQuery +=   "FROM " + RetSqlName("SB8") + " SB8 (NOLOCK) "
			cQuery +=  "WHERE SB8.B8_FILIAL = '"      + xFilial('SB8') 			+ "' AND "
			cQuery +=       " SB8.B8_PRODUTO = '"     + (cAliasSB2)->B2_COD		+ "' AND "
//			cQuery +=       " SB8.B8_LOCAL = '"       + (cAliasSB2)->B2_LOCAL	+ "' AND "
			cQuery +=       " SB8.D_E_L_E_T_ = ' ' "
			cQuery +=       " GROUP BY B8_PRODUTO"
			cQuery:=ChangeQuery(cQuery)
			dbUseArea(.T.,"TOPCONN",TCGenQry(,,cQuery),cAliasSB8,.F.,.T.)
			aTamSB8 := TamSX3("B8_SALDO")
			TcSetField( cAliasSB8, "B8_SALDO","N", aTamSB8[1],aTamSB8[2] )
			dbSelectArea(cAliasSB8)
			Do While !Eof()
				nQtdSBJ += (cAliasSB8)->B8_SALDO
				dbSkip()
			EndDo
			dbSelectArea(cAliasSB8)
			dbCloseArea()
		EndIf
		nQtdSDA:=0
		If lLocaliza
			dbSelectArea('SBF')
			dbSetOrder(2)
			lQuery    := .T.
			cAliasSBF := GetNextAlias()
			cQuery := "SELECT BF_PRODUTO,BF_LOCALIZ, SUM(BF_QUANT) BF_QUANT"
			cQuery +=   "FROM " + RetSqlName("SBF") + " SBF (NOLOCK) "
			cQuery +=  "WHERE SBF.BF_FILIAL = '"      + xFilial('SBF') 			+ "' AND "
			cQuery +=       " SBF.BF_PRODUTO = '"     + (cAliasSB2)->B2_COD    + "' AND "
			//cQuery +=       " SBF.BF_LOCAL = '"       + (cAliasSB2)->B2_LOCAL  + "' AND "
			cQuery +=       " SBF.D_E_L_E_T_ = ' ' "
			cQuery +=       " GROUP BY BF_PRODUTO,BF_LOCALIZ"
			cQuery:=ChangeQuery(cQuery)
			dbUseArea(.T.,"TOPCONN",TCGenQry(,,cQuery),cAliasSBF,.F.,.T.)
			aTamSBF := TamSX3("BF_QUANT")
			TcSetField( cAliasSBF, "BF_QUANT","N", aTamSBF[1],aTamSBF[2] )
			dbSelectArea(cAliasSBF)
			Do While !Eof()
				nQtdSBK += (cAliasSBF)->BF_QUANT
				dbSkip()
			EndDo
			dbSelectArea(cAliasSBF)
			dbCloseArea()
			dbSelectArea('SDA')
			dbSetOrder(1)
			lQuery    := .T.
			cAliasSDA := GetNextAlias()
			cQuery := "SELECT DA_PRODUTO, SUM(DA_SALDO) DA_SALDO "
			cQuery +=   "FROM " + RetSqlName("SDA") + " SDA (NOLOCK) "
			cQuery +=  "WHERE SDA.DA_FILIAL = '"      + xFilial('SDA')			+ "' AND "
			cQuery +=       " SDA.DA_PRODUTO = '"     + (cAliasSB2)->B2_COD		+ "' AND "
			cQuery +=       " SDA.D_E_L_E_T_ = ' ' "
			cQuery +=       " GROUP BY DA_PRODUTO "
			cQuery:=ChangeQuery(cQuery)
			dbUseArea(.T.,"TOPCONN",TCGenQry(,,cQuery),cAliasSDA,.F.,.T.)
			aTamSDA := TamSX3("DA_SALDO")
			TcSetField( cAliasSDA, "DA_SALDO","N", aTamSDA[1],aTamSDA[2] )
			dbSelectArea(cAliasSDA)
			Do While !Eof()
				If QtdComp((cAliasSDA)->DA_SALDO) > QtdComp(0)
					nQtdSDA += (cAliasSDA)->DA_SALDO
				EndIf
				dbSkip()
			EndDo
			dbSelectArea(cAliasSDA)
			dbCloseArea()
		EndIf
		// Posiciona na tabela SB1
		dbSelectArea('SB1')
		dbSetOrder(1)
		dbSeek(xFilial('SB1')+(cAliasSB2)->B2_COD)
		If lLocaliza .And. lRastro
			If QtdComp(nQtdSB2T)==QtdComp(nQtdSBK) .And. QtdComp(nQtdSB2T)==QtdComp(nQtdSBJ) .And. QtdComp(nQtdSDA)==QtdComp(0)
				cStatus := 'OK'
			ElseIf QtdComp(nQtdSDA) > QtdComp(0)
				cStatus := 'ENDEREÇAR(SDA=PENDENTE)'
			ElseIf QtdComp(nQtdSB2T)<>QtdComp(nQtdSBK) .And. QtdComp(nQtdSB2T)<>QtdComp(nQtdSBJ)
				cStatus := 'DIFERENÇA(SB2xSBFxSB8)'
			ElseIf QtdComp(nQtdSB2T)<>QtdComp(nQtdSBK)
				cStatus := 'DIFERENÇA(SB2xSBF)'
			ElseIf QtdComp(nQtdSB2T)<>QtdComp(nQtdSBJ)
				cStatus := 'DIFERENÇA(SB2xSB8'
			EndIf
		ElseIf lLocaliza
			If QtdComp(nQtdSB2T)==QtdComp(nQtdSBK) .And. QtdComp(nQtdSDA)==QtdComp(0)
				cStatus := 'OK'
			ElseIf QtdComp(nQtdSDA) > 0
				cStatus := 'ENDEREÇAR(SDA=PENDENTE)'
			Else
				cStatus := 'DIFERENÇA(SB2xSBF)'
			EndIf
		ElseIf lRastro
			If nQtdSB2T == nQtdSBJ
				cStatus := 'OK'
			Else
				cStatus := 'DIFERENÇA(SB2xSB8)'
			EndIf
		EndIf
		dbSelectArea(cAliasSB2)
		dbSkip()
	EndDo
	(cAliasSB2)->(dbCloseArea())
	restarea(aAreaSld)
REturn(cStatus)




//Bibliotecas


/*/{Protheus.doc} zTelEstr
Monta a tela da estrutura customizada
@type  Function
@author Atilio
@since 31/01/2020
@version 1.0
@param cProduto, character, Codigo do Produto
@param cDescric, character, Descricao do Produto   1220456401
/*/

User Function LFStrucW(cProduto, cDescric,nQtdPA,cRevisao)
	Local aArea := GetArea()
	Local cFontUti    := "Tahoma"
	Local oFontSub    := TFont():New(cFontUti,,-20)
	Local oFontSubN   := TFont():New(cFontUti,,-20,,.T.)
	Local oFontBtn    := TFont():New(cFontUti,,-14)
	Default cProduto 	:= SB1->B1_COD
	Default cDescric 	:= SB1->B1_DESC
	Default nQtdPA 		:= 1
	Private aTamanho := MsAdvSize()
	Private nJanLarg := aTamanho[5]
	Private nJanAltu := aTamanho[6]
	Private cProdPai := cProduto
	Private oDlgEstr
	Private oTreePad
	//Variaveis para usar o Ma200MLF
	Private ldbTree := .T.
	Private nIndex  := 1
	private QTDB2	:= SB1PST(cProduto)[1,1]
	//Criando a janela]
	DEFINE MSDIALOG oDlgEstr TITLE "Estrutura do Produto" FROM 000, 000  TO nJanAltu, nJanLarg COLORS 0, 16777215 PIXEL
	//Labels gerais
	@ 004, 003 SAY "Rev:" + cRevisao                             SIZE 200, 030 FONT oFontSub  OF oDlgEstr COLORS RGB(149,179,215) PIXEL
	@ 004, 050 SAY "Produto " + Alltrim(cProduto) + "  /Est. Atual : " + alltrim(cvaltochAR(QTDB2))    SIZE 200, 030 FONT oFontSub  OF oDlgEstr COLORS RGB(031,073,125) PIXEL
	@ 014, 050 SAY Alltrim(cDescric)                 SIZE 800, 030 FONT oFontSubN OF oDlgEstr COLORS RGB(031,073,125) PIXEL

	//Criando o DbTree
	oTreePad := dbTree():New(029, 003, (nJanAltu/2)-26, (nJanLarg/2)-1, oDlgEstr, {|| /* Se quiser colocar alguma função aqui, será chamada ao mudar de cargo */ }, , .T., , oFontBtn)

	//Monta os dados da Tree
	Pergunte('MTA200', .F.)
	//        (oTree   , oDlg    , cProduto, cCodSim, cRevisao, nOpcX, cCargo, cTRTPai, lZeraStatic, lOpc)
	MsgRun( "Analisando Estrutura do Produto aguarde...", "PCP - Estrutura de Produto", {|| MA200MONTA(oTreePad, oDlgEstr, cProduto) } )

	//MA200MONTA(oTreePad, oDlgEstr, cProduto) // ,        , cRevisao,     2,       ,        ,            ,.T.)

	//Legenda   (nJanLarg/2-003)-73
	@ (nJanAltu/2)-23, 003 GROUP oGrpLeg TO (nJanAltu/2)-3,  ((nJanLarg/2-003)-(0042*03) -4) PROMPT "Legenda: " OF oDlgEstr COLOR 0, 16777215 PIXEL
	@ (nJanAltu/2)-17, 006 BITMAP oBmpPend SIZE 012, 011 OF oDlgEstr FILENAME "FOLDER5"  NOBORDER ADJUST PIXEL
	@ (nJanAltu/2)-17, 067 BITMAP oBmpFina SIZE 012, 011 OF oDlgEstr FILENAME "FOLDER7" NOBORDER ADJUST PIXEL
	@ (nJanAltu/2)-14, 024 SAY oSayPend PROMPT "Componente Ok"        SIZE 040, 007 OF oDlgEstr PIXEL
	@ (nJanAltu/2)-14, 085 SAY oSayFina PROMPT "Componente Expirado"  SIZE 060, 007 OF oDlgEstr PIXEL
//(nJanLarg/2-003)-70
	@ (nJanAltu/2)-23,((nJanLarg/2-003)-(0042*03) -2) 	 GROUP oGrpAco TO (nJanAltu/2)-3, (nJanLarg/2)-1 PROMPT "Acoes: " OF oDlgEstr COLOR 0, 16777215 PIXEL
	@ (nJanAltu/2)-17,(nJanLarg/2-003)-(0042*03) BUTTON "&Planilha."  Size 040, 012 Font oFontBtn Action (Processa({|| U_LFeXStr(cProdPai,nQtdPA,cRevisao)}, "Processando...")) PIXEL
	@ (nJanAltu/2)-17,(nJanLarg/2-003)-(0042*02) BUTTON "&Ver Prod."  Size 040, 012 Font oFontBtn Action (Processa({|| fVisProd()}, "Processando...")) PIXEL
	@ (nJanAltu/2)-17,(nJanLarg/2-003)-(0042*01) BUTTON "&Sair"       Size 040, 012 Font oFontBtn Action (oDlgEstr:End()) PIXEL

	ACTIVATE MSDIALOG oDlgEstr CENTERED

	RestArea(aArea)
Return

Static Function fVisProd()
	Local aArea  := GetArea()
	Local cCargo := oTreePad:GetCargo()
	Local nRecno := Val(SubStr(cCargo, Len(SG1->G1_COD + SG1->G1_TRT + SG1->G1_COMP) + 1, 9))
	Local cTipo  := Right(cCargo,4)
	Local cCodig := ""

	//Se houver registro
	If nRecno > 0

		//Posicionando no Recno
		DbSelectArea('SG1')
		SG1->(dbSetOrder(1))
		SG1->(DbGoTo(nRecno))

		DbSelectArea('SB1')
		SB1->(DbSetOrder(1))

		//Pegando o produto
		If cTipo == 'CODI'
			cCodig := cProdPai //SG1->G1_COD
		Else
			cCodig := SG1->G1_COMP
		EndIf

		SB1->(DbSeek(FWxFilial('SB1') + cCodig))
		FWExecView("Visualizar produto", "MATA010",  MODEL_OPERATION_VIEW,,{||.T.},,,,,,,)
	EndIf

	RestArea(aArea)
Return





Static Function Ma200MLF(oTree, oDlg, cProduto, cCodSim, cRevisao, nOpcX, cCargo, cTRTPai, lZeraStatic, lOpc)

	Local nRecAnt    := 0
	Local cComp      := ''
	Local cPrompt    := ''
	Local cFolderA   := 'FOLDER5'
	Local cFolderB   := 'FOLDER6'
	Local cRevPI 	 := ""
	Local nRecCargo  := 0
	Local dValIni    := CtoD('  /  /  ')
	Local dValFim    := CtoD('  /  /  ')
	Local lRet		 := .T.
	Local lContinua	 := .T.
	Local nQtdeSG1   := 0
	Local lExpand    := .T.
	Local lExibeOPC  := .T.
	Local lRetPE
	Local lA200rvPi  := ExistBlock("A200RVPI")
	Local nIndSG1	 := 1
	Local lM200BMP   := ExistBlock("M200BMP")
	Local uRet       := Nil
	Local lRevAut    := SuperGetMv("MV_REVAUT",.F.,.F.)
	Local lOpcional  := .F.
	Local lOpcAux    := .T.
	Local cOpc       := ""
	Local aOpc       := {}

	Static nNivelTr  := 0
	Static cFistCargo:= NIL

	Default lOpc := .T.

// -- Atualiza nivel da estrutura
	nNivelTr += 1

	nOpcX := If(nOpcX==Nil,0,nOpcX)

	lExpEst := .T.

	If ExistBlock("MA200ORD")
		nIndSG1 := ExecBlock("MA200ORD",.F.,.F.)
		If ValType(nIndSG1) # "N"
			nIndSG1 := 1
		EndIf
	EndIf

	If !ldbTree .And. nOpcX < 5
		oDlg:SetFocus()
		lRet := .F.
	EndIf

	If lRet
		lExpEst := .T.

		//-- Posiciona no SB1
		cPrompt := cProduto + Space(400)
		SB1->(dbSetOrder(1))
		If SB1->(dbSeek(xFilial('SB1') + cProduto, .F.))
			cPrompt := AllTrim(cProduto) + " - " + SB1->B1_DESC + Space(Len(SB1->B1_COD) - Len(AllTrim(cProduto)))
		EndIf
		cPrompt += Space(Len("QTDE:")+TamSX3("G1_QUANT")[1]) //"QTDE:"
		cPrompt += Space(200)

		SG1->(dbSetOrder(nIndSG1))
		If nOpcX == 3 .And. cProduto # Replicate('ú', Len(SG1->G1_COD)) .And. Empty(cCodSim)

			If lM200BMP
				uRet := Execblock("M200BMP", .F., .F., {cPrompt, cFolderA, cFolderB})
				If ValType(uRet) == "A"
					cFolderA := uRet[1]
					cFolderB := uRet[2]
				EndIf
			EndIf

			//-- Cria‡„o de uma nova estrutura
			oTree:AddTree(A200Prompt(cPrompt,"",,cProduto),.T.,cFolderA,cFolderB,,,cProduto+Space(TamSx3("G1_TRT")[1])+cProduto+'000000000'+'000000000'+'NOVO')
			oTree:EndTree()
			oTree:Refresh()
			oTree:SetFocus()
			lContinua := .F.

		ElseIf !SG1->(dbSeek(xFilial('SG1') + cProduto, .F.))
			If ldbTree
				oTree:Refresh()
				oTree:SetFocus()
			Else
				oDlg:SetFocus()
			EndIf
			lRet := .F.
		EndIf

		If lRet .And. lContinua
			cTRTPai := If(cTRTPai==Nil,SG1->G1_TRT,cTRTPai)

			dValIni := SG1->G1_INI
			dValFim := SG1->G1_FIM
			If cCargo == Nil
				cCargo := SG1->G1_COD + cTRTPai + SG1->G1_COMP + StrZero(SG1->(Recno()), 9) + StrZero(nIndex ++, 9) + 'CODI'
			ElseIf (nRecCargo := Val(SubStr(cCargo,Len(SG1->G1_COD + SG1->G1_TRT + SG1->G1_COMP) + 1, 9))) > 0
				nRecAnt := SG1->(Recno())
				SG1->(dbGoto(nRecCargo))
				dValIni := SG1->G1_INI
				dValFim := SG1->G1_FIM
				nQtdeSG1 := SG1->G1_QUANT
				If GetMV("MV_SELEOPC") == "S" .And. lOpc
					cOpc := Padr(SG1->G1_GROPC, TamSX3("G1_GROPC")[1]) + Padr(SG1->G1_OPC, TamSX3("G1_OPC")[1]) + "/"
					aOpc := aClone(ListOpc(Nil,Nil,cOpc))
				EndIf
				SG1->(dbGoto(nRecAnt))
			EndIf

			//-- Define as Pastas a serem usadas
			cFolderA := 'FOLDER5'
			cFolderB := 'FOLDER6'
			If Right(cCargo, 4) == 'COMP' .And. ;
					(dDataBase < dValIni .Or. dDataBase > dValFim)
				cFolderA := 'FOLDER7'
				cFolderB := 'FOLDER8'
			EndIf

			If lM200BMP
				uRet := Execblock("M200BMP", .F., .F., {cPrompt, cFolderA, cFolderB})
				If ValType(uRet) == "A"
					cFolderA := uRet[1]
					cFolderB := uRet[2]
				EndIf
			EndIf

			//-- Adiciona o Pai na Estrutura
			oTree:AddTree(A200Prompt(cPrompt,cCargo,nQtdeSG1,,aOpc),.T.,cFolderA,cFolderB,,,cCargo)

			Do While !SG1->(Eof()) .And. SG1->G1_FILIAL+SG1->G1_COD == xFilial("SG1")+cProduto

				lExpEst := .T.

				//-- Nao Adiciona Componentes fora da Revis„o
				If (nOpcX == 2 .Or. nOpcX == 4) .And. (cRevisao # Nil) .And. ;
						!(SG1->G1_REVINI <= cRevisao .And. (SG1->G1_REVFIM >= cRevisao .Or. SG1->G1_REVFIM = ' '))
					SG1->(dbSkip())
					Loop
				EndIf

				nRecAnt  := SG1->(Recno())
				cComp    := SG1->G1_COMP
				cCargo   := SG1->G1_COD + SG1->G1_TRT + SG1->G1_COMP + StrZero(SG1->(Recno()), 9) + StrZero(nIndex ++, 9) + 'COMP'
				nQtdeSG1 := SG1->G1_QUANT

				If Empty(SG1->G1_GROPC)
					lOpcAux := .F.
				Else
					lOpcAux := .T.
				EndIf

				If GetMV("MV_SELEOPC") == "S"
					cOpc := Padr(SG1->G1_GROPC, TamSX3("G1_GROPC")[1]) + Padr(SG1->G1_OPC, TamSX3("G1_OPC")[1]) + "/"
					aOpc := aClone(ListOpc(Nil,Nil,cOpc))
				EndIf

				If cFistCargo == NIL
					cFistCargo := cCargo
				EndIf

				//-- Define as Pastas a serem usadas
				cFolderA := 'FOLDER5'
				cFolderB := 'FOLDER6'
				If dDataBase < SG1->G1_INI .Or. dDataBase > SG1->G1_FIM
					cFolderA := 'FOLDER7'
					cFolderB := 'FOLDER8'
				EndIf

				//-- Posiciona no SB1
				cPrompt := cComp + Space(400)
				SB1->(dbSetOrder(1))
				If SB1->(dbSeek(xFilial('SB1') + cComp, .F.))
					cPrompt := AllTrim(cComp) + " - " + SB1->B1_DESC + Space(Len(SB1->B1_COD) - Len(AllTrim(cComp)))
				EndIf
				cPrompt += Space(Len("QTDE:")+TamSX3("G1_QUANT")[1]) //"QTDE:"
				cPrompt += Space(200)

				lExpEst := .T.
				If ExistBlock("MT200EXP")
					lExpEst := ExecBlock("MT200EXP",.F.,.F., {cComp})
				endIf

				If SG1->(dbSeek(xFilial('SG1') + SG1->G1_COMP, .F.)) .and. lExpEst
					If ExistBlock("MT200OPC")
						lRetPE := ExecBlock("MT200OPC",.F.,.F.,SG1->G1_COMP)
						lExibeOPC := IIF(ValType(lRetPE)=="L",lRetPE,lExibeOPC)
					EndIf

					cRevPi := IIF(lPCPREVATU , PCPREVATU(SB1->B1_COD), SB1->B1_REVATU)  //PCPREVATU(SB1->B1_COD)
					IF empty(cRevPI)
						cRevPi := '001'
					endif
					//cRevPi := IIf(SB1->B1_REVATU = ' ','001',SB1->B1_REVATU)

					If lA200rvPi
						cRevPi := Execblock ("A200RVPI",.F.,.F.,{cProduto, cRevisao, SG1->G1_COD, cRevPi})
					EndIf

					If lExpand .And. lExibeOPC
						//-- Adiciona um Nivel a Estrutura
						If cComp == SG1->G1_COD .And. !lOpcAux
							lOpcional := .F.
						Else
							lOpcional := .T.
						EndIf
						Ma200MLF(oTree, oDlg, SG1->G1_COD,'',cRevPi,IIF(lRevaut,2,If(nOpcX==3,0,nOpcX)), cCargo, cTRTPai,,lOpcional)
					Else
						If lM200BMP
							uRet := Execblock("M200BMP", .F., .F., {cPrompt, cFolderA, cFolderB})
							If ValType(uRet) == "A"
								cFolderA := uRet[1]
								cFolderB := uRet[2]
							EndIf
						EndIf
						oTree:AddItem(A200Prompt(cPrompt, cCargo, nQtdeSG1,,aOpc), cCargo, cFolderA, cFolderB,,, 2)
					EndIf
				Else
					//-- Adiciona um Componente a Estrutura
					If lM200BMP
						uRet := Execblock("M200BMP", .F., .F., {cPrompt, cFolderA, cFolderB})
						If ValType(uRet) == "A"
							cFolderA := uRet[1]
							cFolderB := uRet[2]
						EndIf
					EndIf

					DBADDITEM oTree PROMPT A200Prompt(cPrompt, cCargo ,nQtdeSG1,,aOpc) RESOURCE cFolderA CARGO cCargo
				EndIf

				SG1->(dbGoto(nRecAnt))
				SG1->(dbSkip())
			EndDo
			oTree:EndTree()

			If ldbTree
				// --- Atualiza obj.dbtree apos processar a estrutura
				If nNivelTr == 1
					If( cFistCargo <> NIL )
						cCargo := cFistCargo
						cFirstCargo := NIL
					EndIf
					oTree:TreeSeek(cCargo)
					oTree:Refresh()
					oTree:SetFocus()
				EndIf
			Else
				oDlg:SetFocus()
			EndIf
		EndIf
	EndIf
	If lContinua
		// --- Atualiza nivel da estrutura
		nNivelTr -= 1
	EndIf

//Zera conteudo das variaveis static, necessario para montagem do tree na rotina MATC015.
	If ValType(lZeraStatic)=="L" .And. lZeraStatic
		nNivelTr  := 0
		cFistCargo:= NIL
	EndIf
Return lRet


Static Function Ma200Exc(cProduto, cCodSim, cRevisao, nOpcX, cCargo, cTRTPai, lZeraStatic, lOpc)

	Local nRecAnt    := 0
	Local cComp      := ''
	Local cPrompt    := ''
	Local cFolderA   := 'FOLDER5'
	Local cFolderB   := 'FOLDER6'
	Local cRevPI 	 := ""
	Local nRecCargo  := 0
	Local dValIni    := CtoD('  /  /  ')
	Local dValFim    := CtoD('  /  /  ')
	Local lRet		 := .T.
	Local lContinua	 := .T.
	Local nQtdeSG1   := 0
	Local lExpand    := .T.
	Local lExibeOPC  := .T.
	Local lRetPE
	Local lA200rvPi  := ExistBlock("A200RVPI")
	Local nIndSG1	 := 1
	Local lM200BMP   := ExistBlock("M200BMP")
	Local uRet       := Nil
	Local lRevAut    := SuperGetMv("MV_REVAUT",.F.,.F.)
	Local lOpcional  := .F.
	Local lOpcAux    := .T.
	Local cOpc       := ""
	Local aOpc       := {}

	Static nNivelTr  := 0
	Static cFistCargo:= NIL

	Default lOpc := .T.

// -- Atualiza nivel da estrutura
	nNivelTr += 1

	nOpcX := If(nOpcX==Nil,0,nOpcX)

	lExpEst := .T.

	If ExistBlock("MA200ORD")
		nIndSG1 := ExecBlock("MA200ORD",.F.,.F.)
		If ValType(nIndSG1) # "N"
			nIndSG1 := 1
		EndIf
	EndIf

	If !ldbTree .And. nOpcX < 5
		//oDlg:SetFocus()
		lRet := .F.
	EndIf

	If lRet
		lExpEst := .T.

		//-- Posiciona no SB1
		cPrompt := cProduto + Space(400)
		SB1->(dbSetOrder(1))
		If SB1->(dbSeek(xFilial('SB1') + cProduto, .F.))
			cPrompt := AllTrim(cProduto) + " - " + SB1->B1_DESC + Space(Len(SB1->B1_COD) - Len(AllTrim(cProduto)))
		EndIf
		cPrompt += Space(Len("QTDE:")+TamSX3("G1_QUANT")[1]) //"QTDE:"
		cPrompt += Space(200)

		SG1->(dbSetOrder(nIndSG1))
		If nOpcX == 3 .And. cProduto # Replicate('ú', Len(SG1->G1_COD)) .And. Empty(cCodSim)

			If lM200BMP
				uRet := Execblock("M200BMP", .F., .F., {cPrompt, cFolderA, cFolderB})
				If ValType(uRet) == "A"
					cFolderA := uRet[1]
					cFolderB := uRet[2]
				EndIf
			EndIf

			//-- Cria‡„o de uma nova estrutura
			oTree:AddTree(A200Prompt(cPrompt,"",,cProduto),.T.,cFolderA,cFolderB,,,cProduto+Space(TamSx3("G1_TRT")[1])+cProduto+'000000000'+'000000000'+'NOVO')
//			oTree:EndTree()
//			oTree:Refresh()
//			oTree:SetFocus()
			lContinua := .F.

		ElseIf !SG1->(dbSeek(xFilial('SG1') + cProduto, .F.))
			If ldbTree
//				oTree:Refresh()
//				oTree:SetFocus()
			Else
//				oDlg:SetFocus()
			EndIf
			lRet := .F.
		EndIf

		If lRet .And. lContinua
			cTRTPai := If(cTRTPai==Nil,SG1->G1_TRT,cTRTPai)

			dValIni := SG1->G1_INI
			dValFim := SG1->G1_FIM
			If cCargo == Nil
				cCargo := SG1->G1_COD + cTRTPai + SG1->G1_COMP + StrZero(SG1->(Recno()), 9) + StrZero(nIndex ++, 9) + 'CODI'
			ElseIf (nRecCargo := Val(SubStr(cCargo,Len(SG1->G1_COD + SG1->G1_TRT + SG1->G1_COMP) + 1, 9))) > 0
				nRecAnt := SG1->(Recno())
				SG1->(dbGoto(nRecCargo))
				dValIni := SG1->G1_INI
				dValFim := SG1->G1_FIM
				nQtdeSG1 := SG1->G1_QUANT
				If GetMV("MV_SELEOPC") == "S" .And. lOpc
					cOpc := Padr(SG1->G1_GROPC, TamSX3("G1_GROPC")[1]) + Padr(SG1->G1_OPC, TamSX3("G1_OPC")[1]) + "/"
					aOpc := aClone(ListOpc(Nil,Nil,cOpc))
				EndIf
				SG1->(dbGoto(nRecAnt))
			EndIf

			//-- Define as Pastas a serem usadas
			cFolderA := 'FOLDER5'
			cFolderB := 'FOLDER6'
			If Right(cCargo, 4) == 'COMP' .And. ;
					(dDataBase < dValIni .Or. dDataBase > dValFim)
				cFolderA := 'FOLDER7'
				cFolderB := 'FOLDER8'
			EndIf

			If lM200BMP
				uRet := Execblock("M200BMP", .F., .F., {cPrompt, cFolderA, cFolderB})
				If ValType(uRet) == "A"
					cFolderA := uRet[1]
					cFolderB := uRet[2]
				EndIf
			EndIf

			//-- Adiciona o Pai na Estrutura
			//oTree:AddTree(A200Prompt(cPrompt,cCargo,nQtdeSG1,,aOpc),.T.,cFolderA,cFolderB,,,cCargo)

			Do While !SG1->(Eof()) .And. SG1->G1_FILIAL+SG1->G1_COD == xFilial("SG1")+cProduto

				lExpEst := .T.

				//-- Nao Adiciona Componentes fora da Revis„o
				If (nOpcX == 2 .Or. nOpcX == 4) .And. (cRevisao # Nil) .And. ;
						!(SG1->G1_REVINI <= cRevisao .And. (SG1->G1_REVFIM >= cRevisao .Or. SG1->G1_REVFIM = ' '))
					SG1->(dbSkip())
					Loop
				EndIf

				nRecAnt  := SG1->(Recno())
				cComp    := SG1->G1_COMP
				cCargo   := SG1->G1_COD + SG1->G1_TRT + SG1->G1_COMP + StrZero(SG1->(Recno()), 9) + StrZero(nIndex ++, 9) + 'COMP'
				nQtdeSG1 := SG1->G1_QUANT

				If Empty(SG1->G1_GROPC)
					lOpcAux := .F.
				Else
					lOpcAux := .T.
				EndIf

				If GetMV("MV_SELEOPC") == "S"
					cOpc := Padr(SG1->G1_GROPC, TamSX3("G1_GROPC")[1]) + Padr(SG1->G1_OPC, TamSX3("G1_OPC")[1]) + "/"
					aOpc := aClone(ListOpc(Nil,Nil,cOpc))
				EndIf

				If cFistCargo == NIL
					cFistCargo := cCargo
				EndIf

				//-- Define as Pastas a serem usadas
				cFolderA := 'FOLDER5'
				cFolderB := 'FOLDER6'
				If dDataBase < SG1->G1_INI .Or. dDataBase > SG1->G1_FIM
					cFolderA := 'FOLDER7'
					cFolderB := 'FOLDER8'
				EndIf

				//-- Posiciona no SB1
				cPrompt := cComp + Space(400)
				SB1->(dbSetOrder(1))
				If SB1->(dbSeek(xFilial('SB1') + cComp, .F.))
					cPrompt := AllTrim(cComp) + " - " + SB1->B1_DESC + Space(Len(SB1->B1_COD) - Len(AllTrim(cComp)))
				EndIf
				cPrompt += Space(Len("QTDE:")+TamSX3("G1_QUANT")[1]) //"QTDE:"
				cPrompt += Space(200)

				lExpEst := .T.
				If ExistBlock("MT200EXP")
					lExpEst := ExecBlock("MT200EXP",.F.,.F., {cComp})
				endIf

				If SG1->(dbSeek(xFilial('SG1') + SG1->G1_COMP, .F.)) .and. lExpEst
					If ExistBlock("MT200OPC")
						lRetPE := ExecBlock("MT200OPC",.F.,.F.,SG1->G1_COMP)
						lExibeOPC := IIF(ValType(lRetPE)=="L",lRetPE,lExibeOPC)
					EndIf

					cRevPi := IIF(lPCPREVATU , PCPREVATU(SB1->B1_COD), SB1->B1_REVATU)  //PCPREVATU(SB1->B1_COD)
					IF empty(cRevPI)
						cRevPi := '001'
					endif
					//cRevPi := IIf(SB1->B1_REVATU = ' ','001',SB1->B1_REVATU)

					If lA200rvPi
						cRevPi := Execblock ("A200RVPI",.F.,.F.,{cProduto, cRevisao, SG1->G1_COD, cRevPi})
					EndIf

					If lExpand .And. lExibeOPC
						//-- Adiciona um Nivel a Estrutura
						If cComp == SG1->G1_COD .And. !lOpcAux
							lOpcional := .F.
						Else
							lOpcional := .T.
						EndIf
						Ma200EXC(SG1->G1_COD,'',cRevPi,IIF(lRevaut,2,If(nOpcX==3,0,nOpcX)), cCargo, cTRTPai,,lOpcional)
					Else
						oTree:AddItem(A200Prompt(cPrompt, cCargo, nQtdeSG1,,aOpc), cCargo, cFolderA, cFolderB,,, 2)
					EndIf
				Else
					//-- Adiciona um Componente a Estrutura
					If lM200BMP
						uRet := Execblock("M200BMP", .F., .F., {cPrompt, cFolderA, cFolderB})
						If ValType(uRet) == "A"
							cFolderA := uRet[1]
							cFolderB := uRet[2]
						EndIf
					EndIf

//					DBADDITEM oTree PROMPT A200Prompt(cPrompt, cCargo ,nQtdeSG1,,aOpc) RESOURCE cFolderA CARGO cCargo
				EndIf

				SG1->(dbGoto(nRecAnt))
				SG1->(dbSkip())
			EndDo
			//oTree:EndTree()

			If ldbTree
				// --- Atualiza obj.dbtree apos processar a estrutura
				If nNivelTr == 1
					If( cFistCargo <> NIL )
						cCargo := cFistCargo
						cFirstCargo := NIL
					EndIf
					//oTree:TreeSeek(cCargo)
					//oTree:Refresh()
					//oTree:SetFocus()
				EndIf
			Else
				//oDlg:SetFocus()
			EndIf
		EndIf
	EndIf
	If lContinua
		// --- Atualiza nivel da estrutura
		nNivelTr -= 1
	EndIf
//Zera conteudo das variaveis static, necessario para montagem do tree na rotina MATC015.
	If ValType(lZeraStatic)=="L" .And. lZeraStatic
		nNivelTr  := 0
		cFistCargo:= NIL
	EndIf
Return lRet


//
//	ateste:=(cAliasTmp)->(dbstruct())Array {size=8}
//	ateste:=(cAliasTmp)->(dbstruct())[1]: Array {size=4}
//	ateste:=(cAliasTmp)->(dbstruct())[1][1]: "NIVEL"
//	ateste:=(cAliasTmp)->(dbstruct())[1][2]: "C"
//	ateste:=(cAliasTmp)->(dbstruct())[1][3]: 6
//	ateste:=(cAliasTmp)->(dbstruct())[1][4]: 0
//	ateste:=(cAliasTmp)->(dbstruct())[2]: Array {size=4}
//	ateste:=(cAliasTmp)->(dbstruct())[2][1]: "CODIGO"
//	ateste:=(cAliasTmp)->(dbstruct())[2][2]: "C"
//	ateste:=(cAliasTmp)->(dbstruct())[2][3]: 15
//	ateste:=(cAliasTmp)->(dbstruct())[2][4]: 0
//	ateste:=(cAliasTmp)->(dbstruct())[3]: Array {size=4}
//	ateste:=(cAliasTmp)->(dbstruct())[3][1]: "COMP"
//	ateste:=(cAliasTmp)->(dbstruct())[3][2]: "C"
//	ateste:=(cAliasTmp)->(dbstruct())[3][3]: 15
//	ateste:=(cAliasTmp)->(dbstruct())[3][4]: 0
//	ateste:=(cAliasTmp)->(dbstruct())[4]: Array {size=4}
//	ateste:=(cAliasTmp)->(dbstruct())[4][1]: "QUANT"
//	ateste:=(cAliasTmp)->(dbstruct())[4][2]: "N"
//	ateste:=(cAliasTmp)->(dbstruct())[4][3]: 18
//	ateste:=(cAliasTmp)->(dbstruct())[4][4]: 6
//	ateste:=(cAliasTmp)->(dbstruct())[5]: Array {size=4}
//	ateste:=(cAliasTmp)->(dbstruct())[5][1]: "TRT"
//	ateste:=(cAliasTmp)->(dbstruct())[5][2]: "C"
//	ateste:=(cAliasTmp)->(dbstruct())[5][3]: 3
//	ateste:=(cAliasTmp)->(dbstruct())[5][4]: 0
//	ateste:=(cAliasTmp)->(dbstruct())[6]: Array {size=4}
//	ateste:=(cAliasTmp)->(dbstruct())[6][1]: "GROPC"
//	ateste:=(cAliasTmp)->(dbstruct())[6][2]: "C"
//	ateste:=(cAliasTmp)->(dbstruct())[6][3]: 3
//	ateste:=(cAliasTmp)->(dbstruct())[6][4]: 0
//	ateste:=(cAliasTmp)->(dbstruct())[7]: Array {size=4}
//	ateste:=(cAliasTmp)->(dbstruct())[7][1]: "OPC"
//	ateste:=(cAliasTmp)->(dbstruct())[7][2]: "C"
//	ateste:=(cAliasTmp)->(dbstruct())[7][3]: 4
//	ateste:=(cAliasTmp)->(dbstruct())[7][4]: 0
//	ateste:=(cAliasTmp)->(dbstruct())[8]: Array {size=4}
//	ateste:=(cAliasTmp)->(dbstruct())[8][1]: "REGISTRO"
//	ateste:=(cAliasTmp)->(dbstruct())[8][2]: "N"
//	ateste:=(cAliasTmp)->(dbstruct())[8][3]: 14
//	ateste:=(cAliasTmp)->(dbstruct())[8][4]: 0
//


Static Function LGgtRet(cPai,cComp)
	Local lRet		:=.T.
	Local aRetuR := {}
	Local aAreFc 	:= GETAREA()
	Local cRoteiro 	:= ''
	SB1->(dbSetOrder(1))
	IF SB1->(dbSeek(xFilial('SB1')+cPai))
		cRoteiro := SB1->B1_OPERPAD
	EndIf
/*
SG2 (Roteiro de Operacoes)	SGF (Amarr Operacao x Componente)	G2_PRODUTO + G2_CODIGO + G2_OPERAC	GF_PRODUTO + GF_ROTEIRO + GF_OPERAC
*/	
	SG2->(dbSetOrder(1))
	IF !SG2->(dbSeek(xFilial('SG2')+cPai+cRoteiro)) .Or. Empty(cRoteiro)
		lRet := .F.
	EndIf
	if lRet
		MsProcTxt(PADR("Roteiro / Operação  : " +cPai,50) )
		While SG2->(!Eof()) .And. SG2->(G2_FILIAL) == xFilial("SG2") .And. SG2->G2_PRODUTO == cPai .And. SG2->G2_CODIGO == cRoteiro
			// VERIFICAR o G2_ATIVADO
			aadd(aRetuR,{ SG2->G2_RECURSO , ;
				alltrim(cvaltochar(SG2->G2_SETUP)), ;
				alltrim(cvaltochar(SG2->G2_TEMORI)), ;
				alltrim(cvaltochar(SG2->G2_OPERAC)), ;
				Alltrim(SG2->G2_DESCRI) })
			SG2->(DbSkip())
		EndDo
		ASORT(aRetuR, , , { | x,y | x[4] > y[4] } )  // PAra colocar em orde mdecrescente por operação.
	Endif
	restarea(aAreFc)
return(aRetuR)


Static Function LFGetOP(cComp)
	local aRetOP	:= {}
	local aPegAre	:= getarea()
	local cAliasTop := GetNextAlias()
	local nRegTMP 	:= 0
	Local lConta	:= .f.
	Local cstatu	:=''
	Local cQuery	:= ''
//3099066X44
	cQuery := "SELECT SC2.C2_FILIAL, SC2.C2_NUM, SC2.C2_ITEM, SC2.C2_SEQUEN, SC2.C2_ITEMGRD, SC2.C2_DATPRF, "
	cQuery += "SC2.C2_DATRF, SC2.C2_PRODUTO,"
	cQuery += "SC2.R_E_C_N_O_  SC2RECNO FROM "+RetSqlName("SC2")+" SC2 "
	cQuery += "WHERE "
	cQuery += "SC2.C2_FILIAL='"+xFilial("SC2")+"' AND SC2.D_E_L_E_T_=' ' AND "
	cQuery += "SC2.C2_PRODUTO = '"+alltrim(cComp)+"' AND "
	cQuery += "SC2.C2_DATRF = ' ' "
	cQuery += "AND SC2.C2_STATUS = 'N' "
	cQuery += "ORDER BY SC2.C2_FILIAL, SC2.C2_DATPRF"
	cQuery := ChangeQuery(cQuery)
	dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasTop,.T.,.T.)
	aEval(SC2->(dbStruct()), {|x| If(x[2] <> "C" .And. FieldPos(x[1]) > 0, TcSetField(cAliasTop,x[1],x[2],x[3],x[4]),Nil)})
	count to nRegTMP
	if nRegTmp>0
		dbSelectArea(cAliasTop)
		dBgOTOP()
		While !((cAliasTop)->(Eof()))
			SC2->(DbGoto((cAliasTop)->(SC2RECNO)))
			lConta := .f.
			cstatu:=''
			if A650DefLeg(1)
				cstatu:="Prevista"
				lConta := .t.
			else
				if A650DefLeg(2)
					cstatu:="Em aberto"
					lConta := .t.
				else
					if A650DefLeg(3)
						cstatu:="Iniciada"
						lConta := .t.
					else
						if A650DefLeg(4)
							cstatu:="Ociosa"
							lConta := .t.
						endif
					endif
				endif
			endif
			if lConta
				MsProcTxt(PadR('Adicionando ' + cComp+ ' a OP '+ cstatu,50) )
				aadd(aRetOP,alltrim((cAliasTop)->(C2_NUM+C2_ITEM+C2_SEQUEN+C2_ITEMGRD)) + "->" + cstatu )
			endif
			(cAliasTop)->(DbSkip())
		enddo
	endif
	(cAliasTop)->(dbCloseArea())
	restarea(aPegAre)
Return(aRetOP)

//		SG1 Estruturas dos Produtos
//		SG2 Operações
//		SG3 Grupos de Seletividade
//		SG4 Composição Seletiva do Produto
//		SG5 Revisões Estrutura
//		SG6 Grupo de Recursos
//		SG7 Restrições Secundárias
//		SG8 Sequência Preferida
//		SG9 Grupos de Setup
//		SGA Grupo Opcionais
//		SGB Calendário APS
//		SGC Tempo por Recurso x Operação
//		SGD Matriz de Setup
//		SGE Atributos do Produto
//		SGF Amarr Operação x Componente
//		SGG Pré-Estrutura
//		SGH Aglutinação de Títulos
//		SH1 Recursos
//		SH2 Recursos Altn/Secundários
//		SH3 Recursos e Ferram por Operação
//		SH4 Ferramentas
//		SH6 Movimentação da Produção
//		SH7 Calendário
//		SH8 Operações Alocadas
//		SH9 Bloqueios e Exceções
//		SHB Centro de Trabalho
//		SHC Plano Mestre de Produção
//		SHD Oper Alocadas Sacramentadas
//		SHE Ferramentas Sacramentadas
//		SHG Logs do MRP
//		SHH Carga Acumulada
//		SHI Vigência de Calendários

/*


	oFile := FWFileReader():New('\BankTemplates\userjira\JIRAUSER.TXT',.F.)
	if (oFile:Open())
		while (oFile:hasLine())
			cTmpDEPARA:=oFile:GetLine()
			cDePara+=cTmpDEPARA + CRLF
			aadd(aJiraDePa,StrTokArr2(cTmpDEPARA,";", .T.))
		end
	endif
	oFile:Close()
	cDeParX:=cDePara
	
	
	
	if !(cDePara == cDeParX)
		oWriter := FWFileWriter():New( '\BankTemplates\userjira\JIRAUSER.TXT', .T.)
		If oWriter:Exists()
			oWriter:Erase()
		EndIf
		If !oWriter:Create()
			MsgAlert('Erro ao criar o arquivo, problema de escrita', "Alteração no JIRAUSER.EXE De-Para")   
			Return
		Endif
		If !oWriter:Write(cDePara)
			MsgAlert('Erro ao criar o arquivo, problema de escrita', "Alteração no JIRAUSER.EXE De-Para")   
			Return
		Endif
		oWriter:Close()
	endif
*/
