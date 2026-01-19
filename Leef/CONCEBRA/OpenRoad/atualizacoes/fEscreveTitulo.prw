#INCLUDE 'TOTVS.CH'
#INCLUDE "topconn.ch"

/*__________________________________________________________________________
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦Funçào    ¦ fEscreveTitulo  ¦ Autor ¦João Elso      ¦ Data ¦ 2019/10/04¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦Descriçào ¦Funcao para escrita dos titulos via ExecAuto                ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦ Uso      ¦Concebra                                                    ¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
*/

/*
gwOpc = 3 - Inclusao
gwOpc = 4 - Alteração
gwOpc = 5 - Exclusão
*/
user function fEscreveTitulo(aArray,gwPrefixo,gwNumero,gwParcela,gwTipo,gwCliente,gwLoja,gwCCusto,gwValTit,gwHist,gwOpc)
	local lRet := .T.

	u_GwLog("\openroad\OP001.log","Inicio fEscreveTitulo")

	MsExecAuto( { |x,y| FINA040(x,y)} , aArray, gwOpc)  // 3 - Inclusao, 4 - Alteração, 5 - Exclusão

	If lMsErroAuto

		cEvento := '992'
		cError := "Segue log do erro em anexo."
		cAssunto := "Erro ao escrever o titulo no sistema"

		cPath   := "\openroad\"
		cNomeArq  := "ErrorLog-dtIn_"+DtoS(date())+'-'+strtran(time(),':','-')+".txt"
		MostraErro(cPath, cNomeArq)

		cFile := cPath + cNomeArq

		U_fEmail(cAssunto,cError,cFile,cEvento)

		cError := "992 - Erro na escrita do titulo log enviado para responsavel por email"
		u_GwLog("\openroad\OP001.log","Finalizado fEscreveTitulo com erro")
		return .F.
	Else
		//Escrever Tabela de LOG titulos ZZE
		u_fLogTitulo(gwPrefixo,gwNumero,gwParcela,gwTipo,gwCliente,gwLoja,gwCCusto,gwValTit,gwHist,gwOpc,aArray)

		if gwPrefixo == 'DIN'

			gwMotBx := 'NOR'
			gwOp := 1 //Baixa de titulo normal
			gwOpc := 3 //Realizar Baixa
			lRet := u_fBaixa(gwPrefixo,gwNumero,gwParcela,gwTipo,gwCliente,gwLoja,gwCCusto,gwValTit,gwHist,gwMotBx,gwOp,gwOpc)

			if !lRet
				u_GwLog("\openroad\OP001.log","Finalizado fEscreveTitulo com erro")
				return lRet
			endif
		endif
		//Log Inclusao
		if gwOpc == 3
			if(FWIsInCallStack("U_fAglutina"))
				u_GwLog("\openroad\fAglutina.log","Inclusao do titulo Prefixo:"+alltrim(gwPrefixo) +" Numero: "+alltrim(gwNumero)+ " Tipo: "+alltrim(gwTipo) +" Parcela: "+alltrim(gwParcela) +" Valor: "+cValtoChar(gwValTit)+" realizado com sucesso.")
			else
				u_GwLog("\openroad\OpenRoad.log","Inclusao do titulo Prefixo:"+alltrim(gwPrefixo) +" Numero: "+alltrim(gwNumero)+ " Tipo: "+alltrim(gwTipo) +" Parcela: "+alltrim(gwParcela) +" Valor: "+cValtoChar(gwValTit)+" realizado com sucesso.")
				u_GwLog("\openroad\OP001.log","Inclusao do titulo Prefixo:"+alltrim(gwPrefixo) +" Numero: "+alltrim(gwNumero)+ " Tipo: "+alltrim(gwTipo) +" Parcela: "+alltrim(gwParcela) +" Valor: "+cValtoChar(gwValTit)+" realizado com sucesso.")
			endif
			//Log Exclusao
		elseif gwOpc == 5
			u_GwLog("\openroad\OpenRoad.log","Exclusao do titulo Prefixo:"+alltrim(gwPrefixo) +" Numero: "+alltrim(gwNumero)+ " Tipo: "+alltrim(gwTipo) +" Parcela: "+alltrim(gwParcela) +" Valor: "+cValtoChar(gwValTit)+" realizado com sucesso.")
			u_GwLog("\openroad\OP001.log","Exclusao do titulo Prefixo:"+alltrim(gwPrefixo) +" Numero: "+alltrim(gwNumero)+ " Tipo: "+alltrim(gwTipo) +" Parcela: "+alltrim(gwParcela) +" Valor: "+cValtoChar(gwValTit)+" realizado com sucesso.")

		endif
	Endif

	if lRet
		u_GwLog("\openroad\OP001.log","Finalizado fEscreveTitulo com sucesso")
	else
		u_GwLog("\openroad\OP001.log","Finalizado fEscreveTitulo com erro")
	endif

return lRet

