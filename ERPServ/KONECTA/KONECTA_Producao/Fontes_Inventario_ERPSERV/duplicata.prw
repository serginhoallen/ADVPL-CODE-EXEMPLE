
#include 'Protheus.ch'


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma ³ LF13R    ºAutor ³Luis Henrique Robustoº Data ³ 05/10/04   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ DUPLICATA MERCANTIL                                        º±±
±±º          ³ ( Imprime duplicatas mercantil )                           º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Financeiro                                                 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDATA      ³ ANALISTA ³ MOTIVO                                          º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º          ³          ³                                                 º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

User Function LF13R()
Private     lEnd          := .f.,;
          aAreaSE1     := SE1->(GetArea()),;
          aAreaSA1     := SA1->(GetArea()),;
          cPerg          := 'LF13R'

          If     ( ! Pergunte(cPerg,.T.) )
               Return
          Else
               Private     cPrefixo     := mv_par01          // Prefixo do Titulo
               Private     cTitulo          := mv_par02          // Numero do Titulo
               
               IF !EMPTY(MV_PAR03)
               Private     cParcela     := mv_par03          // Parcela
               ELSE
				Private     cParcela     := "   "                  // Parcela               
               ENDIF
               
          EndIf
	         
		 DbSelectArea('SD2')
          SD2->(DbSetOrder(3))
          If     ( ! SD2->(DbSeek(xFilial('SD2') + cTitulo + cPrefixo )) )
               Help('',1,'LF13R',,OemToAnsi('Nota não encontrada.'),1)
               Return .f.
          Else
         DbSelectArea('SB1')
          SB1->(DbSetOrder(1))
          If     ( ! SB1->(DbSeek(xFilial('SB1') + SD2->D2_COD)) )
				 Help('',1,'LF13R',,OemToAnsi('Produto não encontrado.'),1)
               Return .f.                
          Endif
          EndIf
         
		 DbSelectArea('SF2')
          SF2->(DbSetOrder(1))
          If     ( ! SF2->(DbSeek(xFilial('SF2') + cTitulo + cPrefixo)) )
               Help('',1,'LF13R',,OemToAnsi('Nota não encontrada.'),1)
               Return .f.
          EndIf

          	_nValor :=0
		_nImposto:=0
          DbSelectArea('SE1')
          SE1->(DbSetOrder(1))
          If     ( ! SE1->(DbSeek(xFilial('SE1') + cPrefixo + cTitulo + cParcela)) ) 
               Help('',1,'LF13R',,OemToAnsi('Titulo não encontrado.'),1)
               Return .f.
          else

		While !eof() .AND. SE1->E1_FILIAL+SE1->E1_PREFIXO+SE1->E1_NUM+SE1->E1_PARCELA == xFilial('SE1')+cPrefixo+cTitulo+cParcela
		
		IF SE1->E1_TIPO <> "NF "
			_nImposto+= SE1->E1_VALOR
		else
			_nValor+= SE1->E1_VALOR
		endif
		DBSKIP()
		enddo()	    
		
           _nValor := _nValor - _nImposto

          EndIf

	   DbSelectArea('SE1')
          SE1->(DbSetOrder(1))
          If     ( ! SE1->(DbSeek(xFilial('SE1') + cPrefixo + cTitulo + cParcela+"NF ")) ) 
               Help('',1,'LF13R',,OemToAnsi('Titulo não encontrado.'),1)
               Return .f.
          EndIf


          //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
          //³Executa a rotina de impressao de recibo.³
          //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
          Processa({ |lEnd| xPrintRel(),OemToAnsi('Imprimindo duplicata.')}, OemToAnsi('Aguarde...'))
          
          //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
          //³Restaura a area anterior ao processamento. !³
          //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
          RestArea(aAreaSE1)
          RestArea(aAreaSA1)

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma ³ xPrintRelºAutor ³Luis Henrique Robustoº Data ³ 10/09/04   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Imprime a Duplicata...                                    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Funcao Principal                                           º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDATA      ³ ANALISTA ³ MOTIVO                                          º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º          ³          ³                                                 º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function xPrintRel()
Local      cFileLogo,cFileAssin     := '',;
          cStartPath     := "p:\logo\"   //Alterei de c:\microsiga\ para p:\logo\
         
Local i:=1700
Local Texto:='ASSINATURA DO CEDENTE'


Private     oPrint          := TMSPrinter():New(OemToAnsi('Duplicata Mercantil')),;
          oFont07          := TFont():New('Courier New',07,07,,.F.,,,,.T.,.F.),;
          oFont08          := TFont():New('Courier New',08,08,,.F.,,,,.T.,.F.),;
          oFont09          := TFont():New('Tahoma',09,09,,.F.,,,,.T.,.F.),;
          oFont10          := TFont():New('Tahoma',10,10,,.F.,,,,.T.,.F.),;
          oFont10n     := TFont():New('Courier New',10,10,,.T.,,,,.T.,.F.),;
          oFont11          := TFont():New('Tahoma',11,11,,.F.,,,,.T.,.F.),;
          oFont12          := TFont():New('Tahoma',12,12,,.T.,,,,.T.,.F.),;
          oFont14          := TFont():New('Tahoma',14,14,,.T.,,,,.T.,.F.),;
          oFont15          := TFont():New('Courier New',15,15,,.T.,,,,.T.,.F.),;
          oFont18          := TFont():New('Arial',18,18,,.T.,,,,.T.,.T.),;
          oFont16          := TFont():New('Arial',16,16,,.T.,,,,.T.,.F.)
          oFont22          := TFont():New('Arial',22,22,,.T.,,,,.T.,.F.)

Private     nColuna      := 1,;          // Controla a coluna por extenso
          nLinha          := 1230          // Controla a linha por extenso

	    //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
          //³Posiciona nos arquivos necessarios. !³
          //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

          DbSelectArea('SA1')
          SA1->(DbSetOrder(1))
          If     ! SA1->(DbSeek(xFilial('SA1')+SF2->(F2_CLIENTE+F2_LOJA)))
               Help('',1,'REGNOIS')
               Return .f.
          EndIf



          //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
          //³Define que a impressao deve ser RETRATO³
          //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
          oPrint:SetPortrait()

          //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
          //³Inicia a montagem da impressao.³
          //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
          oPrint:StartPage()

          oPrint:Box(0030,0040,0500,1200)
          oPrint:Box(0030,1230,0500,2300)

          cFileLogo     := cStartPath + 'logo.bmp'

          //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
          //³Imprime o cabecalho da empresa. !³
          //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
          oPrint:SayBitmap(040,100,cFileLogo,500,280) // 1050,260)  //Alterei de 570 para 500 e de 340 para 280
          oPrint:Say(0360,075,Padr(Upper(AllTrim(SM0->M0_NOMECOM)),200),oFont11)
          oPrint:Say(0415,075,"Rua Líbero Badaró, 377" + " - " + "4º andar" + " - " + "CEP 01009-906" +  " - " + "São Paulo"+'  -  '+AllTrim(SM0->M0_ESTCOB),oFont10)  
	      oPrint:Say(0450,075,"Tel.: 55 11 3242-1353 " + " Fax.: 55 11 3107-8729 "+ " - " + "www.uranet.com.br",oFont10)  //Exclui o DDD 11 nas opções de Tel: e Fax:
          
          oPrint:Say(050,1600,"FATURA",oFont12) //Alterado de DUPLICATA para FATURA
          oPrint:Say(115,1300, "Municipio de São Paulo     Estado de São Paulo",oFont10)
          oPrint:Say(180,1300, "Inscrição no CNPJ......:      N." + " "+ TransForm(SM0->M0_CGC,'@R 99.999.999/9999-99'),oFont10)
          oPrint:Say(245,1300, "Inscrição no CCM ......:      N. 2.896.025-4",oFont10)
          oPrint:Say(310,1300, "Natureza da Operação.:     PREST. SERVIÇO",oFont10)
          oPrint:Say(375,1300, "Prestação de Serviço..:    "+ "  " + AllTrim(SB1->B1_DESC),oFont10)
          oPrint:Say(440,1300,OemToAnsi('Emissão: '),oFont10)
          oPrint:Say(440,1500,Dtoc(SE1->E1_EMISSAO),oFont10)
          //oPrint:Say(440,2050,OemToAnsi('1a VIA'),oFont10)

          //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
          //³Imprime as Faturas/Duplicatas³
          //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

          oPrint:Box(0530,0040,0730,1800)
          oPrint:Line(0530,1230,0730,1230) // Linha Vertical  //Alteradp de oPrint:Line(0530,1400,0730,1400) para oPrint:Line(0530,1230,0730,1230)
          //oPrint:Line(0530,0680,0730,0680) // Linha horizontal
          oPrint:Line(0580,0650,0730,0650) // Linha horizontal // Alterado de oPrint:Line(0580,0320,0730,0320) para oPrint:Line(0580,0650,0730,0650)
          //oPrint:Line(0580,1040,0730,1040) // Linha horizontal
          oPrint:Line(0580,0040,0580,1230) // Linha horizontal // Linha horizontal // Alterado de oPrint:Line(0580,0040,0580,1400) para oPrint:Line(0580,0650,0730,0650)
          oPrint:Line(0630,0040,0630,1800) // Linha horizontal
          oPrint:Say(0534,0585,OemToAnsi('FATURA'),oFont11) //Alterado de oPrint:Say(0534,0265,OemToAnsi('FATURA'),oFont11) para oPrint:Say(0534,0585,OemToAnsi('FATURA'),oFont11)
          oPrint:Say(0588,0265,OemToAnsi('VALOR R$'),oFont10) //Alterado de oPrint:Say(0588,0110,OemToAnsi('VALOR R$'),oFont10 para oPrint:Say(0588,0265,OemToAnsi('VALOR R$'),oFont10)
          oPrint:Say(0665,0175,TransForm(_nValor,'@E 99,999,999.99'),oFont12) // Alterado de oPrint:Say(0665,055,TransForm(_nValor,'@E 99,999,999.99'),oFont11) para oPrint:Say(0665,0175,TransForm(_nValor,'@E 99,999,999.99'),oFont12)        //Alterei de @R para @E //Alterado de 999,999.99 para 99,999,999.99  //Alterado de 100 para 55
          oPrint:Say(0588,0880,OemToAnsi('NÚMERO'),oFont10) // Alterado oPrint:Say(0588,0430,OemToAnsi('NÚMERO'),oFont10) para oPrint:Say(0588,0880,OemToAnsi('NÚMERO'),oFont10)
          //oPrint:Say(0665,0400,AllTrim(SF2->F2_NFELETR),oFont11)  // Alterado de 450 para 400  //Comando utilizado antes da inclusão do comando abaixo
          oPrint:Say(0665,0850,AllTrim(SF2->F2_NFELETR)+Iif(!Empty(SE1->E1_PARCELA),'-'+AllTrim(SE1->E1_PARCELA),''),oFont11) // Alterado de oPrint:Say(0665,0400,AllTrim(SF2->F2_NFELETR)+Iif(!Empty(SE1->E1_PARCELA),'-'+AllTrim(SE1->E1_PARCELA),''),oFont11) para  oPrint:Say(0665,0850,AllTrim(SF2->F2_NFELETR)+Iif(!Empty(SE1->E1_PARCELA),'-'+AllTrim(SE1->E1_PARCELA),''),oFont11)  //Incluido para que apareça a Parcela 

          //oPrint:Say(0534,0920,OemToAnsi('DUPLICATA'),oFont11)
          //oPrint:Say(0588,0785,OemToAnsi('VALOR R$'),oFont10)    // Alterado de 800 para 785
          //oPrint:Say(0665,0730,TransForm(_nValor,'@E 99,999,999.99'),oFont11)     //Alterei de @R para @E //Alterado de 999,999.99 para 99,999,999.99  // Alterado de 0790 para 730
          //oPrint:Say(0588,1125,OemToAnsi('Nº de Ordem'),oFont10)  // Alterado de 1135 para 1125
 //          oPrint:Say(0665,1135,AllTrim(SE1->E1_NUM)+Iif(!Empty(SE1->E1_PARCELA),'-'+AllTrim(SE1->E1_PARCELA),'-A'),oFont11)
		  //oPrint:Say(0665,1135,AllTrim(SF2->F2_NFELETR),oFont11) //Comando utilizado antes da inclusão do comando abaixo
          //oPrint:Say(0665,1135,AllTrim(SF2->F2_NFELETR)+Iif(!Empty(SE1->E1_PARCELA),'-'+AllTrim(SE1->E1_PARCELA),''),oFont11)  //Incluido para que apareça a Parcela                                                                                                                                                                                                 


          oPrint:Say(0550,1400,OemToAnsi('VENCIMENTO'),oFont11) // Alterado de oPrint:Say(0550,1470,OemToAnsi('VENCIMENTO'),oFont11) para oPrint:Say(0550,1400,OemToAnsi('VENCIMENTO'),oFont11)
          oPrint:Say(0660,1420,Dtoc(SE1->E1_VENCTO),oFont11) // Alterado de oPrint:Say(0660,1500,Dtoc(SE1->E1_VENCTO),oFont11) para oPrint:Say(0660,1420,Dtoc(SE1->E1_VENCTO),oFont11)

          oPrint:Box(0530,1830,0730,2300)
          oPrint:Say(0535,1870,OemToAnsi('Para uso da Instituição'),oFont08)
          oPrint:Say(0570,1870,OemToAnsi('Financeira.'),oFont08)

          //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
          //³Box das assinaturas. !!³
          //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
          oPrint:Box(0760,0040,1600,0580)
          
          //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
          //³Dados do Cliente.³
          //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
          oPrint:Box(0760,0610,1200,2300)
          oPrint:Say(0800,0620,OemToAnsi('Nome do Sacado:'),oFont10)
          oPrint:Say(0800,0950,SA1->A1_NOME,oFont11)
          oPrint:Say(0870,0620,OemToAnsi('Endereço:'),oFont10)
          oPrint:Say(0870,0950,SA1->A1_END,oFont11)
          oPrint:Say(0940,0620,OemToAnsi('Município/U.F.:'),oFont10)
          oPrint:Say(0940,0950,AllTrim(SA1->A1_MUN)+'/'+AllTrim(SA1->A1_EST),oFont11)
          oPrint:Say(0940,1700,OemToAnsi('CEP:'),oFont10)
          oPrint:Say(0940,1850,TransForm(SA1->A1_CEP,'@R 99.999-999'),oFont11)  
          oPrint:Say(1010,0620,OemToAnsi('Praça Pagto/U.F.:'),oFont10)
          oPrint:Say(1010,0950,AllTrim(SA1->A1_MUN)+'/'+AllTrim(SA1->A1_EST),oFont11)
          oPrint:Say(1080,0620,OemToAnsi('CNPJ/CPF:'),oFont10)
          If     ( Len(AllTrim(SA1->A1_CGC)) <> 14 )
               oPrint:Say(1080,0950,TransForm(SA1->A1_CGC,'@R 999.999.999-99'),oFont11)
          Else
               oPrint:Say(1080,0950,TransForm(SA1->A1_CGC,'@R 99.999.999/9999-99'),oFont11)
          EndIf
          oPrint:Say(1080,1600,OemToAnsi('Inscr.Est.:'),oFont10)
          oPrint:Say(1080,1850,SA1->A1_INSCR,oFont11)
          oPrint:Say(1150,0620,OemToAnsi('Inscr.Mun.:'),oFont10)
          oPrint:Say(1150,0950,SA1->A1_INSCRM,oFont11)


          //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
          //³Valor por Extenso ³
          //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
          oPrint:Box(1230,0610,1350,2300)
          oPrint:Line(1230,0750,1350,0750)
          oPrint:Say(1250,0635,OemToAnsi('VALOR'),oFont08)
          oPrint:Say(1280,0640,OemToAnsi('POR'),oFont08)
          oPrint:Say(1310,0625,OemToAnsi('EXTENSO'),oFont08)
          cExtenso := AllTrim(Extenso(_nValor))
          While     ( nColuna < Len(cExtenso) )
                    oPrint:Say(nLinha,0800,SubStr(OemToAnsi(cExtenso),nColuna,55),oFont11)
                    nColuna += 55
                    nLinha += 40
          End

          //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
          //³Rodape da duplicata !³
          //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
          oPrint:Box(1380,0610,1600,2300)
          oPrint:Say(1400,0620,OemToAnsi('Reconheço(emos) a exatidão desta FATURA DE PRESTAÇÃO DE SERVIÇOS na Importância acima que pagarei(emos) à'),oFont07) //Alterei de Venda Mercantil para DE PRESTAÇÃO DE SERVIÇOS e oFont09 para oFont07
          oPrint:Say(1435,0620,Upper(AllTrim(SM0->M0_NOMECOM)) + OemToAnsi(', ou a sua ordem na praça e vencimentos indicados.'),oFont07,)   //Alterei oFont09 para oFont07
          oPrint:Say(1500,0620,'Em ________/________/________.',oFont11)
          oPrint:Say(1560,0800,OemToAnsi('Data do Aceite'),oFont07)                           //Alterei oFont09 para oFont07
          oPrint:Say(1500,1500,'__________________________________',oFont11)
          oPrint:Say(1560,1700,OemToAnsi('Assinatura do Sacado'),oFont07)                 //Alterei oFont09 para oFont07

         
          oPrint:Say(1655,0040,OemToAnsi('-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------'),oFont07)                 //Incluido uma linda pontilhada
// Starting test

          oPrint:Box(i+30,0040,i+0500,1200)
          oPrint:Box(i+30,1230,i+0500,2300)

          cFileLogo     := cStartPath + 'logo.bmp'


          //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
          //³Imprime o cabecalho da empresa. !³
          //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
          oPrint:SayBitmap(i+040,100,cFileLogo,500,280) // 1050,260)             //Alterei de 570 para 500 e de 340 para 280
          oPrint:Say(i+0360,0075,Padr(Upper(AllTrim(SM0->M0_NOMECOM)),200),oFont11)
          oPrint:Say(i+0415,0075,"Rua Líbero Badaró, 377" + " - " + "4° andar" + " - " + "CEP 01009-906" +  " - " + "São Paulo" +'  -  '+AllTrim(SM0->M0_ESTCOB),oFont10)  
	      oPrint:Say(i+0450,0075,"Tel.: 55 11 3242-1353 " + " Fax.: 55 11 3107-8729 "+ " - " + "www.uranet.com.br",oFont10)  //Exclui o DDD 11 nas opções de Tel: e Fax:
          
          oPrint:Say(i+050,1500,"D U P L I C A T A",oFont12)
          oPrint:Say(i+115,1300, "Municipio de São Paulo     Estado de São Paulo",oFont10)
          oPrint:Say(i+180,1300, "Inscrição no CNPJ......:      N." + " "+ TransForm(SM0->M0_CGC,'@R 99.999.999/9999-99'),oFont10)
          oPrint:Say(i+245,1300, "Inscrição no CCM ......:      N. 2.896.025-4",oFont10)
          oPrint:Say(i+310,1300, "Natureza da Operação.:     PREST. SERVIÇO",oFont10)
          oPrint:Say(i+375,1300, "Prestação de Serviço..:    "+ "  " + AllTrim(SB1->B1_DESC),oFont10)
          oPrint:Say(i+440,1300,OemToAnsi('Emissão: '),oFont10)
          oPrint:Say(i+440,1500,Dtoc(SE1->E1_EMISSAO),oFont10)
          //oPrint:Say(i+440,2050,OemToAnsi('2a VIA'),oFont10)

          //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
          //³Imprime as Faturas/Duplicatas³
          //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
          oPrint:Box(i+530,0040,i+0730,1800)
          oPrint:Line(i+530,1230,i+0730,1230) // Linha Vertical // Alterado de oPrint:Line(i+530,1400,i+0730,1400) para oPrint:Line(i+530,1230,i+0730,1230)
          //oPrint:Line(i+530,0680,i+0730,0680) // Linha horizontal
          //oPrint:Line(i+580,0320,i+0730,0320) // Linha horizontal
          oPrint:Line(i+580,0650,i+0730,0650) // Linha horizontal   // Alterado de oPrint:Line(i+580,0040,i+0580,1400) para  oPrint:Line(i+580,0650,i+0730,0650)
          oPrint:Line(i+580,0040,i+0580,1230) // Linha horizontal   // Alterado de oPrint:Line(i+580,0040,i+0580,1400) para  oPrint:Line(i+580,0040,i+0580,1230)
          oPrint:Line(i+630,0040,i+0630,1800) // Linha horizontal  
          //oPrint:Say(i+534,0265,OemToAnsi('FATURA'),oFont11)
          //oPrint:Say(i+588,0110,OemToAnsi('VALOR R$'),oFont10)
          //oPrint:Say(i+665,0055,TransForm(_nValor,'@E 99,999,999.99'),oFont11)    //Alterei de @R para @E  //Alterado de 999,999.99 para 99,999,999.99  // Alterado de 0100 para 0055
          //oPrint:Say(i+588,0430,OemToAnsi('NÚMERO'),oFont10)  // Alterado de 450 para 430
          //oPrint:Say(i+665,0400,AllTrim(SF2->F2_NFELETR),oFont11)  // Alterado de 450 para 400  //Comando utilizado antes da inclusão do comando abaixo
          //oPrint:Say(i+665,0400,AllTrim(SF2->F2_NFELETR)+Iif(!Empty(SE1->E1_PARCELA),'-'+AllTrim(SE1->E1_PARCELA),''),oFont11)  //Incluido para que apareça a Parcela                                                                                                                                                                                                 

          oPrint:Say(i+534,0580,OemToAnsi('DUPLICATA'),oFont11)  // Alterado de oPrint:Say(i+534,0920,OemToAnsi('DUPLICATA'),oFont11) para   oPrint:Say(i+534,0580,OemToAnsi('DUPLICATA'),oFont11)
          oPrint:Say(i+588,0265,OemToAnsi('VALOR R$'),oFont10)  // Alterado de  oPrint:Say(i+588,0785,OemToAnsi('VALOR R$'),oFont10)  para oPrint:Say(i+588,0265,OemToAnsi('VALOR R$'),oFont10)
          oPrint:Say(i+665,0175,TransForm(_nValor,'@E 99,999,999.99'),oFont12)   // Altaerado de oPrint:Say(i+665,0730,TransForm(_nValor,'@E 99,999,999.99'),oFont11) para  oPrint:Say(i+665,0175,TransForm(_nValor,'@E 99,999,999.99'),oFont12)   //Alterei de @R para @E //Alterado de 999,999.99 para 99,999,999.99  // Alterado de 0790 para 730
          oPrint:Say(i+588,0860,OemToAnsi('Nº de Ordem'),oFont10)// Alterado de  oPrint:Say(i+588,1125,OemToAnsi('Nº de Ordem'),oFont10)  para oPrint:Say(i+588,0860,OemToAnsi('Nº de Ordem'),oFont10)
          //oPrint:Say(i+665,1135,AllTrim(SF2->F2_NFELETR),oFont11)  //Comando utilizado antes da inclusão do comando abaixo
          oPrint:Say(i+665,850,AllTrim(SF2->F2_NFELETR)+Iif(!Empty(SE1->E1_PARCELA),'-'+AllTrim(SE1->E1_PARCELA),''),oFont11) // Alterado de oPrint:Say(i+665,1135,AllTrim(SF2->F2_NFELETR)+Iif(!Empty(SE1->E1_PARCELA),'-'+AllTrim(SE1->E1_PARCELA),''),oFont11)  para  oPrint:Say(i+665,850,AllTrim(SF2->F2_NFELETR)+Iif(!Empty(SE1->E1_PARCELA),'-'+AllTrim(SE1->E1_PARCELA),''),oFont11)//Incluido para que apareça a Parcela                                                                                                                                                                                                 

          oPrint:Say(i+550,1400,OemToAnsi('VENCIMENTO'),oFont11) // Alterado de oPrint:Say(i+550,1470,OemToAnsi('VENCIMENTO'),oFont11)   para oPrint:Say(i+550,1400,OemToAnsi('VENCIMENTO'),oFont11)
          oPrint:Say(i+660,1420,Dtoc(SE1->E1_VENCTO),oFont11) // Alterado de  oPrint:Say(i+660,1500,Dtoc(SE1->E1_VENCTO),oFont11)   para    oPrint:Say(i+660,1420,Dtoc(SE1->E1_VENCTO),oFont11)

          oPrint:Box(i+530,1830,i+0730,2300)
          oPrint:Say(i+535,1870,OemToAnsi('Para uso da Instituição'),oFont08)
          oPrint:Say(i+570,1870,OemToAnsi('Financeira.'),oFont08)

          //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
          //³Box das assinaturas. !!³
          //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
          oPrint:Box(i+760,0040,i+1600,0580)

          //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
          //³Dados do Cliente.³
          //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
           oPrint:Box(i+760,0610,i+1200,2300)
          oPrint:Say(i+800,0620,OemToAnsi('Nome do Sacado:'),oFont10)
          oPrint:Say(i+800,0950,SA1->A1_NOME,oFont11)
          oPrint:Say(i+870,0620,OemToAnsi('Endereço:'),oFont10)
          oPrint:Say(i+870,0950,SA1->A1_END,oFont11)
          oPrint:Say(i+940,0620,OemToAnsi('Município/U.F.:'),oFont10)
          oPrint:Say(i+940,0950,AllTrim(SA1->A1_MUN)+'/'+AllTrim(SA1->A1_EST),oFont11)
          oPrint:Say(i+940,1700,OemToAnsi('CEP:'),oFont10)
          oPrint:Say(i+940,1850,TransForm(SA1->A1_CEP,'@R 99.999-999'),oFont11)
          oPrint:Say(i+1010,0620,OemToAnsi('Praça Pagto/U.F.:'),oFont10)
          oPrint:Say(i+1010,0950,AllTrim(SA1->A1_MUN)+'/'+AllTrim(SA1->A1_EST),oFont11)
          oPrint:Say(i+1080,0620,OemToAnsi('CNPJ/CPF:'),oFont10)
          If     ( Len(AllTrim(SA1->A1_CGC)) <> 14 )
               oPrint:Say(i+1080,0950,TransForm(SA1->A1_CGC,'@R 999.999.999-99'),oFont11)
          Else
               oPrint:Say(i+1080,0950,TransForm(SA1->A1_CGC,'@R 99.999.999/9999-99'),oFont11)
          EndIf
          oPrint:Say(i+1080,1600,OemToAnsi('Inscr.Est.:'),oFont10)
          oPrint:Say(i+1080,1850,SA1->A1_INSCR,oFont11)
          oPrint:Say(i+1150,0620,OemToAnsi('Inscr.Mun.:'),oFont10)
          oPrint:Say(i+1150,0950,SA1->A1_INSCRM,oFont11)

          //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
          //³Valor por Extenso ³
          //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
          nColuna := 1   
          nLinha:= 1230
          oPrint:Box(i+1230,0610,i+1350,2300)
          oPrint:Line(i+1230,0750,i+1350,0750)
          oPrint:Say(i+1250,0635,OemToAnsi('VALOR'),oFont08)
          oPrint:Say(i+1280,0640,OemToAnsi('POR'),oFont08)
          oPrint:Say(i+1310,0625,OemToAnsi('EXTENSO'),oFont08)
          cExtenso := AllTrim(Extenso(_nValor))
          While     ( nColuna < Len(cExtenso) )
                    oPrint:Say(i+nLinha,0800,SubStr(OemToAnsi(cExtenso),nColuna,55),oFont11)
                    nColuna += 55
                    nLinha += 40
          End

          //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
          //³Rodape da duplicata !³
          //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
          oPrint:Box(i+1380,0610,i+1600,2300)
          oPrint:Say(i+1400,0620,OemToAnsi('Reconheço(emos) a exatidão desta DUPLICATA DE PRESTAÇÃO DE SERVIÇOS na Importância acima que pagarei(emos) à'),oFont07)   //Alterei de Venda Mercantil para DE PRESTAÇÃO DE SERVIÇOS e oFont09 para oFont07
          oPrint:Say(i+1435,0620,Upper(AllTrim(SM0->M0_NOMECOM)) + OemToAnsi(', ou a sua ordem na praça e vencimentos indicados.'),oFont07)   //Alterei oFont09 para oFont07
          oPrint:Say(i+1500,0620,'Em ________/________/________.',oFont11)
          oPrint:Say(i+1560,0800,OemToAnsi('Data do Aceite'),oFont07)                //Alterei oFont09 para oFont07
          oPrint:Say(i+1500,1500,'__________________________________',oFont11)
          oPrint:Say(i+1560,1700,OemToAnsi('Assinatura do Sacado'),oFont07)     //Alterei oFont09 para oFont07

          //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
          //³Imprime em Video, e finaliza a impressao. !³
          //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ     
          oPrint:Preview()
          oPrint:EndPage()

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma ³ AjustaSX1ºAutor ³Luis Henrique Robustoº Data ³ 10/09/04   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Ajusta o SX1 - Arquivo de Perguntas..                      º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Funcao Principal                                           º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDATA      ³ ANALISTA ³ MOTIVO                                          º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º          ³          ³                                                 º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function AjustaSX1(cPerg)
Local     aRegs   := {},;
          _sAlias := Alias(),;
          nX

          //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
          //³Campos a serem grav. no SX1³
          //³aRegs[nx][01] - X1_GRUPO   ³
          //³aRegs[nx][02] - X1_ORDEM   ³
          //³aRegs[nx][03] - X1_PERGUNTE³
          //³aRegs[nx][04] - X1_PERSPA ³
          //³aRegs[nx][05] - X1_PERENG ³
          //³aRegs[nx][06] - X1_VARIAVL ³
          //³aRegs[nx][07] - X1_TIPO    ³
          //³aRegs[nx][08] - X1_TAMANHO ³
          //³aRegs[nx][09] - X1_DECIMAL ³
          //³aRegs[nx][10] - X1_PRESEL ³
          //³aRegs[nx][11] - X1_GSC     ³
          //³aRegs[nx][12] - X1_VALID   ³
          //³aRegs[nx][13] - X1_VAR01   ³
          //³aRegs[nx][14] - X1_DEF01   ³
          //³aRegs[nx][15] - X1_DEF02   ³
          //³aRegs[nx][16] - X1_DEF03   ³
          //³aRegs[nx][17] - X1_F3      ³
          //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

          //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
          //³Cria uma array, contendo todos os valores...³
          //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
          aAdd(aRegs,{cPerg,'01','Prefixo            ?','Prefixo            ?','Prefixo            ?','mv_ch1','C', 3,0,0,'G','','mv_par01','','','',''})
          aAdd(aRegs,{cPerg,'02','Numero             ?','Numero             ?','Numero             ?','mv_ch2','C', 6,0,1,'G','','mv_par02','','','',''})
          aAdd(aRegs,{cPerg,'03','Parcela            ?','Parcela            ?','Parcela            ?','mv_ch3','C', 2,0,1,'G','','mv_par03','','','',''})

          DbSelectArea('SX1')
          SX1->(DbSetOrder(1))

          For nX:=1 to Len(aRegs)
               If     ( ! SX1->(DbSeek(aRegs[nx][01]+aRegs[nx][02])) )
                    If     RecLock('SX1',.T.)
                         Replace X1_GRUPO     With aRegs[nx][01]
                         Replace X1_ORDEM        With aRegs[nx][02]
                         Replace X1_PERGUNTE     With aRegs[nx][03]
                         Replace X1_PERSPA     With aRegs[nx][04]
                         Replace X1_PERENG     With aRegs[nx][05]
                         Replace X1_VARIAVL     With aRegs[nx][06]
                         Replace X1_TIPO          With aRegs[nx][07]
                         Replace X1_TAMANHO     With aRegs[nx][08]
                         Replace X1_DECIMAL     With aRegs[nx][09]
                         Replace X1_PRESEL     With aRegs[nx][10]
                         Replace X1_GSC          With aRegs[nx][11]
                         Replace X1_VALID     With aRegs[nx][12]
                         Replace X1_VAR01     With aRegs[nx][13]
                         Replace X1_DEF01     With aRegs[nx][14]
                         Replace X1_DEF02     With aRegs[nx][15]
                         Replace X1_DEF03     With aRegs[nx][16]
                         Replace X1_F3        With aRegs[nx][17]
                         MsUnlock('SX1')
                    Else
                         Help('',1,'')
                    EndIf     
               Endif
          Next nX

Return