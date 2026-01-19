#Include "protheus.ch"
#Include "rwmake.ch"
#Include "barra.ch"
#Include "colors.ch"
#Include "TOPCONN.ch"

#xTranslate bSetGet(<uVar>) =>  {|u| If(PCount() == 0, <uVar>, <uVar> := u)}

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณM310ITENS     บAutor  ณTotvs SC       บ Data ณ  08/08/07   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Tela para selecionar os pedidos para a transferencia.      บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function M310ITENS
***********************
Local aArea		:= getArea()
Local aAreaSB2	:= SB2->(getArea())
Local nSuperior := 05
Local nEsquerda := 05
Local nInferior := 200
Local nDireita  := 485
Local aItens    := paramIxb[2]
Local i         := 0
Local nScan     := 0
Local aAreaD2   := SD2->(GetArea())

If FunName()<>"VEDTRAFL" .and. FunName()<>"VEDTRAF2"

	If paramIxb[1] == "MATA410"
		Private oDlg      
		Private cEstDest	:= AllTrim(SA1->A1_EST)
		Private oGetProd			
		Private aHeader 	:= {}
		Private aAlter 	:= {}
		Private aCols   	:= {}
		Private cTes		:= aItens[1][8][2] //Tes Informada no parametro
		Private cLocal		:= aItens[1][3][2] //Local Informado no parametro
		Private cProd		:= aItens[1][2][2] //Produto Informado no primeiro item
		Private nQtdven	:= aItens[1][4][2] //Quantidade Informada no primeiro item
		Private aRet		:= {}
		Private cLocalPad	:=aItens[1][3][2]
	///	oDlg := msDialog():New(0,0,450,950/*460*/,"Produtos para Transferencia",,,.F.,,,,,oMainWnd,.T.,,,.F.)
		DEFINE MsDialog oDlg From 0,0 To 450,950 Title "Produtos para Transferencia" Pixel Style DS_MODALFRAME
		StrutDados()
		oGetProd 	:= MsNewGetDados():New(nSuperior,nEsquerda,nInferior,nDireita  - 20,GD_INSERT+GD_UPDATE+GD_DELETE,"U_M310QVLD(.F.)","U_M310QVLD(.T.)",,aAlter,,,,,, oDlg,aHeader,aCols)
		oBotao1 := TButton():New(205,200,"&Ok",oDlg,{|| MsgRun("Incluindo Produtos...",,{|| aRet := fProcProd(),CLR_HRED})},30,10,,,,.T.)
		Activate msDialog oDlg Centered 
		RestARea(aArea)
		RestArea(aAreaSB2)
	
	Elseif(ParamIXB[1] $ "MATA140/MATA103")     /// Ajuste itens das notas (D2_ITEM=D1_ITEM) 
	
	
		i := 0
		SD2->(DbSetOrder(3))
		SD2->(DBSeek(SF2->F2_FILIAL+SF2->F2_DOC+SF2->F2_SERIE+SF2->F2_CLIENTE+SF2->F2_LOJA))
		While SD2->(!Eof()) .And. SF2->F2_FILIAL+SF2->F2_DOC+SF2->F2_SERIE+SF2->F2_CLIENTE+SF2->F2_LOJA == SD2->(D2_FILIAL+D2_DOC+D2_SERIE+D2_CLIENTE+D2_LOJA)
			
			i++
			ConOut(aItens[i])
			nScan := aScan(aItens[i],{|x| x[1] == "D1_ITEM"})
			If nScan > 0
				ConOut(aItens[i,nScan,1])
				aItens[i,nScan,2] := Padl(AllTrim(SD2->D2_ITEM),TamSX3("D1_ITEM")[1],"0")
			EndIf
			
			SD2->(DbSkip())
		EndDo
		
		Return aItens
	
	Else
		Return //retornando em branco para a rotina MATA310 verificar que nao eh uma array e considerar a array de itens inicial.
	End
	
	RestArea(aAreaD2)
Else
   aRet:=aItens
Endif

Return aRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออ	ออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณM310ITENS บAutor  ณTotvs SC           บ Data ณ  08/08/07   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Ajusta as colunas da getdados (aHeader).                   บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static function StrutDados()
****************************
Local cPerg:="VDM310ITEM"
Local cQuery:=""

aHeader := {}
aCols   := {}
aAlter := {}

Aadd(aHeader,{"Codigo" 		,"TRANSF_COD"			,X3PICTURE("B1_COD")		, TAMSX3("B1_COD")[1]	,TAMSX3("B1_COD")[2]	,"U_M310Custo()"	,"","C","SB1","","","","","",""})
Aadd(aHeader,{"Descri็ใo" 	,"TRANSF_DESC"			,X3PICTURE("B1_DESC")		, TAMSX3("B1_DESC")[1]	,TAMSX3("B1_DESC")[2]	,""					,"","C","SB1","","","","","",""})
Aadd(aHeader,{"U.M." 		,"TRANSF_UM"			,X3PICTURE("B1_UM")			, TAMSX3("B1_UM")[1]	,TAMSX3("B1_UM")[2]		,""					,"","C","SB1","","","","","",""})
Aadd(aHeader,{"Local" 		,"TRANSF_LOCAL"			,X3PICTURE("C6_LOCAL") 		, TAMSX3("C6_LOCAL")[1] ,TAMSX3("C6_LOCAL")[2]	,""					,"","C","","","",""})
Aadd(aHeader,{"Saldo" 		,"TRANSF_SAL"			,X3PICTURE("B2_QATU")		, TAMSX3("B2_QATU")[1]	,TAMSX3("B2_QATU")[2]	,""					,"","N","","","","","","",""})
Aadd(aHeader,{"Quant" 		,"TRANSF_QTDVEN"		,X3PICTURE("C6_QTDVEN")		, TAMSX3("C6_QTDVEN")[1],TAMSX3("C6_QTDVEN")[2]	,"U_M310Quant()"	,"","N","","","",""})
Aadd(aHeader,{"Custo" 		,"TRANSF_Custo"			,X3PICTURE("C6_PRCVEN")		, TAMSX3("C6_PRCVEN")[1],TAMSX3("C6_PRCVEN")[2]	,""					,"","N","","","",""})

aadd(aAlter,"TRANSF_COD")
aadd(aAlter,"TRANSF_LOCAL")
aadd(aAlter,"TRANSF_QTDVEN")
aadd(aAlter,"TRANSF_Custo")

aDesUM := BusDesUM(cProd)

Aadd(aCols,{cProd , aDesUM[1], aDesUM[2], cLocal , getSaldo(cProd,cLocal), nQtdven , getCusto(cProd,cLocal,"C") ,.f.})
	//aCols[1,Len(aHeader)+1]:= .T. >>> 1บ item vem deletado.
fAjustSX1(cPerg)

If Pergunte(cPerg,.T.)
    If mv_par01==1
		cQuery:=" SELECT B2_COD, B1_DESC, B1_UM, B2_LOCAL, (B2_QATU-B2_RESERVA) TR_QATU, B1_CUSTD FROM "+RetSqlTab("SB2")+","+RetSqlTab("SB1")
		cQuery+=" WHERE "+RetSqlFil("SB2")+" AND "+RetSqlFil("SB1")+" AND "
		cQuery+=" 	B2_COD=B1_COD AND (B2_QATU-B2_RESERVA)>0 AND "
		cQuery+=" 	B2_COD BETWEEN '"+mv_par02+"' AND '"+mv_par03+"' AND "
		cQuery+=	RetSqlDel("SB2")+" AND "+RetSqlDel("SB1") 	
		cQuery+="  AND B2_COD<>'"+aCols[1][1]+"'"	
        If mv_par04==1
			cQuery+="  AND B1_TIPO NOT IN ('MP','AP')"	
        Endif
		cQuery+="  AND B2_LOCAL='"+cLocal+"'"	
		
		If Select("TSB2") <> 0
			TSB2->(dbCloseArea())
		End
		
		DbUseArea(.T.,'TOPCONN',TCGenQry(,,cQuery),"TSB2",.T.,.F.)
		
	    While TSB2->(!Eof())
			Aadd(aCols,{TSB2->B2_COD , TSB2->B1_DESC, TSB2->B1_UM, TSB2->B2_LOCAL , TSB2->TR_QATU, TR_QATU , TSB2->B1_CUSTD ,.f.})
			TSB2->(DBSkip())
	    End
	Endif
Endif


Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณNOVO8     บAutor  ณMicrosiga           บ Data ณ  06/04/18   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function BusDesUM(cProd)
*******************************
Local aDesc := {}
SB1->(DBSetOrder(1))
If(SB1->(DbSeek(xFilial("SB1")+cProd)))
	Aadd(aDesc,AllTrim(SB1->B1_DESC))
	Aadd(aDesc,AllTrim(SB1->B1_UM))
EndIf

Return aDesc
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณM310ITENS บAutor  ณTotvs SC           บ Data ณ  08/08/07   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Inclui os novos itens.                                     บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fProcProd()
***************************
Local aLinha 	:= {}
Local aItens	:= {}
Local bRet		:= .T.
Local aSps		:= {}
Local i

If !U_M310QVLD(.T.)
   Return .F.
Endif

For i := 1 to len(oGetProd:aCols)
	If !oGetProd:aCols[i][8]
		If M310QVLTT(oGetProd:aCols[i][6])
			aLinha := {}
			aadd(aLinha,{"C6_ITEM"   	,StrZero(i,2),Nil})
			aadd(aLinha,{"C6_PRODUTO"	,oGetProd:aCols[i][1],Nil})
			aadd(aLinha,{"C6_LOCAL"  	,oGetProd:aCols[i][4],Nil})
			aadd(aLinha,{"C6_QTDVEN" 	,oGetProd:aCols[i][6],Nil})
			aadd(aLinha,{"C6_PRCVEN" 	,oGetProd:aCols[i][7],Nil})
			aadd(aLinha,{"C6_PRUNIT" 	,oGetProd:aCols[i][7],Nil})
			//aadd(aLinha,{"C6_VALOR"  	,oGetProd:aCols[i][5] * oGetProd:aCols[i][4],Nil})				
			aadd(aLinha,{"C6_TES"    	,cTes,Nil})
			aadd(aItens,aLinha)
		Else
			bRet := .F.
			Exit
		EndIf
	EndIf	
Next i 

If(bRet)
	oDlg:end()
EndIf

Return aItens    

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณM310ITENS บAutor  ณTotvs SC           บ Data ณ  08/08/07   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Pegando saldo atual do produto.                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static function getSaldo(cProd,cLocal)
**************************************
Local nSaldo := 0

SB2->(DBSETORDER(1))
If SB2->(DBSEEK(XFILIAL("SB2") + cProd + cLocal))
	nSaldo := SALDOSB2()
End

Return nSaldo

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณM310ITENS บAutor  ณTotvs SC           บ Data ณ  08/08/07   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Gatilho para mostrar o saldo do produto.                   บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function M310Saldo()
*************************
Local cProduto := oGetProd:aCols[oGetProd:NAT][1]
Local cLocal   := &(readvar())

oGetProd:aCols[oGetProd:NAT][5] := getSaldo(cProduto,cLocal)

Return .t.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณM310ITENS บAutor  ณTotvs SC           บ Data ณ  08/08/07   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Valida a quantidade.                                       บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function M310Quant()
*************************
Local nSaldo := oGetProd:aCols[oGetProd:NAT][5]
Local nQuant := &(readvar())

If nQuant > 0 .And. nQuant <= nSaldo  
	lRet := .T.
Else
	Aviso("Aten็ใo!" , "Quantidade informada zerada ou maior que o saldo disponivel.      " , {"Fechar"})
	lRet := .F.
End

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณM310ITENS บAutor  ณTotvs SC           บ Data ณ  08/08/07   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Valida a linha da get dados nao deixando passar sem inform บฑฑ
ฑฑบ          ณ ar a quantidade.                                           บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function M310QVLD(lTudoOK)
*******************************
Local i

If oGetProd:aCols[oGetProd:NAT][6] == 0 .OR. Empty(oGetProd:aCols[oGetProd:NAT][4]) .OR. oGetProd:aCols[oGetProd:NAT][7] <= 0
	Return .F.
End

If lTudoOK
    For i:=1 to len(oGetProd:aCols)
		If oGetProd:aCols[i][4]<>cLocalPad.and.!oGetProd:aCols[i][8]
		    Alert("Apenas itens do local "+cLocalPad+" podem ser digitados para essa nota fiscal")
			Return .F.
		Endif
    Next i
Else
	If oGetProd:aCols[oGetProd:NAT][4]<>cLocalPad.and.!oGetProd:aCols[oGetProd:NAT][8]
	    Alert("Apenas itens do local "+cLocalPad+" podem ser digitados para essa nota fiscal")
		Return .F.
	Endif
Endif

Return .T. 


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณM310ITENS บAutor  ณMicrosiga           บ Data ณ  08/17/18   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

//Valida se tem QTD informada para todos os itens 
Static Function M310QVLTT(nQuant)
*********************************
	If nQuant <= 0
		Aviso("Aten็ใo!" , "Favor informar quantidade para todos os itens!" , {"Fechar"})
		Return .F.
	EndIf
Return .T.
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณM310ITENS บAutor  ณTotvs SC           บ Data ณ  08/08/07   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Pegando o ICM.                                             บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function getCusto(cProd, cLocal, cTipo)
**********************************************
/*Local nAliq
Local cEstCli := cEstDest
Local nPerc	  := GetMV("MV_DESCTAB")
*/
Local aSaveArea	:= SaveArea1({"SB1", "SB2"})
Local nValor 		:= 0
Local cTipoRet	:= "" 
Local cTipoCusto := "S"

If AllTrim(cTipoCusto) != "M" .AND. AllTrim(cTipoCusto) != "S"
	cTipoCusto := "S"
EndIf

SB2->(DBSetOrder(1))
If SB2->(DBSeek(xFilial("SB2")+cProd+cLocal)) .AND. SB2->B2_CM1 > 0 .AND. AllTrim(cTipoCusto) == "M"
	nValor 		:= SB2->B2_CM1 
	cTipoRet  := "M"
Else
	SB1->(DBSETORDER(1))
	//nAliq	:= U_fGetPicm(cEstCli)
	//cCampo	:= "SB1->B1_PRV" + strzero(nAliq , 2)
	If SB1->(DBSEEK(XFILIAL("SB1") + cProd))
		nValor 		:=  SB1->B1_CUSTD  //(&(cCampo) * nPerc ) / 100
		cTipoRet		:= "S" 
	EndIf	
EndIf

RestArea1(aSaveArea)

Return IIF(AllTrim(cTipo)=="C",nValor,cTipoRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณM310ITENS บAutor  ณTotvs SC           บ Data ณ  08/08/07   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Valida a linha da get dados nao deixando passar sem inform บฑฑ
ฑฑบ          ณ ar a quantidade.                                           บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function M310Custo
***********************
Local cProd := &(readvar())
Local lRet:=.T.

SB1->(DBSetOrder(1))

If !Empty(cProd)
	If SB1->(DbSeek(xFilial("SB1")+cProd))
		oGetProd:aCols[oGetProd:NAT][2] := SB1->B1_DESC
		oGetProd:aCols[oGetProd:NAT][3] := SB1->B1_UM
		oGetProd:aCols[oGetProd:NAT][4] := SB1->B1_LOCPAD
		oGetProd:aCols[oGetProd:NAT][7] := getCusto(cProd, oGetProd:aCols[oGetProd:NAT][4], "C")
		oGetProd:aCols[oGetProd:NAT][5] := getSaldo(cProd,SB1->B1_LOCPAD)
		lRet:=.T.
	Else
		Alert("Produto nใo localizado. Verifique o c๓figo digitado!")	
		lRet:=.F.
	EndIf
Endif

Return lRet 


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณM310ITENS บAutor  ณMicrosiga           บ Data ณ  06/06/18   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Cria grupo de perguntas                                    บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fAjustSX1(cPerg)
********************************

aHelpPor:={} ;aadd(aHelpPor,"Lista produtos em estoque?")
U_XPutSx1(cPerg,"01","Preencher com Prod.em Estoque?","","","mv_ch0","N",01  ,0,1,"C","",""	  ,"","","mv_par01","Sim","","","","Nao","","","","","","","","","","","",aHelpPor,{""},{""})
aHelpPor:={} ;aadd(aHelpPor,"Informe o Produto Inicial")
U_XPutSx1(cPerg,"02","Produto Incial"			,"","","mv_ch1","C",15,0,1,"G","","SB1"	,"","","mv_par02","","","","","","","","","","","","","","","","",aHelpPor,{""},{""})
aHelpPor:={} ;aadd(aHelpPor,"Informe o Produto Final")
U_XPutSx1(cPerg,"03","Produto Final"			,"","","mv_ch2","C",15,0,1,"G","","SB1"	,"","","mv_par03","","","","","","","","","","","","","","","","",aHelpPor,{""},{""})

U_XPutSx1(cPerg,"04","Desconsidera MP/AP?","","","mv_ch0","N",01  ,0,1,"C","",""	  ,"","","mv_par01","Sim","","","","Nao","","","","","","","","","","","",aHelpPor,{""},{""})

Return
