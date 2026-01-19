//{IX} ================================================================================
//{IX} 000009 = User Function RoboSint(aParam)  // Schedule resposta autom SINTESE
//{IX} 000113 = static function RSINCcn(cZ7COD)  // copia para CCN - result=CCN/RSP
//{IX} 000252 = static function setaz8(cZ7COD,cZ8Robo)
//{IX} ================================================================================
#include "TOTVS.CH"
#include "TOPCONN.CH"
Static oWSSNT    := Nil

// dDtLmt - Variavel com data Limite para emissão dos Conout temporarios.(evita recompilar para retirar os conouts)
static dDtLmt  := ctod("02/12/2023")     

User Function RoboSint(aParam)  // Schedule resposta autom SINTESE
	// CH 66928 - Leef - Machado - 17/08/2023
	local cQuery  := ""
	local cLock   := ""                         // 12345678901234567
	local cVencMin:= dtos(date()-1)+" "+time()  // 20230817 11:18:00"
	local cAgora  := dtos(date())+" "+time()    // 20230817 11:18:00"
	local aTab    := {'SZ7','SZ8','SZ1','SZ9','SA1','SUA','SUB','SUS','SB1','SB5'}
	Private cFilSZ7
	Private nTsVenc
	//--------------------------------------------------
	// TRECHO NECESSARIO DEVIDO ABORDAGEM DE CLASSES DO ASSIS.
	Private oHashSin  := Nil
	Private oHashMed  := Nil
	Private oHashDPS  := Nil
	Private cArqMaRCS   := '\ACOTACAO\sintese_m.csv'
	Private cArqDPMRC   := '\ACOTACAO\DP_MARCA_M2S.CSV'
	//---------------------------------------------------
	u_lfconout(replicate("=",80))
	u_lfconout("INICIO ROBO RESP AUTOM SINTESE Empresa/Filial "+aParam[1]+aParam[2])
	cLock:= "RBOSIN"+alltrim(aParam[1])+alltrim(aParam[2])
	If !LockByName(cLock,.F.,.F.)
		u_lfconout("ROBO SINTESE RESP AUTOM SINTESE ja em uso-Processo interrompido para "+aParam[1]+aParam[2]+" ->RETURN")
		return .t.
	endif
	// Assis em 28/11/23 16:32
	RpcClearEnv()
	RpcSetType(3)
	if !(rpcSetEnv( aParam[1], aParam[2], , , "TMK", , aTab, , , , ))
		u_lfconout("### ERROR ### U_ROBOSINT - ERRO NO RPCSETENV ->RETURN")
		RpcClearEnv()
		UnLockByName(cLock, .F., .F.)
		return(.T.)
	endif
// Assis em 28/11/23 16:47
	oHashSin  := tHashMap():New()
	oHashMed  := tHashMap():New()
	oHashDPS  := tHashMap():New()
	U_DP_M3S('oHashSin',@oHashSin)
	U_DP_M3S('oHashMed',@oHashMed,@oHashDPS)
//---------------------------------------
	cFilSZ7:=xFilial("SZ7")
	nTsVenc:=getmv("LF_TSVENC")
//cVencmin:=substr(cVencmin,01,4)+"-"+substr(cVencmin,05,2)+"-"+substr(cVencmin,07,2)+substr(cVencmin,09,9)+".000"
	cVencMin:=u_TSDTVEN(date()-1, time(), 0 )
	cAgora  :=u_TSDTVEN(date(), time(), 0       )
//---------------------------------------
	cQuery:="SELECT Z7_COD, Z7_CODBION, Z7_TSVENC"+CRLF
	cQuery+=" FROM "+retsqlname("SZ7")+" Z7 "+CRLF
	cQuery+=" INNER JOIN "+retsqlname("SZ8")+" Z8 ON (Z7_FILIAL=Z8_FILIAL AND Z7_COD=Z8_COD AND Z8_PROD<>'' "+CRLF
	cQuery+="    AND Z8_ROBO='SIM' AND Z8.D_E_L_E_T_<>'*')"+CRLF
	cQuery+=" WHERE Z7_FILIAL='"+xFilial("SZ7")+"' AND Z7_TSVENC>='"+cVencmin+"' AND Z7_TSVENC<='"+cAgora+"'"+CRLF
	cQuery+="    AND Z7_PRTINT='SIN' AND Z7.D_E_L_E_T_<>'*'  AND Z7_VEND1=''"+CRLF
//
//cQuery+=" AND Z7_COD='ACHMV7'"
//
	cQuery+=" GROUP BY Z7_COD, Z7_CODBION, Z7_TSVENC"+CRLF
	cQuery+=" ORDER BY Z7_COD"
	tcquery cquery new alias "QSZ7"
	dbgotop()
	if eof()
		u_lfconout("Nenhuma cotacao apta para resposta automatica.")
	else
		COUNT TO nZ7Cot
		dbgotop()
		u_lfconout(str(nZ7Cot,4,0)+" cotacoes aptas para resposta automatica.")
	endif
	do while !eof()
		u_lfconout("Respondendo "+QSZ7->Z7_COD+" Vencimento "+QSZ7->Z7_TSVENC)
		dbselectarea("SZ7")
		dbsetorder(2)
		dbseek(cFilSZ7+QSZ7->Z7_COD)
		if !found()
			dbselectarea("QSZ7")
			dbskip()
			LOOP
		endif
		if empty(sz7->z7_cond)
			reclock("SZ7", .f.)
			sz7->z7_cond:='008'  // cleiton via whats em 18/08/23
			msunlock()
		endif
		if !("RBC -"$sz7->z7_obs)
			// cleiton via whats em 18/08/23
			reclock("SZ7", .f.)
			sz7->z7_obs:= alltrim(sz7->z7_obs)+" RBC - Contato Comercial: (51) 3718-7600 | E-mail: comercialmedlive@medlive.com.br | ATENCAO: Pedido sujeito a analise"+;
				" do financeiro. Em casos de urgencia, favor entrar em contato. Prazo de entrega cotado em dias uteis nao corridos!"
			msunlock()
		endif
		u_lfconout("Respondendo "+QSZ7->Z7_COD+" Vencimento "+QSZ7->Z7_TSVENC)
		lRet:= U_FS105WS(QSZ7->Z7_COD,.T.,@oWSSNT, .T.)   // envia resposta
		if lRet
			u_lfconout("Respondida "+QSZ7->Z7_COD)
			dbselectarea("SZ7")
			dbsetorder(2)
			dbseek(cFilSZ7+QSZ7->Z7_COD)
			RSinCcn(QSZ7->Z7_COD)  // copia para o CCN
			//CCN=respondido e copiado pro CCN
			//RSP=respondido mas nao copiado pro CCN
		else
			//ERR=erro ao enviar resposta
			u_lfconout("NAO RESPONDIDA  "+QSZ7->Z7_COD)
			setaz8(QSZ7->Z7_COD,'ERR')
		endif
		dbselectarea("QSZ7")
		dbskip()
	enddo
	dbclosearea()
	u_lfconout("FIM ROBO RESP AUTOM SINTESE Empresa/Filial "+aParam[1]+aParam[2])
	u_lfconout(replicate("=",80))
	RpcClearEnv()
	UnLockByName(cLock, .F., .F.)

return
//************************************
static function RSINCcn(cZ7COD)  // copia para CCN - result=CCN/RSP
	// leef - machado - 23/08/2023
	// gera SZ7 -> CCN    // SZ7->SUA  SZ8->SUB
	// use apenas no roboSINTESE.prw
	//-------------------------------------------
	local filsua :=xfilial("SUA")
	local filsuB :=xfilial("SUB")
	local filsZ8 :=xfilial("SZ8")
	local filsA1 :=xfilial("SA1")
	local filsUS :=xfilial("SUS")
	local filsB1 :=xfilial("SB1")
	local filSA3 :=xfilial("SA3")
	local cFilSZ7:=xfilial("SZ7")
	local cVendedor:="000204"  // ROBO COMERCIAL/ROBOCOM
	local uanum  :=""
	local ultitem:="00"
	local itemtot:=0
	local ccnarea:=getarea()
	//
	dbselectarea("SZ7")
	dbsetorder(2)
	dbseek(cFilSZ7+cZ7Cod)
	//
	// ja passa a cotação pro robo
	// acha vendedor
	dbSelectArea("SA3")
	dbSetOrder(1)  // filial+cod
	dbSeek(filsa3+cVendedor)
	//
	dbselectarea("SZ7")
	reclock("SZ7",.f.)
	sz7->z7_vend1  :=SA3->A3_COD
	sz7->z7_usuario:=sa3->a3_NREDUZ
	MSUNLOCK()
	// verifica se ja está no CCN
	DbSelectArea("SUA")
	Dbsetorder(14)  // filial+codbio
	dbseek(FILSUA+sz7->z7_codBION)
	If found()
		if sua->UA_VEND=='000204'
			u_lfconout("Ja presente na SUA como "+sua->ua_num+" no vendedor "+sua->UA_VEND)
			setaz8(cZ7COD,'CCN')
			restarea(ccnarea)
			return
		else
			u_lfconout("Ja presente na SUA como "+sua->ua_num+" no vendedor "+sua->UA_VEND)
			setaz8(cZ7COD,"RSP")
			restarea(ccnarea)
			return
		endif
	endif
	//posiciona no cliente
	dbselectarea("SA1")
	dbsetorder(1)
	dbseek(filsa1+sz7->z7_cliente+sz7->z7_loja)
	//posiciona nos prospects
	dbselectarea("SUS")
	dbsetorder(1)
	dbseek(filsus+sz7->z7_cliente+sz7->z7_loja)
	// grava SUA
	uanum:=GetSXENum("SUA", "UA_NUM")
	ConfirmSx8()
	dbselectarea("SUA")
	reclock("SUA",.t.)
	SUA->UA_FILIAL := filSUA
	SUA->UA_NUM    := uanum
	sua->ua_codbion:= sz7->z7_codBION
	SUA->UA_EMISSAO:= dDatabase
	SUA->UA_VEND   := sa3->a3_cod
	SUA->UA_MVEND  := sa3->A3_NOME
	SUA->UA_CLIENTE:= sz7->z7_cliente
	SUA->UA_LOJA   := sz7->z7_loja
	SUA->UA_MORIGEM:= '08'  // SINTESE ver SX5 1Z
	SUA->UA_PROSPEC:= (SZ7->Z7_TPCLIEN=='P')
	SUA->UA_DTLIM  := SZ7->Z7_DTVENC+2
	SUA->UA_VEND2  := if(SZ7->Z7_TPCLIEN=='P' .or. empty(SA1->A1_VEND2),"000127",SA1->A1_VEND2)
	SUA->UA_VOPE   := sa3->a3_cod
	if (SZ7->Z7_TPCLIEN=='C')
		SUA->UA_MVLCURT:=SA1->A1_MDIAVLT
	ENDIF
	SUA->UA_PRTINT :='SIN'
	SUA->UA_LABINT :='SIN'
	SUA->UA_STATINT:='003'
	MSUNLOCK()
	//
	u_lfconout("UA incluida "+uanum)
	//inclui itens
	dbselectarea("SZ8")
	dbsetorder(1)  // filial+cod+seq
	dbseek(filsz8+sz7->z7_cod)
	ultitem:='00'
	do while !eof() .and. sz7->z7_cod==sz8->z8_cod .and. sz7->z7_filial=sz8->z8_filial
		if !empty(sz8->z8_prod)
			DBselectarea("SB1")
			dbsetorder(1)
			dbseek(filSB1+sz8->z8_prod)
			//-------------------
			dbselectarea("SUB")
			novoitem:=soma1(ultitem)
			ultitem :=novoitem
			reclock("SUB",.t.)
			SUB->UB_FILIAL:=filSUB
			SUB->UB_ITEM  :=novoitem
			SUB->UB_NUM   :=uanum
			SUB->UB_CODBIO:=sz8->z8_COD
			SUB->UB_SEQBIO:=sz8->z8_seq
			SUB->UB_COTCLI:=SZ7->Z7_CODBION
			SUB->UB_PRDCLI:=SZ8->Z8_PRODBIO
			SUB->UB_ITEMPC :=PADL(ALLTRIM(sz8->z8_seq),6,'0')
			SUB->UB_PRODUTO:=sz8->z8_prod
			SUB->UB_DTVALID:=SB1->B1_MVALIDA
			SUB->UB_UM     :=SB1->B1_UM
			SUB->UB_QUANT  :=sz8->z8_quant
			SUB->UB_VRUNIT :=sz8->z8_prcunit
			SUB->UB_VLRITEM:=sz8->z8_quant*sz8->z8_prcunit
			SUB->UB_MPLUCRO:=sz8->z8_mplucro
			SUB->UB_PRESP  :=if(sz8->z8_prcunit==sz8->z8_prcesp,"S","N")
			SUB->UB_PRTINT :='SIN'
			SUB->UB_LABINT :='SIN'
			SUB->UB_STATINT:=if(sz8->z8_robo=='SIM','003','')
			SUB->UB_MODINT :="RAU"
			msunlock()
			u_lfconout("Item incluido "+sz8->z8_prod)
			itemtot:=itemtot+1
			dbselectarea("SZ8")
			RECLOCK( "SZ8", .f.)
			sz8->z8_robo:='CCN'
			msunlock()
		endif
		dbselectarea("SZ8")
		dbskip()
	enddo
	u_lfconout("Itens incluidos "+str(itemtot))
	reclock("SUA",.f.)
	SUA->UA_MNITECL:=itemtot
	msunlock()
	restarea(ccnarea)
return
//************************************
static function setaz8(cZ7COD,cZ8Robo)
	local cFilSZ8:=xFilial("SZ8")
	local aAreaZ8:=getarea()
	dbselectarea("SZ8")
	dbsetorder(1)
	dbseek(cFilSZ8+cZ7COD)
	do while !eof() .and. cZ7Cod==sz8->z8_cod .and. cFilSZ7=sz8->z8_filial
		reclock("SZ8", .f.)
		sz8->z8_robo:=cZ8Robo
		msunlock()
		dbskip()
	enddo
	restarea(aAreaZ8)
return
//************************************
