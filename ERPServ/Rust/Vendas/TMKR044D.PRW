#INCLUDE "TMKR044D.CH"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³TMKR044D  ºAutor  ³Armando M. Tessaroliº Data ³  18/12/03   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Esta funcao ira pesquisar os dados do chamado tecnico reali-º±±
±±º          ³zados para o contato e a entidade selecionados.             º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP8                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function TMKR044D(lEnd,wnrel,cString,nomeprog,Titulo,oExplorer,aEmpCont)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis utilizadas para Impressao Do Cabecalho e Rodape    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local nLi		:= 0			// Linha a ser impressa
Local nMax		:= 58			// Maximo de linhas suportada pelo relatorio
Local cCabec1	:= "" 			// Label dos itens
Local cCabec2	:= "" 			// Label dos itens

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Declaracao de variaveis especificas para este relatorio      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local nI		:= 0					// Controle de loop
Local nJ		:= 0					// Controle de loop
Local aAB2_Tipo	:= TkSx3Box("AB2_TIPO")	// Busca as opcoes do campo no dicionario
Local aArray	:= {}					// Dados específicos

If Type("aDados") == "A"
	aArray := aDados[7]
EndIf

If ValType(aArray) == "A" .And. Len(aArray) > 0
	
	// Atendimentos do contato
	TkIncLine(@nLi,nMax+1,nMax,titulo,cCabec1,cCabec2,nomeprog,tamanho)
	@ nLi,000		PSay __PrtFatLine()
	
	TkIncLine(@nLi,1,nMax,titulo,cCabec1,cCabec2,nomeprog,tamanho)
	@ nLi,000		PSay STR0001 //"C H A M A D O S   N A   A S S I S T Ê N C I A   T É C N I C A"
	
	DbSelectArea("AB1")
	DbSetOrder(1)
	For nJ := 1 to Len(aArray)
		MsSeek(xFilial("AB1") + aArray[nJ][1])
		
		TkIncLine(@nLi,1,nMax,titulo,cCabec1,cCabec2,nomeprog,tamanho)
		@ nLi,000		PSay __PrtFatLine()
		
		TkIncLine(@nLi,1,nMax,titulo,cCabec1,cCabec2,nomeprog,tamanho)
		@ nLi,000		PSay PadR(STR0002,25) //"Número do Chamado"
		@ nLi,PCol()+1	PSay PadR(AB1->AB1_NRCHAM,8)
		@ nLi,Limite/3	PSay PadR(STR0003,25) //"Data do Chamado"
		@ nLi,PCol()+1	PSay PadR(DtoC(AB1->AB1_EMISSA),10)
		
		TkIncLine(@nLi,1,nMax,titulo,cCabec1,cCabec2,nomeprog,tamanho)
		@ nLi,000		PSay PadR(STR0004,25) //"Código / Loja Cliente"
		@ nLi,PCol()+1	PSay PadR(AB1->AB1_CODCLI + " / " + AB1->AB1_LOJA ,45)
		@ nLi,Limite/3	PSay PadR(STR0005,25) //"Nome do Cliente"
		@ nLi,PCol()+1	PSay PadR(Posicione("SA1",1,xFilial("SA1")+AB1->AB1_CODCLI,"A1_NOME"),45)
		
		TkIncLine(@nLi,1,nMax,titulo,cCabec1,cCabec2,nomeprog,tamanho)
		@ nLi,000		PSay PadR(STR0006,25) //"Hora Inicial"
		@ nLi,PCol()+1	PSay PadR(AB1->AB1_HORA,45)
		@ nLi,Limite/3	PSay PadR(STR0007,25) //"Hora Final"
		@ nLi,PCol()+1	PSay PadR(AB1->AB1_HORAF,45)
		
		TkIncLine(@nLi,1,nMax,titulo,cCabec1,cCabec2,nomeprog,tamanho)
		@ nLi,000		PSay PadR(STR0008,25) //"Telefone"
		@ nLi,PCol()+1	PSay PadR(AB1->AB1_TEL,45)
		@ nLi,Limite/3	PSay PadR(STR0009,25) //"Contato"
		@ nLi,PCol()+1	PSay PadR(AB1->AB1_CONTAT,45)
		
		TkIncLine(@nLi,1,nMax,titulo,cCabec1,cCabec2,nomeprog,tamanho)
		@ nLi,000		PSay PadR(STR0010,25) //"Atendente"
		@ nLi,PCol()+1	PSay PadR(AB1->AB1_ATEND,45)
		@ nLi,Limite/3	PSay PadR(STR0011,25) //"Status"
		@ nLi,PCol()+1	PSay PadR(AB1->AB1_STATUS,45)
		
		TkIncLine(@nLi,1,nMax,titulo,cCabec1,cCabec2,nomeprog,tamanho)
		@ nLi,000		PSay PadR(STR0012,25) //"Situação"
		@ nLi,PCol()+1	PSay PadR(AB1->AB1_OK,45)
		@ nLi,Limite/3	PSay PadR(STR0013,25) //"Região"
		@ nLi,PCol()+1	PSay PadR(AB1->AB1_REGIAO,45)
		
		TkIncLine(@nLi,1,nMax,titulo,cCabec1,cCabec2,nomeprog,tamanho)
		@ nLi,000		PSay PadR(STR0014,25) //"Chamado TELEMARKETING"
		@ nLi,PCol()+1	PSay PadR(AB1->AB1_NUMTMK,45)
		
		TkIncLine(@nLi,1,nMax,titulo,cCabec1,cCabec2,nomeprog,tamanho)
		@ nli,000		PSay  __PrtFATLine()
		
		TkIncLine(@nLi,1,nMax,titulo,cCabec1,cCabec2,nomeprog,tamanho)
		@ nLi,000		PSay STR0015 //"Item  Situação      Class  Produto/Eqto     Nr.Série              Ocorr.  O.S.      Orçam.    Fabric  Lj  Chamado   Client  Lj  Emissão   Baixa     Baixa  H.Desk  Histórico"
		
		TkIncLine(@nLi,1,nMax,titulo,cCabec1,cCabec2,nomeprog,tamanho)
		@ nli,000		PSay  __PrtFATLine()
		
		DbSelectArea("AB2")
		DbSetOrder(1)
		MsSeek(xFilial("AB2") + AB1->AB1_NRCHAM)
		While	!Eof()								.AND.;
				AB2->AB2_FILIAL == xFilial("AB2")	.AND.;
				AB2->AB2_NRCHAM == AB1->AB1_NRCHAM
			
			TkIncLine(@nLi,1,nMax,titulo,cCabec1,cCabec2,nomeprog,tamanho)
			@ nLi,000		PSay AB2->AB2_ITEM
			@ nLi,PCol()+4	PSay PadR(IIF(!Empty(AB2->AB2_TIPO),aAB2_Tipo[Val(AB2->AB2_TIPO)],""),12)
			@ nLi,PCol()+2	PSay AB2->AB2_CLASSI
			@ nLi,PCol()+4	PSay AB2->AB2_CODPRO
			@ nLi,PCol()+2	PSay AB2->AB2_NUMSER
			@ nLi,PCol()+2	PSay AB2->AB2_CODPRB
			@ nLi,PCol()+2	PSay AB2->AB2_NUMOS
			@ nLi,PCol()+2	PSay AB2->AB2_NUMORC
			@ nLi,PCol()+2	PSay AB2->AB2_CODFAB
			@ nLi,PCol()+2	PSay AB2->AB2_LOJAFA
			@ nLi,PCol()+2	PSay AB2->AB2_NRCHAM
			@ nLi,PCol()+2	PSay AB2->AB2_CODCLI
			@ nLi,PCol()+2	PSay AB2->AB2_LOJA
			@ nLi,PCol()+2	PSay AB2->AB2_EMISSA
			@ nLi,PCol()+2	PSay AB2->AB2_BXDATA
			@ nLi,PCol()+2	PSay AB2->AB2_BXHORA
			@ nLi,PCol()+2	PSay AB2->AB2_NUMHDE
			
			If !Empty(AB2->AB2_MEMO)
				aLinhas := TkMemo(AB2->AB2_MEMO, 60)
				For nI := 1 to Len(aLinhas)
					If nI > 1
						TkIncLine(@nLi,1,nMax,titulo,cCabec1,cCabec2,nomeprog,tamanho)
					Endif
					@ nLi,163 PSay aLinhas[nI]
				Next nI
			Endif
			
			DbSelectArea("AB2")
			DbSkip()
		End
		TkIncLine(@nLi,2,nMax,titulo,cCabec1,cCabec2,nomeprog,tamanho)
		
	Next nJ
Endif

Return(.T.)
