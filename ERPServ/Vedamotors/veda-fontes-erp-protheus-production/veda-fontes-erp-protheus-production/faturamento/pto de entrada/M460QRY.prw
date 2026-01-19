#include "protheus.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³M460QRY   ºAutor  ³Fabricio Cargnin    º Data ³  08/23/16   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Complemento da query no faturamento                         º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/


User Function M460QRY()
***********************
Local cQryComp:=Paramixb[1]
Local aSaveSC5:=SC5->(GetArea())

Conout("Chamada M460QRY geração NF "+FunName()+"  "+Time())

cQryComp+= "AND C9_VDLIBES = 'S' "   /// TOPCONN

If ValType(mv_par05)=="C".and.ValType(mv_par06)=="C".and.ValType(mv_par07)=="C".and.ValType(mv_par08)=="C"  /// REVISAR MÉTODO : Na segunda chamada durante o faturamento (geração da NF não chamar PE) ---
	MsgRun("Aguarde, verificando pendencias de faturamento...",,{||U_fLisPend()} )
Endif

RestArea(aSaveSC5)

Conout("Final Chamada M460QRY geração NF "+FunName()+"  "+Time())

Return(cQryComp)



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³M460QRY   ºAutor  ³Fabricio Cargnin    º Data ³  08/25/16   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Verifica se existem pedidos do cliente não selecionados     º±±
±±º          ³em aberto alertando o usuário                               º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

User Function fLisPend(cCliente)
**********************************
Local cQryPend:=""
Local cMensagem:="Existem pedidos ou itens pendentes para os pedidos dos clientes selecionados. Verifique se não são complementos: "
Local cQuebra:=chr(10)+chr(13)
Local lOK	:=.T.
//// Verifica se o cliente possui pedidos pendentes e avisa usuário

SC5->(DBSetOrder(1))

If Funname()=="VED172" .or. ( mv_par07==mv_par08 .or. ( mv_par05==mv_par06 .and. SC5->(DBSeek(xFilial("SC5")+mv_par05))) )
	
	cQryPend:=" SELECT DISTINCT C5_NUM , C5_CLIENTE, C5_EMISSAO, C5_MENPED,A1_NOME FROM "+RetSqlTab("SC5")
	cQryPend+=" 	INNER JOIN "+RetSqlTab("SC6")+" ON C6_FILIAL=C5_FILIAL AND C6_NUM=C5_NUM AND "+RetSqlDel("SC6")
	cQryPend+=" 	INNER JOIN "+RetSqlTab("SA1")+" ON A1_FILIAL='"+xFilial("SA1")+"' AND A1_COD=C5_CLIENTE AND A1_LOJA=C5_LOJACLI AND "+RetSqlDel("SA1")
	cQryPend+=" 	LEFT JOIN "+RetSqlTab("SC9")+" ON C9_FILIAL=C5_FILIAL AND C9_PEDIDO=C5_NUM AND C9_ITEM=C6_ITEM AND "+RetSqlDel("SC9")
	cQryPend+=" WHERE "+RetSqlFil("SC5")+" AND
    If Funname()<>"VED172"
		If mv_par07==mv_par08   //// Apenas um cliente parametrizado
			cQryPend+=" 	C5_CLIENTE = '"+mv_par07+"' AND "
		Else
			cQryPend+=" 	C5_CLIENTE = '"+SC5->C5_CLIENTE+"' AND C5_NUM<>'"+mv_par05+"' AND "
		Endif
	Else
		cQryPend+=" 	C5_CLIENTE = '"+cCliente+"' AND "
	Endif
	cQryPend+="				C6_QTDENT<C6_QTDVEN AND "
	cQryPend+="				C6_BLQ<>'R' AND 
	cQryPend+="					( "
	cQryPend+="				    (ISNULL(C9_VDLIBES,' ') = ' ' ) OR  "    //// 	Pedido não liberado (não existe SC9)

    If Funname()=="VED172"
  		cQryPend+="				    (C9_BLEST=' ' AND C9_VDLIBES='S' AND C9_NFISCAL=' ' )  OR "	/// Outros pedidos aptos a faturar e não selecionados				
	Endif

	cQryPend+="					(C9_BLEST=' ' AND C9_VDLIBES='N')  OR "  /// 	Pedido liberado mas não separado
	cQryPend+="					(C9_BLEST<>' ' AND C9_NFISCAL=' ' AND C9_VDLIBES NOT IN ('Z','X')) " /// Pedido liberado mas bloqueado no estoque e não é importado
	cQryPend+="				)
	cQryPend+="     AND "+RetSqlDel("SC5")
	cQryPend+="   ORDER BY C5_CLIENTE, C5_NUM "
   
	
	If Select("T460") <> 0
		T460->(dbCloseArea())
	End
	
	DbUseArea(.T.,'TOPCONN',TCGenQry(,,cQryPend),"T460",.T.,.F.)

	TCSetField("T460","C5_EMISSAO","D",08,0)
	
	If T460->(!Eof())
		lOK:=fMostraPed()
	Endif
	
Endif

Return lOK



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³VED137    ºAutor  ³Fabricio Cargnin    º Data ³  07/14/16   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Apresenta tela com os demais pedidos em aberto para o       º±±
±±º          ³cliente que está sendo faturado                             º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static function fMostraPed()
***************************
Local nUsado	:= 0
Local cProdIn   :=""
Local aHeader	:={}
Local aCols		:={}
Local oFont08 := TFont():New("Arial",08,08,,.F.,,,,.F.,.F.)
Local lOK		:=.T.
Local oDlg

While T460->(!Eof())
    If FunName()=="VED172"
	    If Ascan(aVDSC5PV,T460->C5_NUM)==0
	    	aadd(aCols,{T460->C5_NUM, T460->C5_CLIENTE, T460->C5_EMISSAO,  T460->C5_MENPED,T460->A1_NOME,.F.})
	    Endif
	Else
    	aadd(aCols,{T460->C5_NUM, T460->C5_CLIENTE, T460->C5_EMISSAO,  T460->C5_MENPED,T460->A1_NOME,.F.})
    Endif
	T460->(DBSkip())
End

If len(aCols)>0
    Alert("Foram localizados pedidos em aberto para o cliente parametrizado, verifique se os pedidos a seguir não são complementos de faturamento!")

    lOK		:=.F.
	
	SX3->(DBSetOrder(2))
	
	SX3->(DbSeek("C5_NUM"))
	Aadd(aHeader,{Trim("Pedido") , "PEDIDO" , SX3->X3_PICTURE , SX3->X3_TAMANHO , SX3->X3_DECIMAL,"","",SX3->X3_TIPO,"SC5",""})
	
	SX3->(DbSeek("C5_CLIENTE"))
	Aadd(aHeader,{Trim("Pedido") , "PEDIDO" , SX3->X3_PICTURE , SX3->X3_TAMANHO , SX3->X3_DECIMAL,"","",SX3->X3_TIPO,"SC5",""})
	
	SX3->(DbSeek("C5_EMISSAO"))
	Aadd(aHeader,{Trim("Emissao") , "EMISSAO" , SX3->X3_PICTURE , SX3->X3_TAMANHO , SX3->X3_DECIMAL,"","",SX3->X3_TIPO,"SC5",""})
	
	SX3->(DbSeek("C5_MENPED"))
	////aAdd(aHeader,{Trim(X3Titulo())    ,SX3->X3_Campo, SX3->X3_Picture, SX3->X3_Tamanho,   SX3->X3_Decimal, SX3->X3_Valid,SX3->X3_Usado,SX3->X3_Tipo,SX3->X3_F3,SX3->X3_Context,SX3->X3_CBOX})
	Aadd(aHeader,{Trim("Observacao") , "OBS" , SX3->X3_PICTURE , SX3->X3_TAMANHO , SX3->X3_DECIMAL,"","",SX3->X3_TIPO,"SC5",""})

	SX3->(DbSeek("A1_NOME"))
	Aadd(aHeader,{Trim("Cliente") , "CLIENTE" , SX3->X3_PICTURE , SX3->X3_TAMANHO , SX3->X3_DECIMAL,"","",SX3->X3_TIPO,"SA1",""})
	
	oMainWnd:ReadClientCoords()
	oDlg := MsDialog():New(oMainWnd:nTop+100,oMainWnd:nLeft+50,oMainWnd:nBottom-100,oMainWnd:nRight-50,OemToAnsi("Pedidos Pendentes Clientes"),,,.F.,,,,,oMainWnd,.T.,,,.F.)
	
	oPnl := TPanel():New(nil,nil,,oDlg,,.T.,.F.,,,1,1,,)   //// Painel total
	oPnl:Align := CONTROL_ALIGN_ALLCLIENT
	
	oPnlTop := TPanel():New(nil,nil,,oPnl,,.T.,.F.,,,1,1,,) //// Painel Topo
	oPnlTop:Align := CONTROL_ALIGN_ALLCLIENT
	
	oPnlBot := TPanel():New(nil,nil,,oPnl,,.T.,.F.,,,30,30,,) /// Painel inferior
	oPnlBot:Align := CONTROL_ALIGN_BOTTOM
	
	@ 001,001 To (oPnlTop:nClientHeight/2)-015 ,(oPnlTop:nClientWidth/2)-001  Label oemtoansi("Pedidos") Of oPnlTop Pixel
	
	MBPro := MsNewGetDados():New(010, 010, (oPnlTop:nClientHeight/2)-020, (oPnlTop:nClientWidth/2)-005,  ,"AllwaysTrue","AllwaysTrue" , , , , , , , , oPnlTop  ,aHeader,aCols)
	
	If Funname()<>"VED172"
		oBotaoOK	:= TButton():New(005,005,"&OK",oPnlBot,{|| oDlg:End()},30,10,,oFont08,,.T.)
	Else
		oBotaoOK	:= TButton():New(005,005,"&Faturar",oPnlBot,{|| lOK:=.T.,oDlg:End()},50,10,,oFont08,,.T.)
		oBotaoCanc	:= TButton():New(005,060,"&Ignorar Pedidos do Cliente",oPnlBot,{|| lOK:=.F.,oDlg:End()},130,10,,oFont08,,.T.)
	Endif
	
	Activate Dialog oDlg Centered
Endif

Return lOK
