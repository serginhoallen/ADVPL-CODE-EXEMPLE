#INCLUDE 'TOTVS.CH'
#INCLUDE "topconn.ch"

/*__________________________________________________________________________
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦Funçào    ¦ fCompensa  ¦ Autor ¦João Elso      ¦ Data ¦ 2020/01/29	  ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦E-mail	 ¦ joaoelsovieira@gmail.com									  ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦Descriçào ¦Funcao para realizar aglutinacao dos titulos por vencimento ¦¦¦
¦¦¦e gerar um novo titulo											      ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦ Uso      ¦Concebra                                                    ¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
*/

user function fCompensa(oProcess,cPrefixo,cToday,lJob,cJob)
	local lRet := .T.
	local aNCC := {}

	local cQuery := ""
	local cEoL := chr(13)+chr(10)

	local xOpKey := ""
	local aTitulos := {}

	local CountNCC := 1

	local nTotal := 0

	default cJob := ""

	u_GwLog("\openroad\fAglutina.log",cJob+">>>>>>INICIO fCompensa")
	
	u_GwLog("\openroad\fAglutina.log",cJob+"Inicio do fCompensa - " + cPrefixo)

	cQuery := "SELECT SE1.E1_FILIAL, SE1.E1_PREFIXO, SE1.E1_NUM, SE1.E1_PARCELA, SE1.E1_TIPO, SE1.R_E_C_N_O_," +cEoL
	cQuery += "SE1.E1_SALDO,SE1.E1_XOPKEY " + cEoL
	cQuery += "FROM "+RetSqlName("SE1")+" SE1" + cEoL
	cQuery += "WHERE SE1.D_E_L_E_T_ <> '*'" + cEoL
	cQuery += "AND SE1.E1_PREFIXO = '"+cPrefixo+"' " + cEoL 
	cQuery += "AND SE1.E1_TIPO = 'NCC'"+ cEoL
	cQuery += "AND SE1.E1_SALDO <> 0"+ cEoL
	cQuery += "AND SE1.E1_VENCREA = '"+cToday+"'" +cEoL 
	cQuery += "AND SE1.E1_XOPKEY <> ''" +cEoL 

	MemoWrite("C:\temp\fCompensa.TXT",cQuery)

	cQuery := ChangeQuery(cQuery)

	if Select("XNCC") > 0                       
		XNCC->(DbCloseArea())
	endif

	TcQuery cQuery New Alias "XNCC" 

	while XNCC->(!Eof())
		NCCFil := XNCC->E1_FILIAL
		NCCPre := XNCC->E1_PREFIXO
		NCCNum := XNCC->E1_NUM
		NCCPar := XNCC->E1_PARCELA
		NCCTip := XNCC->E1_TIPO
		NCCRec := XNCC->R_E_C_N_O_
		NCCSal := XNCC->E1_SALDO
		NCCOpk := XNCC->E1_XOPKEY

		aAdd(aNCC,{NCCFil,NCCPre,NCCNum,NCCPar,NCCTip,NCCRec,NCCSal,NCCOpk})

		XNCC->(DbSkip())
	enddo

	if Empty(aNCC)
		u_GwLog("\openroad\fAglutina.log",cJob+"Nao existem titulos a compensar")
		return .T.
	endif

	nTotal := len(aNCC)

	if !lJob
		oProcess:SetRegua2(nTotal)
	endif

	for CountNCC := 1 to nTotal
		xOpKey := aNCC[CountNCC][8]
		aTitulos := fTitulos(cPrefixo,xOpKey)

		if Empty(aTitulos)
			u_GwLog("\openroad\fAglutina.log",cJob+"Nao existem titulos para serem compensados")
			return .F.
		endif

		lRet := fExecuta(aNCC[CountNCC],aTitulos)
		
		if !lJob
			oProcess:IncRegua2("Compensando Titulo " + cValToChar(CountNCC) + " de " + cValToChar(nTotal) + "...")
		endif
		
	next CountNCC

	if lRet
		u_GwLog("\openroad\fAglutina.log",cJob+"fCompensa finalizado com SUCESSO")
	else
		u_GwLog("\openroad\fAglutina.log",cJob+"fCompensa finalizado com ERRO")
	endif
	
	u_GwLog("\openroad\fAglutina.log",cJob+"<<<<<<FIM  fCompensa")
	
return lRet

static function fTitulos(cPrefixo,xOpKey)
	local aTitulos := {}

	local cQuery := ""
	local cEoL := chr(13)+chr(10)

	cQuery := "SELECT SE1.E1_FILIAL, SE1.E1_PREFIXO, SE1.E1_NUM, SE1.E1_PARCELA, SE1.E1_TIPO, SE1.R_E_C_N_O_," +cEoL
	cQuery += "SE1.E1_SALDO,SE1.E1_XOPKEY " + cEoL
	cQuery += "FROM "+RetSqlName("SE1")+" SE1" + cEoL
	cQuery += "WHERE SE1.D_E_L_E_T_ <> '*'" + cEoL
	cQuery += "AND SE1.E1_PREFIXO = '"+cPrefixo+"' " + cEoL 
	cQuery += "AND SE1.E1_TIPO = 'DP'"+ cEoL
	cQuery += "AND SE1.E1_SALDO <> 0"+ cEoL
	cQuery += "AND SE1.E1_XOPKEY = '"+xOpKey+"'" +cEoL 

	MemoWrite("C:\temp\fTitulos.TXT",cQuery)

	cQuery := ChangeQuery(cQuery)

	if Select("XTIT") > 0                       
		XTIT->(DbCloseArea())
	endif

	TcQuery cQuery New Alias "XTIT" 

	while XTIT->(!Eof())

		TITFil := XTIT->E1_FILIAL
		TITPre := XTIT->E1_PREFIXO
		TITNum := XTIT->E1_NUM
		TITPar := XTIT->E1_PARCELA
		TITTip := XTIT->E1_TIPO
		TITRec := XTIT->R_E_C_N_O_
		TITSal := XTIT->E1_SALDO
		TITOpk := XTIT->E1_XOPKEY

		aAdd(aTitulos,{TITFil,TITPre,TITNum,TITPar,TITTip,TITRec,TITSal,TITOpk})

		XTIT->(DbSkip())
	enddo
return aTitulos

static function fExecuta(aNCC,aTitulos)
	local lRet := .T.
	Local aArea  := GetArea()
	local NCCRec := {aNCC[6]}
	local NCCSal := aNCC[7]
	local titulo := 1
	Local cFunName		:= FunName()

	for titulo := 1 to len(aTitulos)

		if NCCSal == 0
			EXIT 
		endif

		TITPre := aTitulos[titulo][2]
		TITNum := aTitulos[titulo][3]
		TITPar := aTitulos[titulo][4]

		TITSal := aTitulos[titulo][7]
		TITRec := {aTitulos[titulo][6]}

		NCCSal = NCCSal - TITSal

		if NCCSal < 0
			valComp := TITSal + NCCSal
			NCCSal := 0
		else
			valComp := TITSal
		endif 

		PERGUNTE("AFI340",.F.)
		lContabiliza  := MV_PAR11 == 1
		lAglutina   := MV_PAR08 == 1
		lDigita   := MV_PAR09 == 1

		/*MaIntBxCR(ExpN1,ExpA2,ExpA3,ExpA4,ExpA5,ExpA6,ExpB7,ExpA8 ,ExpA9 ,ExpA10, ExpN11,ExpA12,ExpA13,ExpN14,ExpN15,ExpA16,ExpL17)
		ExpN1: Código da operação a ser efetuada (numérico)
		----[1] Baixa simples do financeiro; [2] Liquidação de títulos; [3] Compensação de títulos de mesma carteira (RA/NCC).
		ExpA2: Array com os RECNOS dos títulos a serem baixados.
		ExpA3: Array com os dados da baixa simples do financeiro.
		----[1] Motivo da Baixa; [2] Valor Recebido; [3] Banco; [4] Agência; [5] Conta; [6] Data de Crédito; [7] Data da Baixa.
		ExpA4: Array com os RECNOS dos títulos a serem compensados.
		ExpA5: Array com os dados da liquidação do financeiro.
		----[1] Prefixo; [2] Banco; [3] Agencia; [4] Conta; [5] Numero do Cheque; [6] Data Boa; [7] Valor; [8] Tipo; [9] Natureza; [10] Moeda.
		ExpA6: Array com os parametros da rotina
		----[1] Contabiliza On-Line; [2] Aglutina Lancamentos Contabeis; [3] Digita lancamentos contabeis; [4] Juros para Comissao; [5] Desconto para Comissao; [6] Calcula Comiss s/NCC.
		ExpB7: Parâmetro Interno.
		ExpA8: Array com os dados para estorno.
		----Exemplo: aAdd(aEstorno, {{SE5->E5_DOCUMEN},SE5->E5_SEQ})
		ExpA9: Parâmetro Interno.
		ExpA10: Parâmetro Interno.
		ExpN11: Valor a compensar - Informe o valor que deseja compensar, este valor deve ser menor ou igual ao saldo do título. Caso deseja compensar o total não informar o valor.
		ExpA12: Array com os campos de usuário para gravação da liquidação.
		ExpA13: Parâmetro Interno.
		ExpN14: Parâmetro Interno.
		ExpN15: Taxa para correção monetária.
		ExpA16: Array com as taxas das moedas existentes.
		----[1] Moeda; [2] Taxa da Moeda;
		ExpL17: Variável logica para consideração dos abatimentos.
		*/
		SetFunName("AGLUTINA")
		If MaIntBxCR(3,TITRec,,NCCRec,,{lContabiliza,lAglutina,lDigita,.F.,.F.,.F.}, , , , , valComp)
			u_GwLog("\openroad\fAglutina.log","Prefixo "+alltrim(TITPre)+" Titulo "+alltrim(TITNum)+" Parcela "+alltrim(TITPar)+" foi compensado no valor de "+alltrim(transform(valComp,"@E 999,999,999.99")))
		else
			u_GwLog("\openroad\fAglutina.log","Nao foi possivel compensar os titulos")
			lRet := .F.
		endif
		SetFunName(cFunName)

	next titulo

	RestArea(aArea)

return lRet
