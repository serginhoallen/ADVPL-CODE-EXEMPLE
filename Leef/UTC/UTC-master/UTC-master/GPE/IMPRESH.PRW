#INCLUDE "Protheus.CH"
#INCLUDE "IMPRESH.CH"
#INCLUDE "MSOLE.CH"
#DEFINE   nColMax	2264
#DEFINE   nLinMax  2900
#define DMPAPER_A4 9
 // A4 210 x 297 mm
/* 
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³IMPRESW   ºAutor  ³Wagner Montenegro            º Data ³  15/12/2010 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Impressao da Rescisao em modo Grafico Homolognet                     º±±
±±º          ³                                                                     º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP6                                                                 º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±  
±±³                ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data     ³ BOPS/FNC  ³  Motivo da Alteracao                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±|            ³          ³           ³                                            |±±
±±³Mauricio MR ³07/02/2011³002412/2011³Ajuste para forcar a impressao do campo 71  ³±±
±±³Mauricio MR ³16/02/2011³002361/2011³Ajuste no laco de impressao do campo 95 - Ou³±±
±±³            ³          ³           ³tras verbas.								   ³±±
±±³Mauricio MR ³16/02/2011³003385/2011³Ajuste p/ obter adequadamente remuneracao do³±±
±±³            ³          ³           ³mes anterior ao afastamento (campo 23).     ³±±
±±³Kelly Soares³12/04/2011³006161/2011³Alteracoes para impressao de ferias por     ³±±
±±³            ³          ³           ³periodos aquisitivos - homolognet.          ³±±
±±³            ³          ³           ³Horas extras ordenadas por percentual.      ³±±
±±³Kelly Soares³17/05/2011³006161/2011³Ajuste no campo 27-Cod Afastamento para pagi³±±
±±³            ³          ³           ³nar codigo de saque. Quando nao houver codi-³±±
±±³            ³          ³           ³go valido, pagina NAO.                      ³±±
±±³Mauricio MR ³22/06/2011³015039/2011³Ajuste para descontar as verbas de descontos³±±
±±³            ³          ³           ³no saldo de salario qdo solicitado.		   ³±±
±±³Renata Elena³04/07/2011³013875/2011³Ajuste na paginacao da qtd de horas do      ³±±
±±³            ³          ³           ³adicional noturno p\paginar com 2 decimais  ³±±
±±³Mauricio MR ³27/07/2011³016361/2011³Ajuste p/ iniciar a numeracao dos descontos ³±±
±±³            ³          ³           ³denominados "Outros" em '115'.			   ³±±
±±³            ³          ³017899/2011³Ajuste p/ deduzir do saldo de salario dedu- ³±±
±±³            ³          ³           ³coes determinadas na parametrizacao da roti-³±±
±±³            ³          ³           ³na , mesmo que o total de deducoes seja i-  ³±±
±±³            ³          ³           ³gual ao saldo de salario.				   ³±±
±±³            ³          ³           ³Realizados ajustes para considerar a confi- ³±± 
±±³            ³          ³           ³guração do parametro que determina a impres-³±± 
±±³            ³          ³           ³são da data de homologação no campo 154 do  ³±± 
±±³            ³          ³           ³TRCT.                                       ³±± 
±±³Renata Elena³25/08/2011³022030/2011³Ajuste na paginacao do item 66.ferias inde- ³±±
±±³            ³          ³           ³nizadas, mesmo que funcionario nao tenha.   ³±±
±±³Allyson M   ³09/09/2011³021625/2011³Ajuste no desconto de valores no campo 50.  ³±±
±±³            ³          ³           ³Caso o valor desconto ultrapasse o saldo do ³±±
±±³            ³          ³           ³salario, zera o saldo no campo 50 e exibe   ³±±
±±³            ³          ³           ³as verbas em Deducoes com valor descontado. ³±±
±±³Allyson M   ³16/09/2011³024155/2011³Ajuste no desconto de valores no campo 50.  ³±±
±±³            ³          ³           ³Caso as verbas informadas sejam em horas,   ³±±
±±³            ³          ³           ³efetua a conversao em dias, conforme horas/ ³±±
±±³            ³          ³           ³dia do cadastro do funcionario. 			   ³±±
±±³Allyson M   ³06/12/2011³031461/2011³Ajuste na somatoria dos avos das ferias pro-³±±
±±³            ³          ³     TEDGA4³porcionais e indenizadas p/ considerar os   ³±±
±±³            ³          ³           ³das medias, quando nao ha o id de ferias.   ³±±
±±³Allyson M   ³08/12/2011³031755/2011³Ajuste na impressao do campo 66 - Ferias    ³±±
±±³            ³          ³     TEDRWQ³vencidas p/ fazer o controle nos dias venci-³±±
±±³            ³          ³           ³dos e nao proporcionais.      			   ³±±
±±³Allyson M   ³27/12/2011³033415/2011³Ajuste na somatoria dos avos do 13o. propor-³±±
±±³            ³          ³     TEGCPO³cionais p/ considerar os avos das medias    ³±±
±±³            ³          ³           ³quando nao ha o id de 13o.   			   ³±±
±±³Allyson M   ³06/01/2012³000513/2012³Ajustes p/ aumentar o tamanho do fonte uti- ³±±
±±³            ³          ³     TEHQDB³lizado p/ melhor legibilidade.    		   ³±±
±±³Leandro Dr. ³02/02/2012³002790/2012³Inclusao do Termo de Quitacao de Rescisao de³±±
±±³            ³          ³     TELSO6³acordo com Portaria 2.685 do MTE. 		   ³±±
±±³Leandro Dr. ³04/04/2012³           ³Inclusao do Termo de Homologacao de Rescisao³±±
±±³            ³          ³     TETNUX³de acordo com Portaria 2685 do MTE.   	   ³±±
±±³Mauricio MR ³11/04/2012³008451/2012³Ajuste para recuperar o salario anterior ao ³±±
±±|            |          |TETIB0	  |afastamento (campo 23 do TRCT) . 		   ³±±
±±³Leandro Dr. ³20/04/2012³           ³Ajuste para no codigo de afastamento conside³±±
±±³            ³          ³     TEWGER³rar o cadastro do parametro 32.       	   ³±±
±±³Leandro Dr. ³21/05/2012³           ³Ajuste para suprimir item "Formalizacao da  ³±±
±±³            ³          ³     TFAOA6³rescisao" do TRCT.                    	   ³±±
±±³Gustavo M.  ³25/06/2012³           ³Ajuste para adicionar a qtde de dias de av  ³±±
±±³            ³          ³     TFEUHX³previo - campo 69 - Legislacao.         	   ³±±
±±³Allyson M.  ³23/07/2012³           ³Ajustes diversos para adequacao da portaria ³±±
±±³            ³          ³     TFJLCZ³MTE 1.057/2012.   					       ³±±
±±³Allyson M.  ³01/08/2012³           ³Adicao da referencia da tabela SRA no campo ³±±
±±³            ³          ³     TFMTAK³RA_VIEMRAI.   					           ³±±
±±³Luis Artuso ³02/08/2012³019467/2012³Ajuste na impressao do Termo de rescisao do ³±±
±±³            ³          ³     TFMJXN³Grupo 56. Impressao fora de ordem.		   ³±±
±±³Luis Artuso ³08/08/2012³020024/2012³Ajuste na impressao do Termo de rescisao -  ³±±
±±³            ³          ³     TFNKOR³grupo 69, verificacao de dias de aviso pre- ³±±
±±³            ³          ³     	  ³vio.                                        ³±±
±±³Renata Elena³19/10/2012³     TFZJCS³Ajuste para deixar o campo 99 fixo.		   ³±±
±±³            ³          ³     	  ³Ajuste para paginar % nos campos 53 e 54    ³±±
±±³            ³          ³     	  ³(Insalubridade e Periculosidade)            ³±±
±±³Renata Elena³23/10/2012³     TFZJCS³Ajuste na variavel n_x1 para caso retornar  ³±±
±±³            ³          ³     	  ³em branco ou nula, iniciliza-la com zero    ³±±
±±³Allyson M.  ³25/10/2012³           ³Ajustes nos posicionamento dos campos e     ³±±
±±³            ³          ³     TG9241³ajuste no tamanho dos fontes utilizados.    ³±±  
±±³Marcia Moura³06/11/2012³     TFYWEQ³Ajuste na impressao da linha 22- mot afast  ³±±    
±±³Marcia Moura³08/11/2012³     TGCADP³Impressao do campo 27 corretamente          ³±±    
±±³Allyson M.  ³05/12/2012³     TGFVVG³Ajuste no titulo dos campos 56 e 64.		   ³±±    
±±³Marcia Moura³14/11/2012³     TGDANL³O campo 71 estava sem a palavra inden,e ocpo³±±              
±±³            ³          ³     	  ³103 - Av. Previo, sem a qtde dias            ±±
±±³            ³          ³     	  ³Somente o segundo erro ocorreu na minha base ±±
±±³            ³          ³     	  ³e foi corrigido                              ±± 
±±³Marcia Moura³11/12/2012³     TFZHOU³O campo 31 não deve ser preenchido para os  ³±±             
±±³            ³          ³     	  ³funcionarios rurais.                         ±±
±±³            ³          ³     	  ³Conforme Portaria 1057 de 09/07/2012         ±±
±±³            ³          ³     	  ³Anexo VIII. para todos os doctos             ±±   
±±³Gustavo M.  ³07/02/2013³     TGQKMO³Ajuste no layout do TRCT.				   ³±±
±±³Gustavo M.  ³08/03/2013³     TGRMIT³Ajuste para hachurar conforme item 2. da    ³±±
±±³            ³          ³     	  ³Portaria 1057.       					   ³±±  
±±³Allyson M   ³25/03/2013|     TGXVDG|Ajuste na validacao do tempo de empresa p/  ³±±
±±³            ³          |      	  |geracao do termo de homologacao/quitacao.   ³±±
±±³            ³          |           |Ajuste na quebra de pagina, quando ha muitas³±±
±±³            ³       	  |           |verbas rescisorias. 						   ³±±
±±³Luis Artuso ³02/05/2013|     THAOGT|Ajuste na exibicao do campo 31. Exibir o    ³±±
±±³            ³          |      	  |codigo da entidade sindical sem alteracoes  ³±±
±±³            ³          |           |caso haja caracteres especiais.             ³±±
±±³Gustavo M.  ³03/05/2013³     THAMOD³Ajuste para demonstrar corretamente o valor ³±±
±±³            ³          ³     	  ³do campo 50, caso descontado faltas.		   ³±± 
±±³Allyson M   ³06/05/2013|     THBXNT|Ajuste na quebra de pagina, quando ha muitas³±±
±±³            ³          |      	  |verbas rescisorias; o cabecalho da rescisao ³±±
±±³            ³          |      	  |sera gerado novamente, se assim configurado ³±±
±±³            ³          |      	  |na parametrizacao da impressao.			   ³±±
±±³Allyson M   ³24/05/2013|     THHNDU|Impressao do Id 430 no campo 58 (DSR)	   ³±±
±±³Gustavo M   ³06/06/2013|     THH683|Ajuste para nao sobrepor o campo 116.	   ³±±
±±³Gustavo M   ³20/06/2013|     THHHWA|Ajustes na fonte, margem e verbas nao obrig.³±±
±±³			   ³		  |     	  |com valores zerados.						   ³±±
±±³Allyson M   ³24/06/2013|     THCYYD|Ajuste na validacao do tempo trabalhado, p/ ³±±
±±³            ³          ³      	  |geracao do termo de quitacao/homologacao.   ³±±
±±³Fabio G.    ³28/06/2013³		THLAEB³Ajuste p/ identificar em qual campo foi inf.³±±
±±³       	   ³		  ³  		  ³numero do endereco RA_ENDEREC ou RA_NUMENDE.³±±
±±³Gustavo M.  ³04/07/2013³		THKB51³Ajuste na centralizacao e letras maiusculas.³±±
±±³Gustavo M.  ³17/07/2013³		THMVQT³Ajuste campo 115.1 e posicionamento campo 80³±±
±±³Gustavo M.  ³22/07/2013³		THNHKN³Ajuste na geracao das ferias vencidas.	   ³±±
±±³Gustavo M.  ³31/07/2013³		THOEEW³Ajuste na adicao de linha quando existir	   ³±±
±±³			   ³		  ³		      ³codigo de desconto da homolognet.		   ³±±
±±³Fabio G.    ³01/08/2013³		THPJVY³Ajuste no Endereco do Empregador para nao   ³±±
±±³			   ³		  ³		      ³sobrepor informacoes de complemento.		   ³±±
±±³Mariana M   ³22/08/2013|     THRBIM|Ajuste no campo 30 para trazer a descricao  ³±±
±±³            ³          |      	  |da Categoria    							   ³±±
±±³Allyson M   ³27/08/2013|     TGWGPD|Ajuste p/ tratamento do campo M0_CEI no     ³±±
±±³            ³          |      	  |array aInfo.								   ³±±
±±³Gustavo M   ³03/09/2013|     THRGKW|Ajuste para seguir layout em relacao a qtde ³±±
±±³            ³          |      	  |de linhas.								   ³±±
±±³Gustavo M   ³10/09/2013|     THUH43|Ajuste na posicao dos totais dos descontos. ³±±
±±³Gustavo M   ³20/09/2013|     THUKU0|Ajuste no campo 66.1						   ³±±
±±³Claudinei S.³27/09/2013|     THVJDU|Remocao do campo 116 Desc. de Valor Liq. de ³±±
±±³            ³          |           |TRCT Quitado pois nao esta no leiaute.      ³±±
±±³Allyson M   ³10/10/2013|     THHM32|Ajuste p/ aglutinar verbas com mesmo codigo ³±±
±±³            ³          |      	  |que sao impressas no campo 115.			   ³±± 
±±³Mariana M   ³23/10/2013|     THWPT4|Ajuste para que ao efetuar a geração do     ³±±
±±³            ³          |      	  |Termo de rescisão de contrato com verba     ³±±
±±³            ³          |      	  |vinculada na tabela S025, não gere error.log³±±
±±³Gustavo M   ³13/11/2013|     TIAIAF|Ajuste na verificacao das ferias em dobro.  ³±±
±±³Claudinei S.³27/11/2013³     THYVLA³Ajuste p/ considerar a nova pergunta: AJUSTA³±±
±±|            |          |           |LINHAS EM BRANCO? na impressao do TRCT.     ³±±
±±³Antonio C.  ³24/12/2013³     THYVLA³Ajuste p/ impressão da verba id.0178 multa  ³±±
±±|            |          |           |dispensa dissídio estava sendo sobreposta.  ³±±
±±³Antonio C.  ³26/12/2013³     THYVLA³Ajuste p/ impressão da verba id.0178 multa  ³±±
±±|            |          |           |dispensa dissídio quando a mesma for impres.³±±
±±|            |          |           |sa na coluna 2, deve-se pular uma outra     ³±±
±±|            |          |           |linha antes de imprimir o total.            ³±±
±±|            |          |           |Ajuste da impressão quando o bloco de Dedu- ³±±
±±|            |          |           |ções precisa de linhas em branco e o bloco  ³±±
±±|            |          |           |de rubricas possui linhas sobrando.         ³±±
±±³Antonio C.  ³21/01/2014³     TIEUVV³Ajuste da impressão do TRCT quando não havia³±±
±±|            |          |           |verbas de desconto além das padrões estava  ³±±
±±|            |          |           |sendo impresso uma linha a mais.            ³±±
±±|            |          |           |Ajuste dos tamanhos da fonte que estavam    ³±±
±±|            |          |           |sobrepondo os limites na impressão.         ³±±
±±|Gustavo M.  |24/01/2014|		TIGCUW|Ajuste no retorno da funcao Fp_CodFol.	   ³±±
±±|Mariana M.  |04/02/2014|		TIGDT8|Ao efetuar a impressao do TRCT, o sistema   ³±± 
±±|            |          |           |imprima todos os valores de uma mesma verba ³±± 
±±|            |          |           |em um único campo (quando houver rateio) e  ³±± 
±±|            |          |           |quando a verba de HE estiver configurada com³±± 
±±|            |          |           |o codigo homolognet correto, o sistema ira  ³±±
±±|            |          |           |imprimir no campo 56.					   ³±±
±±³Antonio C.  ³11/02/2014³     TIHZNK³Ajuste da impressão do TRCT quando as verbas³±±
±±|            |          |           |de vale transporte e refeição tem o código  ³±±
±±|            |          |           |preenchidos no campo RV_HOMOLOG.            ³±±
±±³Antonio C.  ³13/02/2014³     TIFIUJ³Ajuste da impressão do TRCT para quando a   ³±±
±±|            |          |           |última rubrica do grupo 115 é impressa na   ³±±
±±|            |          |           |coluna 2 pula uma linha pra imprimir o item ³±±
±±|            |          |           |99 Ajuste do Saldo Devedor.                 ³±±
±±³Luis Artuso ³24/02/2014³     TIJDDK³Ajuste em LoadCodDSR para atualizar a varia-³±±
±±|            |          |           |vel cDSRSalV, para imprimir corretamente as ³±±
±±|            |          |           |verbas no campo 59 (Reflexo do DSR).        ³±±
±±³Antonio C.  ³14/03/2014³     TILKLA³Ajuste da impressão do TRCT conforme Portaria±±
±±|            |          |           |Nº 1.057 para validar o tamanho das fontes  ³±±
±±|            |          |           |conforme documento.						   ³±±
±±³Antonio C.  ³24/03/2014³     TILKLA³Ajuste da impressão do TRCT alinhamento das ³±±
±±|            |          |           |linhas verticais dos campos 25 e 30 e ajuste³±±
±±|            |          |           |da impressão dos campos 56.X nas colunas 2/3³±±
±±³Gustavo M.  ³24/04/2014³     TPEJCX³Ajuste na fonte para impressao em linux.    ³±±
±±³Gustavo M.  ³20/05/2014³     TPOCOT³Ajuste na impressao dos totais.			   ³±±
±±³Renan Borges³23/06/2014³     TPPETV³Ajuste no layout de impressao do TRCT.      ³±±
±±³Gustavo M.  ³27/06/2014³     TPNVLT³Ajuste nos valores do item 66.1			   ³±±
±±³Gustavo M.  ³15/07/2014³     TPWRXQ³Ajuste na margem direita.(15 cm)			   ³±±
±±³Gustavo M.  ³23/07/2014³     TPYIJF³Ajuste no posicionamento quando ha quebra de³±±
±±|            |          |           |pagina do cabecalho.						   ³±±
±±³Renan Borges³04/08/2014³     TPNVLT³Ajuste nos valores do item 66.1			   ³±±
±±³Mariana M.  ³20/08/2014³     TQDNAH³Ajuste na impressão do Termo de Rescisao de ³±±
±±|            |          |           |Contrato referente a impressão de verbas na ³±±
±±|            |          |           |parte dos descontos e ajuste na segunda     ³±±
±±|            |          |           |pagina para que não corte mensagem no final ³±±
±±|            |          |           |da impressão								   ³±±		
±±³Renan Borges³21/08/2014³     TQHWFT³Ajuste para imprimir o TRCT corretamente    ³±±   
±±|            |          |           |quando não houver a informação de codigo sin³±±		
±±|            |          |           |dical.									   ³±±		
±±³Renan Borges³25/09/2014³     TPUWQU³Ajuste para imprimir o TRCT corretamente    ³±±   
±±|            |          |           |quando de acordo com os parametros corretos ³±±		
±±|            |          |           |exigidos pela portaria Nº 1.057.			   ³±±	
±±|Allyson M.  |29/09/2014|     TQPZZH|Ajuste na geracao dos valores do item 66 p/ |±±
±±|            |          |           |validar corretamente a situacao em que e'   |±±	
±±|            |          |           |gerada mais de 1 periodo vencido de ferias  |±±	
±±|            |          |           |nas mesma verba.  						   |±±	
±±|Allyson M.  |13/10/2014|     TQPZZH|Ajuste na geracao dos valores do item 66 p/ |±±
±±|            |          |           |validar corretamente a situacao em que e'   |±±	
±±|            |          |           |gerada mais de 1 periodo vencido de ferias  |±±	
±±|            |          |           |na mesma verba e ha media ferias verncidas. |±±
±±|Renan Borges|15/10/2014|     TQTW33|Ajuste para imprimir o TRCT corretamente    ³±±   
±±|            |          |           |quando o parametro 32 já tenha sido atualiza³±±		
±±|            |          |           |do.                          			   ³±±	
±±|Renan Borges|16/10/2014|     TQQHXR|Ajuste para imprimir o TRCT corretamente    ³±±   
±±|            |          |           |quando o há diversas verbas de desconto.    ³±±		
±±|Allyson M.  |17/10/2014|     TQVAN3|Ajuste na geracao dos valores do item 66 p/ |±±
±±|            |          |           |validar corretamente a situacao em que a    |±±	
±±|            |          |           |demissao ocorre alguns dias antes do termino|±±		
±±|            |          |           |do periodo aquisitivo.                      |±±	
±±|Will C.     |10/11/2014|     TQXWCP|Impressão das verbas de desconto não compro-|±±
±±|            |          |           |metendo o lay-out.                          |±±
±±|Renan Borges|17/11/2014|     TQVMH7|Ajuste para imprimir a causa de afastamento ³±±   
±±|            |          |           |do TRCT sem ultrapassar a margem do layout. ³±±	
±±|Renan Borges|19/11/2014|     TR5153|Ajuste para contagem dos dias trabalhados   ³±±   
±±|            |          |           |corretamente, pois nestes casos o ultimo dia³±±	
±±|            |          |           |deve ser considerado como trabalhado.       ³±±	
±±|L. Trombini |05/02/2015|TRGJJS	  |Ajuste para imprimir o TRCT aglutinando     ³±±   
±±|            |          |      	  |verbas com o mesmo vinculo homolognet e     ³±±		
±±|            |          |     	  |separando as medias das verbas de ferias    ³±±	
±±|Renan Borges|26/03/2015|     TRIEC9|Ajuste na STR0083 para compatibilizar a im- ³±±   
±±|            |          |           |pressão com a impressora Laser modelo P203N.³±±	
±±|Allyson M.  |31/03/2015|     TRYJKA|Ajuste na validacao dos dias trabalhados    |±±
±±|            |          |           |quando ha dias de aviso previo indenizado   |±±
±±|Renan Borges|10/04/2015|     TSBC33|Ajuste para imprimir o TRCT com o saldo de  ³±±   
±±|            |          |           |salário correto, quando houver descontos,   ³±±	
±±|            |          |           |por exemplo de falta, que somandos sejam    ³±±	
±±|            |          |           |maiores que o valor do salário.             ³±±	
±±|L. Trombini |20/04/2015|     TRGJJS|Comparado e certificado que as alterações   ³±±  
±±|            |          |      	  |realizadas foram mantidas corretamente      ³±±		
±±|M. Silveira |07/05/2015|     TSCLRI|Ajuste p/ gerar o item 103 c/ o valor do Av.|±±
±±|            |          |           |Previo e das Medias do Aviso (ids 113 e 972)|±±
±±|Renan Borges|13/07/2015|     TSNZEV|Ajuste para imprimir o TRCT corretamente    ³±±   
±±|            |          |           |quando o há diversas verbas de desconto.    ³±±	
±±|Allyson M.  |16/09/2015|     TSAB13|Ajuste p/ campo 59 verificar aglutinacao.   |±±
±±|Ricardo D.  |23/12/2015|     TTS294|Considerar o DSR para hostirsta no relatorio|±±
±±|            |          |           |atraves do ID 1399. 						   |±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±± 
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/              
User Function IMPRESH()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Define Variaveis PRIVATE utilizadas para Impressao Grafica³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Private nPos		:= 0				//LINHA DE IMPRESSAO DO RELATORIO GRAFICO
Private nTot		:= 0
Private nNumMax		:= 18			//Numero maximo de verbas impressas no Detalhe da rescisao 
Private nImprime	:= 1 				//Variavel Auxiliar 
Private nImpre		:= 1 
Private CONTFL		:= 1				//CONTA PAGINA
Private nCausaPos := 0
Private lSepCausa := fSepCausa(cCausa, @nCausaPos)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Objetos para Impressao Grafica - Declaracao das Fontes Utilizadas.³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Private oFont08, oFont09, oFont09n, oFont10, oFont13n

oFont08	:= TFont():New("Arial",,9.5,,.F.,,,,.T.,.F.,)
oFont08n:= TFont():New("Arial",,9.5,,.T.,,,,.T.,.F.,)
oFont09	:= TFont():New("Arial",,10.5,,.F.,,,,.T.,.F.)
oFont09n:= TFont():New("Arial",,10.5,,.T.,,,,.T.,.F.)    //Negrito//
oFont10	:= TFont():New("Arial",,12,,.F.,,,,.T.,.F.) 
oFont12n:= TFont():New("Arial",,14.5,,.T.,,,,.T.,.F.)		//Negrito//
oFont13n:= TFont():New("Arial",,15.5,,.T.,,,,.T.,.F.)    //Negrito// 

If IsSrvUnix()
	oFont08	:= TFont():New("Arial",,11,,.F.,,,,.T.,.F.,)
	oFont08n:= TFont():New("Arial",,11,,.T.,,,,.T.,.F.,)
	oFont09	:= TFont():New("Arial",,12,,.F.,,,,.T.,.F.)
	oFont09n:= TFont():New("Arial",,12,,.T.,,,,.T.,.F.)    //Negrito//
	oFont10	:= TFont():New("Arial",,12,,.F.,,,,.T.,.F.) 
	oFont12n:= TFont():New("Arial",,17,,.T.,,,,.T.,.F.)		//Negrito//                                   L
	oFont13n:= TFont():New("Arial",,18,,.T.,,,,.T.,.F.)    //Negrito// 
EndIf


nEpoca:= SET(5,1910)
//-- MUDAR ANO PARA 4 DIGITOS 
SET CENTURY ON 

fHomolog()

Set(5,nEpoca)
If nTdata > 8
	SET CENTURY ON
Else
	SET CENTURY OFF
Endif
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³fHomolog³ Autor ³ Wagner Montenegro       ³ Data ³ 15.12.10 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Impressao Formulario Homolonet                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ RdMake                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function fHomolog()

Local aString		:= {} 
Local aAreaRCE		:= {} 
Local aHomDAux		:= {} 
Local aHomVAux		:= {}
Local nBloco1		:=360
Local nX
Local aAreaSRD
Local aAreaSRV
Local nDescAux		:= 0
Local nDescRes		:= 0
Local nFalta		:= 0
Local nOrderSRD
Local nY,nW
Local nCkHomV		:=0
Local n_XX 
Local n_X
Local n_Y
Local n_XX1           
Local n_X1
Local n_X2
Local nXLin
Local n_Y1,nFor,nT
Local nA			:= 0
Local nTotal		:= 0
Local aPreSelect	:={}
Local cPreSelect	:=MV_PAR32
Local nAchou		:=0
Local cD1			:=""
Local cD2			:=""
Local aPer			:= {}
Local cOrgao		:=""  
Local nCont   
Local nPosFixa		:= 0
Local cVrbFixa 		:= ""
Local cAuxTot		:= ""
Local cString      
Local cCompet 		:= GetMv( "MV_FOLMES",,Space(06) ) 
Local cDSRSalV		:= LoadCodDSR(.F.,SRA->RA_FILIAL,.T.)    
Local lTemVerba 	:= .F.
Local lHomolog		:= .F.
Local lTotAux		:= .F.
Local aTab25  		:= {}
Local nPenunSal 	:= 0.00
Local cItem			:= ''
Local cTpFalta		:= ""
Local lTrabRural	:= .F.
Local cVal69		:= ""
Local nPos115		:= 0 
Local nPos95		:= 0 
Local nValLin		:= 0 
Local nHomD			:= 0 
Local lTotal  		:= .F.  
Local lTotal2  		:= .F.
Local cDesVMed		:= ""
Local aVbAux		:= {}
Local i
Local cLAux			:= ""
Local dtAuxI		:= ctod("//")
Local dtAuxF		:= ctod("//")
Local cDescRub		:= "" 
Local cAuxRImp		:= ""
Local cTabRes	:= If(cPaisLoc $ "MEX", "S025", If((cPaisLoc $ "BOL"), "S013", "S043"))


Private aCpoForm	:={}
Private aCpoFor1	:={}
Private aCpoFormD	:={}
Private cCateg		:= fCateg(0)
Private cPercSRV	:=""
Private aCpoExtra	:={}
Private lQuebraD	:=.F.
Private lQuebraP	:=.F.
Private oBrush1
Private oBrush2		
Private nBoxIni	  	:=0
Private nLinLivre 	:=0 
Private nCl01a		:=120
Private nCl01b		:=820
Private nCl02a		:=834
Private nCl02b		:=1533
Private nCl03a		:=1548
Private nCl03b		:=2250
Private nL			:=0 
Private nPD 		:=40
Private nPT 		:=05
Private nTamL		:=10
Private nAddL		:=85 
Private nTit		:=60 
Private nSubT		:=42
Private nTip		:=151
Private nXCol 
Private nRubric 	:=0
Private cCodAfa 	:= ""
Private nPagina 	:= 1 
Private cDescCateg	:= "EMPREGADO"
Private cCodSind 	:= ''
Private cNomeSind	:= ''
Static aCodFol		:={}  
Default lAjustaLin	:= .F.

If !fp_CodFol( @aCodFol , xFilial("SRV"), .F. )
	Return
Endif 

If ValType(MV_PAR36) == "C"
	MV_PAR36 := 1
EndIf

oPrint:StartPage() 			//Inicia uma nova pagina  

Aadd(aCpoForm,{"72",2,"Percentagem","006","",""})
Aadd(aCpoForm,{"73",2,"Prêmios","008","",""})
Aadd(aCpoForm,{"74",2,"Viagens","010","",""})
Aadd(aCpoForm,{"75",2,"Sobreaviso","015","",""})
Aadd(aCpoForm,{"76",2,"Prontidão","016","",""})
Aadd(aCpoForm,{"77",2,"Adicional por tempo de serviço","018","",""})
Aadd(aCpoForm,{"78",2,"Adicional por Transferência de Localidade de Trabalho","019","",""})
Aadd(aCpoForm,{"79",2,"Salário Família excedente ao Valor Legal","020","",""})
Aadd(aCpoForm,{"80",2,"Abono/Gratificação de Férias Excedente 20 dias de salário","021","",""})
Aadd(aCpoForm,{"81",2,"Valor global diárias para viagem Excedente 50% salário","022","",""})
Aadd(aCpoForm,{"82",2,"Ajuda de Custo art. 470/CLT","023","",""})
Aadd(aCpoForm,{"83",2,"Etapas marítimos","024","",""})
Aadd(aCpoForm,{"84",2,"Licença Prêmio indenizada","025","",""})
Aadd(aCpoForm,{"85",2,"Quebra de Caixa","026","",""})
Aadd(aCpoForm,{"86",2,"PLR","027","",""})
Aadd(aCpoForm,{"87",2,"Indenização a Título de Incentivo à demissão","028","",""})
Aadd(aCpoForm,{"88",2,"Bolsa Aprendizagem","029","",""})
Aadd(aCpoForm,{"89",2,"Abonos Desvinculados do Salário","030","",""})
Aadd(aCpoForm,{"90",2,"Ganhos Eventuais Desvinculados do Salário","031","",""})
Aadd(aCpoForm,{"91",2,"Reembolso Creche","032","",""})
Aadd(aCpoForm,{"92",2,"Reembolso Babá","033","",""})
Aadd(aCpoForm,{"93",2,"Gratificação Semestral","034","",""})

Aadd(aCpoFor1,{"96",1,"Indenização art 9º Lei 7238/84","178","",""})
Aadd(aCpoFor1,{"98",2,"Multa art. 476-A & 5º da CLT","036","",""})

Aadd(aCpoFormD,{"115",1,"Outros descontos não previstos acima","","",""})

GPER140Sum(1,,,.T.)
GPER140Sum(2,,,.T.)
For nY:=1 to Len(aCpoForm)
	If Val(Strtran(StrTran(aCpoForm[nY,5],".",""),",","."))>0 
		nCkHomV++
	Endif
Next             
For nY:=1 to Len(aCpoFor1)
	If Val(Strtran(StrTran(aCpoFor1[nY,5],".",""),",","."))>0 
		nCkHomV++
	Endif
Next
For nW:= 1 to Len(aHomV)
	If aHomV[nW,7]==0
	   nCkHomV++
	Endif
Next	   
If nCkHomV>=3
	nTamL:=nTamL+Int(nCkHomV/3)	
Endif                 

fRetTab(@aTab25,"S025",,,,,.T.)

//Imprime o cabecalho da rescisao (Campos 01 a 32)
fCabec()

oPrint:say (nL+nSubT,nCl01a+20,STR0036, oFont09n) //-- "VERBAS RESCISÓRIAS"
oPrint:line(nL+nSubT,135,nL+nSubT,nColMax )
nL:=nL+nSubT
nBoxIni:=nL+nSubT     

// -------------------------------------------------------------------------------------------------------
//  Cabecalho de Verbas Rescisorias
// -------------------------------------------------------------------------------------------------------
oPrint:say (nL+02+nSubT,nCl01a+20		,STR0037	, oFont09n) //"RUBRICAS"
oPrint:say (nL+02+nSubT,nCl01b-200		,STR0038	, oFont09n) //"VALOR"
oPrint:say (nL+02+nSubT,nCl02a+15		,STR0037	, oFont09n) //"RUBRICAS"
oPrint:say (nL+02+nSubT,nCl02b-200		,STR0038	, oFont09n) //"VALOR"
oPrint:say (nL+02+nSubT,nCl03a+15		,STR0037	, oFont09n) //"RUBRICAS"
oPrint:say (nL+02+nSubT,nCl03b-200		,STR0038	, oFont09n) //"VALOR" 
nL+=nSubT	
oPrint:line(nL,135,nL,nColMax )

// -------------------------------------------------------------------------------------------------------
//  |50| Saldo de dias trabalhados 
// -------------------------------------------------------------------------------------------------------
n_Y:=0
n_Y1:=0
n_X:= GPER140Sum(1,1,"048/112",,,1)    //Considerar aviso previo trabalhado no mes como saldo de salario
n_X1:=GPER140Sum(1,1,"048/112",,2,1)                     
n_X2:=GPER140Sum(2,1,"113/972",,2,1)

If n_X1 == Nil .or. empty(n_X1)
	n_X1 := 0
EndIf

If n_X2 == Nil .or. empty(n_X2)
	n_X2 := 0
EndIf

If !(Empty(Alltrim(cPreSelect)))
   	For nFor := 1 To Len( Alltrim(cPreSelect) ) Step 3
		aAdd( aPreSelect , SubStr( cPreSelect , nFor , 3 ) )
	Next nFor
	For nY:= 1 to Len(aPreSelect)
		For nT:= 1 to Len(aHomD)
			If aHomD[nT,4]==aPreSelect[nY]
				//-- Verifica se o tipo de lancamento da verba e' em horas ou em dias
				cTpFalta := PosSrv(aHomD[nT,4],xFilial("SRV", SRA->RA_FILIAL),"RV_TIPO")
				//-- Se Verba e' em horas, converte as horas de falta em dias de acordo com as horas/mes do cadastro do funcionario
				If cTpFalta == "H"
					nFalta := Int(aHomD[nT,2]/Round(SRA->RA_HRSMES/30,2))
					//-- Se a falta for menor do que um dia, nao sera descontada do campo 50
					If nFalta >= 1
						n_Y	+= aHomD[nT,3]
						n_Y1+= nFalta
						aHomD[nT,7]	:= 2
					EndIf
			   	//-- Se Verba e' em Dias, utiliza os valores diretamente
			   	ElseIf cTpFalta == "D"
					n_Y	+= aHomD[nT,3]
					n_Y1+= aHomD[nT,2]
					aHomD[nT,7]	:= 2
			   	EndIf
			Endif
		Next
	Next
Else
   n_Y:=0
   n_Y1:=0
Endif	
n_XX := n_X - n_Y   //Valor
n_XX1:= n_X1 - n_Y1 //Dias
nL+=37
If n_X >= n_Y .and. n_X1 >= n_Y1 
    //-- Retira o valor anteriormente somado ao Provento
    nProv-= n_X
    //-- Recompoe o valor de provento através do valor liquido do saldo de salario
    nProv+= n_XX
    
    //-- Recompoe o valor do desconto, deduzindo as faltas (ou demais verbas correspondentes) utilizadas
    //-- no calculo do saldo de salario liquido
    nDesc-= n_Y
Else
    //-- Retira o valor anteriormente somado ao Provento
    nProv -= n_X
    //-- Recompoe o valor do desconto, deduzindo as faltas (ou demais verbas correspondentes) utilizadas
    //-- no calculo do saldo de salario liquido
    nDesc 		-= n_X
	//-- Guarda o valor maximo do desconto do saldo
    nDescRes 	:= n_X
	//-- Guarda a diferenca entre os descontos e saldo de salario
	nDescAux	:= Abs(n_XX)
	For nY := 1 To Len(aPreSelect)
		For nT := 1 To Len(aHomD)
			If nDescAux > 0 .And. aHomD[nT,4] == aPreSelect[nY]
				//-- Habilita a exibicao da verba em deducoes
				aHomD[nT,7] := 0
				//-- Verifica se ha valor a descontar e se o valor de desconto da verba eh maior ao desconto
				If aHomD[nT,3] >= nDescRes
					//-- Desconta o valor da verba
					aHomD[nT,3] -= nDescRes
					//-- Desconta o valor descontado do total a ser descontado
					nDescAux	-= nDescRes
					//-- Zera o valor a descontar
					nDescRes 	:= 0
				ElseIf nDescRes > 0 
					//-- Guarda o valor que necessita ser descontado
					nDescRes := ( nDescRes - aHomD[nT,3] )
					//-- Zera o valor a descontar 
					aHomD[nT,3] -= aHomD[nT,3]
					//-- Desabilita a exibicao da verba em deducoes
					aHomD[nT,7] := 2
					//-- Desconta o valor descontado do total a ser descontado
					nDescAux	-= nDescRes
				EndIf
			EndIf
		Next nT
	Next nY
EndIf

nXCol := 1    



oPrint:say (nL+nPT,&("nCl0" + cValToChar(nXCol) + "a" )+15, STR0039 + If(n_XX1<0,"00",StrZero(n_XX1,2)) + STR0040, oFont08) 
oPrint:say (nL+nPD,&("nCl0" + cValToChar(nXCol) + "a" )+15,STR0154 + StrZero(n_Y1,2)+STR0041, oFont08)  
oPrint:say (nL+nPD,&("nCl0" + cValToChar(nXCol) + "b")+10,If(n_XX<0,TransForm(0,"@E 99,999,999.99"),TransForm(n_XX,"@E 99,999,999.99")), oFont10, , , , 1) 
nRubric ++
fNewLine()

// -------------------------------------------------------------------------------------------------------
//  |51| Comissoes
// ------------------------------------------------------------------------------------------------------- 
aVbAux := {}
cLAux := "1"
cAuxRImp := GPER140Sum(1,2,"007",,,,,,@aVbAux)
IF Alltrim(cAuxRImp) == '0,00' .AND. Len(aVbAux) > 0 

	For i:=1 to Len(aVbAux)
		IF i == 1
			oPrint:say (nL+nPT,&("nCl0" + cValToChar(nXCol) + "a" )+15, STR0045, oFont08)  //"51 Comissoes"	 
		ELSE
	 		cDescRub := STR0045
	 		oPrint:say (nL+nPT,&("nCl0" + cValToChar(nXCol) + "a" )+15, Substr(cDescRub,1,2)+"."+cLAux+" "+Substr(cDescRub,4), oFont08)  //"51 Comissoes"
 			cLAux := Soma1(cLAux) 
 		ENDIF
 		oPrint:say (nL+nPD,&("nCl0" + cValToChar(nXCol) + "b")+10, aVbAux[i][2], oFont10, , , , 1) 
 		nRubric ++
 		fNewLine()
	Next i

ELSE
	oPrint:say (nL+nPT,&("nCl0" + cValToChar(nXCol) + "a" )+15, STR0045, oFont08)  //"51 Comissoes"
	oPrint:say (nL+nPD,&("nCl0" + cValToChar(nXCol) + "b")+10, cAuxRImp, oFont10, , , , 1) 
	nRubric ++
	fNewLine() 
	
	For i:=1 to Len(aVbAux)
 		cDescRub := STR0045
 		oPrint:say (nL+nPT,&("nCl0" + cValToChar(nXCol) + "a" )+15, Substr(cDescRub,1,2)+"."+cLAux+" "+Substr(cDescRub,4), oFont08)  //"51 Comissoes"
 		oPrint:say (nL+nPD,&("nCl0" + cValToChar(nXCol) + "b")+10, aVbAux[i][2], oFont10, , , , 1) 
 		nRubric ++
 		fNewLine()
 		cLAux := Soma1(cLAux) 
	Next i
ENDIF
                      
// -------------------------------------------------------------------------------------------------------
//  |52| Gratificacoes
// -------------------------------------------------------------------------------------------------------
aVbAux := {}
cLAux := "1"
cAuxRImp := GPER140Sum(1,2,"017",,,,,,@aVbAux)
IF Alltrim(cAuxRImp) == '0,00' .AND. Len(aVbAux) > 0 

	For i:=1 to Len(aVbAux)
		IF i == 1
			oPrint:say (nL+nPT,&("nCl0" + cValToChar(nXCol) + "a" )+15, STR0046, oFont08) //"52 Gratificaçâo"
		ELSE
	 		cDescRub := STR0046
	 		oPrint:say (nL+nPT,&("nCl0" + cValToChar(nXCol) + "a" )+15, Substr(cDescRub,1,2)+"."+cLAux+" "+Substr(cDescRub,4), oFont08)  //"52 Gratificaçâo"
 			cLAux := Soma1(cLAux) 
 		ENDIF
 		oPrint:say (nL+nPD,&("nCl0" + cValToChar(nXCol) + "b")+10, aVbAux[i][2], oFont10, , , , 1) 
 		nRubric ++
 		fNewLine()
	Next i

ELSE
	oPrint:say (nL+nPT,&("nCl0" + cValToChar(nXCol) + "a" )+15, STR0046, oFont08)  //"52 Gratificaçâo"
	oPrint:say (nL+nPD,&("nCl0" + cValToChar(nXCol) + "b")+10, cAuxRImp, oFont10, , , , 1) 
	nRubric ++
	fNewLine(10)
	
	For i:=1 to Len(aVbAux)
 		cDescRub := STR0046
 		oPrint:say (nL+nPT,&("nCl0" + cValToChar(nXCol) + "a" )+15, Substr(cDescRub,1,2)+"."+cLAux+" "+Substr(cDescRub,4), oFont08)  //"52 Gratificaçâo"
 		oPrint:say (nL+nPD,&("nCl0" + cValToChar(nXCol) + "b")+10, aVbAux[i][2], oFont10, , , , 1) 
 		nRubric ++
 		fNewLine()
 		cLAux := Soma1(cLAux) 
	Next i
ENDIF

// -------------------------------------------------------------------------------------------------------
//  |53| Insalubridade
// -------------------------------------------------------------------------------------------------------
cPercSRV:="" 
aVbAux := {}
cLAux := "1"
cAuxRImp := GPER140Sum(1,2,"013",,,,,,@aVbAux)
IF Alltrim(cAuxRImp) == '0,00' .AND. Len(aVbAux) > 0 

	For i:=1 to Len(aVbAux)
		IF i == 1
			oPrint:say (nL+nPT,&("nCl0" + cValToChar(nXCol) + "a" )+15, STR0047 +  TransForm(GPER140Sum(1,2,"013",,2,1),"@E 999.99"), oFont08) //"53 Adicional de Insalubridade"  
		ELSE
	 		cDescRub := STR0047 +  TransForm(GPER140Sum(1,2,"013",,2,1),"@E 999.99")
	 		oPrint:say (nL+nPT,&("nCl0" + cValToChar(nXCol) + "a" )+15, Substr(cDescRub,1,2)+"."+cLAux+" "+Substr(cDescRub,4), oFont08)  //"53 Adicional de Insalubridade"  
 			cLAux := Soma1(cLAux) 
 		ENDIF
 		oPrint:say (nL+nPD,&("nCl0" + cValToChar(nXCol) + "a" )+15	,cPercSRV+" %", oFont08)
 		oPrint:say (nL+nPD,&("nCl0" + cValToChar(nXCol) + "b")+10, aVbAux[i][2], oFont10, , , , 1) 
 		nRubric ++
 		fNewLine()
	Next i

ELSE
	oPrint:say (nL+nPT,&("nCl0" + cValToChar(nXCol) + "a" )+15, STR0047 +  TransForm(GPER140Sum(1,2,"013",,2,1),"@E 999.99"), oFont08) //"53 Adicional de Insalubridade"   
	oPrint:say (nL+nPD,&("nCl0" + cValToChar(nXCol) + "a" )+15	,cPercSRV+" %", oFont08) 
	oPrint:say (nL+nPD,&("nCl0" + cValToChar(nXCol) + "b")+10,cAuxRImp, oFont10, , , , 1) 
	nRubric ++
	fNewLine()
	
	For i:=1 to Len(aVbAux)
 		cDescRub := STR0047 +  TransForm(GPER140Sum(1,2,"013",,2,1),"@E 999.99")
 		oPrint:say (nL+nPT,&("nCl0" + cValToChar(nXCol) + "a" )+15, Substr(cDescRub,1,2)+"."+cLAux+" "+Substr(cDescRub,4), oFont08)  //"53 Adicional de Insalubridade"  
 		oPrint:say (nL+nPD,&("nCl0" + cValToChar(nXCol) + "a" )+15	,cPercSRV+" %", oFont08)
 		oPrint:say (nL+nPD,&("nCl0" + cValToChar(nXCol) + "b")+10, aVbAux[i][2], oFont10, , , , 1) 
 		nRubric ++
 		fNewLine()
 		cLAux := Soma1(cLAux) 
	Next i
ENDIF

// -------------------------------------------------------------------------------------------------------
//  |54| Periculosidade
// -------------------------------------------------------------------------------------------------------
cPercSRV:="" 
aVbAux := {}
cLAux := "1"
cAuxRImp := GPER140Sum(1,2,"014",,,,,,@aVbAux)
IF Alltrim(cAuxRImp) == '0,00' .AND. Len(aVbAux) > 0 

	For i:=1 to Len(aVbAux)
		IF i == 1
			oPrint:say (nL+nPT,&("nCl0" + cValToChar(nXCol) + "a" )+15,STR0048 +  TransForm(GPER140Sum(1,2,"014",,2,1),"@E 999.99"), oFont08) //"54 Adicional de Periculosidade"
		ELSE
	 		cDescRub := STR0048 +  TransForm(GPER140Sum(1,2,"014",,2,1),"@E 999.99")
	 		oPrint:say (nL+nPT,&("nCl0" + cValToChar(nXCol) + "a" )+15, Substr(cDescRub,1,2)+"."+cLAux+" "+Substr(cDescRub,4), oFont08)  //"54 Adicional de Periculosidade"
 			cLAux := Soma1(cLAux) 
 		ENDIF
 		oPrint:say (nL+nPD,&("nCl0" + cValToChar(nXCol) + "a" )+15	,cPercSRV+" %", oFont08)
 		oPrint:say (nL+nPD,&("nCl0" + cValToChar(nXCol) + "b")+10, aVbAux[i][2], oFont10, , , , 1) 
 		nRubric ++
 		fNewLine()
	Next i

ELSE 
	oPrint:say (nL+nPT,&("nCl0" + cValToChar(nXCol) + "a" )+15, STR0048 +  TransForm(GPER140Sum(1,2,"014",,2,1),"@E 999.99"), oFont08)  //"54 Adicional de Periculosidade"
	oPrint:say (nL+nPD,&("nCl0" + cValToChar(nXCol) + "a" )+15	,cPercSRV+" %", oFont08) 
	oPrint:say (nL+nPD,&("nCl0" + cValToChar(nXCol) + "b")+10, cAuxRImp, oFont10, , , , 1) 
	nRubric ++
	fNewLine()
	
	For i:=1 to Len(aVbAux)
 		cDescRub := STR0048 +  TransForm(GPER140Sum(1,2,"014",,2,1),"@E 999.99")
 		oPrint:say (nL+nPT,&("nCl0" + cValToChar(nXCol) + "a" )+15, Substr(cDescRub,1,2)+"."+cLAux+" "+Substr(cDescRub,4), oFont08)  //"54 Adicional de Periculosidade"
 		oPrint:say (nL+nPD,&("nCl0" + cValToChar(nXCol) + "a" )+15	,cPercSRV+" %", oFont08)
 		oPrint:say (nL+nPD,&("nCl0" + cValToChar(nXCol) + "b")+10, aVbAux[i][2], oFont10, , , , 1) 
 		nRubric ++
 		fNewLine()
 		cLAux := Soma1(cLAux) 
	Next i
ENDIF

// -------------------------------------------------------------------------------------------------------
//  |55| Adicional Noturno
// -------------------------------------------------------------------------------------------------------
cPercSRV:="" 
aVbAux := {}
cLAux := "1"
cAuxRImp := GPER140Sum(1,2,"012",,,,,,@aVbAux)
IF Alltrim(cAuxRImp) == '0,00' .AND. Len(aVbAux) > 0 

	For i:=1 to Len(aVbAux)
		IF i == 1
			oPrint:say (nL+nPT,&("nCl0" + cValToChar(nXCol) + "a" )+15,STR0049 + TransForm(GPER140Sum(1,2,"012",,2,1),"@E 999.99") + STR0050, oFont08) //"55 Adicional Noturno"
		ELSE
	 		cDescRub := STR0049 + TransForm(GPER140Sum(1,2,"012",,2,1),"@E 999.99") + STR0050
	 		oPrint:say (nL+nPT,&("nCl0" + cValToChar(nXCol) + "a" )+15, Substr(cDescRub,1,2)+"."+cLAux+" "+Substr(cDescRub,4), oFont08)  //"55 Adicional Noturno"
 			cLAux := Soma1(cLAux) 
 		ENDIF
 		oPrint:say (nL+nPD,&("nCl0" + cValToChar(nXCol) + "a" )+15	,cPercSRV+" %", oFont08)
 		oPrint:say (nL+nPD,&("nCl0" + cValToChar(nXCol) + "b")+10, aVbAux[i][2], oFont10, , , , 1) 
 		nRubric ++
 		fNewLine()
	Next i

ELSE 
	oPrint:say (nL+nPT,&("nCl0" + cValToChar(nXCol) + "a" )+15,STR0049 + TransForm(GPER140Sum(1,2,"012",,2,1),"@E 999.99") + STR0050, oFont08)  //"55 Adicional Noturno"
	oPrint:say (nL+nPD,&("nCl0" + cValToChar(nXCol) + "a" )+15	,cPercSRV+" %", oFont08) 
	oPrint:say (nL+nPD,&("nCl0" + cValToChar(nXCol) + "b")+10, cAuxRImp, oFont10, , , , 1) 
	nRubric ++
	fNewLine()
	
	For i:=1 to Len(aVbAux)
 		cDescRub := STR0049 + TransForm(GPER140Sum(1,2,"012",,2,1),"@E 999.99") + STR0050
 		oPrint:say (nL+nPT,&("nCl0" + cValToChar(nXCol) + "a" )+15, Substr(cDescRub,1,2)+"."+cLAux+" "+Substr(cDescRub,4), oFont08)  //"55 Adicional Noturno"
 		oPrint:say (nL+nPD,&("nCl0" + cValToChar(nXCol) + "a" )+15	,cPercSRV+" %", oFont08)
 		oPrint:say (nL+nPD,&("nCl0" + cValToChar(nXCol) + "b")+10, aVbAux[i][2], oFont10, , , , 1) 
 		nRubric ++
 		fNewLine()
 		cLAux := Soma1(cLAux) 
	Next i
ENDIF

// -------------------------------------------------------------------------------------------------------
//  |56| Horas Extras
// -------------------------------------------------------------------------------------------------------

aAreaSRV:=GetArea()
SRV->(DbSetOrder(RETORDER("SRV","RV_FILIAL+RV_HOMOLOG+STR(RV_PERC,7,3)+RV_COD")))
SRV->(DbSeek(xFilial("SRV")+"004")) //004 = Cod.Homolognet p/ H.Extra
While !SRV->(EOF()) .and. SRV->RV_HOMOLOG=="004"
	Aadd(aCpoExtra,{"56.",2,SRV->RV_DESC,(SRV->RV_PERC-100),0,0,SRV->RV_COD,""})
	SRV->(DbSkip())
Enddo 
RestArea(aAreaSRV)
aSort(aCpoExtra,,,{|x,y| x[7] < y[7]}) //ordenado por codigo da verba

nCont := 1
For nY := 1 to Len(aCpoExtra)
	If ( nAchou := Ascan(aHomV,{|x| x[4]==aCpoExtra[nY,7]}) ) > 0	.and. aHomV[nAchou,3] > 0
		aEval(aHomV, {|aHomV| If( aHomV[4] == aCpoExtra[nY,7], aCpoExtra[nY,5] += aHomV[2], Nil) } )
	    aEval(aHomV, {|aHomV| If( aHomV[4] == aCpoExtra[nY,7], aCpoExtra[nY,6] += aHomV[3], Nil) } )
    	aEval(aHomV, {|aHomV| If( aHomV[4] == aCpoExtra[nY,7], aHomV[7] := 1, Nil) } )
	Else
		aCpoExtra[nY,8] := "D" //Deletado
	Endif
Next nY

aSort(aCpoExtra,,, {|x,y| x[8]+Str(x[4])+x[7] < y[8]+Str(y[4])+y[7]})

If ( Len(aCpoExtra) = 0 ) .or. ( Len(aCpoExtra) > 0 .and. !Empty(aCpoExtra[1,8]) )
	oPrint:say (nL+nPT,&("nCl0" + cValToChar(nXCol) + "a" )+15,"56.1 " + STR0051 + " 0,00" + STR0050, oFont08)
	oPrint:say (nL+nPD,&("nCl0" + cValToChar(nXCol) + "a" )+15,"   0,00%", oFont08)
	oPrint:say (nL+nPD,&("nCl0" + cValToChar(nXCol) + "b" )+10,TransForm(0,"@E 99,999,999.99"), oFont10, , , , 1)
	nRubric ++
	fNewLine()    				
Else
	nCont	:=	1			
	For nY := 1 to Len(aCpoExtra)
		If !Empty(aCpoExtra[nY,8])
			Exit
		Endif
		aCpoExtra[nY,1] += cValToChar(nCont++)
		oPrint:say (nL+nPT,&("nCl0" + cValToChar(nXCol) + "a" )+15,aCpoExtra[nY,1] + STR0051 + TransForm(aCpoExtra[nY,5],"@E 999.99") + STR0050, oFont08)
		oPrint:say (nL+nPD,&("nCl0" + cValToChar(nXCol) + "a" )+15,TransForm(aCpoExtra[nY,4],"@E 999.99") + "%", oFont08)
		oPrint:say (nL+nPD,	&("nCl0" + cValToChar(nXCol) + "b")+10,TransForm(aCpoExtra[nY,6],"@E 99,999,999.99"), oFont10, , , , 1)
		nRubric ++
		fNewLine()
	Next nY
Endif
           
// -------------------------------------------------------------------------------------------------------
//  |57| Gorjetas
// -------------------------------------------------------------------------------------------------------
aVbAux := {}
cLAux := "1"
cAuxRImp := GPER140Sum(1,2,"011",,,,,,@aVbAux)
IF Alltrim(cAuxRImp) == '0,00' .AND. Len(aVbAux) > 0 

	For i:=1 to Len(aVbAux)
		IF i == 1
			oPrint:say (nL+nPT,&("nCl0" + cValToChar(nXCol) + "a" )+15, STR0052, oFont08)
		ELSE
	 		cDescRub := STR0052
	 		oPrint:say (nL+nPT,&("nCl0" + cValToChar(nXCol) + "a" )+15, Substr(cDescRub,1,2)+"."+cLAux+" "+Substr(cDescRub,4), oFont08) 
 			cLAux := Soma1(cLAux) 
 		ENDIF
 		oPrint:say (nL+nPD,&("nCl0" + cValToChar(nXCol) + "b")+10, aVbAux[i][2], oFont10, , , , 1) 
 		nRubric ++
 		fNewLine()
	Next i

ELSE
	oPrint:say (nL+nPT,&("nCl0" + cValToChar(nXCol) + "a" )+15, STR0052, oFont08) 
	oPrint:say (nL+nPD,	&("nCl0" + cValToChar(nXCol) + "b")+10, cAuxRImp, oFont10, , , , 1) 
	nRubric ++
	fNewLine()
	
	For i:=1 to Len(aVbAux)
 		cDescRub := STR0052
 		oPrint:say (nL+nPT,&("nCl0" + cValToChar(nXCol) + "a" )+15, Substr(cDescRub,1,2)+"."+cLAux+" "+Substr(cDescRub,4), oFont08)  
 		oPrint:say (nL+nPD,&("nCl0" + cValToChar(nXCol) + "b")+10, aVbAux[i][2], oFont10, , , , 1) 
 		nRubric ++
 		fNewLine()
 		cLAux := Soma1(cLAux) 
	Next i
ENDIF

// -------------------------------------------------------------------------------------------------------
//  |58| DSR
// -------------------------------------------------------------------------------------------------------
oPrint:say (nL+nPT,&("nCl0" + cValToChar(nXCol) + "a" )+15, STR0053, oFont08)
oPrint:say (nL+nPD,&("nCl0" + cValToChar(nXCol) + "a" )+15, STR0054, oFont08)
oPrint:say (nL+nPD,&("nCl0" + cValToChar(nXCol) + "b")+10, GPER140Sum(1,1,"033/430/1399"), oFont10, , , , 1)  
nRubric ++
fNewLine()

// -------------------------------------------------------------------------------------------------------
//  |59| Reflexo do DSR
// -------------------------------------------------------------------------------------------------------
aVbAux := {}
cLAux := "1"
cAuxRImp := GPER140Sum(1, 1, cDSRSalV,/*lCampo*/,/*nRef*/,/*nType*/,.T.,,@aVbAux)
If Alltrim(cAuxRImp) == '0,00' .And. Len(aVbAux) > 0 

	For i := 1 To Len(aVbAux)
		If i == 1
			oPrint:say (nL+nPT,&("nCl0" + cValToChar(nXCol) + "a" )+15, STR0057, oFont08) //"59 Reflexo do DSR sobre o "
			oPrint:say (nL+nPD,&("nCl0" + cValToChar(nXCol) + "a" )+15, STR0058, oFont08) //"59 Reflexo do DSR sobre o "
		Else
	 		cDescRub := STR0057
	 		oPrint:say (nL+nPT,&("nCl0" + cValToChar(nXCol) + "a" )+15, Substr(cDescRub,1,2)+"."+cLAux+" "+Substr(cDescRub,4), oFont08)  //"59 Reflexo do DSR sobre o "
	 		oPrint:say (nL+nPD,&("nCl0" + cValToChar(nXCol) + "a" )+15, STR0058, oFont08) //"Salário Variável"
 			cLAux := Soma1(cLAux) 
 		EndIf
 		oPrint:say (nL+nPD,&("nCl0" + cValToChar(nXCol) + "b")+10, aVbAux[i][2], oFont10, , , , 1) 
 		nRubric ++
 		fNewLine()
	Next i

Else
	oPrint:say (nL+nPT,&("nCl0" + cValToChar(nXCol) + "a" )+15, STR0057, oFont08)  //"59 Reflexo do DSR sobre o "
	oPrint:say (nL+nPD,&("nCl0" + cValToChar(nXCol) + "a" )+15, STR0058, oFont08) //"Salário Variável"
	oPrint:say (nL+nPD,&("nCl0" + cValToChar(nXCol) + "b")+10, cAuxRImp, oFont10, , , , 1) 
	nRubric ++
	fNewLine()
	
	For i := 1 To Len(aVbAux)
 		cDescRub := STR0057
 		oPrint:say (nL+nPT,&("nCl0" + cValToChar(nXCol) + "a" )+15, Substr(cDescRub,1,2)+"."+cLAux+" "+Substr(cDescRub,4), oFont08)  //"59 Reflexo do DSR sobre o "
 		oPrint:say (nL+nPD,&("nCl0" + cValToChar(nXCol) + "a" )+15, STR0058, oFont08) //"Salário Variável"
 		oPrint:say (nL+nPD,&("nCl0" + cValToChar(nXCol) + "b")+10, aVbAux[i][2], oFont10, , , , 1) 
 		nRubric ++
 		fNewLine()
 		cLAux := Soma1(cLAux) 
	Next i
EndIf

// -------------------------------------------------------------------------------------------------------
//  |60| Multa Art. 477
// -------------------------------------------------------------------------------------------------------
aVbAux := {}
cLAux := "1"
cAuxRImp := GPER140Sum(1,2,"009",,,,,,@aVbAux)
IF Alltrim(cAuxRImp) == '0,00' .AND. Len(aVbAux) > 0 

	For i:=1 to Len(aVbAux)
		IF i == 1
			oPrint:say (nL+nPT,&("nCl0" + cValToChar(nXCol) + "a" )+15, STR0059, oFont08)
		ELSE
	 		cDescRub := STR0059
	 		oPrint:say (nL+nPT,&("nCl0" + cValToChar(nXCol) + "a" )+15, Substr(cDescRub,1,2)+"."+cLAux+" "+Substr(cDescRub,4), oFont08) 
 			cLAux := Soma1(cLAux) 
 		ENDIF
 		oPrint:say (nL+nPD,&("nCl0" + cValToChar(nXCol) + "b")+10, aVbAux[i][2], oFont10, , , , 1) 
 		nRubric ++
 		fNewLine()
	Next i

ELSE
	oPrint:say (nL+nPT,&("nCl0" + cValToChar(nXCol) + "a" )+15 , STR0059, oFont08)  
	oPrint:say (nL+nPD,&("nCl0" + cValToChar(nXCol) + "b")+10, cAuxRImp, oFont10, , , , 1) 
	nRubric ++
	fNewLine()
	
	For i:=1 to Len(aVbAux)
 		cDescRub := STR0059
 		oPrint:say (nL+nPT,&("nCl0" + cValToChar(nXCol) + "a" )+15, Substr(cDescRub,1,2)+"."+cLAux+" "+Substr(cDescRub,4), oFont08)  
 		oPrint:say (nL+nPD,&("nCl0" + cValToChar(nXCol) + "b")+10, aVbAux[i][2], oFont10, , , , 1) 
 		nRubric ++
 		fNewLine()
 		cLAux := Soma1(cLAux) 
	Next i
ENDIF

If Alltrim(GPER140Sum(1,1,"176")) <> "0,00"
	// -------------------------------------------------------------------------------------------------------
	//  |61| Multa Art. 479
	// -------------------------------------------------------------------------------------------------------
	oPrint:say (nL+nPT,&("nCl0" + cValToChar(nXCol) + "a" )+15 ,STR0060, oFont08) 
	oPrint:say (nL+nPD,&("nCl0" + cValToChar(nXCol) + "b")+10, GPER140Sum(1,1,"176"), oFont10, , , , 1) 
	nRubric ++
	fNewLine()
Endif
// -------------------------------------------------------------------------------------------------------
//  |62| Salario Familia
// -------------------------------------------------------------------------------------------------------
oPrint:say (nL+nPT,&("nCl0" + cValToChar(nXCol) + "a" )+15 , STR0055, oFont08) 
oPrint:say (nL+nPD,&("nCl0" + cValToChar(nXCol) + "b")+10, GPER140Sum(1,1,"034"), oFont10, , , , 1) 
nRubric ++
fNewLine()

// -------------------------------------------------------------------------------------------------------
//  |63| 13o. Salario Proporcional
// -------------------------------------------------------------------------------------------------------
oPrint:say (nL+nPT,&("nCl0" + cValToChar(nXCol) + "a" )+15 , STR0061, oFont08) 
oPrint:say (nL+nPD,&("nCl0" + cValToChar(nXCol) + "a" )+15 , If(aScan(aHomV, {|aHomV| aHomV[5] == "114"}) == 0, GPER140Sum(1,1,"251",,2), GPER140Sum(1,1,"114",,2) )+"/12 avos"	, oFont08) 

IF MV_PAR01 == 4 .AND. MV_PAR36 == 2 
	oPrint:say (nL+nPD,&("nCl0" + cValToChar(nXCol) + "b")+10, GPER140Sum(1,1,"114"), oFont10, , , , 1) // 13O     
ELSE
	oPrint:say (nL+nPD,&("nCl0" + cValToChar(nXCol) + "b")+10, GPER140Sum(1,1,"114/251"), oFont10, , , , 1) // 13O + Medias
ENDIF

nRubric ++
fNewLine()

//Separacao das medias
IF MV_PAR01 == 4 .AND. MV_PAR36 == 2
	cDesVMed := Capital(Alltrim(Posicione("SRV",2,xFilial("SRV")+"0251","RV_DESC"))) 
	IF !Empty(cDesVMed)
		oPrint:say (nL+nPT,&("nCl0" + cValToChar(nXCol) + "a" )+15 , "63.1 "+cDesVMed, oFont08) 
		oPrint:say (nL+nPD,&("nCl0" + cValToChar(nXCol) + "b")+10, GPER140Sum(1,1,"251"), oFont10, , , , 1) // 13O     
	
		nRubric ++
		fNewLine()
	ENDIF
ENDIF
                  
// -------------------------------------------------------------------------------------------------------
//  |64| 13o. Salario Vencido
// -------------------------------------------------------------------------------------------------------
If Len(aTab25) > 0 .and. (nAchou := aScan(aTab25, {|x| x[5] = '64'})) > 0
	cVrbFixa := aTab25[nAchou,6]
	nPosFixa := aScan(aHomV, {|x| x[4] = cVrbFixa})
Endif

If nPosFixa > 0
	oPrint:say (nL+nPT,&("nCl0" + cValToChar(nXCol) + "a" )+15 , STR0062 + " " + SubStr(aHomV[nPosFixa,9],3,4), oFont08)
	oPrint:say (nL+nPD,&("nCl0" + cValToChar(nXCol) + "a" )+15 , SubStr(aHomV[nPosFixa,9],1,2) + "/12 " + STR0064, oFont08)  
	oPrint:say (nL+nPD,&("nCl0" + cValToChar(nXCol) + "b" )+10, TransForm(aHomV[nPosFixa,3],"@E 99,999,999.99"), oFont10, , , , 1)  
	aHomV[nPosFixa,7] := 1
Else
	oPrint:say (nL+nPT,&("nCl0" + cValToChar(nXCol) + "a" )+15 , STR0062, oFont08)
	oPrint:say (nL+nPD,&("nCl0" + cValToChar(nXCol) + "a" )+15 , " __/12 " + STR0064, oFont08)
	oPrint:say (nL+nPD,&("nCl0" + cValToChar(nXCol) + "b")+10, TransForm(0,"@E 99,999,999.99"), oFont10, , , , 1)  
Endif
nRubric ++
fNewLine()

// -------------------------------------------------------------------------------------------------------
//  |65| Ferias Proporcionais
// -------------------------------------------------------------------------------------------------------
oPrint:say (nL+nPT,&("nCl0" + cValToChar(nXCol) + "a" )+15 , STR0065, oFont08) 
oPrint:say (nL+nPD,&("nCl0" + cValToChar(nXCol) + "a" )+15 , If(aScan(aHomV, {|aHomV| aHomV[5] == "087"}) == 0, GPER140Sum(1,1,"249",,2), GPER140Sum(1,1,"087",,2) )+"/12 " + STR0064, oFont08)  

IF MV_PAR01 == 4 .AND. MV_PAR36 == 2 
	oPrint:say (nL+nPD,&("nCl0" + cValToChar(nXCol) + "b")+10, GPER140Sum(1,1,"087"), oFont10, , , , 1) // Ferias Proporcionais     
ELSE
	oPrint:say (nL+nPD,&("nCl0" + cValToChar(nXCol) + "b")+10, GPER140Sum(1,1,"087/249"), oFont10, , , , 1) // Ferias Proporcionais + Medias
ENDIF

nRubric ++
fNewLine() 

//Separacao das medias
IF MV_PAR01 == 4 .AND. MV_PAR36 == 2
	cDesVMed := Capital(Alltrim(Posicione("SRV",2,xFilial("SRV")+"0249","RV_DESC"))) 
	IF !Empty(cDesVMed) 
		oPrint:say (nL+nPT,&("nCl0" + cValToChar(nXCol) + "a" )+15 , "65.1 "+cDesVMed, oFont08) 
   		oPrint:say (nL+nPD,&("nCl0" + cValToChar(nXCol) + "b")+10, GPER140Sum(1,1,"249"), oFont10, , , , 1) 

  		nRubric ++
 		fNewLine() 
	ENDIF
ENDIF

// -------------------------------------------------------------------------------------------------------
//  |66| Ferias Vencidas
// -------------------------------------------------------------------------------------------------------
aPer := fPerArquisitivo()
If Len(aPer) = 0 .or. (Len(aPer) == 1 .and. aPer[1,4] < 30)
	oPrint:say (nL+nPT,&("nCl0" + cValToChar(nXCol) + "a" )+15 , "66.1 " + STR0066, oFont08) 
	oPrint:say (nL+nPD,&("nCl0" + cValToChar(nXCol) + "a" )+15 , '  /  /  '+" a "+'  /  /  ', oFont08)
	oPrint:say (nL+nPD,&("nCl0" + cValToChar(nXCol) + "b")+10, TransForm(0,"@E 99,999,999.99"), oFont10, , , , 1)
	nRubric ++  
	fNewLine()
Else
	nCont 	:= 1    
	nTotal	:= 0
	nA	  	:= 0
	lTotAux := .F.
	 
	For nY := 1 to Len(aPer)
		If aPer[nY,4] == 30
			cAuxTot := GPER140Sum(1, 1, "086", Nil, 2, Nil, Nil, DTOS(aPer[nY,1]) + " - " + DTOS(aPer[nY,2])) 
			//Se retornar mais do que 12 avos, significa que foi gerado o valor referente a 2 ou mais periodos vencidos
			If Val(cAuxTot) > 12
				lTotAux := .T.
			Endif
			nA ++
		Endif
	Next

	If lTotAux
		aEval(aHomV, {|aHomV| If( aHomV[5] $ "086/248", nTotal += aHomV[3], Nil) } )
	Endif
	
	For nY := 1 to Len(aPer)
		           
		If aPer[nY,4] > 0
			oPrint:say (nL+nPT,&("nCl0" + cValToChar(nXCol) + "a" )+15 , "66." + cValToChar(nCont) + " " + STR0066, oFont08) 
			oPrint:say (nL+nPD,&("nCl0" + cValToChar(nXCol) + "a" )+15 ,DTOC(aPer[nY,1])+" a "+DTOC(aPer[nY,2]), oFont08) 
			If ( Len(aPer) > 1 .And. DTOS(dDemSabDom) < DTOS(aPer[nY,2]) .And. DTOS(dDemSabDom) > DTOS(aPer[nY,1]) ) .Or. ( Len(aPer) == 1 .And. Val(cAuxTot) == 0 )  
				IF MV_PAR01 == 4 .AND. MV_PAR36 == 2
					oPrint:say (nL+nPD,	&("nCl0" + cValToChar(nXCol) + "b")+10,GPER140Sum(1,1,"086",,,,,DTOS(aPer[nY,1]) + " - " + DTOS(dDemSabDom)), oFont10, , , , 1)    
				ELSE
					oPrint:say (nL+nPD,	&("nCl0" + cValToChar(nXCol) + "b")+10,GPER140Sum(1,1,"086/248",,,,,DTOS(aPer[nY,1]) + " - " + DTOS(dDemSabDom)), oFont10, , , , 1)
				ENDIF
				nRubric ++
			Else
				IF MV_PAR01 == 4 .AND. MV_PAR36 == 2 
					oPrint:say (nL+nPD,	&("nCl0" + cValToChar(nXCol) + "b")+10,If(lTotAux,Transform(nTotal/nA,"@E 99,999,999.99"),GPER140Sum(1,1,"086",,,,,DTOS(aPer[nY,1]) + " - " + DTOS(aPer[nY,2]))), oFont10, , , , 1)    
				ELSE
					oPrint:say (nL+nPD,	&("nCl0" + cValToChar(nXCol) + "b")+10,If(lTotAux,Transform(nTotal/nA,"@E 99,999,999.99"),GPER140Sum(1,1,"086/248",,,,,DTOS(aPer[nY,1]) + " - " + DTOS(aPer[nY,2]))), oFont10, , , , 1) 
				ENDIF
				
				nRubric ++
			Endif	
			fNewLine()
			nCont++
			
			//Separacao das medias
			IF MV_PAR01 == 4 .AND. MV_PAR36 == 2
				aVbAux := {}
				cDesVMed := Capital(Alltrim(Posicione("SRV",2,xFilial("SRV")+"0248","RV_DESC")))
				GPER140Sum(1,1,"248",,,,,,@aVbAux)
				For i:=1 to Len(aVbAux)
			 		dtAuxI := Stod(Substr(aVbAux[i][3],1,8))
			 		dtAuxF := Stod(Substr(aVbAux[i][3],12,8)) 
	 				IF !Empty(cDesVMed) .and. aPer[nY][1] == dtAuxI .and. aPer[nY][2] == dtAuxF  
				 		oPrint:say (nL+nPT,&("nCl0" + cValToChar(nXCol) + "a" )+15 , "66." + cValToChar(nCont) +" "+cDesVMed, oFont08)
				 		oPrint:say (nL+nPD,&("nCl0" + cValToChar(nXCol) + "a" )+15 , iif( !Empty(aVbAux[i][3]), Dtoc(stod(Substr(aVbAux[i][3],1,8))) + " a " + Dtoc(stod(Substr(aVbAux[i][3],12,8))) ,'  /  /  '+" a "+'  /  /  '), oFont08) 
						oPrint:say (nL+nPD,&("nCl0" + cValToChar(nXCol) + "b")+10, aVbAux[i][2], oFont10, , , , 1) 
						nCont++
						nRubric ++ 
						fNewLine() 
					ENDIF
				Next i
			ENDIF
			
		Endif
	Next nY
Endif

// -------------------------------------------------------------------------------------------------------
//  |67| Ferias em Dobro
// -------------------------------------------------------------------------------------------------------
aPerDobra := {}
If aCodFol[224,1] # Space(3)
	If ( nAchou := Ascan(aHomV,{|x| x[4]==aCodFol[224,1]}) ) > 0
		While nAchou <= Len(aHomV) .and. aHomV[nAchou,4]==aCodFol[224,1]
			cString := aHomV[nAchou,9]
			aAdd(aPerDobra,{STOD(SubStr(cString,1,At("-",cString)-1)),STOD(SubStr(cString,At("-",cString)+2,Len(cString))),aHomV[nAchou,3]})
			aHomV[nAchou,7]:=1
			nAchou++
		Enddo
	Endif
Endif
If aCodFol[925,1] # Space(3)
	If ( nAchou := Ascan(aHomV,{|x| x[4]==aCodFol[925,1]}) ) > 0
		While nAchou <= Len(aHomV) .and. aHomV[nAchou,4]==aCodFol[925,1]
			cString := aHomV[nAchou,9]
			aAdd(aPerDobra,{STOD(SubStr(cString,1,At("-",cString)-1)),STOD(SubStr(cString,At("-",cString)+2,Len(cString))),aHomV[nAchou,3]})
			aHomV[nAchou,7]:=1
			nAchou++
		Enddo
	Endif
Endif

IF Len(aPerDobra) > 0
	aSort(aPerDobra,,,{|x,y| x[1] < y[1]})
	For nY := 1 to Len(aPerDobra)
		oPrint:say (nL+nPT,&("nCl0" + cValToChar(nXCol) + "a" )+15 , "67." + cValToChar(nY) + " " + STR0063, oFont08) 
		oPrint:say (nL+nPD,&("nCl0" + cValToChar(nXCol) + "a" )+15 ,DTOC(aPerDobra[nY,1])+STR0067+DTOC(aPerDobra[nY,2]), oFont08)
		oPrint:say (nL+nPD,	&("nCl0" + cValToChar(nXCol) + "b")+10,TransForm(aPerDobra[nY,3],"@E 99,999,999.99"), oFont10, , , , 1)
		nRubric ++
		fNewLine()
	Next nY
Endif

// -------------------------------------------------------------------------------------------------------
//  |68| 1/3 de Ferias 
// -------------------------------------------------------------------------------------------------------
oPrint:say (nL+nPT,&("nCl0" + cValToChar(nXCol) + "a" )+15 , STR0068, oFont08) 
oPrint:say (nL+nPD,&("nCl0" + cValToChar(nXCol) + "b")+10	,GPER140Sum(1,1,"125/226/231/926"), oFont10, , , , 1) 
nRubric ++
fNewLine()

// -------------------------------------------------------------------------------------------------------
//  |69| Aviso Previo Indenizado
// -------------------------------------------------------------------------------------------------------

IF MV_PAR01 == 4 .AND. MV_PAR36 == 2
	cVal69	:= GPER140Sum(1,1,"215")
ELSE
	cVal69	:= GPER140Sum(1,1,"215")
ENDIF

If ( Val(cVal69) > 0 )

	oPrint:say (nL+nPT,&("nCl0" + cValToChar(nXCol) + "a" )+15 , STR0069, oFont08)
	oPrint:say(nL+nPT+28,&("nCl0" + cValToChar(nXCol) + "a" )+15 ,If(ValType(nDiasAv)!="U",Space(1)+Str (nDiasAv,5,1)+STR0151,Space(6)+STR0151), oFont08)	

Else

	oPrint:say (nL+nPT,&("nCl0" + cValToChar(nXCol) + "a" )+15 , STR0069 , oFont08)

EndIf

oPrint:say (nL+nPD,&("nCl0" + cValToChar(nXCol) + "b")+10, cVal69 , oFont10, , , , 1) 
nRubric ++
fNewLine()

//Separacao das medias
IF MV_PAR01 == 4 .AND. MV_PAR36 == 2 
	cDesVMed := Capital(Alltrim(Posicione("SRV",2,xFilial("SRV")+"0250","RV_DESC"))) 
 	IF !Empty(cDesVMed)
		oPrint:say (nL+nPT,&("nCl0" + cValToChar(nXCol) + "a" )+15 , "69.1 "+cDesVMed, oFont08) 
		oPrint:say (nL+nPD,&("nCl0" + cValToChar(nXCol) + "b")+10, GPER140Sum(1,1,"250"), oFont10, , , , 1) 

 		nRubric ++ 
 		fNewLine()
	ENDIF
ENDIF

// -------------------------------------------------------------------------------------------------------
//  |70| 13o. Salario s/ Aviso Previo
// -------------------------------------------------------------------------------------------------------
oPrint:say (nL+nPT,&("nCl0" + cValToChar(nXCol) + "a" )+15 , STR0070, oFont08) 
oPrint:say (nL+nPD,&("nCl0" + cValToChar(nXCol) + "a" )+15 , STR0071, oFont08) 		
IF MV_PAR01 == 4 .AND. MV_PAR36 == 2
	oPrint:say (nL+nPD,&("nCl0" + cValToChar(nXCol) + "b")+10, GPER140Sum(1,1,"115"), oFont10, , , , 1)
ELSE
	oPrint:say (nL+nPD,&("nCl0" + cValToChar(nXCol) + "b")+10, GPER140Sum(1,1,"115/253"), oFont10, , , , 1)
ENDIF
nRubric ++
fNewLine() 

//Separacao das medias
IF MV_PAR01 == 4 .AND. MV_PAR36 == 2
	cDesVMed := Capital(Alltrim(Posicione("SRV",2,xFilial("SRV")+"0253","RV_DESC"))) 
 	IF !Empty(cDesVMed)
  		oPrint:say (nL+nPT,&("nCl0" + cValToChar(nXCol) + "a" )+15 , "70.1 "+cDesVMed, oFont08) 
 		oPrint:say (nL+nPD,&("nCl0" + cValToChar(nXCol) + "b")+10, GPER140Sum(1,1,"253"), oFont10, , , , 1) 

 		nRubric ++ 
  		fNewLine()
  	ENDIF
ENDIF

// -------------------------------------------------------------------------------------------------------
//  |71| Ferias s/ Aviso Previo
// -------------------------------------------------------------------------------------------------------
oPrint:say (nL+nPT,&("nCl0" + cValToChar(nXCol) + "a" )+15 , STR0119, oFont08)
oPrint:say (nL+nPD,&("nCl0" + cValToChar(nXCol) + "a" )+15 , STR0071, oFont08) 		
IF MV_PAR01 == 4 .AND. MV_PAR36 == 2
	oPrint:say (nL+nPD,&("nCl0" + cValToChar(nXCol) + "b")+10, GPER140Sum(1,1,"230"), oFont10, , , , 1)
ELSE
	oPrint:say (nL+nPD,&("nCl0" + cValToChar(nXCol) + "b")+10, GPER140Sum(1,1,"230/252"), oFont10, , , , 1)
ENDIF 
nRubric ++
fNewLine()  

//Separacao das medias
IF MV_PAR01 == 4 .AND. MV_PAR36 == 2
	cDesVMed := Capital(Alltrim(Posicione("SRV",2,xFilial("SRV")+"0252","RV_DESC"))) 
 	IF !Empty(cDesVMed) 
 		oPrint:say (nL+nPT,&("nCl0" + cValToChar(nXCol) + "a" )+15 , "71.1 "+cDesVMed, oFont08) 
  		oPrint:say (nL+nPD,&("nCl0" + cValToChar(nXCol) + "b")+10, GPER140Sum(1,1,"252"), oFont10, , , , 1) 

 		nRubric ++ 
  		fNewLine()
  	ENDIF
ENDIF
       
// -------------------------------------------------------------------------------------------------------
//  |72| Percentagem - A - |93| Gratificacao Semestral
// -------------------------------------------------------------------------------------------------------
For nY := 1 to Len(aCpoForm)
   	If Val(Strtran(StrTran(aCpoForm[nY,5],".",""),",","."))>0 
		oPrint:line(nL,135,nL,nColMax )
		oPrint:say (nL+nPT,&("nCl0" + cValToChar(nXCol) + "a" )+15 ,aCpoForm[nY,1]+" "+Substr(aCpoForm[nY,3],1,31), oFont08) 
		If Len(aCpoForm[nY,3])>31
			oPrint:say (nL+nPD,&("nCl0" + cValToChar(nXCol) + "a" )+15 ,Substr(aCpoForm[nY,3],32,34), oFont08) 
		Endif
		oPrint:say (nL+nPD,&("nCl0" + cValToChar(nXCol) + "b")+10,aCpoForm[nY,5], oFont10, , , , 1) 
		nRubric ++
		fNewLine()
	Endif
Next
		
// -------------------------------------------------------------------------------------------------------
//  |94| Salario do mes anterior a rescisao
// -------------------------------------------------------------------------------------------------------
nPosFixa := 0
If Len(aTab25) > 0 .and. (nAchou := aScan(aTab25, {|x| x[5] = '94'})) > 0
	cVrbFixa := aTab25[nAchou,6]
	nPosFixa := aScan(aHomV, {|x| x[4] = cVrbFixa})
Endif

If nPosFixa > 0
	oPrint:say (nL+nPT,&("nCl0" + cValToChar(nXCol) + "a" )+15 , STR0120, oFont08) 
	oPrint:say (nL+nPD,&("nCl0" + cValToChar(nXCol) + "b")+10, TransForm(aHomV[nPosFixa,3],"@E 99,999,999.99"), oFont10, , , , 1) 
	aHomV[nPosFixa,7] := 1
	nRubric ++
	fNewLine()
Endif

// -------------------------------------------------------------------------------------------------------
//  |95| Outros
// -------------------------------------------------------------------------------------------------------
nCont := 1
//Aglutina as verbas que serao geradas no campo 115
For nY:= 1 to Len(aHomV)
	If aHomV[nY,7] != 0 .Or. ( ( nPos95 := aScan( aHomVAux, { |aHomVAux| aHomVAux[4] == aHomV[nY,4] } ) ) == 0 )
		Aadd(aHomVAux,{aHomV[nY,1],aHomV[nY,2],aHomV[nY,3],aHomV[nY,4],aHomV[nY,5],aHomV[nY,6],aHomV[nY,7],aHomV[nY,8],aHomV[nY,9] })
	Else
		aHomVAux[nPos95,3] += aHomV[nY,3]
	EndIf
Next
aHomV := aClone( aHomVAux )
For nY:= 1 to Len(aHomV)
	If aHomV[nY,7]==0
		oPrint:line(nL,135,nL,nColMax )
		oPrint:say (nL+nPT,&("nCl0" + cValToChar(nXCol) + "a" )+15 ,"95."+AllTrim(Str(nCont))+" "+Capital(Substr(aHomV[nY,1],1,33)), oFont08) 
	  	If Len(aHomV[nY,1])>33
			oPrint:say (nL+nPD,&("nCl0" + cValToChar(nXCol) + "a" )+15 ,Substr(aHomV[nY,1],34,33), oFont08) 
		Endif
		oPrint:say (nL+nPD,&("nCl0" + cValToChar(nXCol) + "b")+10,TransForm(aHomV[nY,3],"@E 99,999,999.99"), oFont10, , , , 1) 
 		nRubric ++
		nCont++
		fNewLine()
	Endif
Next  
        
// -------------------------------------------------------------------------------------------------------
//  |96| Indenização art. 9º, Lei nº 7.238/1984 - A - |98| Multa art. 476-A & 5º da CLT"
// -------------------------------------------------------------------------------------------------------
For nY := 1 to Len(aCpoFor1)
	If Val(Strtran(StrTran(aCpoFor1[nY,5],".",""),",","."))>0 
		oPrint:line(nL,135,nL,nColMax )
		oPrint:say (nL+nPT,&("nCl0" + cValToChar(nXCol) + "a" )+15 ,aCpoFor1[nY,1]+" "+Substr(aCpoFor1[nY,3],1,33), oFont08) 
		If Len(aCpoFor1[nY,3])>33
			oPrint:say (nL+nPD,&("nCl0" + cValToChar(nXCol) + "a" )+15 ,aCpoFor1[nY,1]+" "+Substr(aCpoFor1[nY,3],34,33), oFont08) 
		Endif
		oPrint:say (nL+nPD,&("nCl0" + cValToChar(nXCol) + "b")+10,aCpoFor1[nY,5], oFont10, , , , 1) 
		nRubric ++
		if nxCol == 2
			nxCol:=3
		endif
		fNewLine()
	Endif
Next

If !lAjustaLin
	IF nL <= 2500
		While nL <= 2500
	   		fNewLine()
		Enddo
	Endif                     
Else
	fAjustaLin(nRubric)
	For nXlin := 1 to nLinLivre
		nL+=nAddL+05
		oPrint:line(nL,135,nL,nColMax )		
	Next
Endif
if nxCol == 3 
	fNewLine()
endif
nxCol:= 2
// -------------------------------------------------------------------------------------------------------
//  |99| Ajuste do Saldo Devedor
// -------------------------------------------------------------------------------------------------------
oPrint:say (nL+nPT,&("nCl0" + cValToChar(nXCol) + "a" )+15 , STR0153, oFont08) 
oPrint:say (nL+nPD,	&("nCl0" + cValToChar(nXCol) + "b")+10, GPER140Sum(1,1,"045"), oFont10, , , , 1) 

fNewLine()
 
oPrint:FillRect( {nL+05, nCl03a+10, nL+nAddL+05, nColMax}, oBrush1 )  

oPrint:say (nL+nPT+20,nCl03a+15,STR0072, oFont08n) //"TOTAL BRUTO" 
oPrint:say (nL+nPD,nCl03b+10,Transform(nProv,"@E 999,999,999.99"), oFont10, , , , 1)

nL+=nAddL+05

//Fecha o box e cria as linhas verticais
oPrint:Box( nBoxIni, 135 ,nL,nColMax )
oPrint:line(nBoxIni,nCl01b-210,nL,nCl01b-210 )
oPrint:line(nBoxIni,nCl02a+10,nL,nCl02a+10 )
oPrint:line(nBoxIni,nCl02b-210,nL,nCl02b-210 )
oPrint:line(nBoxIni,nCl03a+10,nL,nCl03a+10 )
oPrint:line(nBoxIni,nCl03b-210,nL,nCl03b-210 )

nTamL:=5

fVerQuebra(2, .F.)

oPrint:Box(nL, 135,nL+nSubT, nColMax ) 									
oPrint:say (nL+05,nCl01a+15,STR0073, oFont09n)	//"DEDUÇÕES"
nL+=nSubT

fVerQuebra(2, .F.)

nCkHomV:=0
For nY:=1 to Len(aCpoFormD)
	If Val(Strtran(StrTran(aCpoFormD[nY,5],".",""),",","."))>0 
		nCkHomV++
	Endif
Next		
nBoxIni:=nL	
For nX:=1 to nTamL
	If nX==1
		oPrint:say (nL+02,nCl01a+15   	,STR0074, oFont09n)	 //"DESCONTO"
		oPrint:say (nL+02,nCl01b-200	,STR0038, oFont09n) 	 //"VALOR"
		oPrint:say (nL+02,nCl02a+15		,STR0074, oFont09n) 	 //"DESCONTO"
		oPrint:say (nL+02,nCl02b-200	,STR0038, oFont09n) 	 //"VALOR"
		oPrint:say (nL+02,nCl03a+15		,STR0074, oFont09n) 	 //"DESCONTO"
		oPrint:say (nL+02,nCl03b-200	,STR0038, oFont09n) 	 //"VALOR"
	Elseif nX==2
		oPrint:say (nL+nPT,nCl01a+15		,STR0075, oFont08)  //"100 Pensão Alimentícia"
		oPrint:say (nL+nPD,nCl01b+10	,GPER140Sum(2,3,"172/170/128/058/056"), oFont10, , , , 1) // dentro da rotina os identificadores serao ignorados
		oPrint:say (nL+nPT,nCl02a+15	,STR0076, oFont08)  //"101 Adiantamento Salarial"
		oPrint:say (nL+nPD,nCl02b+10	,GPER140Sum(2,2,"A01"), oFont10, , , , 1) 
		oPrint:say (nL+nPT,nCl03a+15	,STR0077, oFont08)  //"102 Adiantamento de 13º Salário"
		oPrint:say (nL+nPD,nCl03b+10	,GPER140Sum(2,2,"A02"), oFont10, , , , 1) 
	Elseif nX==3
		oPrint:say (nL+nPT,nCl01a+15		,STR0078+" ", oFont08)  //"103 Aviso-Prévio Indenizado" 
		oPrint:say (nL+nPT+28,nCl01a+15		, StrZero(n_X2,2)+STR0151, oFont08)  //"103 Aviso-Prévio Indenizado"      
		oPrint:say (nL+nPD,nCl01b+10	,GPER140Sum(2,1,"113/972"), oFont10, , , , 1) 
		
	    nValLin:=2
	     
	   	If Alltrim(GPER140Sum(2,2,"A09") ) <> "0,00" 
	   		oPrint:say (nL+nPT,&("nCl0"+STR(nValLIn,1)+"a")+15	,STR0079, oFont08)  //"104 Multa Art. 480/CLT"
	   		oPrint:say (nL+nPD,&("nCl0"+STR(nValLIn,1)+"b")+10	,GPER140Sum(2,2,"A09"), oFont10, , , , 1)
	   		nValLin++
	   	Endif
	   	IF Alltrim(GPER140Sum(2,2,"A08")) <> "0,00" 
	   		oPrint:say (nL+nPT,&("nCl0"+STR(nValLIn,1)+"a")+15	,STR0080, oFont08)  //"105 Empréstimo em Consignação"
	   		oPrint:say (nL+nPD,&("nCl0"+STR(nValLIn,1)+"b")+10	,GPER140Sum(2,2,"A08"), oFont10, , , , 1)
	   		fDesconto(@nValLin)
		Endif
		IF Alltrim(GPER140Sum(2,2,"A04")) <> "0,00" 
			oPrint:say (nL+nPT,&("nCl0"+STR(nValLIn,1)+"a")+15	,STR0081, oFont08)  //"106 Vale-Transporte"
			oPrint:say (nL+nPD,&("nCl0"+STR(nValLIn,1)+"b")+10	,GPER140Sum(2,2,"A04"), oFont10, , , , 1)
		    fDesconto(@nValLin)
	   	Endif
	   	IF Alltrim(GPER140Sum(2,2,"A06")) <> "0,00" 
	   		oPrint:say (nL+nPT,&("nCl0"+STR(nValLIn,1)+"a")+15	,STR0082, oFont08)  //"107 Reembolso do Vale-Transporte"
	   		oPrint:say (nL+nPD,&("nCl0"+STR(nValLIn,1)+"b")+10	,GPER140Sum(2,2,"A06"), oFont10, , , , 1)
	   		fDesconto(@nValLin)
	   	Endif
	   	IF Alltrim(GPER140Sum(2,2,"A05")) <> "0,00"
	   		oPrint:say (nL+nPT,&("nCl0"+STR(nValLIn,1)+"a")+15	,STR0083, oFont08)  //"108 Vale-Alimentação  "
			oPrint:say (nL+nPD,&("nCl0"+STR(nValLIn,1)+"b")+10	,GPER140Sum(2,2,"A05"), oFont10, , , , 1)
		    fDesconto(@nValLin)
	   	Endif
	   	IF Alltrim(GPER140Sum(2,2,"A07")) <> "0,00" 	 
			oPrint:say (nL+nPT,&("nCl0"+STR(nValLIn,1)+"a")+15  		,STR0084, oFont08)  //"109 Reembolso Vale-Alimentação"
	   		oPrint:say (nL+nPD,&("nCl0"+STR(nValLIn,1)+"b")+10	,GPER140Sum(2,2,"A07"), oFont10, , , , 1)
	   		fDesconto(@nValLin)
		Endif
		IF Alltrim(GPER140Sum(2,2,"A11")) <> "0,00" 
			oPrint:say (nL+nPT,&("nCl0"+STR(nValLIn,1)+"a")+15	,STR0085, oFont08)  //"110 Contibuição para o FAPI"
			oPrint:say (nL+nPD,&("nCl0"+STR(nValLIn,1)+"b")+10	,GPER140Sum(2,2,"A11"), oFont10, , , , 1)
			fDesconto(@nValLin)
		Endif
		IF Alltrim(GPER140Sum(2,2,"A13")) <> "0,00" 
			oPrint:say (nL+nPT,&("nCl0"+STR(nValLIn,1)+"a")+15	,STR0086, oFont08)  //"111 Contribuição Sindical Laboral"
			oPrint:say (nL+nPD,&("nCl0"+STR(nValLIn,1)+"b")+10	,GPER140Sum(2,2,"A13"), oFont10, , , , 1)
			fDesconto(@nValLin)
		Endif
		oPrint:say (nL+nPT,&("nCl0"+STR(nValLIn,1)+"a")+15  	,STR0087, oFont08)  //"112.1 Previdência Social"
   		oPrint:say (nL+nPD,&("nCl0"+STR(nValLIn,1)+"b")+10	,GPER140Sum(2,1,"064/065"), oFont10, , , , 1)
   		fDesconto(@nValLin)
   		
  		oPrint:say (nL+nPT,&("nCl0"+STR(nValLIn,1)+"a")+15	,STR0088, oFont08)  //"112.2 Previdência Social 13º Salario"
   		oPrint:say (nL+nPD,&("nCl0"+STR(nValLIn,1)+"b")+10	,GPER140Sum(2,1,"070"), oFont10, , , , 1)
   		fDesconto(@nValLin)
	   		 
        IF Alltrim(GPER140Sum(2,2,"A10")) <> "0,00" 
        	oPrint:say (nL+nPT,&("nCl0"+STR(nValLIn,1)+"a")+15	,STR0089, oFont08)  //"113 Contribuição Previdência "
			oPrint:say (nL+nPD,&("nCl0"+STR(nValLIn,1)+"a")+15	,STR0090, oFont08)  //"Complementar"
	   		oPrint:say (nL+nPD,&("nCl0"+STR(nValLIn,1)+"b")+10	,GPER140Sum(2,2,"A10"), oFont10, , , , 1)
	   		fDesconto(@nValLin)
	   	Endif  
	   	
   		oPrint:say (nL+nPT,&("nCl0"+STR(nValLIn,1)+"a")+15  	,STR0091, oFont08)  //"114.1 IRRF"
		oPrint:say (nL+nPD,&("nCl0"+STR(nValLIn,1)+"b")+10	,GPER140Sum(2,1,"066/067"), oFont10, , , , 1)
		fDesconto(@nValLin)
     
		oPrint:say (nL+nPT,&("nCl0"+STR(nValLIn,1)+"a")+15	,STR0092, oFont08)  //"114.2 IRRF sobre 13º Salário"
		oPrint:say (nL+nPD,&("nCl0"+STR(nValLIn,1)+"b")+10	,GPER140Sum(2,1,"071"), oFont10, , , , 1)
		fDesconto(@nValLin)
			
		IF Alltrim(GPER140Sum(2,1,"152")) <> "0,00" 
			oPrint:say (nL+nPT,&("nCl0"+STR(nValLIn,1)+"a")+15	,STR0093, oFont08)  //"114.3 IRRF sobre Participação nos "
		  	oPrint:say (nL+nPD,&("nCl0"+STR(nValLIn,1)+"a")+15	,STR0094, oFont08)  //"Lucros ou Resultados"
			oPrint:say (nL+nPD,&("nCl0"+STR(nValLIn,1)+"b")+10	,GPER140Sum(2,1,"152"), oFont10, , , , 1)
		  	fDesconto(@nValLin)
		Endif
	Elseif nX=4 
        //Aglutina as verbas que serao geradas no campo 115
   		For nY:= 1 to Len(aHomD)
			If aHomD[nY,7] != 0 .Or. ( ( nPos115 := aScan( aHomDAux, { |aHomDAux| aHomDAux[4] == aHomD[nY,4] } ) ) == 0 )
				Aadd(aHomDAux,{aHomD[nY,1],aHomD[nY,2],aHomD[nY,3],aHomD[nY,4],aHomD[nY,5],aHomD[nY,6],aHomD[nY,7],aHomD[nY,8],aHomD[nY,9] })
			Else
				aHomDAux[nPos115,3] += aHomD[nY,3]
			EndIf
		Next
		aHomD := aClone( aHomDAux )
   		For nY:= 1 to Len(aHomD)
			If aHomD[nY,7]==0 .Or. aHomD[nY,7]==1
			   nCkHomV++
			Endif
		Next
		If nCkHomV>=4
			nTamL:=nTamL+Int((nCkHomV-4)/3)	
		Endif  
			
		If nCkHomV<4
			nW:=nValLin-1
			For nY := 1 to Len(aCpoFormD)
				If Val(Strtran(StrTran(aCpoFormD[nY,5],".",""),",","."))>0 
					nW++
					If nW==1
						oPrint:say (nL+nPT,nCl01a+15,aCpoFormD[nY,1]+" "+Capital(Substr(aCpoFormD[nY,3],1,33)), oFont08) 
						If Len(aCpoFormD[nY,3])>33
							oPrint:say (nL+nPD,nCl01a+15,aCpoFormD[nY,1]+" "+Substr(aCpoFormD[nY,3],34,33), oFont08) 
						Endif
						oPrint:say (nL+nPD,nCl01b+10,aCpoFormD[nY,5], oFont10) 
					Elseif nW==2
						oPrint:say (nL+nPT,nCl02a+15,aCpoFormD[nY,1]+" "+Capital(Substr(aCpoFormD[nY,3],1,33)), oFont08) 
						If Len(aCpoFormD[nY,3])>33
							oPrint:say (nL+nPD,nCl02a+15,aCpoFormD[nY,1]+" "+Substr(aCpoFormD[nY,3],34,33), oFont08) 
						Endif
						oPrint:say (nL+nPD,nCl02b+10,aCpoFormD[nY,5], oFont10) 
					Elseif nW==3
						nW:=0
						oPrint:say (nL+nPT,nCl03a+15,aCpoFormD[nY,1]+" "+Capital(Substr(aCpoFormD[nY,3],1,33)), oFont08) 
						If Len(aCpoFormD[nY,3])>33
							oPrint:say (nL+nPD,nCl03a+15,aCpoFormD[nY,1]+" "+Substr(aCpoFormD[nY,3],34,33), oFont08, , , , 1) 
						Endif
						oPrint:say (nL+nPD,nCl03b+10,aCpoFormD[nY,5], oFont10, , , , 1) 
						nL+=nAddL+10
						oPrint:line(nL,135,nL,nColMax )	
						fVerQuebra(2)
					Endif
				Endif
			Next
			nT:=0
			aEval( aHomD, { |x| nHomD += If ( X[7] == 0 ,1,0) })	
			For nY:= 1 to Len(aHomD)
				If aHomD[nY,7]==0
					nW++
					nT++ 
					If nW == 2 .And. nL >= 3194	
						lTotal2:= .T.
					Endif
					cItem:= "115."+AllTrim(Str(nT))
					If nW==1
						oPrint:say (nL+nPT,nCl01a+15,cItem+" "+Capital(Substr(aHomD[nY,1],1,33)), oFont08) 
						If Len(aHomD[nY,1])>33
							oPrint:say (nL+nPD,nCl01a+15,Substr(aHomD[nY,1],34,33), oFont08) 
						Endif
						oPrint:say (nL+nPD,nCl01b+10,TransForm(aHomD[nY,3],"@E 99,999,999.99"), oFont10, , , , 1) 
					Elseif nW==2
						oPrint:say (nL+nPT,nCl02a+15,cItem+" "+Capital(Substr(aHomD[nY,1],1,33)), oFont08) 
						If Len(aHomD[nY,1])>33
							oPrint:say (nL+nPD,nCl02a+15,Substr(aHomD[nY,1],34,33), oFont08) 
						Endif
						oPrint:say (nL+nPD,nCl02b+10,TransForm(aHomD[nY,3],"@E 99,999,999.99"), oFont10, , , , 1) 
					Elseif nW==3
						nW:=0
						oPrint:say (nL+nPT,nCl03a+15,cItem+" "+Capital(Substr(aHomD[nY,1],1,33)), oFont08) 
						If Len(aHomD[nY,1])>33
							oPrint:say (nL+nPD,nCl03a+15,Substr(aHomD[nY,1],34,33), oFont08) 
						Endif
						oPrint:say (nL+nPD,nCl03b+10,TransForm(aHomD[nY,3],"@E 99,999,999.99"), oFont10, , , , 1)   
						nL+=nAddL+10
						oPrint:line(nL,135,nL,nColMax )	
						fVerQuebra(2)
					Endif
				Endif
			Next
			Exit 
		Else
			Loop                                                                                                        
		Endif
	Elseif nX > 4
		nW:=nValLin-1
  		For nY := 1 to Len(aCpoFormD)
			If Val(Strtran(StrTran(aCpoFormD[nY,5],".",""),",","."))>0   		
				nW++
				If nW==1 
					oPrint:say (nL+nPT,nCl01a+15,aCpoFormD[nY,1]+" "+Capital(Substr(aCpoFormD[nY,3],1,33)), oFont08)
					If Len(aCpoFormD[nY,3]) >33
						oPrint:say (nL+nPD,nCl01a+15,aCpoFormD[nY,1]+" "+Substr(aCpoFormD[nY,3],34,33), oFont08)
					Endif
					oPrint:say (nL+nPD,nCl01b+10,aCpoFormD[nY,5], oFont10) 
				Elseif nW==2
					oPrint:say (nL+nPT,nCl02a+15,aCpoFormD[nY,1]+" "+Capital(Substr(aCpoFormD[nY,3],1,33)), oFont08) 
					If Len(aCpoFormD[nY,3]) >33
						oPrint:say (nL+nPD,nCl02a+15,aCpoFormD[nY,1]+" "+Substr(aCpoFormD[nY,3],34,33), oFont08)
					Endif					
					oPrint:say (nL+nPD,nCl02b+10,aCpoFormD[nY,5], oFont10) 
				Elseif nW==3 
					nW:=0
					oPrint:say (nL+nPT,nCl03a+15,aCpoFormD[nY,1]+" "+Capital(Substr(aCpoFormD[nY,3],1,33)), oFont08) 
					If Len(aCpoFormD[nY,3]) >33
						oPrint:say (nL+nPD,nCl03a+15,aCpoFormD[nY,1]+" "+Substr(aCpoFormD[nY,3],34,33), oFont08)
					Endif					
					oPrint:say (nL+nPD,nCl03b+10,aCpoFormD[nY,5], oFont10, , , , 1) 				
					nL+=nAddL+05
					oPrint:line(nL,135,nL,nColMax )
					fVerQuebra(2)
				Endif
			Endif
		Next	
	   	nT:=0	      
        //Aglutina as verbas que serao geradas no campo 115
   		For nY:= 1 to Len(aHomD)
			If aHomD[nY,7] != 0 .Or. ( ( nPos115 := aScan( aHomDAux, { |aHomDAux| aHomDAux[4] == aHomD[nY,4] } ) ) == 0 )
				Aadd(aHomDAux,{aHomD[nY,1],aHomD[nY,2],aHomD[nY,3],aHomD[nY,4],aHomD[nY,5],aHomD[nY,6],aHomD[nY,7],aHomD[nY,8],aHomD[nY,9] })
			Else
				aHomDAux[nPos115,3] += aHomD[nY,3]
			EndIf
		Next	         
	   	aEval( aHomD, { |x| nHomD += If ( X[7] == 0 ,1,0) })
		For nY:= 1 to Len(aHomD)
			If aHomD[nY,7]==0
				nW++
				nT++
				cItem:= "115."+AllTrim(Str(nT))
				If nW == 3 
					If (nL > 3100 .And. nL < 3194 .OR. nPagina <> 1) .And. (nHomD - nT) <= 1
				 		lTotal:= .T.
						nW:=1
						nL+=nAddL+05
						oPrint:line(nL,135,nL,nColMax )	
					ElseIf nL >= 3194
						fVerQuebra(2)
					Endif
				Endif
				If nW == 2 .And. nL >= 3194	
					lTotal2:= .T.
				Endif
				If nW==1
					oPrint:say (nL+nPT,nCl01a+15,cItem+" "+Capital(Substr(aHomD[nY,1],1,33)), oFont08) 
					If Len(aHomD[nY,1])>33
						oPrint:say (nL+nPD,nCl01a+15,cItem+" "+Substr(aHomD[nY,1],34,33), oFont08) 					
					Endif
					oPrint:say (nL+nPD,nCl01b+10,TransForm(aHomD[nY,3],"@E 99,999,999.99"), oFont10, , , , 1) 
				Elseif nW==2
					oPrint:say (nL+nPT,nCl02a+15,cItem+" "+Capital(Substr(aHomD[nY,1],1,33)), oFont08) 
					If Len(aHomD[nY,1])>33
						oPrint:say (nL+nPD,nCl02a+15,cItem+" "+Substr(aHomD[nY,1],34,33), oFont08) 					
					Endif
					oPrint:say (nL+nPD,nCl02b+10,TransForm(aHomD[nY,3],"@E 99,999,999.99"), oFont10, , , , 1) 
				Elseif nW==3
					nW:=0
					oPrint:say (nL+nPT,nCl03a+15,cItem+" "+Capital(Substr(aHomD[nY,1],1,33)), oFont08) 
					If Len(aHomD[nY,1])>33
						oPrint:say (nL+nPD,nCl03a+15,cItem+" "+Substr(aHomD[nY,1],34,33), oFont08) 					
					Endif
					oPrint:say (nL+nPD,nCl03b+10,TransForm(aHomD[nY,3],"@E 99,999,999.99"), oFont10, , , , 1)   
					nL+=nAddL+05
					oPrint:line(nL,135,nL,nColMax )						
					fVerQuebra(2)
				Endif
			Endif
		Next
		Exit 
	Endif
	If (nX < 4 .And. nValLin == 0) .or. (nX<5 .and. nCkHomV>3 )
		nL+=If(nX==1,(nAddL-42),nAddL+05)
		oPrint:line(nL,135,nL,nColMax )
		fVerQuebra(2)
	Endif
Next

While nL <= 3104 .And. nPagina==1
	nL+=nAddL+05
	oPrint:line(nL,135,nL,nColMax )
EndDo

If (nW < 2 .Or. (nW <= 2 .And. nHomD <> 0)).And. (nL > 3190 .Or. (lTotal .And. nPagina <> 1))
	nL -= nAddL+05
Endif   

If lTotal .And. !lTotal2 .And. nL > 3104
	nL-=(nAddL+05)
Endif

If (nL == 3104 .Or. nL == 3109) .And. (lTotal2 .And. !lTotal)
	nL+=(nAddL+05)
Endif
if nW <= 2 .And. nHomD == 0 .And. nL > 3190 
	lTemVerba := .T.
	if lAjustaLin
		nL -= nAddL+05
	endif
endif
IF lTemVerba
	oPrint:FillRect( {nL+05-90, nCl03a+10, nL+nAddL-90, nColMax}, oBrush1 )
	oPrint:say (nL+nPT-70,nCl03a+15,STR0097, oFont08n)   //"TOTAL DEDUÇÕES"
	oPrint:say (nL+nPD-90,nCl03b+10,Transform(nDesc,"@E 999,999,999.99"), oFont10, , , , 1)
	oPrint:FillRect( {nL+5, nCl03a+10, nL+nAddL+05, nColMax}, oBrush1 ) 
	oPrint:say (nL+nPT,nCl02a+15	,"            ", oFont08) 
	oPrint:say (nL+nPD,nCl02b+10	,"            ", oFont08) 
	oPrint:say (nL+nPT+20,nCl03a+15	,STR0099, oFont08n)  //"VALOR LÍQUIDO"
	oPrint:say (nL+nPD,nCl03b+10,Transform(nProv - nDesc,"@E 999,999,999.99"), oFont10, , , , 1)  	
Else
	oPrint:FillRect( {nL+05, nCl03a+10, nL+nAddL, nColMax}, oBrush1 )
	oPrint:say (nL+nPT+20,nCl03a+15,STR0097, oFont08n)   //"TOTAL DEDUÇÕES"
	oPrint:say (nL+nPD,nCl03b+10,Transform(nDesc,"@E 999,999,999.99"), oFont10, , , , 1)
	nL+=nAddL+05         
	fVerQuebra(2)
	oPrint:FillRect( {nL+5, nCl03a+10, nL+nAddL+05, nColMax}, oBrush1 )
	oPrint:line(nL,135,nL,nColMax )
	oPrint:say (nL+nPT,nCl01a+15,"        "	   , oFont08)
	oPrint:say (nL+nPD,nCl01b+10,"            ", oFont08) 
	oPrint:say (nL+nPT,nCl02a+15,"            ", oFont08) 
	oPrint:say (nL+nPD,nCl02b+10,"            ", oFont08) 
	oPrint:say (nL+nPT+20,nCl03a+15,STR0099, oFont08n)  //"VALOR LÍQUIDO"
	oPrint:say (nL+nPD,nCl03b+10,Transform(nProv - nDesc,"@E 999,999,999.99"), oFont10, , , , 1) 	
Endif	

nL+=nAddL+05 

//Fecha o box e cria as linhas verticais
oPrint:Box( nBoxIni,  135,nL,nColMax )
oPrint:line(nBoxIni,nCl01b-210,nL,nCl01b-210 )
oPrint:line(nBoxIni,nCl02a+10,nL,nCl02a+10 )
oPrint:line(nBoxIni,nCl02b-210,nL,nCl02b-210 )
oPrint:line(nBoxIni,nCl03a+10,nL,nCl03a+10 )
oPrint:line(nBoxIni,nCl03b-210,nL,nCl03b-210 )
 
oPrint:EndPage()

//Se teve mais de um ano trabalhado deve ser impresso o termo de homologacao (Anexo VII) ao inves do termo de quitacao (Anexo VI)
//Se possuir aviso previo indenizado, deve-se considerar os dias de aviso na validacao do ano trabalhado
lHomolog := ( ( DaySub( YearSum( SRA->RA_ADMISSA, 1 ), 1) <= SRG->RG_DATADEM ) .Or. ( Val(cVal69) > 0 .And. DaySub(YearSum( SRA->RA_ADMISSA, 1 ), 1) <= DaySum( SRG->RG_DATADEM, nDiasAv - 1 ) ) )

//INICIO DA IMPRESSAO DO TERMO DE QUITACAO/HOMOLOGACAO DE RESCISAO DE CONTRATO DE TRABALHO - ANEXO VI/VII - PORTARIA MTE N. 2.685 - 26/12/2011 - DOU 27/12/2011
oPrint:StartPage() 			//Inicia uma nova pagina
 
nL:=077

If lHomolog   
	oPrint:FillRect( {nL, 135, nL+nTit, nColMax}, oBrush1 )
	oPrint:Box(nL, 135,nL+(nAddL+50)+(nPT*5)+nAddL+(nAddL*9)+(nPT*5)-125+nSubT , nColMax ) 		//-- Box   -155
	oPrint:say (nL+05,278,STR0138, oFont13n) //-- "TERMO DE HOMOLOGAÇÃO DE RESCISÃO DE CONTRATO DE TRABALHO"	
Else   
	oPrint:FillRect( {nL, 135, nL+nTit, nColMax}, oBrush1 )
	oPrint:Box(nL, 135,nL+(nAddL+50)+(nPT*2)+nAddL+(nAddL*8)+(nPT*3)-100+nSubT , nColMax ) 		//-- Box 
	oPrint:say (nL+05,354,STR0121, oFont13n) //-- "TERMO DE QUITAÇÃO DE RESCISÃO DE CONTRATO DE TRABALHO"	
EndIf

oPrint:FillRect( {nL+nTit, 037, nL+nTit+nSubT-05, nColMax+10}, oBrush2 )

nL:=nL+nTit
oPrint:line(nL,135 ,nL,nColMax)

nL+=nSubT

oPrint:FillRect( {nL, 137, nL+nSubT, nColMax}, oBrush1 )
oPrint:line(nL,135 ,nL,nColMax) 			//Linha Horizontal

nL:=nL+nPT

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³IDENTIFICACAO DO EMPREGADOR                                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oPrint:say (nL,160,STR0122, oFont09n) 	//-- "EMPREGADOR"

nL:=nL+nSubT-05

oPrint:line(nL,135 ,nL,nColMax) 										//Linha Horizontal
oPrint:line(nL,535 ,nL+nAddL+10,535 )									//Linha Vertical Meio
oPrint:say (nL+05,155,STR0056, oFont08) 		 						//"01- CNPJ/CEI: 	
oPrint:say (nl+05,550,STR0001, oFont08)								    //"02- Razão Social / Nome:"
oPrint:say (nL+nPD,175 ,SUBSTR(If( Len(aInfo) >= 27 .And. !Empty( aInfo[27] ), aInfo[27], aInfo[8] )+Space(20),1,20), oFont10 ) //"|01- CNPJ: 
oPrint:say (nL+nPD,565 ,aInfo[3], oFont10 )							//"02- Razao Social / Nome:"

oPrint:FillRect( {nL+nAddL+10, 137, nL+nPT+nSubT+nAddL+05, nColMax}, oBrush1 )
oPrint:line(nL+nAddL+10,135 ,nL+nAddL+10,nColMax)						//Linha Horizontal
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³IDENTIFICACAO DO EMPREGADOR                                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nL:=nL+nPT
nL:=nL+nAddL+10

oPrint:say (nL,160,STR0123, oFont09n)   			//-- "TRABALHADOR"
oPrint:line(nL+nSubT-05,135 ,nL+nSubT-05,nColMax) 		//Linha Horizontal

nL:=nL+nSubT-05

oPrint:say (nL+nPT,160 ,STR0025, oFont08) 		//"10 PIS/PASEP:" 
oPrint:say (nL+nPT,650 ,STR0023, oFont08)		//"11 NOME:"
oPrint:line(nL+nAddL+10,135 ,nL+nAddL+10,nColMax) 	//Linha Horizontal
oPrint:line(nL,635 ,nL+nAddL+10,635 )			

oPrint:say (nL+nPD,175 ,SRA->RA_PIS,oFont10) //PIS
If SRA->(FieldPos("RA_NOMECMP")) # 0 .And. !Empty(SRA->RA_NOMECMP)
	oPrint:say (nL+nPD,665 ,Subs(SRA->RA_NOMECMP+Space(60),1,60),oFont10) //NOME
Else
	oPrint:say (nL+nPD,665 ,Subs(SRA->RA_NOME+Space(30),1,30),oFont10) //NOME
EndIf	
	
oPrint:say (nL+nAddL+nPT+10,160 ,"17 "+STR0024, oFont08) 	//17 Carteira de Trabalho
oPrint:say (nL+nAddL+nPT+10,650 , STR0012, oFont08)		//18 CPF:"
oPrint:say (nL+nAddL+nPT+10,1045 , STR0027, oFont08)		//19 Nasc.:"
oPrint:say (nL+nAddL+nPT+10,1440, STR0007, oFont08)		//20 Nome da Mae"

oPrint:say (nL+nAddL+nPD+10,160 , SRA->RA_NUMCP+"- "+SRA->RA_SERCP+"/"+SRA->RA_UFCP, oFont10)	//17 CNAE
oPrint:say (nL+nAddL+nPD+10,665 , SRA->RA_CIC, oFont10)											//18 CPF:"
oPrint:say (nL+nAddL+nPD+10,1060 , DtoC(SRA->RA_NASC), oFont10)									//19 Nasc.:"
oPrint:say (nL+nAddL+nPD+10,1455, SUBSTR(SRA->RA_MAE+Space(30),1,40), oFont10)					//20 Nome da Mae"  

nL := nL + nAddL + 10

oPrint:line(nL,635 ,nL+nAddL+10,635 )		//Linha Vertical Meio	
oPrint:line(nL,1030,nL+nAddL+10,1030)		//Linha Vertical Meio	
oPrint:line(nL,1425,nL+nAddL+10,1425)		//Linha Vertical Meio	

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³DADOS DO CONTRATO	                                                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

nL:=nL+nAddL+10

oPrint:FillRect( {nL, 137, nL+nSubT, nColMax}, oBrush1 )
oPrint:Line(nL,135,nL,nColMax) //Linha Horizontal
oPrint:say (nL+05,160,STR0124, oFont09n) //-- "CONTRATO"
nL:=nL+nSubT
oPrint:Box(nL,135,nL,nColMax) //Linha Horizontal
oPrint:say (nL+nPT,160,STR0019, oFont08) 							//22 Causa do Afastamento
If lSepCausa
	oPrint:say (nL+nPD,175,SubStr( Alltrim(cCausa),1,nCausaPos ), oFont10)
	oPrint:say (nL+nPD+50,175,SubStr( Alltrim(cCausa),nCausaPos + 1 ), oFont10)
Else
	oPrint:say (nL+nPD,175,Alltrim(cCausa), oFont10)
EndIf

oPrint:say (nL+nTip+nPT,160,STR0021	, oFont08) 					//24 Data de Admissao
oPrint:say (nL+nTip+nPD,175,DtoC(SRA->RA_ADMISSA), oFont10) 
oPrint:say (nL+nTip+nPT,650,STR0022, oFont08) 					//25 Data do Aviso Previo
oPrint:say (nL+nTip+nPD,665,DtoC(SRG->RG_DTAVISO), oFont10) 
oPrint:say (nL+nTip+nPT,1045,STR0026, oFont08) 					//26 Data de Afastamento
oPrint:say (nL+nTip+nPD,1060,DtoC(SRG->RG_DATADEM), oFont10) 
oPrint:say (nL+nTip+nPT,1440	,STR0028	, oFont08)	 			//27 Cod. Afast.
oPrint:say (nL+nTip+nPD,1455	,cCodAfa, oFont10) 
oPrint:say (nL+nTip+nPT,1735,STR0136	, oFont08) 					//29 Pensao Alimenticia (FGTS)
oPrint:say (nL+nTip+nPD,1750,Transform(nPerFGTS,"@E 999.99"), oFont10)

nL := nL + nTip + nPT - 05

oPrint:line(nL,135 ,nL,nColMax) 		//Linha Horizontal
oPrint:line(nL,635,nL+nAddL+10,635)		//Linha Vertical Meio	
oPrint:line(nL,1030,nL+nAddL+10,1030)		//Linha Vertical Meio	
oPrint:line(nL,1425,nL+nAddL+10,1425)		//Linha Vertical Meio
oPrint:line(nL,1720,nL+nAddL+10,1720)		//Linha Vertical Meio

nL := nL + nAddL + 10

oPrint:line(nL,135 ,nL,nColMax) 										//Linha Horizontal
          
oPrint:say (nL+nPT,160,STR0031	, oFont08) //30 Categoria do Trabalhador    

/*Categorias funcionarios considerados no TRCT através da portaria 1057/2012 	
01 - Empregado
03 - Trabalhador não vinculado ao RGPS, mas com direito ao FGTS
04 - Empregado - contrato de trab. por prazo determ. (Lei nº 9.601/98)
06 - Empregado Doméstico
07 - Menor Aprendiz (Lei 10.097/2000)*/
     
If SRA->RA_CATEG $ "03/04/06/07"
	If SRA->RA_CATEG == "03"
		cDescCateg := STR0159
	ElseIf SRA->RA_CATEG == "04"
		cDescCateg := STR0160
	ElseIf SRA->RA_CATEG == "06"
		cDescCateg := STR0161
	ElseIf SRA->RA_CATEG == "07"
		cDescCateg := STR0162
	EndIf
EndIf

oPrint:say (nL+nPD,180,cCateg+' - '+cDescCateg, oFont10)


If lHomolog
	
	nL := nL + nPT
//	oPrint:line(nL,035 ,nL,nColMax) 		//Linha Horizontal

	nL := nL + nAddL + 05	
	oPrint:say (nL+nPT,160,STR0139	, oFont08) //31 Código Sindical                                      
	oPrint:say (nL+nPD,160,cCodSind, oFont10)	
	oPrint:say (nL+nPT,650,STR0140, oFont08)  //32 CNPJ e Nome da Entidade Sindical Laboral
	oPrint:say (nL+nPD,665,cNomeSind, oFont10)

	oPrint:line(nL,135 ,nL,nColMax) 		//Linha Horizontal	
	oPrint:line(nL,635,nL+nAddL+nPT+05,635)		//Linha Vertical Meio
	
EndIf	

nL := nL + (nAddl*2) + nPT

If lHomolog
	nL -= 20
	oPrint:say (nL+nPT,140		,STR0141, oFont08)  //"Foi prestada, gratuitamente, assistência na rescisão do contrato de trabalho, nos termos do artigo n.º 477, § 1º, da Consolidaçao das Leis do Trabalho "                                                                                                                                                                                                                                                                                                                                                           
	nL += 35	
	oPrint:say (nL+nPT,140		,STR0142 , oFont08)  //"(CLT), sendo comprovado neste ato o efetivo pagamento das verbas rescisórias especificadas no corpo do TRCT, no valor líquido de R$ "
	nL += 35	
	oPrint:say (nL+nPT,140		,STR0157 + Transform(nProv - nDesc,"@E 999,999,999.99") + "," + STR0143, oFont08)  //"o qual, devidamente rubricado pelas partes, é parte integrante do presente Termo de Homologaçao."    
	nL += 35
	
	nL += 35
	oPrint:say (nL+nPT,140		,STR0144, oFont08)  //"As partes assistidas no presente ato de rescisão contratual foram identificadas como legítimas conforme previsto na Instruçao Normativa/SRT"                                                                                                                                                                                                                                                                                                                                                                       
	nL += 35	
	oPrint:say (nL+nPT,140		,STR0145, oFont08)  //"n.º 15/2010."
	                                                                                                      	
	nL += 70
	oPrint:say (nL+nPT,140		,STR0146, oFont08)  //“Fica ressalvado o direito de o trabalhador pleitear judicialmente os direitos informados no campo 155, abaixo."
				       
Else
	nL += 35
	oPrint:say (nL+nPT,140		,STR0125, oFont08)  //"Foi realizada a rescisão do contrato de trabalho do trabalhador acima qualificado, nos termos do artigo nº 477 da Consolidação das Leis do Trabalho (CLT). "                                                                                                                                                                                                                                                                                                                                                       
	nL += 35
	oPrint:say (nL+nPT,140		,STR0126, oFont08)  //"A assistência à rescisão prevista no § 1º do art. nº 477 da CLT não é devida, tendo em vista a duração do contrato de trabalho não ser superior a um ano "                                                                                                                                                                                                                                                                                                                                                         
	nL += 35
	oPrint:say (nL+nPT,140		,STR0127, oFont08)  //"de serviço e não existir previsão de assistência à rescisão contratual em Acordo ou Convenção Coletiva de Trabalho da categoria a qual pertence o "                                                                                                                                                                                                                                                                                                                                                                
	nL += 35
	oPrint:say (nL+nPT,140		,STR0128, oFont08)  //"trabalhador."                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                      
	
	nL += 70
	oPrint:say (nL+nPT,140		,STR0130 + Space(1)+ " ___/___/______ " + STR0131, oFont08) //"No dia __/__/____  foi realizado, nos termos do art. 23 da Instrução Normativa/SRT nº 15/2010, o efetivo pagamento das verbas rescisórias especificadas" 
	nL += 35
	oPrint:say (nL+nPT,140		,STR0132 + Space(2)+ Transform(nProv - nDesc,"@E 999,999,999.99") + STR0152, oFont08)  //"no corpo do TRCT, no valor líquido de R$ "##//", o qual, devidamente rubricado pelas partes, é parte integrante do presente Termo de Quitação." 
	nL += 35
	oPrint:say (nL+nPT,140		,STR0158, oFont08)
EndIf

nL += If( !lHomolog, 210, 105 )

oPrint:say (nL+nPT,140		," __________________________/___, ____ de __________________________ de ________ " , oFont10) 

nL := nL + nAddl
nL += If( !lHomolog, 210, 140 )

oPrint:say (nL+nPT,140		," ___________________________________________________________ " , oFont08) 

oPrint:say (nL+nPT+35,140		,STR0129 , oFont09) //150 Assinatura do Empregador ou Preposto

nL := nL + nAddl 
nL += 50

oPrint:say (nL+nAddL,140,"_________________________________________________________", oFont08) 
oPrint:say (nL+nAddL+nPT+30,150,STR0133, oFont09)//-- 151 Assinatura do Trabalhador

oPrint:say (nL+nAddL,1200,"_________________________________________________________", oFont08) 
oPrint:say (nL+nAddL+nPT+30,1215,STR0134, oFont09)//-- 152 Assinatura do Responsável Legal do Trabalhador

If lHomolog
	nL += 140
	nL := nL + nAddl 
	oPrint:say (nL+nAddL,140,"_________________________________________________________", oFont08) 
	oPrint:say (nL+nAddL+nPT+40,150,STR0148, oFont09)//-- "153 Carimbo e Assinatura do Assistente"                                                                                                                                                                                                                                                                                                                                                                                                                                                                            

	oPrint:say (nL+nAddL,1200,"_________________________________________________________", oFont08) 
	oPrint:say (nL+nAddL+nPT+40,1215,STR0149, oFont09)//-- "154 Nome do Órgão Homologador"                                                                                                                                                                                                                                                                                                                                                                                                                                                                                     

	nL:=nL+(nAddL*2)+(nPT)+50

	oPrint:Box(nL,135,nL+((nAddL+nPT)*5.3) + 540,nColMax) //BOX
	oPrint:say (nL+nPT+5,160,STR0150, oFont09)//-- "155 Ressalvas"

	nL := nL + ( ( nAddl + nPT + nPD ) * 2 ) + 540
Else
	nL := nL + nAddl * 2
	nL:=nL+(nAddL*2)+(nPT)+15	
	nL := nL + ( nAddl + nPT + nPD ) - 60
EndIf

nL:=nL+20+nPT

If !lHomolog
	nL+=200
	oPrint:Box((nL+(nAddL+nPT)),135,(nL+(nAddL+nPT))+55,nColMax) //BOX
Endif

If !lHomolog
	oPrint:say (nL+(nAddL+nPT)+nPT,160,STR0135, oFont09)//-- "156 Informações à CAIXA:"
Else
	oPrint:say (nL+((nAddL+nPT)*1.2)+25+nPT,160,STR0135, oFont09)//-- "156 Informações à CAIXA:"
EndIf

nL:=nL+20 

If lHomolog                                                                             
	oPrint:line((nL+((nAddL+nPT)*1.2)),135 ,(nL+((nAddL+nPT))*1.2),nColMax) 		//Linha Horizontal  
Endif


nL:=((nL+((nAddL+nPT)*2.0)) + If(!lHomolog, 0, 35)) - 30

oPrint:FillRect( {nL, 135, nL+nPD+nPD+nPD+35, nColMax+01}, oBrush1 )
oPrint:line(nL,135 ,nL,nColMax) 		//Linha Horizontal 
oPrint:say (nL,480			,STR0115, oFont12n) //"A ASSISTÊNCIA NO ATO DA RESCISÃO CONTRATUAL É GRATUITA."
oPrint:say (nL+nPD+10,180		,STR0116, oFont09n) //"Pode o trabalhador iniciar ação judicial quanto aos créditos resultantes das relações de trabalho até o limite de dois anos após a extinção do contrato de trabalho"
oPrint:say (nL+nPD+nPD+10,400	,STR0117, oFont09n) //"(Inc. XXIX, Art.7º da Constituição Federal/1988)."


oPrint:EndPage()

//FIM DA IMPRESSAO DO TEMRO DE QUITACAO DE RESCISAO

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³fNewLine  ³ Autor ³ Kelly Soares          ³ Data ³ 20.01.11 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Inicia nova linha na impressao das verbas rescisorias.     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ RdMake                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function fNewLine(nSoma)

DEFAULT nSoma := 05

If nXCol = 3
	nXCol := 0
	nL+=nAddL+nSoma
	oPrint:line(nL,135,nL,nColMax )		
Endif
nXCol++

//Verifica se atingiu o limite de linhas e efetua a quebra da pagina
fVerQuebra(1)

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³PenunSal  ³ Autor ³ Mauricio MR		    ³ Data ³ 16.02.11 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Obtem o penultimo salario do funcionario antes da demissao.³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ IMPRESH                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/

Static Function PenunSal(dAdmissao, dDemissao, cVerbas, cFolMes, cVerbSal)

Local nEpoch	:= Set( _SET_EPOCH  )	//Obtem a configuracao de seculo corrente

Local aArea		:= GetArea()
Local aSRCArea	:= SRC->(GetArea())

//-- Data do Penultimo Salario.
Local dDTPenSal 
Local nValPenSal     
Local cFilMat	:= SRA->(RA_FILIAL+RA_MAT)

DEFAULT dAdmissao	:= SRA->RA_ADMISSA	
DEFAULT	dDemissao  	:= SRG->RG_DATADEM  
DEFAULT	cVerbas		:= ''  
DEFAULT cFolMes		:= SuperGetMv("MV_FOLMES")  
DEFAULT cVerbSal	:= acodfol[318,1]


Set( _SET_EPOCH , 1920 )	//Altera o Set Epoch para 1920

dDTPenSal := If(Month(dDemissao)-1 != 0, CtoD('01/' +StrZero(Month(dDemissao)-1,2)+'/'+Right(StrZero(Year(dDemissao),4),2)),CtoD('01/12/'+Right(StrZero(Year(dDemissao)-1,4),2)) )

If MesAno(dDtPenSal) < MesAno(dAdmissao)
	dDTPenSal 	:= CTOD("  /  /  ")
	nValPenSal 	:= 0.00
Endif
//--Penultimo 
If !Empty(dDTPenSal)              
	nValPenSal := fBuscaAcm(cVerbas + cVerbSal  ,,dDTPenSal,dDTPenSal,"V")	//-- Salario do mes + verbas que incorporaram  ao salario
	//--Pesquisa no movimento mensal quando o mes corrente estiver aberto
	//--e nao encontrar salario nos acumulados anuais.
	If nValPenSal == 0 .And. MesAno(dDTPenSal) == cFolMes
		If SRC->(Dbseek(cFilMat))
			While !SRC->(eof()) .And. cFilMat == SRC->(RC_FILIAL+RC_MAT)
				If SRC->RC_PD $cVerbas + cVerbSal
					nValPenSal += SRC->RC_VALOR
				Endif
				SRC->(dbskip())
			Enddo
		Endif
	Endif
Endif             

/*/
ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³Restaura o Set Epoch Padrao								 ³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ/*/
Set( _SET_EPOCH , nEpoch )
	
RestArea(aSRCArea)
RestArea(aArea)

Return(nValPenSal)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³fVerQuebra³ Autor ³ Allyson M	            ³ Data ³ 25.03.13 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Verifica se quebra linha e finaliza os box e ilinhas.      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ RdMake                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function fVerQuebra( nTipo, lLinhas )

Default lLinhas := .T.

If nL > 3280 

	//Quebra nos proventos
	If nTipo == 1
		lQuebraP := .T.    
	//Quebra nos descontos
	Else
		lQuebraD := .T.
	EndIf
	//Fecha o box e cria as linhas verticais
	oPrint:Box( nBoxIni,  135,nL,nColMax )
	If lLinhas
		oPrint:line(nBoxIni,nCl01b-210,nL,nCl01b-210 )
		oPrint:line(nBoxIni,nCl02a+10,nL,nCl02a+10 )
		oPrint:line(nBoxIni,nCl02b-210,nL,nCl02b-210 )
		oPrint:line(nBoxIni,nCl03a+10,nL,nCl03a+10 )
		oPrint:line(nBoxIni,nCl03b-210,nL,nCl03b-210 )  
	EndIf

	oPrint:EndPage()  //Termina a página
	oPrint:StartPage()//Inicia uma nova pagina

	//Se imprime cabecalho novamente
	If lImpCabec
		//Imprime o cabecalho da rescisao novamente (Campos 01 a 32)
		fCabec()
		//Quebra nos proventos
		If nTipo == 1
			oPrint:say (nL+nSubT,nCl01a+15,STR0036, oFont09n) //-- "VERBAS RESCISÓRIAS"
			nL := nL+nSubT
			nBoxIni := nL      
			oPrint:say (nL+02+nSubT,nCl01a+15		,STR0037	, oFont09n) //"RUBRICAS"
			oPrint:say (nL+02+nSubT,nCl01b-200		,STR0038	, oFont09n) //"VALOR"
			oPrint:say (nL+02+nSubT,nCl02a+15		,STR0037	, oFont09n) //"RUBRICAS"
			oPrint:say (nL+02+nSubT,nCl02b-200		,STR0038	, oFont09n) //"VALOR"
			oPrint:say (nL+02+nSubT,nCl03a+15		,STR0037	, oFont09n) //"RUBRICAS"
			oPrint:say (nL+02+nSubT,nCl03b-200		,STR0038	, oFont09n) //"VALOR" 
		//Quebra nos descontos
		Else  
			//oPrint:Box(nL, 035,nL+nSubT, nColMax ) 									
			oPrint:say (nL+nSubT,nCl01a+15,STR0073, oFont09n)	//"DEDUÇÕES"
			nL := nL+nSubT
			nBoxIni := nL
			oPrint:say (nL+02+nSubT,nCl01a+15   	,STR0074, oFont09n)	 //"DESCONTO"
			oPrint:say (nL+02+nSubT,nCl01b-200	 	,STR0038, oFont09n) 	 //"VALOR"
			oPrint:say (nL+02+nSubT,nCl02a+15		,STR0074, oFont09n) 	 //"DESCONTO"
			oPrint:say (nL+02+nSubT,nCl02b-200		,STR0038, oFont09n) 	 //"VALOR"
			oPrint:say (nL+02+nSubT,nCl03a+15		,STR0074, oFont09n) 	 //"DESCONTO"
			oPrint:say (nL+02+nSubT,nCl03b-200 		,STR0038, oFont09n) 	 //"VALOR"
		EndIf
		nL += nSubT	
		oPrint:line(nL,135,nL,nColMax )
		nL += nSubT + 1
	Else
		nL := nBoxIni := 077
	EndIf  
	nPagina+= 1
EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³fCabec	³ Autor ³ Allyson M	            ³ Data ³ 06.05.13 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Imprime o cabecalho da Rescisoa.      					  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ RdMake                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function fCabec( nTipo, lLinhas )

Local cTabRes	:= If(cPaisLoc $ "MEX", "S025", If((cPaisLoc $ "BOL"), "S013", "S043"))

nL:=078

oBrush1 := TBrush():New( ,  RGB(197,197,197)  )  
oBrush2	:=  TBrush():New( ,  CLR_WHITE  )  
oPrint:FillRect( {nL, 135, nL+(nTit-60)+nTit, nColMax}, oBrush1 )

oPrint:Box(nL, 135,nL+(nTit-50)+(nTit+10)+nPT+10+nTit+nTit+(nTit*3)+20+nPT+nTit+(nTit*4)+nTit+(nTit*3)+540   , nColMax ) 		//-- Box p/ Tit. "TERMO DE RESCISÃO DO CONTRATO DE TRABALHO"

nL:=nL+nTit-60
oPrint:say (nL,537,STR0003, oFont13n) //-- "TERMO DE RESCISÃO DO CONTRATO DE TRABALHO"
                                              
oPrint:FillRect( {nL+nTit, 037, nL+nTit+nSubT-15, nColMax+10}, oBrush2 )
oPrint:line(nL+nTit,135 ,nL+nTit,nColMax) 			//Linha Horizontal
nL:=nL+nTit
//oPrint:line(nL,035 ,nL,nColMax) 			//Linha Horizontal

oPrint:FillRect( {nL+nSubT-15, 137, nL+nSubT+nSubT-15, nColMax}, oBrush1 )
oPrint:line(nL+nSubT-15,135 ,nL+nSubT-15,nColMax)
nL:=nL+nSubT+nPT-15
oPrint:say (nL-05,890,STR0002, oFont09n) 	//-- "IDENTIFICAÇÃO DO EMPREGADOR"



//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³IDENTIFICACAO DO EMPREGADOR                                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nL:=nL+nSubT+05
//oPrint:Box( nL , 0035 , nL+(nAddL*3) ,nColMax ) 	//-- Box Identificacao do Trabalhador
                                 

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Efetua a impressao do texto na vertical                                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

oPrint:line(nL-10,135 ,nL-10,nColMax) 							//Linha Horizontal
oPrint:line(nL-10,635 ,nL+nAddL,635 )							//Linha Vertical Meio
oPrint:say (nL+05,155,STR0056, oFont08) 		 			//"01- CNPJ/CEI: 	
oPrint:say (nl+05,650,STR0001, oFont08)					//"02- Razão Social / Nome:"  
oPrint:say (nL+nPD,175 ,SUBSTR(If( Len(aInfo) >= 27 .And. !Empty( aInfo[27] ), aInfo[27], aInfo[8] )+Space(20),1,20), oFont10 ) 	//"|01- CNPJ: 
oPrint:say (nL+nPD,665 ,aInfo[3], oFont10 )					//"02- Razao Social / Nome:"

oPrint:line(nL+nAddL,135 ,nL+nAddL,nColMax) 				//Linha Horizontal	
oPrint:line(nL+nAddL,1580,nL+(nAddL*2)+10,1580)				//Linha Vertical Meio	BAIRRO
oPrint:say (nL+nAddL+05,155 ,"03 "+STR0005, oFont08)      	//"Endereço (Logradouro, nº, andar, apartamento)"
oPrint:say (nL+nAddL+05,1620,"04 "+STR0014, oFont08)		//04 Bairro : "
oPrint:say (nL+nAddL+nPD,170 ,aInfo[4] , oFont08)			//03 Endereco   : "
oPrint:say (nL+nAddL+nPD,1170,"- "+aInfo[14], oFont08)			//03 Complemento
oPrint:say (nL+nAddL+nPD,1635,aInfo[13], oFont10)	   		//04 Bairro : "
	
oPrint:line(nL+(nAddL*2)+10,900 ,nL+(nAddL*3)+20,900 )		//Linha Vertical Meio
oPrint:line(nL+(nAddL*2)+10,1080,nL+(nAddL*3)+20,1080)		//Linha Vertical Meio
oPrint:line(nL+(nAddL*2)+10,1300,nL+(nAddL*3)+20,1300)		//Linha Vertical Meio	
oPrint:line(nL+(nAddL*2)+10,1580,nL+(nAddL*3)+20,1580)  		//Linha Vertical Meio
oPrint:line(nL+(nAddL*2)+10,0135,nL+(nAddL*2)+10,nColMax) 		//Linha Horizontal
oPrint:say (nL+(nAddL*2)+15,155 ,"05 "+STR0015, oFont08)										//"|05 Munic.: "
oPrint:say (nL+(nAddL*2)+15,920 ,"06 "+STR0016, oFont08)										//"|06 UF : "
oPrint:say (nL+(nAddL*2)+15,1100,"07 "+STR0013, oFont08)								   		//"|07 Cep: "
oPrint:say (nL+(nAddL*2)+15,1320,"08 "+STR0017, oFont08)										//"|08 CNAE " 
oPrint:say (nL+(nAddL*2)+15,1600,"09 "+STR0004, oFont08)										//"|09 CNPJ/CEI Tomador/Obra: "

oPrint:say (nL+(nAddL*2)+10+nPD,175 ,aInfo[5] , oFont10)									  	 	//"|05 Munic.: "
oPrint:say (nL+(nAddL*2)+10+nPD,920 ,aInfo[6] , oFont10)									 	  	//"|06 UF : "
oPrint:say (nL+(nAddL*2)+10+nPD,1100,aInfo[7] , oFont10)									  		//"|07 Cep: "
oPrint:say (nL+(nAddL*2)+10+nPD,1310,aInfo[16], oFont10)									  		//"|08 CNAE"
oPrint:say (nL+(nAddL*2)+10+nPD,1600,Substr(fDesc("CTT",SRA->RA_CC,"CTT_CEI")+Space(5),1,15), oFont10)//"|09 CNPJ/CEI Tomador/Obra: "

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³IDENTIFICACAO DO TRABALHADOR                                                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//nL:=535
nL:=nL+(nAddL*3)+20 

//oPrint:Box(nL, 035,nL+81+(nAddL*4), nColMax ) 	//-- Box p/ Tit. Identificacao do Trabalhador  
oPrint:FillRect( {nL, 137, nL+nSubT, nColMax}, oBrush1 )
oPrint:line(nL,135 ,nL,nColMax) 		//Linha Horizontal	
oPrint:say (nL+05,880,STR0006, oFont09n)			//"IDENTIFICAÇÃO DO TRABALHADOR"  
oPrint:line(nL+nSubT,135 ,nL+nSubT,nColMax) 		//Linha Horizontal	//-- Identificacao do Trabalhador 
nL:=nL+nSubT										//-- Identificacao do Trabalhador 
nL:=nL+nPT


oPrint:say (nL+nPT,155 ,STR0025, oFont08) 		//"10 PIS/PASEP:" 
oPrint:say (nL+nPT,525 ,STR0023, oFont08)		//"11 NOME:"
oPrint:line(nL+nAddL+10,135 ,nL+nAddL+10,nColMax) //Linha Horizontal
oPrint:line(nL,505 ,nL+nAddL+nPT,505 )				//Linha Vertical Meio	

oPrint:say (nL+nPD,175 ,SRA->RA_PIS,oFont10) //PIS
If SRA->(FieldPos("RA_NOMECMP")) # 0 .And. !Empty(SRA->RA_NOMECMP)
	oPrint:say (nL+nPD,540 ,Subs(SRA->RA_NOMECMP+Space(60),1,60),oFont10) //NOME
Else
	oPrint:say (nL+nPD,540 ,Subs(SRA->RA_NOME+Space(30),1,30),oFont10) //NOME
EndIf	
	
oPrint:say (nL+nAddL+nPT+15,155 ,"12 "+STR0005, oFont08)  	//"Endereço (Logradouro, nº, andar, apartamento)"
oPrint:say (nL+nAddL+nPT+15,1825,"13 "+STR0014, oFont08)	  	//"|04 Bairro : "
If SRA->(FieldPos("RA_NUMENDE")) # 0 .And. !Empty(SRA->RA_NUMENDE) 
	oPrint:say (nL+nAddL+nPD+15,175 ,Subs(SRA->RA_ENDEREC+', '+SRA->RA_NUMENDE+Space(40),1,40),oFont10) // "|03 Endereco + Numero de Endereço
Else
	oPrint:say (nL+nAddL+nPD+15,175 ,Subs(SRA->RA_ENDEREC+Space(30),1,30),oFont10)	//"|03 Endereco   : "
EndIf
oPrint:say (nL+nAddL+nPD+15,935 ,SRA->RA_COMPLEM, oFont10)	//"|03 Complemento
oPrint:say (nL+nAddL+nPD+15,1840,SRA->RA_BAIRRO, oFont10)		//"|04 Bairro : "
oPrint:line(nL+(nAddL*2)+20,135 ,nL+(nAddL*2)+20,nColMax) 		//Linha Horizontal
oPrint:line(nL+nAddL+10,1805,nL+(nAddL*2)+20,1805)				//Linha Vertical Meio	

oPrint:say (nL+(nAddL*2)+nPT+20,155 ,"14 "+STR0015, oFont08)	//"|Munic.: "
oPrint:say (nL+(nAddL*2)+nPT+20,720 ,"15 "+STR0016, oFont08)	//"|UF : "
oPrint:say (nL+(nAddL*2)+nPT+20,1020,"16 "+STR0013, oFont08)	//"|Cep: "
oPrint:say (nL+(nAddL*2)+nPT+20,1370,"17 "+STR0024, oFont08)	//"|CTPS"
oPrint:say (nL+(nAddL*2)+nPT+20,1825, STR0012, oFont08)		//18 CPF:"

oPrint:say (nL+(nAddL*2)+nPD+20,175 ,SRA->RA_MUNICIP, oFont10)	//"|Munic.: " 
oPrint:say (nL+(nAddL*2)+nPD+20,740 ,SRA->RA_ESTADO , oFont10)	//"|UF : "
oPrint:say (nL+(nAddL*2)+nPD+20,1035,SRA->RA_CEP , oFont10)		//"|Cep: "
oPrint:say (nL+(nAddL*2)+nPD+20,1385,SRA->RA_NUMCP+"- "+SRA->RA_SERCP+"/"+SRA->RA_UFCP, oFont10)	//"|CTPS"
oPrint:say (nL+(nAddL*2)+nPD+20,1840,SRA->RA_CIC, oFont10)		//18 CPF:"

oPrint:line(nL+(nAddL*3)+30,135 ,nL+(nAddL*3)+30,nColMax) 	//Linha Horizontal 
oPrint:line(nL+(nAddL*2)+20,700 ,nL+(nAddL*3)+30,700 )		//Linha Vertical Meio	
oPrint:line(nL+(nAddL*2)+20,1000,nL+(nAddL*3)+30,1000)		//Linha Vertical Meio	
oPrint:line(nL+(nAddL*2)+20,1350,nL+(nAddL*3)+30,1350)		//Linha Vertical Meio	
oPrint:line(nL+(nAddL*2)+20,1805,nL+(nAddL*3)+30,1805)		//Linha Vertical Meio	

oPrint:say (nL+(nAddL*3)+nPT+30,155 , STR0027, oFont08)		//19 Nasc.:"
oPrint:say (nL+(nAddL*3)+nPT+30,510, STR0007, oFont08)		//20 Nome da Mae"
oPrint:say (nL+(nAddL*3)+nPD+30,180 , DtoC(SRA->RA_NASC), oFont10)	//19 Nasc.:"
oPrint:say (nL+(nAddL*3)+nPD+30,520, SUBSTR(SRA->RA_MAE+Space(30),1,40), oFont10)	//20 Nome da Mae"  
oPrint:line(nL+(nAddL*3)+30,0500,nL+(nAddL*4)+40,0500)	//Linha Vertical Meio	

nL:=nL+(nAddL*4)+40
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³DADOS DO CONTRATO	                                                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//oPrint:Box(nL, 035,nL+70+80+(nAddL*3), nColMax ) 	//-- Box p/ Tit. "DADOS DO CONTRATO"   
oPrint:FillRect( {nL, 137, nL+nSubT, nColMax}, oBrush1 )

oPrint:Line(nL,135,nL,nColMax) //Linha Horizontal
oPrint:say (nL+05,997,STR0008, oFont09n) //-- "DADOS DO CONTRATO"

nL:=nL+nSubT
oPrint:Box(nL+nTip,135,nL,nColMax) //Linha Horizontal

oPrint:say (nL+nPT,155	,STR0009	  , oFont08) //"21 Tipo de Contrato" 
oPrint:say (nL+nPD,180	,If( ( ( SRA->RA_TPCONTR=="1" ) .or. Empty(SRA->RA_TPCONTR)),;
								STR0010 ,;//"1. Contrato de trabalho por prazo indeterminado"
								If(SRA->RA_CLAURES=="1", STR0011, STR0018)), oFont10)  //"2. Contrato de trabalho por prazo determinado com cláusula assecuratória de direito recíproco de rescisão antecipada."##"3. Contrato de trabalho por prazo determinado sem cláusula assecuratória de direito recíproco de rescisão antecipada."

nL:=nL+nTip-5
oPrint:say (nL+nPT,155,STR0019, oFont08) //"22 Causa do Afastamento" 
If lSepCausa
	oPrint:say (nL+nPD,175,Alltrim( SubStr(cCausa,1,nCausaPos) ), oFont10)
	oPrint:say (nL+nPD+50,175,Alltrim( SubStr(cCausa,nCausaPos+1) ), oFont10)
Else
	oPrint:say (nL+nPD,175,Alltrim(cCausa), oFont10)
EndIf

oPrint:say (nL+nTip+nPT,155	,STR0020	, oFont08) //"23 Remuneração Mês Ant."
aAreaSRD:=GetArea()
nOrderSRD:=SRD->(DbSetOrder())

nPenunSal:= PenunSal(SRA->RA_ADMISSA, SRG->RG_DATADEM, cVerbas_Aux, /*cFolMes*/, acodfol[318,1])

IF Empty(nPenunSal)  
	nPenunSal:= SRG->RG_SALMES
Endif

oPrint:say (nL+nTip+nPD+10,180	,Transform(nPenunSal,"@E 999,999,999.99"), oFont10)  

DbSelectArea(aAreaSRD)

//If VerifX32()
//	fPHist82(SRA->RA_FILIAL ,"32",SRG->RG_TIPORES+'1'+"  ",57,3,@cCodAfa)
//Else
	fPHist82(SRA->RA_FILIAL ,"32",SRG->RG_TIPORES+"  ",57,3,@cCodAfa)
//EndIf

nPos		:= fPosTab(cTabRes, SRG->RG_TIPORES, "==", 04)
cCodAfa		:= fTabela(cTabRes,nPos,25)

oPrint:say (nL+nTip+nPT,586+15,STR0021	, oFont08) //"24 Data de Admissão"
oPrint:say (nL+nTip+nPD+10,586+30,DtoC(SRA->RA_ADMISSA), oFont10) 
oPrint:say (nL+nTip+nPT,1002+15,STR0022, oFont08) //"25 Data do Aviso Prévio"
oPrint:say (nL+nTip+nPD+10,1002+30,DtoC(SRG->RG_DTAVISO), oFont10) 
oPrint:say (nL+nTip+nPT,1378+15,STR0026, oFont08)//"26 Data de Afastamento" 
oPrint:say (nL+nTip+nPD+10,1378+30,DtoC(SRG->RG_DATADEM), oFont10) 
oPrint:say (nL+nTip+nPT,1778+15,STR0155	, oFont08) //"27 Cód. Afastamento"
oPrint:say (nL+nTip+nPD+10,1778+30,cCodAfa, oFont10) 

oPrint:line(nL+nTip,576,nL+nTip+nAddL+10,576)	//Linha Vertical Meio	
oPrint:line(nL+nTip,1002,nL+nTip+nAddL+10,1002)	//Linha Vertical Meio	
oPrint:line(nL+nTip,1378,nL+nTip+nAddL+10,1378)	//Linha Vertical Meio
oPrint:line(nL+nTip,1768,nL+nTip+nAddL+10,1768)	//Linha Vertical Meio
oPrint:line(nL+nTip,135 ,nL+nTip,nColMax) 	//Linha Horizontal
          

oPrint:say (nL+nTip+nAddL+nPT+10,155,STR0029	, oFont08) //"28 Pensão Alim. (%) (TRCT)"
oPrint:say (nL+nTip+nAddL+nPD+10,180,Transform(nPerPensa,"@E 999.99"), oFont10) 
oPrint:say (nL+nTip+nAddL+nPT+10,572+15,STR0030	, oFont08) //"29 Pensão Alim. (%) (FGTS)"
oPrint:say (nL+nTip+nAddL+nPD+10,572+30,Transform(nPerFGTS,"@E 999.99"), oFont10) 
oPrint:say (nL+nTip+nAddL+nPT+10,1002+15,STR0031	, oFont08)//"30 Categoria do Trabalhador" 

/*Categorias funcionarios considerados no TRCT através da portaria 1057/2012 	
01 - Empregado
03 - Trabalhador não vinculado ao RGPS, mas com direito ao FGTS
04 - Empregado - contrato de trab. por prazo determ. (Lei nº 9.601/98)
06 - Empregado Doméstico
07 - Menor Aprendiz (Lei 10.097/2000)*/

If SRA->RA_CATEG $ "03/04/06/07"
	If SRA->RA_CATEG == "03"
		cDescCateg := STR0163
	ElseIf SRA->RA_CATEG == "04"
		cDescCateg := STR0164
	ElseIf SRA->RA_CATEG == "06"
		cDescCateg := STR0161
	ElseIf SRA->RA_CATEG == "07"
		cDescCateg := STR0162
	EndIf
EndIf

oPrint:say (nL+nTip+nAddL+nPD+10,1002+30,cCateg+' - '+cDescCateg, oFont10) 
                                                  	
oPrint:line(nL+nTip+nAddL+10,0562,nL+nTip+(nAddL*2)+20,562 )										//Linha Vertical Meio	
oPrint:line(nL+nTip+nAddL+10,1002,nL+nTip+(nAddL*2)+20,1002)										//Linha Vertical Meio	
oPrint:line(nL+nTip+nAddL+10,135 ,nL+nTip+nAddL+10,nColMax) 									//Linha Horizontal

IF MV_PAR24 == 1
	cOrgao	:=	fGetOrgao(SRA->RA_SINDICA,xFilial("RCE"))
ElseIf MV_PAR24 == 2
	cOrgao	:=	fGetOrgao(MV_PAR25,xFilial("RCE"))
Else                                            
	cOrgao	:=	""
EndIf

oPrint:say (nL+nTip+(nAddL*2)+nPT+30,155	,STR0033	, oFont08) //"31 Codigo Sindical"
oPrint:say (nL+nTip+(nAddL*2)+nPT+30,576+15 ,STR0140	, oFont08) //"32 CNPJ e Nome da Entidade Sindical Laboral"
If MV_PAR24 <> 3
	fSindic(@cCodSind,@cNomeSind)
	If ( SRA->RA_VIEMRAI <> "20" .AND. SRA->RA_VIEMRAI <> "25" )
		oPrint:say (nL+nTip+(nAddL*2)+30+nPD,155	,cCodSind, oFont10) 
	Endif
	oPrint:say (nL+nTip+(nAddL*2)+nPD+30,576+30,cNomeSind, oFont10)  
Endif	

oPrint:line(nL+nTip+(nAddL*2)+20,576,nL+nTip+(nAddL*3)+30,576 )											//Linha Vertical Meio	
oPrint:line(nL+nTip+(nAddL*2)+20,135 ,nL+nTip+(nAddL*2)+20,nColMax) 										//Linha Horizontal

nL:=nL+nTip+(nAddL*3)+30

oPrint:FillRect( {nL, 135, nL+nSubT, nColMax}, oBrush1 )
oPrint:Box(nL, 135,nL+(nSubT*3), nColMax ) 	//-- Box p/ Tit. "DISCRIMINAÇÃO DAS VERBAS RESCISÓRIAS"
oPrint:say (nL+05,805,STR0035, oFont09n) 	//-- "DISCRIMINAÇÃO DAS VERBAS RESCISÓRIAS"

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³fDesconto ³ Autor ³ Gustavo M		        ³ Data ³ 20/06/13 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Quebra de linha para os descontos.						  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ IMPRESH                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function fDesconto(nValLin)

nValLin++
If nValLin > 3
	nL+=nAddL+05
 	oPrint:line(nL,135,nL,nColMax )
   	fVerQuebra(2)
   	nValLin := 1
Endif
 
Return   

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³fAjustaLin³ Autor ³ Claudinei Soares      ³ Data ³ 27/11/13 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Ajusta a impressao,caso existam linhas em branco disponiveis³±±
±±³          ³no quadro de Verbas Rescisorias ou Deducoes, utilizando uma ³±±
±±³          ³unica pagina, se possivel. Verbas(3 linhas) Deduc(2 linhas).³±±
±±³          ³nRubric = numero de rubricas da secao verbas                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ IMPRESH                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function fAjustaLin(nRubric)
                    
Local nRubDeduc := 8
Local nY		:= 0
Local nUsaLinha	:= 0
Local nLDisponi := 0

//Conta as rubricas de Deducoes

GPER140Sum(2,3,"172/170/128/058/056") 	//"100 Pensão Alimentícia"
GPER140Sum(2,2,"A01") 					//"101 Adiantamento Salarial"
GPER140Sum(2,2,"A02") 					//"102 Adiantamento de 13º Salário"
GPER140Sum(2,1,"113/972") 					//"103 Aviso-Prévio Indenizado"
GPER140Sum(2,1,"064/065")	 			//"112.1 Previdência Social"
GPER140Sum(2,1,"070") 					//"112.2 Previdência Social 13º Salario"
GPER140Sum(2,1,"066/067") 				//"114.1 IRRF"
GPER140Sum(2,1,"071")	 				//"114.2 IRRF sobre 13º Salário"	

if Val(Alltrim(GPER140Sum(2,2,"A09") )) <> 0					//"104 Multa Art. 480/CLT"
	nRubDeduc ++
Endif
if Val(Alltrim(GPER140Sum(2,2,"A08"))) <> 0					//"105 Empréstimo em Consignação"
	nRubDeduc ++
Endif
if Val(Alltrim(GPER140Sum(2,2,"A04"))) <> 0					//"106 Vale-Transporte" 
	nRubDeduc ++
Endif
if Val(Alltrim(GPER140Sum(2,2,"A06"))) <> 0					//"107 Reembolso do Vale-Transporte"
	nRubDeduc ++
Endif
if Val(Alltrim(GPER140Sum(2,2,"A05"))) <> 0					//"108 Vale-Alimentacao"
	nRubDeduc ++
Endif
if Val(Alltrim(GPER140Sum(2,2,"A07"))) <> 0					//"109 Reembolso Vale-Alimentação" 	                                                          
	nRubDeduc ++
Endif
if Val(Alltrim(GPER140Sum(2,2,"A11"))) <> 0					//"110 Contibuição para o FAPI" 
	nRubDeduc ++
Endif
if Val(Alltrim(GPER140Sum(2,2,"A13"))) <> 0					//"111 Contribuição Sindical Laboral"	   		 
	nRubDeduc ++
Endif
if Val(Alltrim(GPER140Sum(2,2,"A10"))) <> 0					//"113 Contribuição Previdência " 		
	nRubDeduc ++
Endif
if Val(Alltrim(GPER140Sum(2,1,"152"))) <> 0					//"114.3 IRRF sobre Participação nos "
	nRubDeduc ++	
Endif

//Campos 115
For nY:= 1 to Len(aHomD)
	If aHomD[nY,7] == 0
		nRubDeduc ++
	EndIf
Next

// Obtem a quantidade de linhas necessarias para o grupo de Deducao.
If nRubDeduc > 19 .and. nRubDeduc < 23
	nUsaLinha := 2
ElseIf nRubDeduc > 16 .and. nRubDeduc < 20
	nUsaLinha := 1
Elseif nRubDeduc > 22
	nUsaLinha := 3
Endif

// Obtem a quantidade de linhas disponiveis no grupo de Verbas Rescisorias.
If nRubric < 23
	nLDisponi := 3
ElseIf nRubric < 26 .and. nRubric > 22
	nLDisponi := 2
ElseIf nRubric < 29 .and. nRubric > 25
	nLDisponi := 1
Endif

nLinLivre := nLDisponi - nUsaLinha

Return (nLinLivre)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³fSindic³ Autor ³ Renan Borges    	        ³ Data ³ 21/08/14 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Preenchimento do código de sindicato.					  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ IMPRESH                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function fSindic(cCodSind,cNomeSind)
Local lTrabRural
Local aAreaRCE
Local cCodSind := SRA->RA_SINDICA

If MV_PAR24 == 2
	cCodSind := MV_PAR25
EndIf

	lTrabRural := ( SRA->RA_VIEMRAI == "20" .Or. SRA->RA_VIEMRAI == "25" )
	
	If !Empty(cCodSind)
		aAreaRCE := GetArea()
		
		DbSelectArea("RCE")
		If DbSeek(xFilial('RCE',SRA->RA_FILIAL)+cCodSind)                          
			if !lTrabRural
				If ( ALLTRIM(STR(VAL(RCE->RCE_ENTSIN))) == ALLTRIM(RCE->RCE_ENTSIN) )
					cCodSind  := Transform(RCE->RCE_ENTSIN,"@R 999.999.999.99999-9")
				Else
					cCodSind  := ALLTRIM(RCE->RCE_ENTSIN)					
				EndIf
		    Endif
			cNomeSind := Transform( RCE->RCE_CGC , "@R 99.999.999/9999-99") + " - " + RCE->RCE_DESCRI
		EndIf
		
		RestArea(aAreaRCE)
	EndIf
	
	//Se nao existir entidade representativa da categoria, deve ser usado os dados do MTE
	If !lTrabRural .And. Empty(cCodSind)
		cCodSind  := '999.000.000.00000-3'
		cNomeSind := '37.115.367/0035-00 - Ministério do Trabalho e Emprego - MTE'
	EndIf
	
Return   

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³fSepCausa³ Autor ³ Renan Borges           ³ Data ³ 17/11/14 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Quebra do conteudo da Causa de Afastamento                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ IMPRESH                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function fSepCausa(cCausa, nCausaPos)
Local nCont	// Verificar a partir deste caracter pois ele já pode ser um ESPAÇO
Local lRet		:= .F.	// Irá definir se separa ou não.

If Len(AllTrim(cCausa)) > 77 // Tamanho máximo de caracteres que não ultrapassam a margem 
	For nCont := 78 To 0 Step -1
		If Asc(Substr(Alltrim(cCausa),nCont,1)) == 32
			lRet	:= .T.
			Exit
		EndIf
	Next
EndIf

nCausaPos	:= nCont

Return lRet

Static Function fPerArquisitivo()                                                                                           
Local aArea   := GetArea()
Local aAreaSRF  := SRF->(GetArea())

Local dIPerAqui  := Ctod("") 
Local dDtBasFim  := Ctod("")
Local dSvDtDem  := dDataDem
Local nDiasVenc  := 0
Local nDiasProp  := 0

Private aPerFerias  := {}

//-- Garante a existencia de registro na programacao de ferias
IF !SRF->( dbSeek( SRA->RA_FILIAL + SRA->RA_MAT ) )
 SRF->(RecLock("SRF",.T.))
 SRF->RF_FILIAL := SRA->RA_FILIAL
 SRF->RF_MAT    := SRA->RA_MAT
 SRF->RF_DATABAS:= SRA->RA_ADMISSA
 SRF->(MsUnlock())
Endif
  
dIPerAqui:=SRF->RF_DATABAS
//Verifica se pagou sabado e domingo e soma dois dias 'a data de demissao se esta for uma sexta feira
If SRG->RG_SABDOM == "1" .And. DoW( dDataDem ) == 6
 dDataDem += 2
EndIf
Calc_Fer(@dIPerAqui,dDataDem,,,,,,.F.)   

//Se houve afastamento R - X - W, altera os periodos no aPerFerias
If ( nPos := aScan(aPerFerias, {|x| x[6] > 0}) ) > 0
 AjPerRXW(nPos)    
Else
 Calc_Fer(dIPerAqui,dDataDem+If(cAvPrevio$ "S*I" .and. nDiasAv > 0,nDiasAv,0),,,,,,.F.)   
Endif

dDataDem := dSvDtDem

RestArea(aAreaSRF)
RestArea(aArea)
Return(aPerFerias)



Static Function Calc_Fer(uParam1,uParam2,uParam3,uParam4,uParam5,uParam6,uParam7,uParam8,uParam9,uParam10,uParam11,uParam12,uParam13,uParam14,uParam15,uParam16) /*
Function Calc_Fer(dDtBasFer,dDtLimite,nDiasFeVe,nDiasFeAv,nTDiasAfa,cDescTipAfa,dDtFimOk,lGravaHist,cTipAfa,lRetDiaProp,lDiasAfAcum,lMudaPer,nTotAfa8,cCodTipAfa,lTpAviso,dRetFimOP)*/     
				      
//Declaracao das variaveis referentes aos parametros passados na funcao
Local dDtBasFer
Local dDtLimite
Local dDt1Per
Local nDiasFeVe
Local nDiasFeAv
Local nTDiasAfa
Local cDescTipAfa
Local dDtFimOk	
Local lGravaHist
Local cTipAfa
Local lRetDiaProp
Local lDiasAfAcum
Local lMudaPer	
Local nTotAfa8	
Local cCodTipAfa     
Local lAvisoInd
				  
Local nAvosAf,nDiasAf,aAfast
Local nDAf_OP,nDAf_RXW,nDAf_8,nAAf_RXW,dRet_OP,dRet_RXW,dRet_8,cTip_OP,cTip_RXW,cTip_8,nCnt
Local nDiasA_RX
Local nDiaBom,dProxMes,nDVencAux
Local dIniDtBas    := dFimDtBas := dIniPerOk := dDataFer := dIniPerOP := CTOD("")
Local nDiasBase    := 12
Local nAnos		   := 0
Local nHabilesAno  := 0
Local nHabilesFunc := 0
Local nMesesFunc   := 0
Local nFator1      := 0
Local nTpData      := GetNewPar('MV_TPDATA',"1") //Data de Admissao or Data de Entrada
Local nDias        := 0
Local nDiasSCit    := 0
Local nAnosAnt     := 0
Local nToDiaPer    := 0
Local dDataCit 	   := CTOD("")
Local nDiasFer	   := 0
Local nDFeriado    := 0
Local lSimAf1Per   := .F.	    // Tem dia de afastamento RWX no 1o periodo de ferias
Local lSimAf2Per   := .F.      // Tem dia de afastamento RWX no 2o periodo de ferias   
Local aSvPerFer    := {}       // Copia aPerFerias

Local lAntFer	   := GetNewPar("MV_ANTFER",.T.) //Antiguidade Ferias .T. a partir de 8 anos, .F. a partir de 9

// variaveis p/ preenchimento do aPerFerias
Local lPerFer	   := (PROCNAME(1) != "GPEXMED")
Local nVenAux, nAveAux, nAvosFe, nDiasDed
Local nFerPen	   := SRF->RF_DVENPEN

Local lFimAq 	:= .T.		 	//Usado em afastamento tipo 'RWX' para indicar se a demissao interrompeu, ou nao, o prolongamento
								// do periodo aquisitivo
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//| Varia privates utilizadas no ponto de entrada "GPALTCFE"     |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Private nTDiasFe,dDtAux1,dDtAux2
Private nFator := 0
Private nSabDom := 0	//?-

If FindFunction("Calc_XFer")
	Calc_XFer(@uParam1,@uParam2,@uParam3,@uParam4,@uParam5,@uParam6,@uParam7,@uParam8,@uParam9,@uParam10)
	Return
Endif

dDtBasFer	:= uParam1
dDtLimite	:= uParam2
nDiasFeVe	:= uParam3
nDiasFeAv	:= uParam4
nTDiasAfa	:= uParam5
cDescTipAfa	:= uParam6
dDtFimOk	:= uParam7
lGravaHist	:= uParam8
cTipAfa		:= uParam9
lRetDiaProp	:= uParam10
lDiasAfAcum	:= uParam11
lMudaPer	:= uParam12
nTotAfa8	:= uParam13
cCodTipAfa	:= uParam14   
lAvisoInd	:= If( uParam15 = Nil, .F., uParam15)
dRetFimOP	:= If( uParam16 = Nil, Ctod(""), uParam16)

If lAvisoInd .and. len(aPerFerias) > 0
	aSvPerFer := aClone(aPerFerias)
EndIf

If lPerFer
	aPerFerias  := {}    /*	[1] Data Inicial
							[2] Data Final
							[3] Avos
							[4] Dias Vencidos
							[5] Dias a Vencer    
							[6] Dias a Deduzir
							[7] Dias Totais do Periodo
							[8] Faltas
						  */
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//| Carrega tabela para apuracao dos dias de ferias - aTabFer    |
//| 1-Meses Periodo    2-Nro Periodos   3-Dias do Mes    4-Fator |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Type("aTabFer") # "A" .Or. Len(aTabFer) == 0
	aTabFer := {}
	fTab_Fer(@aTabFer)
EndIf
If Type("aCodFol") # "A" .Or. Len(aCodFol) == 0 
 	aCodFol	:=	{}
	FP_CODFOL(@aCodFol,SRA->RA_FILIAL)
Endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//| Tipos de afastamentos que deverao ser tratados - MV_TAFAFER  |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If cTipAfa == Nil
	cTipAfa := SuperGetMv("MV_TAFAFER")
EndIf
nFator := aTabFer[4]

If cPaisLoc == "PAR"
	IF Year(dDataBase) - Year(SRA->RA_NASC) <= 17  .Or. ;
		(Year(dDataBase) - Year(SRA->RA_NASC) == 18 .And.;
	 	Substr(Dtos(dDataBase),5,4) <=Substr(Dtos(SRA->RA_NASC),5,4))
		nFator	:=	2.5
	Else		
		nAnos	:= (Year(dDataBase) - Year(SRA->RA_ADMISSA)) - If(Substr(Dtos(dDataBase),5,4) <= Substr(Dtos(SRA->RA_ADMISSA),5,4),1,0 )
		Do Case
			Case nAnos > 10
				nFator	:=	2.5
			Case nAnos > 5 .And. nAnos <= 10
				nFator	:=	1.5
			Case nAnos <= 5
				nFator	:=	1
		EndCase					
	Endif
ElseIf cPaisLoc == "CHI"
	nAnosAnt := If(Int(SRA->RA_MESESAN/12) > 10,10,Int(SRA->RA_MESESAN/12))
	nFator	:=	1.25
	nAnos	:= (Year(dDataBase) - Year(SRA->RA_ADMISSA)) - If(Substr(Dtos(dDataBase),5,4) <= Substr(Dtos(SRA->RA_ADMISSA),5,4),1,0 )
	nAnos += nAnosAnt
	If nAnos >= 10
		nFator	:=	(15+Int((nAnos-10)/3)) / nDiasBase
	Endif
ElseIf cPaisLoc == 'URU'
   nAnos	:= (Year(dDataBase) - Year(SRA->RA_ADMISSA)) - If(Substr(Dtos(dDataBase),5,4) <= Substr(Dtos(SRA->RA_ADMISSA),5,4),1,0 )
	If Year(dDtBasFer) == Year(SRA->RA_ADMISSA) .or. If(Type("c__Roteiro")="U",.F.,c__Roteiro $ "FER|RES") 
		If Type("lProvUru")=="U"   .And. If(Type("c__Roteiro") <> "U",c__Roteiro <> "RES",.T.) //Altera a data limite quando nao for provisao
		   dDtLimite := ctod("31/12/"+Alltrim(Str(Year(dDtBasFer))))
		Endif   
	Endif   
	If SRA->RA_CATFUNC == "H" 
		nDiasBase := 300
	Endif	
	nFator	:=	20/nDiasBase 
ElseIf cPaisLoc == 'ARG'
   nAnos	:= (Year(dDataBase)-1) - Year(SRA->RA_ADMISSA)
   nAnos	:=	If(SRA->RA_ADMISSA >= dDtBasFer,0,nAnos)
	dDtBasFer	:=	If(nAnos>0,dDtBasFer,Ctod('01/01/'+StrZero(Year(dDtBasFer))))   
	If nAnos >= 0 .And. nAnos <= 5
		nFator	:=	14 / nDiasBase
	ElseIf nAnos > 5 .And. nAnos <= 10
		nFator	:=	21 / nDiasBase
	ElseIf nAnos > 10.And. nAnos <= 20
		nFator	:=	28 / nDiasBase
	ElseIf nAnos > 20
		nFator	:=	35 / nDiasBase
	Endif

	//Calcular os dias para quem nao trabalhou a metade dos dias uteis do ano
	//Calcular os dias uteis do ano
	LocGHabRea(Ctod('01/01/'+StrZero(Year(dDtBasFer))),Ctod('31/12/'+StrZero(Year(dDtBasFer))),@nHabilesAno)
	//Calcular os dias uteis do ano para o funcionario
	LocGHabRea(Max(SRA->RA_ADMISSA,Ctod('01/01/'+StrZero(Year(dDtBasFer),4))),Ctod('31/12/'+StrZero(Year(dDtBasFer))),@nHabilesFunc)
		//Tirar as faltas e afastamentos do funcionario
	nHabilesFunc	-=	LocAfast(Ctod('01/01/'+StrZero(Year(dDtLimite),4)),Ctod('31/12/'+StrZero(Year(dDtBasFer))),SRA->RA_MAT,{aCodFol[054,1],aCodFol[203,1],aCodFol[242,1]},{'X'})
	If nHabilesFunc <= (nHabilesAno/2)
		RCE->(DbSetOrder(1))
		If !Empty(SRA->RA_SINDICA) .And. RCE->(DbSeek(xFilial()+SRA->RA_SINDICA))
			nDiasFeVe := Int(nHabilesFunc/RCE->RCE_DIASUT)
		Else
			nDiasFeVe := Int(nHabilesFunc/20)
		Endif
		nDiasFeAv := 0
		Return
	Endif
ElseIf cPaisLoc == "DOM"
  	dDataFer := dDtBasFer
	If nTpData <> "1"  .And. !Empty(SRA->RA_DTENTRA)
	 	dDataFer := SRA->RA_DTENTRA
	Endif 	
   nAnos	:= (Year(dDtLimite)-Year(dDataFer))-If(Substr(Dtos(dDtLimite+1),5,4)<Substr(Dtos(dDataFer),5,4),1,0 )
	nMesesFunc:= (Year(dDtLimite)*12)-(Year(dDataFer)*12)+Month(dDtLimite)-Month(dDataFer)
	nMesesFunc += If((Day(dDtLimite)-Day(dDataFer))/30 > 0,1,0)
	If nMesesFunc >= 12 
		nFator	:=	14 / nDiasBase                                         
	ElseIf nMesesFunc  > 5 .And. nMesesFunc < 12
		nFator := 1.00
	Else
		nFator := 0	
	Endif
Endif

cDescTipAfa := ""									      // Tipo de afastamento que ocasionou a troca do periodo
cCodTipAfa	:= ""										  // Codigo de afastamento que ocasionou a troca do periodo
dDtFimOk    := CTOD("")								      // Fim do periodo aquisitivo valido
lGravaHist  := If(lGravaHist== Nil,.F.,lGravaHist)       // Grava o historico do periodo perdido
nDiasFeVe   := nDiasFeAv := 0						      // Dias de vencias e a vencer
nTDiasAfa   := nTDiasFe  := nTotAfa8 := 0   		      // Dias de afastamento e total de dias
lRetDiaProp := If(lRetDiaProp == Nil, .F., lRetDiaProp ) // Retorna dias de Proporcionais independente do afastamento
lDiasAfAcum := If(lDiasAfAcum == Nil, .F., lDiasAfAcum ) // Retorna total de dias afastados acumulado
If cPaisLoc == "DOM" .And. nTpData <> "1" .And. !Empty(SRA->RA_DTENTRA)
	dDtBasFer := SRA->RA_DTENTRA
Endif
dFimDtBas   := dDtBasFer							  // Inicia data para avaliacao

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//| Adiciona ferias pendentes no aPerFerias           			 |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lPerFer .and. nFerPen > 0
//                    Data Inicio       Data Fim                 Avos          D.Venc.         D.Periodo   	                 
	aAdd(aPerFerias, {SRF->RF_IVENPEN, SRF->RF_FVENPEN, nFerPen / aTabFer[4], nFerPen, 0, 0, aTabFer[3]})	
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//| Variaveis private utilizadas no ponto de entrada			 |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Private Tabdia
Private lPerFeAc := .F.
Private dDataSis := dDtLimite
Private Dtaux  	 := dDtBasFer
Private FerVAtu  := 0
Private FerAAtu  := 0
If mod(year(dDtLimite),4) = 0
	Tabdia := "31*29*31*30*31*30*31*31*30*31*30*31"
Else
	Tabdia := "31*28*31*30*31*30*31*31*30*31*30*31"
EndIf
If ExistBlock("CALCDFER")
	EXECBLOCK("CALCDFER",.F.,.F.)
	nDiasFeVe := uParam3 := FerVAtu
	nDiasFeAv := uParam4 := FerAAtu
	Return
EndIf

While dFimDtBas < dDtLimite

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   	//³ Atualiza o inicio e o fim da data base para avaliacao.   	 |
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dIniDtBas  := If( Empty(dIniPerOP),If( Empty(dIniDtBas), dDtBasFer, fCalcFimAq(dIniDtBas)+1 ),dIniPerOP)
	dIniPerOP  := ctod("")
	dFimDtBas  := fCalcFimAq(dIniDtBas)
	dFimDtBas  := Min( dFimDtBas, dDtLimite )

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   	//³ Calcula os dias de ferias vencidas e a vencer.   			 |
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	nTDiasFe  := 0
	nAvosFe   := 0
	nVenAux   := nDiasFeVe
	nAveAux   := nDiasFeAv
	dDtAux1   := dDtAux2 := dIniDtBas
	While dDtAux2 < dFimDtBas
		dProxMes := dDtAux2 + (f_UltDia(dDtAux2) - Day(dDtAux2) + 1)
		nDiaBom  := Min( Day(dDtAux2), f_UltDia(dProxMes) )
		dDtAux2  := CTOD( StrZero(nDiaBom,2)+"/"+StrZero(Month(dProxMes),2)+"/"+StrZero(Year(dProxMes),4),"DDMMYY" )
		dDtAux2  := Min(dDtAux2, dFimDtBas)
		If cPaisLoc == "URU"
			If SRA->RA_CATFUNC <> "H"
				//No uruguai os dias de ferias se calculam dia por dia,
				//quer dizer que se sao 20 dias acumualados, se pagam 2/3 (20/30)
				If Day(dDtAux2) >= Day(dDtAux1) .And. Month(dDtAux2)>Month(dDtAux1)
				   nTDiasFe += nFator
				Else
					nTDiasFe += nFator *((dDtAux2 - dDtAux1 + 1) /f_UltDia(dDtAux1) )
				EndIf
			Else
			   //Para jornaleiros eh necesaria verificar qtos dias trabalhou no ano
				nDias := DiasTrabAno(MesAno(dDtAux1),MesAno(dDtAux1),aCodFol[360,1],.T.)	
				//Soma os dias Sin Citacion
				dDataCit := If(dDtAux1==SRA->RA_ADMISSA,dDtAux1,Ctod("01/"+Strzero(Month(dDtAux1),2)+"/"+right(str(Year(dDtAux1)),2)))
				DiasNoDesc(dDataCit,Ctod(StrZero(F_ULTDIA(dDtAux1),2)+"/"+Strzero(Month(dDtAux1),2)+"/"+right(str(Year(dDtAux1)),2)),@nDiasSCit)
				//Soma Dias Feriado  
				nDFeriado :=DiasTrabAno(MesAno(dDtAux1),MesAno(dDtAux1),aCodFol[311,1],.T.)
				//Calcula os dias de Ferias no Ano Anterior
				nDiasFer:=DiasTrabAno(MesAno(dDtAux1),MesAno(dDtAux1),aCodFol[072,1],.T.)
				nTDiasFe += nFator * (nDias+nDiasSCit+nDiasFer+nDFeriado)
				nDias := nDiasSCit := nDiasFer := nDFeriado :=0
			Endif	
		ElseIf cPaisLoc == "ARG"         
			If Day(dDtAux2) >= Day(dDtAux1) .And. Month(dDtAux2)>Month(dDtAux1)
			   nTDiasFe += nFator
			Else
				nTDiasFe += nFator *((dDtAux2 - dDtAux1 + 1) /f_UltDia(dDtAux1) )
			EndIf
		ElseIf cPaisLoc == "DOM"
		   nAnos	:= (Year(dFimDtBas)-Year(dIniDtBas))-If(Substr(Dtos(dFimDtBas +1),5,4)<Substr(Dtos(dIniDtBas),5,4),1,0 )
			nMesesFunc:= (Year(dFimDtBas)*12)-(Year(dIniDtBas)*12)+Month(dFimDtBas)-Month(dIniDtBas)
			nMesesFunc += If((Day(dFimDtBas)-Day(dIniDtBas))/30 > 0,1,0)
			If (dDtAux2 - dDtAux1) + 1 >= 1
				If nMesesFunc >= 12 
			   	nTDiasFe += nfator
				ElseIf nMesesFunc  > 5 .And. nMesesFunc < 12
			   	nTDiasFe += 1
				Else
					nTDiasFe := 0
				Endif
			Endif	
		ElseIf cPaisLoc == "CHI"
			If dDtAux2 - dDtAux1 + 1 >= If(Month(dDtAux1) <> 2,30,28) 
			   nTDiasFe += nFator
			Else
				If Type("c__Roteiro") <> "U" .And. c__Roteiro == "RES"
					If f_UltDia(dDtAux1) == 31
						nDiaProp := -1
					ElseIf f_UltDia(dDtAux1) == 29
						nDiaProp := 1
					ElseIf f_UltDia(dDtAux1) == 28
						nDiaProp := 2
					Else
						nDiaProp := 0
					Endif		
					nTDiasFe += nFator *((dDtAux2 - dDtAux1 + nDiaProp) /30 )
				Else
					If dDtAux2 - dDtAux1 + 1 >= 15
				   	nTDiasFe += nfator
				   Endif
				Endif	
			EndIf
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Ponto de entrada p/alterar a contagem do direito aos avos de |
		//³ acordo com necessidade do usario.(contar baseado em 14 dias) |
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		ElseIf ExistBlock("GPALTCFE")
			ExecBlock("GPALTCFE",.F.,.F.)
		Else
			//?-Verifica o Parametro MV_SABDOM se funcionario eh Demitido
			If GetMv( "MV_SABDOM" ) == "S" .And. SRA->RA_DEMISSA == dDtAux2
				nSabDom := IF( Dow( dDtAux2 ) == 6 , 2 , 0 )
			Else
				nSabDom := 0
			EndIf
			
			If (dDtAux2 - dDtAux1 + 1 + nSabDom) >= 15	//?-
			   nTDiasFe += nfator
			   nAvosFe++
			EndIf
		Endif
		dDtAux1 := dDtAux2
	EndDo
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   	//³ Se Ano Civil e fim do periodo 31/12, os dias serao vencidos. |
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If Substr(DTOS(dFimDtBas),5,4) == "1231" .And. lPerFeAc //Variavel carregada em fCalcFimAq()
		nDVencAux := nTDiasFe
	Else
		If cPaisLoc == "DOM"
		  	nfator1 := nFator      
			nDVencAux := INT(Round(nTDiasFe/(nDiasBase*nFator1),8))*(nDiasBase*nFator1) 
		Else
		   //Este round foi colocado por um problema de arredondamento no BIN
			nDVencAux := INT(Round(nTDiasFe/(nDiasBase*nFator),8))*(nDiasBase*nFator) 
		Endif	
	EndIf
	nDiasFeve += nDVencAux
	If cPaisLoc <> "ARG"
		nDiasFeAv += ( nTDiasFe - nDVencAux )
	Else
		nDiasFeAv += If( (nTDiasFe - nDVencAux) > 1,(nTDiasFe - nDVencAux),0)  
	Endif		
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Redistribui os dias de vencidas e a vencer.                  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	nToDiaPer := (nDiasBase*nFator)
	If nDiasFeAv >= nToDiaPer
	    nDiasFeve += nToDiaPer
		nDiasFeAv -= nToDiaPer
	EndIf

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   	//³ Busca os dias de afastamento do periodo corrente.  			 |
   	//³ O-Acidente P-Doenca  R-servico militar  X-Licenca sem Venc.  |
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aAfast  := {}
	nAvosAf := nDiasAf := nDiasDed := 0
	fRetAfas(dIniDtBas,dFimDtBas,cTipAfa,@nAvosAf,@nDiasAf,@aAfast,.F.)
	if dFimDTbas = dDtLimite .AND. Type("c__Roteiro") <> "U" .and. c__Roteiro == "RES" 
         IF len(aAfast)==1 
			nCnt :=1    
			if aAfast[nCnt,2] >0 .and. aAfast[nCnt,5] $ "P"
			
				nDAf_OP 	:= aAfast[nCnt,2]                                     	// Dias afastado           
				if nDAF_OP >180 
					//nDiasFeve :=0
					nDiasFeAv :=0
					loop
				endif                     
			endif
		endif	
	endif

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   	//³ A partir do array aAfast, obtem dias e retorno do afastamento|
   	//³ Elementos do Array aAfast[Avos,Dias,Inicio,Fim,Tipo]		 |
	//ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
	//³ No caso de afastamento tipo 1-Aposentadoria por invalidez,   ³
	//³ de acordo ao art. 475 da CLT e Enunciado 160/TST, onde       ³
	//³ considera-se o contrato de trabalho do funcionario suspenso, ³
	//³ o funcionario nao perde os beneficios adquiridos ate a data  ³
	//³ de inicio da aposentadoria provisioria. Eh facultado ao      ³
	//³ empregador indenizar o funcionario em seu possivel retorno   ³
	//³ ao trabalho decorrente da cessacao da aposentadoria. Em caso ³
	//³ de concessao da aposentadoria definitiva, entende-se que o   ³
	//³ funcionario devera receber seus beneficios indenizados em    ³
	//³ rescisao.                                                    ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cTip_OP 	:= cTip_RXW 	:= cTip_8 := ""
	nDAf_OP 	:= nDAf_RXW 	:= nDAf_8 := nAAf_RXW := 0
	dRet_OP 	:= dRet_RXW 	:= dRet_8 := CtoD("")
	nDiasA_RX 	:= nDAfPer_RXW 	:= 0
	
	For nCnt := 1 To Len(aAfast)  

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   	//³ Verifica se houve afastamento X,R ou w no primeiro e |
   	//³ e segundo periodo de ferias.	 			 	     |
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				
		If dIniDtBas == dDtBasFer .And. (aAfast[nCnt,5] $ "R*X*W*1" .and. aAfast[nCnt,2] > 0 )  
			//Para rescisao, verificar se inicio ou fim do afastamento esta dentro do 1.periodo de ferias, levando em consideracao
			//data da rescisao como fim do periodo.
			If ( Type("c__Roteiro") <> "U" .and. c__Roteiro == "RES" ) .and. ( Year(dFimDtBas) == Year(fCalcFimAq(dDtBasFer) ) .or. ;
				!(aAfast[nCnt,4] < dDtBasFer .and. aAfast[nCnt,3] > dFimDtBas) )
				lSimAf1Per	:= .T. // TEM afastamento X,R,W no primeiro periodo de ferias			
			ElseIf dFimDtBas == fCalcFimAq(dDtBasFer) 	
					lSimAf1Per	:= .T. // TEM afastamento X,R,W no primeiro periodo de ferias			
			EndIf
		ElseIf dIniDtBas >  dDtBasFer .And. (aAfast[nCnt,5] $ "R*X*W*1" .and. aAfast[nCnt,2] > 0 )
			lSimAf2Per 	:= .T. // TEM afastamento X,R,W no segundo periodo de ferias
		Endif
	
		If aAfast[nCnt,5] $ "O*P"	                                           	// [O] Acidente / [P] Doenca / [1] Aposentadoria p/invalidez
			nDAf_OP 	+= aAfast[nCnt,2]                                     	// Dias afastado
			If cPaisLoc == "BRA" .And. Type("c__Roteiro") != "U" .And. c__Roteiro == "RES" 
				If aAfast[nCnt,2] > 15
					dRet_OP 	:= aAfast[nCnt,4]								// Data do retorno
				EndIf
			Else
				dRet_OP 	:= aAfast[nCnt,4]									// Data do retorno			
			EndIf
			cTip_OP 	:= aAfast[nCnt,5]                                     	// Tipo de afastamento
		ElseIf aAfast[nCnt,5] $ "R*X*W*1"										// [R] S.Militar/[X] L.Nao Rem./[W] M.Sindical
			nAAf_RXW 	+= aAfast[nCnt,1]                                     	// Avos perdidos no afastamento
			nDAf_RXW 	+= aAfast[nCnt,2]                                     	// Dias afastado
			dRet_RXW 	:= If(lSimAf1Per,aAfast[nCnt,4],dRet_RXW)	          	// Data do retorno - Se nao houve afastamento no 1.periodo, nao mudar data de termino do periodo aquisitivo
			cTip_RXW 	:= aAfast[nCnt,5]                                     	// Tipo de afastamento
			nDiasA_RX 	+= (aAfast[nCnt,4] - aAfast[nCnt,3])+1                	// Total de Dias Afatados (Data Fim - Data Inicio)
			nDAfPer_RXW += (nDiasA_RX - nDAF_RXW )                            	// Total de Dias Afastado no periodo 
		ElseIf aAfast[nCnt,5] $ "8"                                           	// [8] Licenca Remunerada
			nDAf_8 += aAfast[nCnt,2]     								  	  	// Dias afastado
			dRet_8 := aAfast[nCnt,4]     								  	  	// Data do retorno
			cTip_8 := aAfast[nCnt,5]     									  	// Tipo de afastamento
		EndIf	
	Next nCnt

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//| Atualiza Variavel Com o Total de Dias de Afastamento (O*P)   |
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lDiasAfAcum  // Se total de dias afastados (acumulado)
		nTDiasAfa += nDAf_OP
		nTotAfa8  += nDAf_8
	Else          // Se total de dias do periodo
		nTDiasAfa := nDAf_OP
		nTotAfa8  := nDAf_8
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//| Trata a perda do periodo (DOENCA/AC.TRABALHO/L.REMUNERADA)   |
	//| Obs.: Somente deve ser avaliado se afastado"mais"que 180 dias|
	//|       ou licenca remunerada e afastamento"maior"que 30 dias. |
	//| Afast.Acidente/doenca: Art. 133, IV e § 2º, da CLT           |	
	//| Afst.Lic.Remunerada Art.133 , incisso II e III da CLT        |
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If (cTip_OP $ cTipAfa .And. nDAf_OP > 180) .Or.;
	   (cTip_8  $ cTipAfa .And. nDAf_8 > 30)
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   		//³ Deduz dos dias de vencidas o periodo perdido.                ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If nDVencAux >= (nDiasBase*nFator)    // Vencidas
			nDiasFeVe -= (nDiasBase*nFator)
			nDiasFeVe := Max(nDiasFeVe, 0)
		ElseIf !lRetDiaProp // Caso nao retorne os dias, abate os dias afastados
			nDiasFeAv -= (nDiasBase*nFator)  // A Vencer
			nDiasFeAv := Max(nDiasFeAv, 0)
		EndIf

		If !Empty(cTip_OP) .Or. !Empty(cTip_8)

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	   		//³ Grava historico do Periodo Perdido (Se Fechamento Mensal).   ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If lGravaHist
				If !Empty(cTip_OP)
					fHistFer( dIniDtBas,fCalcFimAq(dIniDtBas),nDAf_OP,If(cTip_OP=="O",STR0014,STR0015)) // "Afastamento por Acidente de Trabalho"###"Afastamento por Doenca"
				Else
					fHistFer(dIniDtBas,fCalcFimAq(dIniDtBas),nDAf_8,STR0028)				// "Licenca Remunerada"
				Endif
			EndIf

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//| Data do novo periodo encontrada a partir da data de retorno. |
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If cPaisLoc <> "URU"
				If Empty(dDt1Per) .And. !Empty(dRet_OP) 
					dIniPerOk  := dRet_OP + 1                            // Indica o inicio de um periodo valido
				ElseIf !Empty(dRet_8)                                  	// Novo periodo para afastamento por licenca remunerada
					dIniPerOk := dRet_8 + 1	// Utiliza a maior data entre o retorno do afastamento e o final do periodo aquisitivo
					lMudaPer  := .T.         // Indica que periodo aquisitivo foi alterado
				Endif
				If !Empty(dRet_OP)
					dIniPerOP := dRet_OP + 1 // Indica o inicio de um periodo valido
					lMudaPer  := .T.         // Indica que periodo aquisitivo foi alterado
					dRetFimOP := dRet_OP
				Else
					dRetFimOP := cToD("//")
				Endif
	    	EndIf
	    EndIf
	EndIf

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//| Trata a perda dos meses afastado (S.MILITAR/L.N.REM./M.SIND.)|
	//| Obs.: Deve ser avaliado mesmo sem periodo vencido			 |
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If cTip_RXW $ cTipAfa .And. nDAf_RXW > 0   //Afastamento for R, X ou W e qtd de dias afastados > 0

		If nAAf_RXW > 0
			nDiasDed := nAAf_RXW * nFator
		ElseIf Day( dIniDtBas ) != 17
			nDiasDed := Int(nDAf_RXW/15) * nFator
		EndIf
		nTDiasFe := (nDiasFeVe + nDiasFeAv) - nDiasDed 
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   		//³ Redistribui os dias de vencidas e a vencer.                  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If lPerFeAc //Ferias por Ano Civil
			// Somente proporcionaliza os dias de ferias por ano civil no 
			// Calculo de rescisao
			If Type("c__Roteiro") <> "U" .And. c__Roteiro == "RES"
				nDiasFeVe := nTDiasFe
				nDiasFeAv := 0
			Endif
		Else
			nDiasFeVe := Int(nTDiasFe/(nDiasBase*nFator)) * (nDiasBase*nFator)
			nDiasFeAv := nTDiasFe - nDiasFeVe
		EndIf
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   		//³ Encontra o proximo periodo. Exemplo:                         |
   		//| Ini Periodo   Ini Afast.  Fim Afast.   Retorno   Compl. Per. |
   		//|	  01/04/97    02/03/98     12/01/99    13/01/99    12/02/99  |
   		//|                                                              |
   		//| De 01/04/97 a 02/03/98 sao 11 meses trabalhados. O retorno se| 
   		//| deu em 13/01/99, portanto deve-se trabalhar mais um (1) mes, |
   		//| ate (12/02/99) para completar o periodo. O Inicio do proximo |
   		//| periodo neste exemplo, dar-se-a em 13/02/99. (CLT, Art.132)  |
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If !Empty(dRet_RXW) .And. nDAf_RXW > 0

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   		//³ nDaf_RXW    = Dias afastados no periodo aquisitivo                                         	   |
   		//³ nDiasA_RX   = Dias afastados (Fim Afastamento - Inicio do afastamento)                     	   |
		//³	nDafPer_RWX = Dias afastados do proximo periodo aquisitivo (nDiasA_RX - nDaf_RXW )         	   | 
   		//| 																				           	   |
        //|Calculo dDtFimOK    															               	   |
        //|  * Se periodo aquisitivo de ferias, "lMudaPer" = .T., foi alterado devido a perda de periodo   |
        //|    por afastamento P ou O, e tiver dias de afastamento TIPO X,R,W no 1. ou 2.Perido de ferias. |
		//|    verificar novamente os afastamento (fRetAfas) considerando as datas do novo periodo         |
        //|    dIniPerOk) 															   	   |
        //|  * Achando a qtd de dias afastados pelo tipo X, R ou W,  novo peiodo, calcular a data fim  	   |
        //|    do periodo aquisitivo somando os dias do afastamento (nDaf_RXW) no final novo periodo   	   |
        //|    aquisitivo. 																		   	   	   |
        //|    					   															   	       	   |
	    //|  * Se periodo aqusitivo nao for alterado, lMudaPer = .F. , e :                                 |
		//|	   * Qtd de Dias em nDafPer_RWX for > 0 (zero), ou seja, termino afast. fora periodo aquis.    |
        //|       => Retorno Afastamento (dRet_RXW) + Dias afastados dentro do periodo (nDAf_RXW)          |
        //|    * Qtd de Dias em nDafPer_RWX for = 0 (zero), ou seja, fim afast. dentro periodo aquis.:     |
        //|       => Final do Periodo aquisitivo (fCalcFimArq) + Dias afastados (nDaf_RXW )                |
        //|    * Qtd de Dias em nDafPer_RWX for > 0 (zero), ou seja, termino afast. fora periodo aquis.:   |
        //|       => Retorno Afastamento (dRet_RXW) + Dias afastados dentro do periodo (nDAf_RXW)          |
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If Empty(dDtFimOk) .and. (lSimAf2Per .or. lSimAf1Per) // Data Fim esta em branco e tem afastamento (X,R,W )no 1. ou 2.periodo
				If lMudaPer  
					aAfast  	:= {}
				    nDAf_RXW	:= 0
					dRet_RXW 	:= CtoD("")

					fRetAfas(dIniPerOK,fCalcFimAq(dIniPerOk),cTipAfa,'','',@aAfast,.F.)
					For nCnt := 1 To Len(aAfast)  
							If aAfast[nCnt,5] $ "R*X*W*1" 	       // [R] S.Militar/[X] L.Nao Rem./[W] M.Sindical
								nDAf_RXW 	+= aAfast[nCnt,2]      // Dias afastado
								dRet_RXW 	:= aAfast[nCnt,4]      // Data do retorno - Se nao houve afastamento no
				            EndIf
					Next nCnt
			   	    
			   	    dDtFimOk := (fCalcFimAq(dIniPerOk) + nDAf_RXW)     
			   	 else
					dDtFimOk := If(nDAfPer_RXW ==0,(fCalcFimAq(dIniDtBas) + nDAf_RXW), (dRet_RXW + nDAf_RXW))                                            
				EndIf	

				If Type("c__Roteiro") <> "U" .And. c__Roteiro == "RES"
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//| Se a demssao ocorre depois do fim do periodo aquisitivo,     |
					//| o prolongamento do mesmo, em funcao do afastamento,ocorrera. |
					//| Caso contrario, para efeito de pagamento,somente serao consi |					
					//| rados os avos proporcionais a que o empregado tenha direito. |					
					//| Pois nao tera tempo habil para cumprir os faltantes e assim  |					
					//| adquirir o direito as ferias.								 |										
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				    lFimAq:= (dDataDem >= dDtFimOk )
					dDtFimOk := Min( dDtFimOk, dDtLimite )
				EndIf
					
			EndIf	
			cDescTipAfa := If(cTip_RXW == "R",STR0016,STR0017) // "Afastamento P/ Prestacao Servico Militar"###"Afastamento Licenca sem Vencimentos"
			cCodTipAfa	:= If(cTip_RXW == "R", "R", If (cTip_RXW == "X", "X", If (cTip_RXW == "W","W",cTip_RXW ) ) )
	   	EndIf
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//| Se nao houve afastamento, o periodo e valido.				 |
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If Empty(dIniPerOk)
		dDt1Per := dIniDtBas
		dIniPerOk := dIniDtBas
	EndIf              
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//| Adiciona periodos vencidos no array aPerFerias 				     |
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
	If lPerFer .and. Empty(dIniPerOP)
		//Incluir periodo de ferias apenas se possuir tiver dias de ferias vencidos ou a vencer, e tiver mais de 15 dias entre o fim e inico do periodo..
		If ( Max(nDiasFeve - nVenAux,0) > 0 .or. Max(nDiasFeAv - nAveAux,0) > 0 ) .and. ( (dFimDtBas - dIniDtBas) + 1 ) > 15
		    aAdd(aPerFerias, {dIniDtBas, If(!Empty(dDtFimOk)  ,Min(dDtFimOk,dFimDtBas), dFimDtBas), nAvosFe, Max(nDiasFeve - nVenAux,0), Max(nDiasFeAv - nAveAux,0), nDiasDed, nToDiaPer, lFimAq })	
		EndIf
	Endif

EndDo
If !Empty(dDt1Per)
	dIniPerOk := dDt1Per
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³No Uruguai a Antiguedad eh somana no final do calculo dos dias de ferias³
//³exceto no calculo de provisao onde a antiguedad esta incluido no nfator |
//³O maximo de dias de ferias sao 20 dias + a Antiguedad                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If cPaisLoc == "URU" 
	nDiasFeVe := If(nDiasFeVe > 20,20,nDiasFeVe)                               
	nDiasFeAv := If(nDiasFeAv > 20,20,nDiasFeAv) 
	If lAntFer
		nDiasFeve :=Round(nDiasFeVe,0)+ Round(If(nAnos >= 5 .And. nDiasFeve > 0,Int((nAnos)/4),0) * (nDiasFeVe/20),0)
		nDiasFeAv :=Int(nDiasFeAv)+  Round(If(nAnos >= 5 .And. nDiasFeAv > 0,Int((nAnos)/4),0) * (nDiasFeAv/20),0)
   Else
		nDiasFeve :=Round(nDiasFeVe,0)+ Round(If(nAnos >= 5 .And. nDiasFeve > 0,Int((nAnos-1)/4),0) * (nDiasFeVe/20),0)
		nDiasFeAv :=Int(nDiasFeAv)+  Round(If(nAnos >= 5 .And. nDiasFeAv > 0,Int((nAnos-1)/4),0) * (nDiasFeAv/20),0)
	Endif
Else
	nDiasFeVe := If(nDiasFeVe > 0,nDiasFeVe,0)
	nDiasFeAv := If(nDiasFeAv > 0,nDiasFeAv,0)
Endif
dDtBasFer := If(Empty(dIniPerOk), dDtBasFer, dIniPerOk) // Data atualizada se passada por referencia
If lAvisoInd 
	aPerFerias	:= aClone(aSvPerFer)
EndIf

uParam1		:= dDtBasFer
uParam2		:= dDtLimite
uParam3		:= nDiasFeVe
uParam4		:= nDiasFeAv
uParam5		:= nTDiasAfa
uParam6		:= cDescTipAfa
uParam7		:= dDtFimOk
uParam8		:= lGravaHist
uParam9		:= cTipAfa
uParam10	:= lRetDiaProp
uParam11	:= lDiasAfAcum
uParam12	:= lMudaPer
uParam13	:= nTotAfa8
uParam14	:= cCodTipAfa
uParam15	:= lAvisoInd
uParam16	:= dRetFimOP

Return

