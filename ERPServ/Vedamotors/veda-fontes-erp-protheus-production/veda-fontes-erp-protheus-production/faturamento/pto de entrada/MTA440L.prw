#INCLUDE "rwmake.ch"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ MTA440L  º Autor ³ Fabricio Cargnin   º Data ³  17/10/16   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ PE para causar sempre o bloqueio de estoque. A liberação   º±±
±±º          ³   de estoque será realizada pela geração de volumes        º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
IMPORTANTE = Este ponto de entrada retorna a quantidade a DESCONSIDERAR do saldo, ou seja, 
a quantidade retornada será SUBTRAÍDA do saldo apurado pelo sistema

/*/

User Function MTA440L()
***********************
Local lAvalEst	:=SuperGetMV("VD_AVALEST",.F.,.T.)  /// Define se avalia o estoque no momento da liberação do pedido de vendas
Local nRetorno	:=0
Local nSaldoSep	:=0
Local aSave		:=SaveArea1( {"SA1","SC5","SB2"} )
Local cMercBlq	:=SuperGetMV("VD_MERCBLQ",.F.,"/3101300004/")

Local lRespMes	:=SuperGetMV("VD_VERMESD",.F.,.T.)  /// Define se na liberação de estoque considera apenas pedidos com entrega para o mês corrente
Local nDiasLib	:=SuperGetMV("VD_LIBDIAS",.F.,2)    /// Define quantos dias antes da entrega o pedido terá seu estoque avaliado
Local nDiasEnt	:=SC5->C5_ENTREG-DDATABASE

Local lLibProdImp:=SuperGetMV("VD_LPRODI,",.F.,.T.)
Local lConsAClass:=SuperGetMV("VD_LCONACL,",.F.,.T.)   /// Soma saldo a classificar na composição do saldo 


If Empty(SC5->C5_ENTLIB)
	
	If   (nDiasEnt<=nDiasLib .and. ( !lRespMes .or. (Month(SC5->C5_ENTREG)==Month(DDATABASE).and. Year(SC5->C5_ENTREG)== Year(DDATABASE)))) .or. ;
		FUNNAME()$"//VED170//VED170A//VD170JOB//" 	   /// Função VED170 (Manual pelo PCP), VED170A (Manual pelo Menu) ou VD170JOB (Via Job/Agendamento) sobrepõe a regra de datas
		
		SF4->(DBSetOrder(1))
		SF4->(DBSeek(xFilial("SF4")+SC6->C6_TES))
		
		If lAvalEst
			If (SC5->C5_TIPO=="N" .and. SF4->F4_ESTOQUE=="S")
				Z06->(DBSetOrder(1))
				//	13/03/18		If FUNNAME()=="MATA521A".or.u_AvSepPed(SC5->C5_NUM, SC6->C6_PRODUTO)    //// Verifica se para este produto o material já está separado, caso sim, ignora todas as regras
				If FUNNAME()=="MATA521A".or.Z06->(DBSeek(xFilial("Z06")+SC5->C5_NUM+SC6->C6_PRODUTO))
					If u_AvSepPed(SC5->C5_NUM, SC6->C6_PRODUTO)    //// Verifica se para este produto o material já está separado, caso sim, ignora todas as regras
						nRetorno:=0
					Endif
				Else
					nSaldoSep	:=	U_AvlSldSep(SC5->C5_NUM, SC6->C6_PRODUTO)  	/// VedXFun  --> Saldo separado do item e que está em pedidos com estoque bloqueado pelo processo de alteração de pedidos
					nSaldoSep	+=	U_AvlSldRes(SC5->C5_NUM, SC6->C6_PRODUTO)	/// VedXFun --> Pedidos não liberados no estoque mas com saldo reservado pela rotina de VED170 (Reservar)
					
					// 	13/03/18			nSaldoSep	+=	U_fAvSLOP(SC5->C5_NUM, SC6->C6_PRODUTO)	/// VedXFun --> Quantidade em estoque produzida especificamente para um outro pedido de vendas
					
					If !IsInCallStack("fVDLibera2")  /// Liberação parcial valida saldos dos produtos importados
						nRetorno	:=	U_AvlSldPCP()
					Endif
					
					If nRetorno<0
						Reclock("SC6",.F.)
						SC6->C6_VDLIBES:="Z"
						SC6->(MSUnlock())
						SB2->(DBSetOrder(1))
						If  lLibProdImp
							If SB2->(DBSeek(xFilial("SB2")+SC6->(C6_PRODUTO+C6_LOCAL)))
								If (SB2->B2_QATU-SB2->B2_RESERVA) > 0 /// Itens importados com saldo (Independente do Saldo) devem passar pela análise do PCP
									nRetorno:=nSaldoSep
								Endif
							Endif
						Else
							nRetorno:=nSaldoSep
						Endif
						
					Else
						nRetorno:=nSaldoSep
					Endif
				Endif
			Endif
		Else
			nRetorno := 99999999.99 // SB2->B2_QATU
		Endif
		
		If !(FUNNAME()$"//MATA455//VEDX121//VED170//MATA521A//")  /// Na chamada da rotina de liberação automática não realiza esta validação de bloqueio
			
			SA1->(DBSetOrder(1))
			SA1->(DBSeek(xFilial("SA1")+SC5->C5_CLIENTE+SC5->C5_LOJACLI))
			
			If Alltrim(SA1->A1_CTAREC)$cMercBlq  .or. SA1->A1_EST=="EX"    //// Para clientes do tipo industria/Exportação a análise continua sendo feita pelo PCP
				nRetorno := 99999999.99
			Endif
			
		Endif
		
	ElseIf (FUNNAME()<>"MATA521A" .and. FUNNAME()<>"MATA310"  .and. Funname()<>"VEDTRAFL" .and. FunName()<>"VEDTRAF2")  /// Exclusão de NF e Transferencia entre filiais
		nRetorno := 99999999.99 // SB2->B2_QATU
	Endif
Else
	nRetorno := 99999999.99 // SB2->B2_QATU
Endif
RestArea1(aSave)

If lConsAClass
	nRetorno-=SB2->B2_QACLASS
Endif 

Return nRetorno
