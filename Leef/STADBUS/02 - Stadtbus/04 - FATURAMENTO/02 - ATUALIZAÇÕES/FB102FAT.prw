#include 'totvs.ch'
#Include 'Protheus.ch'

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa     ?FB102FAT ?     Autor ?Bruno Silva              ?Data ?08/02/16  ³±?
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Unidade     ?TRS              ³Contato ?bruno.fernando@totvs.com.br           ³±?
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ?Função para consulta de estoque entre filiais após função F4. 	 ³±?
±±?           ?Rotina chamada por P.E. (BVIEWSB2)                                ³±?
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso        ?Especifico para cliente Stadtbus.                                 ³±?
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Analista     ? Data  ?Manutencao Efetuada                                     ³±?
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±Vanessa (Leef)? 22/10/2019? Ajuste MsSeek (Linha 211) para reposicionar        ³±?
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/


/*/{Protheus.doc} FB102FAT
Função para consulta de estoque entre filiais após função F4. Chamada no P.E. (BVIEWSB2)
@type function
@author TOTVS RS - Bruno Silva
@since 08/02/2016
@version 1.0
@return ${return}, ${return_description}
@example
(examples)
@see (links_or_references)
/*/
User Function FB102FAT()

Local cProduto := SB1->B1_COD
Local aDados	:= {}
Local oListBox, oDlg, oBold 
Local nAtIni := 1
Local aCabec := {}
Local aCabec2 := {}
Local aTam  := {}
Local aTam2 := {}
Local cQry
Local cTotFam := ""
Private _cTitle := "Estoque por Família entre filiais"
Private aDados2  := {}
Private _oBrwEst 
Private cNomProd := ""
Private oDlg

	SB1->(dbSetOrder(1))
	SB2->(dbSetOrder(1))
	ZB0->(dbSetOrder(1))

	If SB1->(DbSeek(xFilial("SB1") + cProduto))  //pesquisa na tabela SB1 o produto.  // 22/10/19 - trocado MsSeek por DbSeek Leef
		If ZB0->(dbSeek(xFilial("ZB0") + SB1->B1_ZCODFAM ))

			// Busca produtos da familia
			cQry := " SELECT B1_COD " 
			cQry += " FROM " + RetSqlName("SB1") + " SB1 "
			cQry += " WHERE SB1.D_E_L_E_T_ = '' " 			
			cQry += " AND B1_ZCODFAM = '"+ ZB0->ZB0_CODIGO + "' "
			cQry += " AND B1_FILIAL = '"+ xFilial("SB1") + "' "
			
			MemoWrite("C:\temp\FB102FAT.txt",cQry )
			
			dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQry),"TRB",.T.,.T.)
		
			dbSelectArea("TRB")
			TRB->(dbGoTop())
    		_ArSB1:=GetArea("SB1")
			
			While TRB->(!Eof())			
				If SB1->(dbSeek(xFilial("SB1") + TRB->B1_COD ))	
				//		 TransForm(AllTrim(nB2_desc), x3Picture("B1_DESC"  )),;
					AADD(aDados,{TransForm(TRB->B1_COD, x3Picture("B1_COD")),;
					   	         TransForm(AllTrim(SB1->B1_DESC), x3Picture("B1_DESC"))})						 
				EndIf
				TRB->(dbSkip())
			EndDo
			TRB->(dbCloseArea())
         	RestArea(_ArSB1)
			
			//títulos e tamanhos das colunas
			//aCabec   := {"Armazem","Código","Qtd.Disponível","Sld.Atual","Qtd.Pedido de venda","Qtd.Empenhada","Qtd.Prevista Entrada","Qtd.Empenhada S.A.","Qtd,Reservada","Qt.Ter.Ns.Pd","Qt.Ns.Pd.Ter","Saldo Pod.3","Qtd.Emp.NF","Qtd.a Endere","Qtd.Emp.Prj","Empen.Previ"}
			//aTamanho := {55,55,55,55,55,55,55,55,55,55,55,55,55,55,55,55}
			aCabec   := {"Código","Descrição"}
			aTam := {45,100}		
						
			aCabec2   := {"Filial","Armazem","Código","Qtd.Disponível","Sld.Atual","Qtd.Pedido de venda","Qtd.Empenhada","Qtd.Prevista Entrada","Qtd.Empenhada S.A.","Qtd,Reservada","Qt.Ter.Ns.Pd","Qt.Ns.Pd.Ter","Saldo Pod.3","Qtd.Emp.NF","Qtd.a Endere","Qtd.Emp.Prj","Empen.Previ"}
			aTam2 := {55,55,55,55,55,55,55,55,55,55,55,55,55,55,55,55,55}
						
			//monta tela
			DEFINE FONT oBold NAME "Arial" SIZE 0, -12 BOLD
			DEFINE MSDIALOG oDlg FROM 000,000 TO 550,600 TITLE "Estoque por Família" Of oMainWnd PIXEL

			// Totalizador da familia
			cTotFam := Transform(U_GeraTot(ZB0->ZB0_CODIGO,,"Fam", .F.),  "@E 999,999,999.99")
			
			//informa familia do produto e totalizador 
			@ 003,010 SAY Alltrim(ZB0->ZB0_CODIGO)+ " - "+ Alltrim(ZB0->ZB0_DESCRI) +" - Qtd. Total: " + Alltrim(cTotFam) Of oDlg PIXEL SIZE 245,009 FONT oBold						
						
			//monta o browse com os dados do array criado(aDados)
			oListBox := TWBrowse():New( 15,2,297,69,,aCabec,aTam,oDlg,,,,{|| MontGrid(aDados[oListBox:nAT,1]) , oSay1:Refresh()   }/*bChange*/,,,,,,,,,,.T.)  //"Local"###"Qtd.Disponivel"###"Sld.Atual"###"Qtd.Pedido de Vendas"###"Qtd. Empenhada"###"Qtd. Prevista Entrada"###"Qtd.Empenhada S.A."###"Qtd. Reservada"
			oListBox:SetArray(aDados)
			oListBox:bLine := { || aDados[oListBox:nAt]}
			oListBox:nAt   := 1						
			
			// _oBrwEst
			@ 085,010 SAY oSay1 PROMPT cNomProd Of oDlg PIXEL SIZE 245,009 FONT oBold								
			_oBrwEst := TWBrowse():New( 95,2,297,140,,aCabec2,aTam2,oDlg,,,,,,,,,,,,,,.T.) 
			_oBrwEst:SetArray(aDados2)
			_oBrwEst:bLine := {|| { aDados2[_oBrwEst:nAt]} }								   								   
			_oBrwEst:nAt   := 1				
			
			//botão para retornar a tela
			@ 250,244  BUTTON "Voltar" SIZE 045,010  FONT oDlg:oFont ACTION (oDlg:End())  OF oDlg PIXEL  //"Voltar"
			
			ACTIVATE MSDIALOG oDlg CENTERED
		Else
			MsgAlert("Código da família não informada para o produto "+ Alltrim(cProduto)+"." ,_cTitle )	
		EndIf	
	EndIf	
	
Return(.T.)

// -- Função que retorno o saldo disponível para todos os produtos da familia de todas as filiais 
User Function GeraTot(cCodFam, cCodPro, cTot, lFilial)
	Local cQry
	Local nTotFam := 0	
	Local _aArea := GetArea()
	
	//query para filtrar os dados do produto posicionado				
	cQry := "SELECT * "
	cQry += " FROM "+RetSqlName("SB2")+" SB2 	INNER JOIN "+RetSqlName("SB1") +" SB1" 
	cQry += "	ON B2_COD = B1_COD AND B1_ZCODFAM = '"+ cCodFam +"' WHERE "
	If lFilial
		cQry += "B2_FILIAL = '"+xFilial("SB2")+"' AND "
	EndIf	
	If cTot == "Prod"
		cQry += "B2_COD = '"+cCodPro+"' AND "	
	EndiF	
	cQry += "B2_STATUS <> '2' AND "
	cQry += "SB2.D_E_L_E_T_ <> '*' AND "
	cQry += "SB1.D_E_L_E_T_ <> '*' " 
	cQry += "ORDER BY B2_COD, B2_LOCAL " //order by armazem e código do prod
	
	MemoWrite("C:\temp\TotFamilia.txt",cQry )		
	dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQry),"TRBTOT",.T.,.T.)
	
	dbSelectArea("TRBTOT")
	TRBTOT->(dbGoTop())
	While TRBTOT->(!Eof())
		nSaldoSB2   := SaldoSB2(,,,,,"TRBTOT")
		nTotFam += nSaldoSB2
		TRBTOT->(dbSkip())
	EndDo
	TRBTOT->(dbCloseArea())	
	
	RestArea(_aArea)

Return nTotFam

Static Function MontGrid(cProduto)

	Local cB2_Filial := ""
	Local cB2_Local  := ""
	Local nB2_cod := ""
	Local nSaldoSB2 := 0
	Local nB2_QATU    := 0 
	Local nB2_QPEDVEN := 0 
	Local nB2_QEMP	:= 0 
	Local nB2_SALPEDI	:= 0 
	Local nB2_QEMPSA	:= 0 
	Local nB2_RESERVA := 0 
	Local nB2_QTNP	:= 0 
	Local nB2_QNPT	:= 0 
	Local nB2_QTER	:= 0 
	Local nB2_QEMPN	:= 0 
	Local nB2_QACLASS	:= 0 
	Local nB2_QPRJ	:= 0 
	Local nB2_QPRE	:= 0 
	Local cQry
	Local lQry := .F.
	Local cTotProd
	
	cTotProd := Transform(U_GeraTot(ZB0->ZB0_CODIGO,cProduto,"Prod", .F.),  "@E 999,999,999.99")	
	cNomProd := Alltrim(cProduto) + " " + Alltrim(Posicione("SB1",1,xFilial("SB1") + cProduto, "B1_DESC")) +" - Qtd. Total: "+ Alltrim(cTotProd)
	
	aDados2  := {}	

	//query para filtrar os dados do produto posicionado				
	cQry := "SELECT * "
	cQry += " FROM "+RetSqlName("SB2")+" SB2 	INNER JOIN "+RetSqlName("SB1") +" SB1" 
	cQry += "	ON B2_COD = B1_COD WHERE "
	//cQry += "B2_FILIAL='"+xFilial("SB2")+"' AND "
	cQry += "B2_COD='"+cProduto+"' AND "		
	cQry += "B2_STATUS <> '2' AND "
	cQry += "SB2.D_E_L_E_T_ <> '*' AND "
	cQry += "SB1.D_E_L_E_T_ <> '*' " 
	cQry += "ORDER BY B2_COD, B2_LOCAL " //order by armazem e código do prod
	
	MemoWrite("C:\temp\MontGrid.txt",cQry )
		
	dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQry),"TRB1",.T.,.T.)
	
	dbSelectArea("TRB1")
	TRB1->(dbGoTop())
	While TRB1->(!Eof())
		lQry := .T.
		nSaldoSB2   := SaldoSB2(,,,,,"TRB1")
        SM0->(DbSetOrder(1))  		
        SM0->(DbgoTOP())  		
		do while SM0->(!eof())
            if (SM0->M0_CODFIL=TRB1->B2_FILIAL) .AND.(SM0->M0_CODIGO = cEmpAnt) 		
			    cB2_Filial  := TRB1->B2_FILIAL + " - " + SM0->M0_FILIAL
			endif
			SM0->(DbSkip())
		enddo 	
		cB2_Local   := TRB1->B2_LOCAL
		nB2_Cod		:= TRB1->B1_COD		
		nB2_QATU    := TRB1->B2_QATU
		nB2_QPEDVEN := TRB1->B2_QPEDVEN
		nB2_QEMP	:= TRB1->B2_QEMP
		nB2_SALPEDI	:= TRB1->B2_SALPEDI
		nB2_QEMPSA	:= TRB1->B2_QEMPSA
		nB2_RESERVA := TRB1->B2_RESERVA
		nB2_QTNP	:= TRB1->B2_QTNP
		nB2_QNPT	:= TRB1->B2_QNPT
		nB2_QTER	:= TRB1->B2_QTER
		nB2_QEMPN	:= TRB1->B2_QEMPN
		nB2_QACLASS	:= TRB1->B2_QACLASS
		nB2_QPRJ	:= TRB1->B2_QEMPPRJ
		nB2_QPRE	:= TRB1->B2_QEMPPRE					
			//		 TransForm(AllTrim(nB2_desc), x3Picture("B1_DESC"  )),;
		AADD(aDados2,{TransForm(cB2_Filial, "@!" ),;
					 TransForm(cB2_Local, x3Picture("B2_LOCAL")),;
					 TransForm(AllTrim(nB2_cod), x3Picture("B1_COD"  )),;				
					 TransForm(nSaldoSB2, x3Picture("B2_QATU")),;
					 TransForm(nB2_QATU,  x3Picture("B2_QATU"  )),;
				 	 TransForm(nB2_QPEDVEN,x3Picture("B2_QPEDVEN")),;
					 TransForm(nB2_QEMP,x3Picture("B2_QEMP")),;
					 TransForm(nB2_SALPEDI,x3Picture("B2_SALPEDI")),;
					 TransForm(nB2_QEMPSA,x3Picture("B2_QEMPSA")),;
					 TransForm(nB2_RESERVA,x3Picture("B2_RESERVA")),;
					 TransForm(nB2_QTNP,x3Picture("B2_QTNP")),;
					 TransForm(nB2_QNPT,x3Picture("B2_QNPT")),;
					 TransForm(nB2_QTER,x3Picture("B2_QTER")),;
					 TransForm(nB2_QEMPN,x3Picture("B2_QEMPN")),;
					 TransForm(nB2_QACLASS,x3Picture("B2_QACLASS")),;
					 TransForm(nB2_QPRJ,x3Picture("B2_QEMPPRJ")),;
					 TransForm(nB2_QPRE,x3Picture("B2_QEMPPRE"))})

		TRB1->(dbSkip())
	EndDo
	TRB1->(dbCloseArea())			
	
	If ! lQry
		AAdd(aDados2, {"","","","","","","","","","","","","","","","",""})
	EndIf
	
	_oBrwEst:SetArray(aDados2)
	_oBrwEst:bLine := { || aDados2[_oBrwEst:nAt]}
	
	/*_oBrwEst:bLine := {|| {       aDados2[_oBrwEst:nAt,01],;
								 aDados2[_oBrwEst:nAt,02],;
								 aDados2[_oBrwEst:nAt,03],;
								 aDados2[_oBrwEst:nAt,04],;
								 aDados2[_oBrwEst:nAt,05],;
								 aDados2[_oBrwEst:nAt,06],;
								 aDados2[_oBrwEst:nAt,07],;
								 aDados2[_oBrwEst:nAt,08],;
								 aDados2[_oBrwEst:nAt,09],;
								 aDados2[_oBrwEst:nAt,10],;
								 aDados2[_oBrwEst:nAt,11],;
								 aDados2[_oBrwEst:nAt,12],;
								 aDados2[_oBrwEst:nAt,13],;
								 aDados2[_oBrwEst:nAt,14],;
								 aDados2[_oBrwEst:nAt,15],;
								 aDados2[_oBrwEst:nAt,16],;
								 aDados2[_oBrwEst:nAt,17]}}*/

	_oBrwEst:DrawSelect()
				
	// _oBrwEst:SetFocus()
	 //_oBrwEst:GoBottom()
	 _oBrwEst:Refresh()
	_oBrwEst:GoTop()		
	
Return



