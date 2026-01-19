#INCLUDE "TOTVS.CH"
#INCLUDE "PROTHEUS.CH"

//-------------------------------------------------------------------
/*/{Protheus.doc} PricImpos()

Função chamada via trigger no campo AIB_PRCLIQ.
Calcula valor liquido do produto menos impostos.
@author  Samuel Schneider
@since   08/05/19
@version 1.0

/*/
//-------------------------------------------------------------------
User Function PricImpos()

Local aArea		 := GetArea()
Local aAreaAIA	 := AIA->(GetArea())
Local aAreaAIB   := AIB->(GetArea())
Local nRet       := 0 //Retorno sera o valor liquido sem impostos

//POSICIONA NOS CAMPOS DO ACOLS
Local nCodPro    := aScan(aHeader,{|x| AllTrim(x[2])=="AIB_CODPRO"}) 
Local nPrUnit    := aScan(aHeader,{|x| AllTrim(x[2])=="AIB_PRCCOM"})
Local nAliIcm    := aScan(aHeader,{|x| AllTrim(x[2])=="AIB_ALICMS"})  
Local nAliPis    := aScan(aHeader,{|x| AllTrim(x[2])=="AIB_ALIPIS"})
Local nAliCof    := aScan(aHeader,{|x| AllTrim(x[2])=="AIB_ALICOF"})
Local nAliIPI    := aScan(aHeader,{|x| AllTrim(x[2])=="AIB_ALIIPI"}) 

//PEGA VALORES INFORMADOS
Local nVlrUnit   := aCols[n,nPrUnit]
Local nVlrIcms   := aCols[n,nAliIcm]/100
Local nPercPis   := aCols[n,nAliPis]/100
Local nPercCof   := aCols[n,nAliCof]/100
Local nPerIpi    := aCols[n,nAliIPI]/100


//CALCULO MANUAL
If nPerIpi > 0
    nVlrSemIpi := nVlrUnit * (1-nPerIpi)
    nVlrAlt    := nVlrSemIpi * (1-nVlrIcms-nPercPis-nPercCof)  
    nRet :=  nVlrAlt+(nVlrUnit-nVlrSemIpi)
Else
    nRet :=  nVlrUnit * (1-nVlrIcms-nPercPis-nPercCof)
EndIf

//FIM CALCULO MANUAL 
RestArea(aAreaAIA)
RestArea(aAreaAIB)
RestArea(aArea)

Return nRet
//-------------------------------------------------------------------
/*/{Protheus.doc} CalcImpPad
Calculo dos impostos do produto pelas funcoes padroes do Protheus
@author  Samuel Schneider
@since   08/05/19
@version 1.0
/*/
//-------------------------------------------------------------------
User Function CalcImpPad()

    Local aTitles    := {'Impostos'}	//"Impostos"
    Local nX         := 0
    Local nPrcLista  := 0
    Local nValMerc   := 0
    Local nDesconto  := 0
    Local nAcresFin  := 0
    Local nQtdPeso   := 0
    Local nItem      := 0
    Local oDlg		 := NIL
    Local oFolder	 := NIL
    Local nBkp       := n
    Local aRet       := {}

    Local nCodPro    := aScan(aHeader,{|x| AllTrim(x[2])=="AIB_CODPRO"}) 
    Local nPrUnit    := aScan(aHeader,{|x| AllTrim(x[2])=="AIB_PRCCOM"}) 

    //Posiciona Registros
    DbSelectArea("SA2")
    DbSetOrder(1)

    MsSeek(xFilial("SA2")+M->AIA_CODFOR+M->AIA_LOJFOR)
    
    aRet := u_UltimaCompra(aCols[n,nCodPro]) 
    
    If !Empty(aRet)
        cTes := aRet[1] //TES USADA NA ULTIMA COMPRA DO PRODUTO.
        //Inicializa a funcao fiscal
        MaFisSave()
        MaFisEnd()

        MaFisIni(M->AIA_CODFOR,; 				// 1-Codigo Fornecedor
                M->AIA_LOJFOR,; 				// 2-Loja Fornecedor
                "F",; 							// 3-F:Fornecedor
                "N",; 							// 4-Tipo da NF
                Nil,;
                Nil,;
                Nil,;
                Nil,;
                Nil,; 
                "MATA120",; 					// 10-Nome da rotina que esta utilizando a funcao                          
                Nil,;                          
                Nil,;                     
                '')    
        
                SB1->(dbSetOrder(1))
                If SB1->(MsSeek(xFilial("SB1")+aCols[n,nCodPro]))
                    nQtdPeso := 1 * SB1->B1_PESO
                EndIf

                SB2->(dbSetOrder(1))
                SB2->(MsSeek(xFilial("SB2")+SB1->B1_COD+SB1->B1_LOCPAD))
                SF4->(dbSetOrder(1))
                SF4->(MsSeek(xFilial("SF4")+SB1->B1_TE))
                        
                //Calcula o preco de lista
                nPrcLista := aCols[n][nPrUnit]
                nValMerc  := aCols[n][nPrUnit] * 1
                nQtdPeso  := 0
            
                If ( nPrcLista == 0 )
                    nPrcLista := A410Arred(nValMerc/1,"AIA_PRCCOM")
                EndIf
                
                nAcresFin := A410Arred(nPrcLista*SE4->E4_ACRSFIN/100,"D2_PRCVEN")
                nValMerc  += A410Arred(nAcresFin*1,"D2_TOTAL")
                nDesconto := A410Arred(nPrcLista*1,"D2_DESCON")-nValMerc
                nDesconto := IIf(nDesconto==0,0,nDesconto)
                nDesconto := Max(0,nDesconto)
                nPrcLista += nAcresFin
                        
                //Para os outros paises, este tratamento e feito no programas que calculam os impostos.
                //Agrega os itens para a funcao fiscal
                MaFisAdd(SB1->B1_COD,;   	                    // 1-Codigo do Produto ( Obrigatorio )
                        cTes,;	   	// 2-Codigo do TES ( Opcional )
                        1,;    			                        // 3-Quantidade ( Obrigatorio )
                        nPrcLista,;		                        // 4-Preco Unitario ( Obrigatorio )
                        nDesconto,;    	                        // 5-Valor do Desconto ( Opcional )
                        "",;	   		   	                    // 6-Numero da NF Original ( Devolucao/Benef )
                        "",;				                    // 7-Serie da NF Original ( Devolucao/Benef )
                        0,;				                        // 8-RecNo da NF Original no arq SD1/SD2
                        0,;				// 9-Valor do Frete do Item ( Opcional )
                        0,;				// 10-Valor da Despesa do item ( Opcional )
                        0,;				// 11-Valor do Seguro do item ( Opcional )
                        0,;				// 12-Valor do Frete Autonomo ( Opcional )
                        nValMerc,;			// 13-Valor da Mercadoria ( Obrigatorio )
                        0)					// 14-Valor da Embalagem ( Opiconal )
                        
                nQtdPeso := 1 * SB1->B1_PESO

                //Altera peso para calcular frete
                MaFisAlt("IT_PESO",nQtdPeso,n)
                MaFisAlt("IT_PRCUNI",nPrcLista,n)
                MaFisAlt("IT_VALMERC",nValMerc,n)
                
                //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
                //³Tratamento efetuado para atender ao calculo  ³
                //³do FCI.									    ³
                //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
                
                //Incialização manual da variável N para verificar o aCols	
                cF600Cla := CodSitTri()
                MaFisAlt("IT_CLASFIS", cF600Cla,n)				
                
            
        //Monta a tela de exibicao dos valores fiscais
        DEFINE MSDIALOG oDlg TITLE OemToAnsi('Planilha Financeira') FROM 09,00 TO 28,80 //"Planilha Financeira"
        oFolder := TFolder():New(001,001,aTitles,{"HEADER"},oDlg,,,, .T., .F.,315,140)

        //Folder 1
        oImpos := MaFisRodape(1,oFolder:aDialogs[1],,{005,001,310,60},Nil,.F.)
/*
        @ 070,005 SAY RetTitle("F2_FRETE")		SIZE 40,10 PIXEL OF oFolder:aDialogs[1]
        @ 070,105 SAY RetTitle("F2_SEGURO")		SIZE 40,10 PIXEL OF oFolder:aDialogs[1]
        @ 070,205 SAY RetTitle("F2_DESCONT")	SIZE 40,10 PIXEL OF oFolder:aDialogs[1]
        @ 085,005 SAY RetTitle("F2_FRETAUT")	SIZE 40,10 PIXEL OF oFolder:aDialogs[1]
        @ 085,105 SAY RetTitle("F2_DESPESA")	SIZE 40,10 PIXEL OF oFolder:aDialogs[1]
        @ 085,205 SAY RetTitle("F2_VALFAT")		SIZE 40,10 PIXEL OF oFolder:aDialogs[1]
        @ 070,050 MSGET MaFisRet(,"NF_FRETE")		PICTURE PesqPict("SF2","F2_FRETE",16,2)		SIZE 50,07 PIXEL WHEN .F. OF oFolder:aDialogs[1]
        @ 070,150 MSGET MaFisRet(,"NF_SEGURO")  	PICTURE PesqPict("SF2","F2_SEGURO",16,2)	SIZE 50,07 PIXEL WHEN .F. OF oFolder:aDialogs[1]
        @ 070,250 MSGET MaFisRet(,"NF_DESCONTO")	PICTURE PesqPict("SF2","F2_DESCONTO",16,2)	SIZE 50,07 PIXEL WHEN .F. OF oFolder:aDialogs[1]
        @ 085,050 MSGET MaFisRet(,"NF_AUTONOMO")	PICTURE PesqPict("SF2","F2_FRETAUT",16,2)	SIZE 50,07 PIXEL WHEN .F. OF oFolder:aDialogs[1]
        @ 085,150 MSGET MaFisRet(,"NF_DESPESA")		PICTURE PesqPict("SF2","F2_DESPESA",16,2)	SIZE 50,07 PIXEL WHEN .F. OF oFolder:aDialogs[1]
        @ 085,250 MSGET MaFisRet(,"NF_BASEDUP")		PICTURE PesqPict("SF2","F2_VALFAT",16,2)	SIZE 50,07 PIXEL WHEN .F. OF oFolder:aDialogs[1]
        @ 105,005 TO 106,310 PIXEL OF oFolder:aDialogs[1]
        @ 110,005 SAY OemToAnsi('Total da Nota')   SIZE 40,10 PIXEL OF oFolder:aDialogs[1] //"Total da Nota"
        @ 110,050 MSGET MaFisRet(,"NF_TOTAL")      PICTURE PesqPict("SF2","F2_VALBRUT",16,2) 	SIZE 50,07 PIXEL WHEN .F. OF oFolder:aDialogs[1]
        @ 110,270 BUTTON OemToAnsi('Sair')			SIZE 040,11 FONT oFolder:aDialogs[1]:oFont ACTION oDlg:End() OF oFolder:aDialogs[1] PIXEL	//"Sair"

        ACTIVATE MSDIALOG oDlg CENTERED
*/
        MaFisEnd()
        MaFisRestore()

        N := nBkp
    Else
        MsgInfo('Produto Novo','Atenção')
    EndIf


Return .T.
    
