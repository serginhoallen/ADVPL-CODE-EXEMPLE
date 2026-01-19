#Include "rwmake.ch"
#Include "PROTHEUS.CH"
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³MT120LOK  º Autor ³ Rildo Junior       º Data ³  29/01/14   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³Descri‡…o ³ Ponto de Entrada para Validacao de C.Custo no PC           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Especifico AMBIPAR                                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

User Function MT120LOK()    

Local lRet := .T.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Declaracao de variaveis utilizadas no programa atraves da funcao    ³
//³ SetPrvt, que criara somente as variaveis definidas pelo usuario,    ³
//³ identificando as variaveis publicas do sistema utilizadas no codigo ³
//³ Incluido pelo assistente de conversao do AP5 IDE                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

SetPrvt("CPROD,CCC,CCONTA,LRET,CALIAS,NORDEM,CTES")
SetPrvt("NRECNO")  
SetPrvt("CRT")    // Incluido para validação de rateio do centro de custo
SetPrvt("CITEMC") // Incluido para validação de rateio do centro de custo
SetPrvt("CCLVL")  // Incluido para validação de rateio do centro de custo

                                    
If Upper(Funname()) $ "MATA121" 
	cProd  := aCols[N,ASCAN(aheader,{|x| ALLTRIM(x[2]) == "C7_PRODUTO"})]
	cCC    := aCols[N,ASCAN(aheader,{|x| ALLTRIM(x[2]) == "C7_CC"})]
	cConta := aCols[N,ASCAN(aheader,{|x| ALLTRIM(x[2]) == "C7_CONTA"})]
	cTES   := aCols[N,ASCAN(aheader,{|x| ALLTRIM(x[2]) == "C7_TES"})]	
	cRT    := aCols[N,ASCAN(aheader,{|x| ALLTRIM(x[2]) == "C7_RATEIO"})] // Incluido por Rildo em 29/01/2014 para validação de rateio do centro de custo
	cItemC := aCols[N,ASCAN(aheader,{|x| ALLTRIM(x[2]) == "C7_ITEMCTA"})]
   cClvl  := aCols[N,ASCAN(aheader,{|x| ALLTRIM(x[2]) == "C7_CLVL"})]	


	cAlias := Alias()
	nOrdem := Indexord()
	nRecno := Recno()

	If cRT="2"	
		If Empty(cCC) .Or. Empty(cConta) .Or. Empty(cItemC) .Or. Empty(cClvl)
			Msginfo("Os campos: C Custo, Item Conta, Cod Cl Val e Cta Contabil, são de preenchimento obrigatório.")
	       	lRet := .F.
		Endif 
	Endif 	

	DbSelectArea(cAlias)
	DbSetOrder(nOrdem)
	DbGoto(nRecno)
Endif

Return(lRet)