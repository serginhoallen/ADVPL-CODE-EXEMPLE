#INCLUDE "Protheus.CH"
#INCLUDE "IMPRESH.CH"
#INCLUDE "MSOLE.CH"
#DEFINE   nColMax	2264
#DEFINE   nLinMax  2900
#define DMPAPER_A4 9
 // A4 210 x 297 mm
/* 
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±…ÕÕÕÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕª±±
±±∫Programa  ≥IMPRESW   ∫Autor  ≥Wagner Montenegro            ∫ Data ≥  15/12/2010 ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Desc.     ≥Impressao da Rescisao em modo Grafico Homolognet                     ∫±±
±±∫          ≥                                                                     ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Uso       ≥ AP6                                                                 ∫±±
±±»ÕÕÕÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕº±±  
±±≥                ATUALIZACOES SOFRIDAS DESDE A CONSTRUÄAO INICIAL.               ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥Programador ≥ Data     ≥ BOPS/FNC  ≥  Motivo da Alteracao                       ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±|            ≥          ≥           ≥                                            |±±
±±≥Mauricio MR ≥07/02/2011≥002412/2011≥Ajuste para forcar a impressao do campo 71  ≥±±
±±≥Mauricio MR ≥16/02/2011≥002361/2011≥Ajuste no laco de impressao do campo 95 - Ou≥±±
±±≥            ≥          ≥           ≥tras verbas.								   ≥±±
±±≥Mauricio MR ≥16/02/2011≥003385/2011≥Ajuste p/ obter adequadamente remuneracao do≥±±
±±≥            ≥          ≥           ≥mes anterior ao afastamento (campo 23).     ≥±±
±±≥Kelly Soares≥12/04/2011≥006161/2011≥Alteracoes para impressao de ferias por     ≥±±
±±≥            ≥          ≥           ≥periodos aquisitivos - homolognet.          ≥±±
±±≥            ≥          ≥           ≥Horas extras ordenadas por percentual.      ≥±±
±±≥Kelly Soares≥17/05/2011≥006161/2011≥Ajuste no campo 27-Cod Afastamento para pagi≥±±
±±≥            ≥          ≥           ≥nar codigo de saque. Quando nao houver codi-≥±±
±±≥            ≥          ≥           ≥go valido, pagina NAO.                      ≥±±
±±≥Mauricio MR ≥22/06/2011≥015039/2011≥Ajuste para descontar as verbas de descontos≥±±
±±≥            ≥          ≥           ≥no saldo de salario qdo solicitado.		   ≥±±
±±≥Renata Elena≥04/07/2011≥013875/2011≥Ajuste na paginacao da qtd de horas do      ≥±±
±±≥            ≥          ≥           ≥adicional noturno p\paginar com 2 decimais  ≥±±
±±≥Mauricio MR ≥27/07/2011≥016361/2011≥Ajuste p/ iniciar a numeracao dos descontos ≥±±
±±≥            ≥          ≥           ≥denominados "Outros" em '115'.			   ≥±±
±±≥            ≥          ≥017899/2011≥Ajuste p/ deduzir do saldo de salario dedu- ≥±±
±±≥            ≥          ≥           ≥coes determinadas na parametrizacao da roti-≥±±
±±≥            ≥          ≥           ≥na , mesmo que o total de deducoes seja i-  ≥±±
±±≥            ≥          ≥           ≥gual ao saldo de salario.				   ≥±±
±±≥            ≥          ≥           ≥Realizados ajustes para considerar a confi- ≥±± 
±±≥            ≥          ≥           ≥guraÁ„o do parametro que determina a impres-≥±± 
±±≥            ≥          ≥           ≥s„o da data de homologaÁ„o no campo 154 do  ≥±± 
±±≥            ≥          ≥           ≥TRCT.                                       ≥±± 
±±≥Renata Elena≥25/08/2011≥022030/2011≥Ajuste na paginacao do item 66.ferias inde- ≥±±
±±≥            ≥          ≥           ≥nizadas, mesmo que funcionario nao tenha.   ≥±±
±±≥Allyson M   ≥09/09/2011≥021625/2011≥Ajuste no desconto de valores no campo 50.  ≥±±
±±≥            ≥          ≥           ≥Caso o valor desconto ultrapasse o saldo do ≥±±
±±≥            ≥          ≥           ≥salario, zera o saldo no campo 50 e exibe   ≥±±
±±≥            ≥          ≥           ≥as verbas em Deducoes com valor descontado. ≥±±
±±≥Allyson M   ≥16/09/2011≥024155/2011≥Ajuste no desconto de valores no campo 50.  ≥±±
±±≥            ≥          ≥           ≥Caso as verbas informadas sejam em horas,   ≥±±
±±≥            ≥          ≥           ≥efetua a conversao em dias, conforme horas/ ≥±±
±±≥            ≥          ≥           ≥dia do cadastro do funcionario. 			   ≥±±
±±≥Allyson M   ≥06/12/2011≥031461/2011≥Ajuste na somatoria dos avos das ferias pro-≥±±
±±≥            ≥          ≥     TEDGA4≥porcionais e indenizadas p/ considerar os   ≥±±
±±≥            ≥          ≥           ≥das medias, quando nao ha o id de ferias.   ≥±±
±±≥Allyson M   ≥08/12/2011≥031755/2011≥Ajuste na impressao do campo 66 - Ferias    ≥±±
±±≥            ≥          ≥     TEDRWQ≥vencidas p/ fazer o controle nos dias venci-≥±±
±±≥            ≥          ≥           ≥dos e nao proporcionais.      			   ≥±±
±±≥Allyson M   ≥27/12/2011≥033415/2011≥Ajuste na somatoria dos avos do 13o. propor-≥±±
±±≥            ≥          ≥     TEGCPO≥cionais p/ considerar os avos das medias    ≥±±
±±≥            ≥          ≥           ≥quando nao ha o id de 13o.   			   ≥±±
±±≥Allyson M   ≥06/01/2012≥000513/2012≥Ajustes p/ aumentar o tamanho do fonte uti- ≥±±
±±≥            ≥          ≥     TEHQDB≥lizado p/ melhor legibilidade.    		   ≥±±
±±≥Leandro Dr. ≥02/02/2012≥002790/2012≥Inclusao do Termo de Quitacao de Rescisao de≥±±
±±≥            ≥          ≥     TELSO6≥acordo com Portaria 2.685 do MTE. 		   ≥±±
±±≥Leandro Dr. ≥04/04/2012≥           ≥Inclusao do Termo de Homologacao de Rescisao≥±±
±±≥            ≥          ≥     TETNUX≥de acordo com Portaria 2685 do MTE.   	   ≥±±
±±≥Mauricio MR ≥11/04/2012≥008451/2012≥Ajuste para recuperar o salario anterior ao ≥±±
±±|            |          |TETIB0	  |afastamento (campo 23 do TRCT) . 		   ≥±±
±±≥Leandro Dr. ≥20/04/2012≥           ≥Ajuste para no codigo de afastamento conside≥±±
±±≥            ≥          ≥     TEWGER≥rar o cadastro do parametro 32.       	   ≥±±
±±≥Leandro Dr. ≥21/05/2012≥           ≥Ajuste para suprimir item "Formalizacao da  ≥±±
±±≥            ≥          ≥     TFAOA6≥rescisao" do TRCT.                    	   ≥±±
±±≥Gustavo M.  ≥25/06/2012≥           ≥Ajuste para adicionar a qtde de dias de av  ≥±±
±±≥            ≥          ≥     TFEUHX≥previo - campo 69 - Legislacao.         	   ≥±±
±±≥Allyson M.  ≥23/07/2012≥           ≥Ajustes diversos para adequacao da portaria ≥±±
±±≥            ≥          ≥     TFJLCZ≥MTE 1.057/2012.   					       ≥±±
±±≥Allyson M.  ≥01/08/2012≥           ≥Adicao da referencia da tabela SRA no campo ≥±±
±±≥            ≥          ≥     TFMTAK≥RA_VIEMRAI.   					           ≥±±
±±≥Luis Artuso ≥02/08/2012≥019467/2012≥Ajuste na impressao do Termo de rescisao do ≥±±
±±≥            ≥          ≥     TFMJXN≥Grupo 56. Impressao fora de ordem.		   ≥±±
±±≥Luis Artuso ≥08/08/2012≥020024/2012≥Ajuste na impressao do Termo de rescisao -  ≥±±
±±≥            ≥          ≥     TFNKOR≥grupo 69, verificacao de dias de aviso pre- ≥±±
±±≥            ≥          ≥     	  ≥vio.                                        ≥±±
±±≥Renata Elena≥19/10/2012≥     TFZJCS≥Ajuste para deixar o campo 99 fixo.		   ≥±±
±±≥            ≥          ≥     	  ≥Ajuste para paginar % nos campos 53 e 54    ≥±±
±±≥            ≥          ≥     	  ≥(Insalubridade e Periculosidade)            ≥±±
±±≥Renata Elena≥23/10/2012≥     TFZJCS≥Ajuste na variavel n_x1 para caso retornar  ≥±±
±±≥            ≥          ≥     	  ≥em branco ou nula, iniciliza-la com zero    ≥±±
±±≥Allyson M.  ≥25/10/2012≥           ≥Ajustes nos posicionamento dos campos e     ≥±±
±±≥            ≥          ≥     TG9241≥ajuste no tamanho dos fontes utilizados.    ≥±±  
±±≥Marcia Moura≥06/11/2012≥     TFYWEQ≥Ajuste na impressao da linha 22- mot afast  ≥±±    
±±≥Marcia Moura≥08/11/2012≥     TGCADP≥Impressao do campo 27 corretamente          ≥±±    
±±≥Allyson M.  ≥05/12/2012≥     TGFVVG≥Ajuste no titulo dos campos 56 e 64.		   ≥±±    
±±≥Marcia Moura≥14/11/2012≥     TGDANL≥O campo 71 estava sem a palavra inden,e ocpo≥±±              
±±≥            ≥          ≥     	  ≥103 - Av. Previo, sem a qtde dias            ±±
±±≥            ≥          ≥     	  ≥Somente o segundo erro ocorreu na minha base ±±
±±≥            ≥          ≥     	  ≥e foi corrigido                              ±± 
±±≥Marcia Moura≥11/12/2012≥     TFZHOU≥O campo 31 n„o deve ser preenchido para os  ≥±±             
±±≥            ≥          ≥     	  ≥funcionarios rurais.                         ±±
±±≥            ≥          ≥     	  ≥Conforme Portaria 1057 de 09/07/2012         ±±
±±≥            ≥          ≥     	  ≥Anexo VIII. para todos os doctos             ±±   
±±≥Gustavo M.  ≥07/02/2013≥     TGQKMO≥Ajuste no layout do TRCT.				   ≥±±
±±≥Gustavo M.  ≥08/03/2013≥     TGRMIT≥Ajuste para hachurar conforme item 2. da    ≥±±
±±≥            ≥          ≥     	  ≥Portaria 1057.       					   ≥±±  
±±≥Allyson M   ≥25/03/2013|     TGXVDG|Ajuste na validacao do tempo de empresa p/  ≥±±
±±≥            ≥          |      	  |geracao do termo de homologacao/quitacao.   ≥±±
±±≥            ≥          |           |Ajuste na quebra de pagina, quando ha muitas≥±±
±±≥            ≥       	  |           |verbas rescisorias. 						   ≥±±
±±≥Luis Artuso ≥02/05/2013|     THAOGT|Ajuste na exibicao do campo 31. Exibir o    ≥±±
±±≥            ≥          |      	  |codigo da entidade sindical sem alteracoes  ≥±±
±±≥            ≥          |           |caso haja caracteres especiais.             ≥±±
±±≥Gustavo M.  ≥03/05/2013≥     THAMOD≥Ajuste para demonstrar corretamente o valor ≥±±
±±≥            ≥          ≥     	  ≥do campo 50, caso descontado faltas.		   ≥±± 
±±≥Allyson M   ≥06/05/2013|     THBXNT|Ajuste na quebra de pagina, quando ha muitas≥±±
±±≥            ≥          |      	  |verbas rescisorias; o cabecalho da rescisao ≥±±
±±≥            ≥          |      	  |sera gerado novamente, se assim configurado ≥±±
±±≥            ≥          |      	  |na parametrizacao da impressao.			   ≥±±
±±≥Allyson M   ≥24/05/2013|     THHNDU|Impressao do Id 430 no campo 58 (DSR)	   ≥±±
±±≥Gustavo M   ≥06/06/2013|     THH683|Ajuste para nao sobrepor o campo 116.	   ≥±±
±±≥Gustavo M   ≥20/06/2013|     THHHWA|Ajustes na fonte, margem e verbas nao obrig.≥±±
±±≥			   ≥		  |     	  |com valores zerados.						   ≥±±
±±≥Allyson M   ≥24/06/2013|     THCYYD|Ajuste na validacao do tempo trabalhado, p/ ≥±±
±±≥            ≥          ≥      	  |geracao do termo de quitacao/homologacao.   ≥±±
±±≥Fabio G.    ≥28/06/2013≥		THLAEB≥Ajuste p/ identificar em qual campo foi inf.≥±±
±±≥       	   ≥		  ≥  		  ≥numero do endereco RA_ENDEREC ou RA_NUMENDE.≥±±
±±≥Gustavo M.  ≥04/07/2013≥		THKB51≥Ajuste na centralizacao e letras maiusculas.≥±±
±±≥Gustavo M.  ≥17/07/2013≥		THMVQT≥Ajuste campo 115.1 e posicionamento campo 80≥±±
±±≥Gustavo M.  ≥22/07/2013≥		THNHKN≥Ajuste na geracao das ferias vencidas.	   ≥±±
±±≥Gustavo M.  ≥31/07/2013≥		THOEEW≥Ajuste na adicao de linha quando existir	   ≥±±
±±≥			   ≥		  ≥		      ≥codigo de desconto da homolognet.		   ≥±±
±±≥Fabio G.    ≥01/08/2013≥		THPJVY≥Ajuste no Endereco do Empregador para nao   ≥±±
±±≥			   ≥		  ≥		      ≥sobrepor informacoes de complemento.		   ≥±±
±±≥Mariana M   ≥22/08/2013|     THRBIM|Ajuste no campo 30 para trazer a descricao  ≥±±
±±≥            ≥          |      	  |da Categoria    							   ≥±±
±±≥Allyson M   ≥27/08/2013|     TGWGPD|Ajuste p/ tratamento do campo M0_CEI no     ≥±±
±±≥            ≥          |      	  |array aInfo.								   ≥±±
±±≥Gustavo M   ≥03/09/2013|     THRGKW|Ajuste para seguir layout em relacao a qtde ≥±±
±±≥            ≥          |      	  |de linhas.								   ≥±±
±±≥Gustavo M   ≥10/09/2013|     THUH43|Ajuste na posicao dos totais dos descontos. ≥±±
±±≥Gustavo M   ≥20/09/2013|     THUKU0|Ajuste no campo 66.1						   ≥±±
±±≥Claudinei S.≥27/09/2013|     THVJDU|Remocao do campo 116 Desc. de Valor Liq. de ≥±±
±±≥            ≥          |           |TRCT Quitado pois nao esta no leiaute.      ≥±±
±±≥Allyson M   ≥10/10/2013|     THHM32|Ajuste p/ aglutinar verbas com mesmo codigo ≥±±
±±≥            ≥          |      	  |que sao impressas no campo 115.			   ≥±± 
±±≥Mariana M   ≥23/10/2013|     THWPT4|Ajuste para que ao efetuar a geraÁ„o do     ≥±±
±±≥            ≥          |      	  |Termo de rescis„o de contrato com verba     ≥±±
±±≥            ≥          |      	  |vinculada na tabela S025, n„o gere error.log≥±±
±±≥Gustavo M   ≥13/11/2013|     TIAIAF|Ajuste na verificacao das ferias em dobro.  ≥±±
±±≥Claudinei S.≥27/11/2013≥     THYVLA≥Ajuste p/ considerar a nova pergunta: AJUSTA≥±±
±±|            |          |           |LINHAS EM BRANCO? na impressao do TRCT.     ≥±±
±±≥Antonio C.  ≥24/12/2013≥     THYVLA≥Ajuste p/ impress„o da verba id.0178 multa  ≥±±
±±|            |          |           |dispensa dissÌdio estava sendo sobreposta.  ≥±±
±±≥Antonio C.  ≥26/12/2013≥     THYVLA≥Ajuste p/ impress„o da verba id.0178 multa  ≥±±
±±|            |          |           |dispensa dissÌdio quando a mesma for impres.≥±±
±±|            |          |           |sa na coluna 2, deve-se pular uma outra     ≥±±
±±|            |          |           |linha antes de imprimir o total.            ≥±±
±±|            |          |           |Ajuste da impress„o quando o bloco de Dedu- ≥±±
±±|            |          |           |Áıes precisa de linhas em branco e o bloco  ≥±±
±±|            |          |           |de rubricas possui linhas sobrando.         ≥±±
±±≥Antonio C.  ≥21/01/2014≥     TIEUVV≥Ajuste da impress„o do TRCT quando n„o havia≥±±
±±|            |          |           |verbas de desconto alÈm das padrıes estava  ≥±±
±±|            |          |           |sendo impresso uma linha a mais.            ≥±±
±±|            |          |           |Ajuste dos tamanhos da fonte que estavam    ≥±±
±±|            |          |           |sobrepondo os limites na impress„o.         ≥±±
±±|Gustavo M.  |24/01/2014|		TIGCUW|Ajuste no retorno da funcao Fp_CodFol.	   ≥±±
±±|Mariana M.  |04/02/2014|		TIGDT8|Ao efetuar a impressao do TRCT, o sistema   ≥±± 
±±|            |          |           |imprima todos os valores de uma mesma verba ≥±± 
±±|            |          |           |em um ˙nico campo (quando houver rateio) e  ≥±± 
±±|            |          |           |quando a verba de HE estiver configurada com≥±± 
±±|            |          |           |o codigo homolognet correto, o sistema ira  ≥±±
±±|            |          |           |imprimir no campo 56.					   ≥±±
±±≥Antonio C.  ≥11/02/2014≥     TIHZNK≥Ajuste da impress„o do TRCT quando as verbas≥±±
±±|            |          |           |de vale transporte e refeiÁ„o tem o cÛdigo  ≥±±
±±|            |          |           |preenchidos no campo RV_HOMOLOG.            ≥±±
±±≥Antonio C.  ≥13/02/2014≥     TIFIUJ≥Ajuste da impress„o do TRCT para quando a   ≥±±
±±|            |          |           |˙ltima rubrica do grupo 115 È impressa na   ≥±±
±±|            |          |           |coluna 2 pula uma linha pra imprimir o item ≥±±
±±|            |          |           |99 Ajuste do Saldo Devedor.                 ≥±±
±±≥Luis Artuso ≥24/02/2014≥     TIJDDK≥Ajuste em LoadCodDSR para atualizar a varia-≥±±
±±|            |          |           |vel cDSRSalV, para imprimir corretamente as ≥±±
±±|            |          |           |verbas no campo 59 (Reflexo do DSR).        ≥±±
±±≥Antonio C.  ≥14/03/2014≥     TILKLA≥Ajuste da impress„o do TRCT conforme Portaria±±
±±|            |          |           |N∫ 1.057 para validar o tamanho das fontes  ≥±±
±±|            |          |           |conforme documento.						   ≥±±
±±≥Antonio C.  ≥24/03/2014≥     TILKLA≥Ajuste da impress„o do TRCT alinhamento das ≥±±
±±|            |          |           |linhas verticais dos campos 25 e 30 e ajuste≥±±
±±|            |          |           |da impress„o dos campos 56.X nas colunas 2/3≥±±
±±≥Gustavo M.  ≥24/04/2014≥     TPEJCX≥Ajuste na fonte para impressao em linux.    ≥±±
±±≥Gustavo M.  ≥20/05/2014≥     TPOCOT≥Ajuste na impressao dos totais.			   ≥±±
±±≥Renan Borges≥23/06/2014≥     TPPETV≥Ajuste no layout de impressao do TRCT.      ≥±±
±±≥Gustavo M.  ≥27/06/2014≥     TPNVLT≥Ajuste nos valores do item 66.1			   ≥±±
±±≥Gustavo M.  ≥15/07/2014≥     TPWRXQ≥Ajuste na margem direita.(15 cm)			   ≥±±
±±≥Gustavo M.  ≥23/07/2014≥     TPYIJF≥Ajuste no posicionamento quando ha quebra de≥±±
±±|            |          |           |pagina do cabecalho.						   ≥±±
±±≥Renan Borges≥04/08/2014≥     TPNVLT≥Ajuste nos valores do item 66.1			   ≥±±
±±≥Mariana M.  ≥20/08/2014≥     TQDNAH≥Ajuste na impress„o do Termo de Rescisao de ≥±±
±±|            |          |           |Contrato referente a impress„o de verbas na ≥±±
±±|            |          |           |parte dos descontos e ajuste na segunda     ≥±±
±±|            |          |           |pagina para que n„o corte mensagem no final ≥±±
±±|            |          |           |da impress„o								   ≥±±		
±±≥Renan Borges≥21/08/2014≥     TQHWFT≥Ajuste para imprimir o TRCT corretamente    ≥±±   
±±|            |          |           |quando n„o houver a informaÁ„o de codigo sin≥±±		
±±|            |          |           |dical.									   ≥±±		
±±≥Renan Borges≥25/09/2014≥     TPUWQU≥Ajuste para imprimir o TRCT corretamente    ≥±±   
±±|            |          |           |quando de acordo com os parametros corretos ≥±±		
±±|            |          |           |exigidos pela portaria N∫ 1.057.			   ≥±±	
±±|Allyson M.  |29/09/2014|     TQPZZH|Ajuste na geracao dos valores do item 66 p/ |±±
±±|            |          |           |validar corretamente a situacao em que e'   |±±	
±±|            |          |           |gerada mais de 1 periodo vencido de ferias  |±±	
±±|            |          |           |nas mesma verba.  						   |±±	
±±|Allyson M.  |13/10/2014|     TQPZZH|Ajuste na geracao dos valores do item 66 p/ |±±
±±|            |          |           |validar corretamente a situacao em que e'   |±±	
±±|            |          |           |gerada mais de 1 periodo vencido de ferias  |±±	
±±|            |          |           |na mesma verba e ha media ferias verncidas. |±±
±±|Renan Borges|15/10/2014|     TQTW33|Ajuste para imprimir o TRCT corretamente    ≥±±   
±±|            |          |           |quando o parametro 32 j· tenha sido atualiza≥±±		
±±|            |          |           |do.                          			   ≥±±	
±±|Renan Borges|16/10/2014|     TQQHXR|Ajuste para imprimir o TRCT corretamente    ≥±±   
±±|            |          |           |quando o h· diversas verbas de desconto.    ≥±±		
±±|Allyson M.  |17/10/2014|     TQVAN3|Ajuste na geracao dos valores do item 66 p/ |±±
±±|            |          |           |validar corretamente a situacao em que a    |±±	
±±|            |          |           |demissao ocorre alguns dias antes do termino|±±		
±±|            |          |           |do periodo aquisitivo.                      |±±	
±±|Will C.     |10/11/2014|     TQXWCP|Impress„o das verbas de desconto n„o compro-|±±
±±|            |          |           |metendo o lay-out.                          |±±
±±|Renan Borges|17/11/2014|     TQVMH7|Ajuste para imprimir a causa de afastamento ≥±±   
±±|            |          |           |do TRCT sem ultrapassar a margem do layout. ≥±±	
±±|Renan Borges|19/11/2014|     TR5153|Ajuste para contagem dos dias trabalhados   ≥±±   
±±|            |          |           |corretamente, pois nestes casos o ultimo dia≥±±	
±±|            |          |           |deve ser considerado como trabalhado.       ≥±±	
±±|L. Trombini |05/02/2015|TRGJJS	  |Ajuste para imprimir o TRCT aglutinando     ≥±±   
±±|            |          |      	  |verbas com o mesmo vinculo homolognet e     ≥±±		
±±|            |          |     	  |separando as medias das verbas de ferias    ≥±±	
±±|Renan Borges|26/03/2015|     TRIEC9|Ajuste na STR0083 para compatibilizar a im- ≥±±   
±±|            |          |           |press„o com a impressora Laser modelo P203N.≥±±	
±±|Allyson M.  |31/03/2015|     TRYJKA|Ajuste na validacao dos dias trabalhados    |±±
±±|            |          |           |quando ha dias de aviso previo indenizado   |±±
±±|Renan Borges|10/04/2015|     TSBC33|Ajuste para imprimir o TRCT com o saldo de  ≥±±   
±±|            |          |           |sal·rio correto, quando houver descontos,   ≥±±	
±±|            |          |           |por exemplo de falta, que somandos sejam    ≥±±	
±±|            |          |           |maiores que o valor do sal·rio.             ≥±±	
±±|L. Trombini |20/04/2015|     TRGJJS|Comparado e certificado que as alteraÁıes   ≥±±  
±±|            |          |      	  |realizadas foram mantidas corretamente      ≥±±		
±±|M. Silveira |07/05/2015|     TSCLRI|Ajuste p/ gerar o item 103 c/ o valor do Av.|±±
±±|            |          |           |Previo e das Medias do Aviso (ids 113 e 972)|±±
±±|Renan Borges|13/07/2015|     TSNZEV|Ajuste para imprimir o TRCT corretamente    ≥±±   
±±|            |          |           |quando o h· diversas verbas de desconto.    ≥±±	
±±|Allyson M.  |16/09/2015|     TSAB13|Ajuste p/ campo 59 verificar aglutinacao.   |±±
±±|Ricardo D.  |23/12/2015|     TTS294|Considerar o DSR para hostirsta no relatorio|±±
±±|            |          |           |atraves do ID 1399. 						   |±±
±±¿ƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ±± 
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ*/              
User Function IMPRESH()

//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥Define Variaveis PRIVATE utilizadas para Impressao Grafica≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
Private nPos		:= 0				//LINHA DE IMPRESSAO DO RELATORIO GRAFICO
Private nTot		:= 0
Private nNumMax		:= 18			//Numero maximo de verbas impressas no Detalhe da rescisao 
Private nImprime	:= 1 				//Variavel Auxiliar 
Private nImpre		:= 1 
Private CONTFL		:= 1				//CONTA PAGINA
Private nCausaPos := 0
Private lSepCausa := fSepCausa(cCausa, @nCausaPos)

//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥Objetos para Impressao Grafica - Declaracao das Fontes Utilizadas.≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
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
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±⁄ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒø±±
±±≥FunáÖo    ≥fHomolog≥ Autor ≥ Wagner Montenegro       ≥ Data ≥ 15.12.10 ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥DescriáÖo ≥ Impressao Formulario Homolonet                             ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥Uso       ≥ RdMake                                                     ≥±±
±±¿ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ*/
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
Aadd(aCpoForm,{"73",2,"PrÍmios","008","",""})
Aadd(aCpoForm,{"74",2,"Viagens","010","",""})
Aadd(aCpoForm,{"75",2,"Sobreaviso","015","",""})
Aadd(aCpoForm,{"76",2,"Prontid„o","016","",""})
Aadd(aCpoForm,{"77",2,"Adicional por tempo de serviÁo","018","",""})
Aadd(aCpoForm,{"78",2,"Adicional por TransferÍncia de Localidade de Trabalho","019","",""})
Aadd(aCpoForm,{"79",2,"Sal·rio FamÌlia excedente ao Valor Legal","020","",""})
Aadd(aCpoForm,{"80",2,"Abono/GratificaÁ„o de FÈrias Excedente 20 dias de sal·rio","021","",""})
Aadd(aCpoForm,{"81",2,"Valor global di·rias para viagem Excedente 50% sal·rio","022","",""})
Aadd(aCpoForm,{"82",2,"Ajuda de Custo art. 470/CLT","023","",""})
Aadd(aCpoForm,{"83",2,"Etapas marÌtimos","024","",""})
Aadd(aCpoForm,{"84",2,"LicenÁa PrÍmio indenizada","025","",""})
Aadd(aCpoForm,{"85",2,"Quebra de Caixa","026","",""})
Aadd(aCpoForm,{"86",2,"PLR","027","",""})
Aadd(aCpoForm,{"87",2,"IndenizaÁ„o a TÌtulo de Incentivo ‡ demiss„o","028","",""})
Aadd(aCpoForm,{"88",2,"Bolsa Aprendizagem","029","",""})
Aadd(aCpoForm,{"89",2,"Abonos Desvinculados do Sal·rio","030","",""})
Aadd(aCpoForm,{"90",2,"Ganhos Eventuais Desvinculados do Sal·rio","031","",""})
Aadd(aCpoForm,{"91",2,"Reembolso Creche","032","",""})
Aadd(aCpoForm,{"92",2,"Reembolso Bab·","033","",""})
Aadd(aCpoForm,{"93",2,"GratificaÁ„o Semestral","034","",""})

Aadd(aCpoFor1,{"96",1,"IndenizaÁ„o art 9∫ Lei 7238/84","178","",""})
Aadd(aCpoFor1,{"98",2,"Multa art. 476-A & 5∫ da CLT","036","",""})

Aadd(aCpoFormD,{"115",1,"Outros descontos n„o previstos acima","","",""})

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

oPrint:say (nL+nSubT,nCl01a+20,STR0036, oFont09n) //-- "VERBAS RESCIS”RIAS"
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
    //-- Recompoe o valor de provento atravÈs do valor liquido do saldo de salario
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
			oPrint:say (nL+nPT,&("nCl0" + cValToChar(nXCol) + "a" )+15, STR0046, oFont08) //"52 GratificaÁ‚o"
		ELSE
	 		cDescRub := STR0046
	 		oPrint:say (nL+nPT,&("nCl0" + cValToChar(nXCol) + "a" )+15, Substr(cDescRub,1,2)+"."+cLAux+" "+Substr(cDescRub,4), oFont08)  //"52 GratificaÁ‚o"
 			cLAux := Soma1(cLAux) 
 		ENDIF
 		oPrint:say (nL+nPD,&("nCl0" + cValToChar(nXCol) + "b")+10, aVbAux[i][2], oFont10, , , , 1) 
 		nRubric ++
 		fNewLine()
	Next i

ELSE
	oPrint:say (nL+nPT,&("nCl0" + cValToChar(nXCol) + "a" )+15, STR0046, oFont08)  //"52 GratificaÁ‚o"
	oPrint:say (nL+nPD,&("nCl0" + cValToChar(nXCol) + "b")+10, cAuxRImp, oFont10, , , , 1) 
	nRubric ++
	fNewLine(10)
	
	For i:=1 to Len(aVbAux)
 		cDescRub := STR0046
 		oPrint:say (nL+nPT,&("nCl0" + cValToChar(nXCol) + "a" )+15, Substr(cDescRub,1,2)+"."+cLAux+" "+Substr(cDescRub,4), oFont08)  //"52 GratificaÁ‚o"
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
	††††aEval(aHomV, {|aHomV| If( aHomV[4] == aCpoExtra[nY,7], aCpoExtra[nY,6] += aHomV[3], Nil) } )
††††	aEval(aHomV, {|aHomV| If( aHomV[4] == aCpoExtra[nY,7], aHomV[7] := 1, Nil) } )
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
	 		oPrint:say (nL+nPD,&("nCl0" + cValToChar(nXCol) + "a" )+15, STR0058, oFont08) //"Sal·rio Vari·vel"
 			cLAux := Soma1(cLAux) 
 		EndIf
 		oPrint:say (nL+nPD,&("nCl0" + cValToChar(nXCol) + "b")+10, aVbAux[i][2], oFont10, , , , 1) 
 		nRubric ++
 		fNewLine()
	Next i

Else
	oPrint:say (nL+nPT,&("nCl0" + cValToChar(nXCol) + "a" )+15, STR0057, oFont08)  //"59 Reflexo do DSR sobre o "
	oPrint:say (nL+nPD,&("nCl0" + cValToChar(nXCol) + "a" )+15, STR0058, oFont08) //"Sal·rio Vari·vel"
	oPrint:say (nL+nPD,&("nCl0" + cValToChar(nXCol) + "b")+10, cAuxRImp, oFont10, , , , 1) 
	nRubric ++
	fNewLine()
	
	For i := 1 To Len(aVbAux)
 		cDescRub := STR0057
 		oPrint:say (nL+nPT,&("nCl0" + cValToChar(nXCol) + "a" )+15, Substr(cDescRub,1,2)+"."+cLAux+" "+Substr(cDescRub,4), oFont08)  //"59 Reflexo do DSR sobre o "
 		oPrint:say (nL+nPD,&("nCl0" + cValToChar(nXCol) + "a" )+15, STR0058, oFont08) //"Sal·rio Vari·vel"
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
	cVal69	:= GPER140Sum(1,1,"111")
ELSE
	cVal69	:= GPER140Sum(1,1,"111/250")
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
//  |96| IndenizaÁ„o art. 9∫, Lei n∫ 7.238/1984 - A - |98| Multa art. 476-A & 5∫ da CLT"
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
oPrint:say (nL+05,nCl01a+15,STR0073, oFont09n)	//"DEDU«’ES"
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
		oPrint:say (nL+nPT,nCl01a+15		,STR0075, oFont08)  //"100 Pens„o AlimentÌcia"
		oPrint:say (nL+nPD,nCl01b+10	,GPER140Sum(2,3,"172/170/128/058/056"), oFont10, , , , 1) // dentro da rotina os identificadores serao ignorados
		oPrint:say (nL+nPT,nCl02a+15	,STR0076, oFont08)  //"101 Adiantamento Salarial"
		oPrint:say (nL+nPD,nCl02b+10	,GPER140Sum(2,2,"A01"), oFont10, , , , 1) 
		oPrint:say (nL+nPT,nCl03a+15	,STR0077, oFont08)  //"102 Adiantamento de 13∫ Sal·rio"
		oPrint:say (nL+nPD,nCl03b+10	,GPER140Sum(2,2,"A02"), oFont10, , , , 1) 
	Elseif nX==3
		oPrint:say (nL+nPT,nCl01a+15		,STR0078+" ", oFont08)  //"103 Aviso-PrÈvio Indenizado" 
		oPrint:say (nL+nPT+28,nCl01a+15		, StrZero(n_X2,2)+STR0151, oFont08)  //"103 Aviso-PrÈvio Indenizado"      
		oPrint:say (nL+nPD,nCl01b+10	,GPER140Sum(2,1,"113/972"), oFont10, , , , 1) 
		
	    nValLin:=2
	     
	   	If Alltrim(GPER140Sum(2,2,"A09") ) <> "0,00" 
	   		oPrint:say (nL+nPT,&("nCl0"+STR(nValLIn,1)+"a")+15	,STR0079, oFont08)  //"104 Multa Art. 480/CLT"
	   		oPrint:say (nL+nPD,&("nCl0"+STR(nValLIn,1)+"b")+10	,GPER140Sum(2,2,"A09"), oFont10, , , , 1)
	   		nValLin++
	   	Endif
	   	IF Alltrim(GPER140Sum(2,2,"A08")) <> "0,00" 
	   		oPrint:say (nL+nPT,&("nCl0"+STR(nValLIn,1)+"a")+15	,STR0080, oFont08)  //"105 EmprÈstimo em ConsignaÁ„o"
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
	   		oPrint:say (nL+nPT,&("nCl0"+STR(nValLIn,1)+"a")+15	,STR0083, oFont08)  //"108 Vale-AlimentaÁ„o  "
			oPrint:say (nL+nPD,&("nCl0"+STR(nValLIn,1)+"b")+10	,GPER140Sum(2,2,"A05"), oFont10, , , , 1)
		    fDesconto(@nValLin)
	   	Endif
	   	IF Alltrim(GPER140Sum(2,2,"A07")) <> "0,00" 	 
			oPrint:say (nL+nPT,&("nCl0"+STR(nValLIn,1)+"a")+15  		,STR0084, oFont08)  //"109 Reembolso Vale-AlimentaÁ„o"
	   		oPrint:say (nL+nPD,&("nCl0"+STR(nValLIn,1)+"b")+10	,GPER140Sum(2,2,"A07"), oFont10, , , , 1)
	   		fDesconto(@nValLin)
		Endif
		IF Alltrim(GPER140Sum(2,2,"A11")) <> "0,00" 
			oPrint:say (nL+nPT,&("nCl0"+STR(nValLIn,1)+"a")+15	,STR0085, oFont08)  //"110 ContibuiÁ„o para o FAPI"
			oPrint:say (nL+nPD,&("nCl0"+STR(nValLIn,1)+"b")+10	,GPER140Sum(2,2,"A11"), oFont10, , , , 1)
			fDesconto(@nValLin)
		Endif
		IF Alltrim(GPER140Sum(2,2,"A13")) <> "0,00" 
			oPrint:say (nL+nPT,&("nCl0"+STR(nValLIn,1)+"a")+15	,STR0086, oFont08)  //"111 ContribuiÁ„o Sindical Laboral"
			oPrint:say (nL+nPD,&("nCl0"+STR(nValLIn,1)+"b")+10	,GPER140Sum(2,2,"A13"), oFont10, , , , 1)
			fDesconto(@nValLin)
		Endif
		oPrint:say (nL+nPT,&("nCl0"+STR(nValLIn,1)+"a")+15  	,STR0087, oFont08)  //"112.1 PrevidÍncia Social"
   		oPrint:say (nL+nPD,&("nCl0"+STR(nValLIn,1)+"b")+10	,GPER140Sum(2,1,"064/065"), oFont10, , , , 1)
   		fDesconto(@nValLin)
   		
  		oPrint:say (nL+nPT,&("nCl0"+STR(nValLIn,1)+"a")+15	,STR0088, oFont08)  //"112.2 PrevidÍncia Social 13∫ Salario"
   		oPrint:say (nL+nPD,&("nCl0"+STR(nValLIn,1)+"b")+10	,GPER140Sum(2,1,"070"), oFont10, , , , 1)
   		fDesconto(@nValLin)
	   		 
        IF Alltrim(GPER140Sum(2,2,"A10")) <> "0,00" 
        	oPrint:say (nL+nPT,&("nCl0"+STR(nValLIn,1)+"a")+15	,STR0089, oFont08)  //"113 ContribuiÁ„o PrevidÍncia "
			oPrint:say (nL+nPD,&("nCl0"+STR(nValLIn,1)+"a")+15	,STR0090, oFont08)  //"Complementar"
	   		oPrint:say (nL+nPD,&("nCl0"+STR(nValLIn,1)+"b")+10	,GPER140Sum(2,2,"A10"), oFont10, , , , 1)
	   		fDesconto(@nValLin)
	   	Endif  
	   	
   		oPrint:say (nL+nPT,&("nCl0"+STR(nValLIn,1)+"a")+15  	,STR0091, oFont08)  //"114.1 IRRF"
		oPrint:say (nL+nPD,&("nCl0"+STR(nValLIn,1)+"b")+10	,GPER140Sum(2,1,"066/067"), oFont10, , , , 1)
		fDesconto(@nValLin)
     
		oPrint:say (nL+nPT,&("nCl0"+STR(nValLIn,1)+"a")+15	,STR0092, oFont08)  //"114.2 IRRF sobre 13∫ Sal·rio"
		oPrint:say (nL+nPD,&("nCl0"+STR(nValLIn,1)+"b")+10	,GPER140Sum(2,1,"071"), oFont10, , , , 1)
		fDesconto(@nValLin)
			
		IF Alltrim(GPER140Sum(2,1,"152")) <> "0,00" 
			oPrint:say (nL+nPT,&("nCl0"+STR(nValLIn,1)+"a")+15	,STR0093, oFont08)  //"114.3 IRRF sobre ParticipaÁ„o nos "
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
	oPrint:say (nL+nPT-70,nCl03a+15,STR0097, oFont08n)   //"TOTAL DEDU«’ES"
	oPrint:say (nL+nPD-90,nCl03b+10,Transform(nDesc,"@E 999,999,999.99"), oFont10, , , , 1)
	oPrint:FillRect( {nL+5, nCl03a+10, nL+nAddL+05, nColMax}, oBrush1 ) 
	oPrint:say (nL+nPT,nCl02a+15	,"            ", oFont08) 
	oPrint:say (nL+nPD,nCl02b+10	,"            ", oFont08) 
	oPrint:say (nL+nPT+20,nCl03a+15	,STR0099, oFont08n)  //"VALOR LÕQUIDO"
	oPrint:say (nL+nPD,nCl03b+10,Transform(nProv - nDesc,"@E 999,999,999.99"), oFont10, , , , 1)  	
Else
	oPrint:FillRect( {nL+05, nCl03a+10, nL+nAddL, nColMax}, oBrush1 )
	oPrint:say (nL+nPT+20,nCl03a+15,STR0097, oFont08n)   //"TOTAL DEDU«’ES"
	oPrint:say (nL+nPD,nCl03b+10,Transform(nDesc,"@E 999,999,999.99"), oFont10, , , , 1)
	nL+=nAddL+05         
	fVerQuebra(2)
	oPrint:FillRect( {nL+5, nCl03a+10, nL+nAddL+05, nColMax}, oBrush1 )
	oPrint:line(nL,135,nL,nColMax )
	oPrint:say (nL+nPT,nCl01a+15,"        "	   , oFont08)
	oPrint:say (nL+nPD,nCl01b+10,"            ", oFont08) 
	oPrint:say (nL+nPT,nCl02a+15,"            ", oFont08) 
	oPrint:say (nL+nPD,nCl02b+10,"            ", oFont08) 
	oPrint:say (nL+nPT+20,nCl03a+15,STR0099, oFont08n)  //"VALOR LÕQUIDO"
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
	oPrint:say (nL+05,278,STR0138, oFont13n) //-- "TERMO DE HOMOLOGA«√O DE RESCIS√O DE CONTRATO DE TRABALHO"	
Else   
	oPrint:FillRect( {nL, 135, nL+nTit, nColMax}, oBrush1 )
	oPrint:Box(nL, 135,nL+(nAddL+50)+(nPT*2)+nAddL+(nAddL*8)+(nPT*3)-100+nSubT , nColMax ) 		//-- Box 
	oPrint:say (nL+05,354,STR0121, oFont13n) //-- "TERMO DE QUITA«√O DE RESCIS√O DE CONTRATO DE TRABALHO"	
EndIf

oPrint:FillRect( {nL+nTit, 037, nL+nTit+nSubT-05, nColMax+10}, oBrush2 )

nL:=nL+nTit
oPrint:line(nL,135 ,nL,nColMax)

nL+=nSubT

oPrint:FillRect( {nL, 137, nL+nSubT, nColMax}, oBrush1 )
oPrint:line(nL,135 ,nL,nColMax) 			//Linha Horizontal

nL:=nL+nPT

//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥IDENTIFICACAO DO EMPREGADOR                                                 ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
oPrint:say (nL,160,STR0122, oFont09n) 	//-- "EMPREGADOR"

nL:=nL+nSubT-05

oPrint:line(nL,135 ,nL,nColMax) 										//Linha Horizontal
oPrint:line(nL,535 ,nL+nAddL+10,535 )									//Linha Vertical Meio
oPrint:say (nL+05,155,STR0056, oFont08) 		 						//"01- CNPJ/CEI: 	
oPrint:say (nl+05,550,STR0001, oFont08)								    //"02- Raz„o Social / Nome:"
oPrint:say (nL+nPD,175 ,SUBSTR(If( Len(aInfo) >= 27 .And. !Empty( aInfo[27] ), aInfo[27], aInfo[8] )+Space(20),1,20), oFont10 ) //"|01- CNPJ: 
oPrint:say (nL+nPD,565 ,aInfo[3], oFont10 )							//"02- Razao Social / Nome:"

oPrint:FillRect( {nL+nAddL+10, 137, nL+nPT+nSubT+nAddL+05, nColMax}, oBrush1 )
oPrint:line(nL+nAddL+10,135 ,nL+nAddL+10,nColMax)						//Linha Horizontal
//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥IDENTIFICACAO DO EMPREGADOR                                                 ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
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

//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥DADOS DO CONTRATO	                                                       ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ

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

/*Categorias funcionarios considerados no TRCT atravÈs da portaria 1057/2012 	
01 - Empregado
03 - Trabalhador n„o vinculado ao RGPS, mas com direito ao FGTS
04 - Empregado - contrato de trab. por prazo determ. (Lei n∫ 9.601/98)
06 - Empregado DomÈstico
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
	oPrint:say (nL+nPT,160,STR0139	, oFont08) //31 CÛdigo Sindical                                      
	oPrint:say (nL+nPD,160,cCodSind, oFont10)	
	oPrint:say (nL+nPT,650,STR0140, oFont08)  //32 CNPJ e Nome da Entidade Sindical Laboral
	oPrint:say (nL+nPD,665,cNomeSind, oFont10)

	oPrint:line(nL,135 ,nL,nColMax) 		//Linha Horizontal	
	oPrint:line(nL,635,nL+nAddL+nPT+05,635)		//Linha Vertical Meio
	
EndIf	

nL := nL + (nAddl*2) + nPT

If lHomolog
	nL -= 20
	oPrint:say (nL+nPT,140		,STR0141, oFont08)  //"Foi prestada, gratuitamente, assistÍncia na rescis„o do contrato de trabalho, nos termos do artigo n.∫ 477, ß 1∫, da ConsolidaÁao das Leis do Trabalho "                                                                                                                                                                                                                                                                                                                                                           
	nL += 35	
	oPrint:say (nL+nPT,140		,STR0142 , oFont08)  //"(CLT), sendo comprovado neste ato o efetivo pagamento das verbas rescisÛrias especificadas no corpo do TRCT, no valor lÌquido de R$ "
	nL += 35	
	oPrint:say (nL+nPT,140		,STR0157 + Transform(nProv - nDesc,"@E 999,999,999.99") + "," + STR0143, oFont08)  //"o qual, devidamente rubricado pelas partes, È parte integrante do presente Termo de HomologaÁao."    
	nL += 35
	
	nL += 35
	oPrint:say (nL+nPT,140		,STR0144, oFont08)  //"As partes assistidas no presente ato de rescis„o contratual foram identificadas como legÌtimas conforme previsto na InstruÁao Normativa/SRT"                                                                                                                                                                                                                                                                                                                                                                       
	nL += 35	
	oPrint:say (nL+nPT,140		,STR0145, oFont08)  //"n.∫ 15/2010."
	                                                                                                      	
	nL += 70
	oPrint:say (nL+nPT,140		,STR0146, oFont08)  //ìFica ressalvado o direito de o trabalhador pleitear judicialmente os direitos informados no campo 155, abaixo."
				       
Else
	nL += 35
	oPrint:say (nL+nPT,140		,STR0125, oFont08)  //"Foi realizada a rescis„o do contrato de trabalho do trabalhador acima qualificado, nos termos do artigo n∫ 477 da ConsolidaÁ„o das Leis do Trabalho (CLT). "                                                                                                                                                                                                                                                                                                                                                       
	nL += 35
	oPrint:say (nL+nPT,140		,STR0126, oFont08)  //"A assistÍncia ‡ rescis„o prevista no ß 1∫ do art. n∫ 477 da CLT n„o È devida, tendo em vista a duraÁ„o do contrato de trabalho n„o ser superior a um ano "                                                                                                                                                                                                                                                                                                                                                         
	nL += 35
	oPrint:say (nL+nPT,140		,STR0127, oFont08)  //"de serviÁo e n„o existir previs„o de assistÍncia ‡ rescis„o contratual em Acordo ou ConvenÁ„o Coletiva de Trabalho da categoria a qual pertence o "                                                                                                                                                                                                                                                                                                                                                                
	nL += 35
	oPrint:say (nL+nPT,140		,STR0128, oFont08)  //"trabalhador."                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                      
	
	nL += 70
	oPrint:say (nL+nPT,140		,STR0130 + Space(1)+ " ___/___/______ " + STR0131, oFont08) //"No dia __/__/____  foi realizado, nos termos do art. 23 da InstruÁ„o Normativa/SRT n∫ 15/2010, o efetivo pagamento das verbas rescisÛrias especificadas" 
	nL += 35
	oPrint:say (nL+nPT,140		,STR0132 + Space(2)+ Transform(nProv - nDesc,"@E 999,999,999.99") + STR0152, oFont08)  //"no corpo do TRCT, no valor lÌquido de R$ "##//", o qual, devidamente rubricado pelas partes, È parte integrante do presente Termo de QuitaÁ„o." 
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
oPrint:say (nL+nAddL+nPT+30,1215,STR0134, oFont09)//-- 152 Assinatura do Respons·vel Legal do Trabalhador

If lHomolog
	nL += 140
	nL := nL + nAddl 
	oPrint:say (nL+nAddL,140,"_________________________________________________________", oFont08) 
	oPrint:say (nL+nAddL+nPT+40,150,STR0148, oFont09)//-- "153 Carimbo e Assinatura do Assistente"                                                                                                                                                                                                                                                                                                                                                                                                                                                                            

	oPrint:say (nL+nAddL,1200,"_________________________________________________________", oFont08) 
	oPrint:say (nL+nAddL+nPT+40,1215,STR0149, oFont09)//-- "154 Nome do ”rg„o Homologador"                                                                                                                                                                                                                                                                                                                                                                                                                                                                                     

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
	oPrint:say (nL+(nAddL+nPT)+nPT,160,STR0135, oFont09)//-- "156 InformaÁıes ‡ CAIXA:"
Else
	oPrint:say (nL+((nAddL+nPT)*1.2)+25+nPT,160,STR0135, oFont09)//-- "156 InformaÁıes ‡ CAIXA:"
EndIf

nL:=nL+20 

If lHomolog                                                                             
	oPrint:line((nL+((nAddL+nPT)*1.2)),135 ,(nL+((nAddL+nPT))*1.2),nColMax) 		//Linha Horizontal  
Endif


nL:=((nL+((nAddL+nPT)*2.0)) + If(!lHomolog, 0, 35)) - 30

oPrint:FillRect( {nL, 135, nL+nPD+nPD+nPD+35, nColMax+01}, oBrush1 )
oPrint:line(nL,135 ,nL,nColMax) 		//Linha Horizontal 
oPrint:say (nL,480			,STR0115, oFont12n) //"A ASSIST NCIA NO ATO DA RESCIS√O CONTRATUAL … GRATUITA."
oPrint:say (nL+nPD+10,180		,STR0116, oFont09n) //"Pode o trabalhador iniciar aÁ„o judicial quanto aos crÈditos resultantes das relaÁıes de trabalho atÈ o limite de dois anos apÛs a extinÁ„o do contrato de trabalho"
oPrint:say (nL+nPD+nPD+10,400	,STR0117, oFont09n) //"(Inc. XXIX, Art.7∫ da ConstituiÁ„o Federal/1988)."


oPrint:EndPage()

//FIM DA IMPRESSAO DO TEMRO DE QUITACAO DE RESCISAO

Return Nil

/*
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±⁄ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒø±±
±±≥FunáÖo    ≥fNewLine  ≥ Autor ≥ Kelly Soares          ≥ Data ≥ 20.01.11 ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥DescriáÖo ≥ Inicia nova linha na impressao das verbas rescisorias.     ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥Uso       ≥ RdMake                                                     ≥±±
±±¿ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ*/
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
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±⁄ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒø±±
±±≥FunáÖo    ≥PenunSal  ≥ Autor ≥ Mauricio MR		    ≥ Data ≥ 16.02.11 ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥DescriáÖo ≥ Obtem o penultimo salario do funcionario antes da demissao.≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥Uso       ≥ IMPRESH                                                    ≥±±
±±¿ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ*/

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
⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
≥Restaura o Set Epoch Padrao								 ≥
¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ/*/
Set( _SET_EPOCH , nEpoch )
	
RestArea(aSRCArea)
RestArea(aArea)

Return(nValPenSal)

/*
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±⁄ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒø±±
±±≥FunáÖo    ≥fVerQuebra≥ Autor ≥ Allyson M	            ≥ Data ≥ 25.03.13 ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥DescriáÖo ≥ Verifica se quebra linha e finaliza os box e ilinhas.      ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥Uso       ≥ RdMake                                                     ≥±±
±±¿ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ*/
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

	oPrint:EndPage()  //Termina a p·gina
	oPrint:StartPage()//Inicia uma nova pagina

	//Se imprime cabecalho novamente
	If lImpCabec
		//Imprime o cabecalho da rescisao novamente (Campos 01 a 32)
		fCabec()
		//Quebra nos proventos
		If nTipo == 1
			oPrint:say (nL+nSubT,nCl01a+15,STR0036, oFont09n) //-- "VERBAS RESCIS”RIAS"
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
			oPrint:say (nL+nSubT,nCl01a+15,STR0073, oFont09n)	//"DEDU«’ES"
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
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±⁄ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒø±±
±±≥FunáÖo    ≥fCabec	≥ Autor ≥ Allyson M	            ≥ Data ≥ 06.05.13 ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥DescriáÖo ≥ Imprime o cabecalho da Rescisoa.      					  ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥Uso       ≥ RdMake                                                     ≥±±
±±¿ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ*/
Static Function fCabec( nTipo, lLinhas )

nL:=078

oBrush1 := TBrush():New( ,  RGB(197,197,197)  )  
oBrush2	:=  TBrush():New( ,  CLR_WHITE  )  
oPrint:FillRect( {nL, 135, nL+(nTit-60)+nTit, nColMax}, oBrush1 )

oPrint:Box(nL, 135,nL+(nTit-50)+(nTit+10)+nPT+10+nTit+nTit+(nTit*3)+20+nPT+nTit+(nTit*4)+nTit+(nTit*3)+540   , nColMax ) 		//-- Box p/ Tit. "TERMO DE RESCIS√O DO CONTRATO DE TRABALHO"

nL:=nL+nTit-60
oPrint:say (nL,537,STR0003, oFont13n) //-- "TERMO DE RESCIS√O DO CONTRATO DE TRABALHO"
                                              
oPrint:FillRect( {nL+nTit, 037, nL+nTit+nSubT-15, nColMax+10}, oBrush2 )
oPrint:line(nL+nTit,135 ,nL+nTit,nColMax) 			//Linha Horizontal
nL:=nL+nTit
//oPrint:line(nL,035 ,nL,nColMax) 			//Linha Horizontal

oPrint:FillRect( {nL+nSubT-15, 137, nL+nSubT+nSubT-15, nColMax}, oBrush1 )
oPrint:line(nL+nSubT-15,135 ,nL+nSubT-15,nColMax)
nL:=nL+nSubT+nPT-15
oPrint:say (nL-05,890,STR0002, oFont09n) 	//-- "IDENTIFICA«√O DO EMPREGADOR"



//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥IDENTIFICACAO DO EMPREGADOR                                                 ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
nL:=nL+nSubT+05
//oPrint:Box( nL , 0035 , nL+(nAddL*3) ,nColMax ) 	//-- Box Identificacao do Trabalhador
                                 

//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥Efetua a impressao do texto na vertical                                     ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ

oPrint:line(nL-10,135 ,nL-10,nColMax) 							//Linha Horizontal
oPrint:line(nL-10,635 ,nL+nAddL,635 )							//Linha Vertical Meio
oPrint:say (nL+05,155,STR0056, oFont08) 		 			//"01- CNPJ/CEI: 	
oPrint:say (nl+05,650,STR0001, oFont08)					//"02- Raz„o Social / Nome:"  
oPrint:say (nL+nPD,175 ,SUBSTR(If( Len(aInfo) >= 27 .And. !Empty( aInfo[27] ), aInfo[27], aInfo[8] )+Space(20),1,20), oFont10 ) 	//"|01- CNPJ: 
oPrint:say (nL+nPD,665 ,aInfo[3], oFont10 )					//"02- Razao Social / Nome:"

oPrint:line(nL+nAddL,135 ,nL+nAddL,nColMax) 				//Linha Horizontal	
oPrint:line(nL+nAddL,1580,nL+(nAddL*2)+10,1580)				//Linha Vertical Meio	BAIRRO
oPrint:say (nL+nAddL+05,155 ,"03 "+STR0005, oFont08)      	//"EndereÁo (Logradouro, n∫, andar, apartamento)"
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

//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥IDENTIFICACAO DO TRABALHADOR                                                ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
//nL:=535
nL:=nL+(nAddL*3)+20 

//oPrint:Box(nL, 035,nL+81+(nAddL*4), nColMax ) 	//-- Box p/ Tit. Identificacao do Trabalhador  
oPrint:FillRect( {nL, 137, nL+nSubT, nColMax}, oBrush1 )
oPrint:line(nL,135 ,nL,nColMax) 		//Linha Horizontal	
oPrint:say (nL+05,880,STR0006, oFont09n)			//"IDENTIFICA«√O DO TRABALHADOR"  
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
	
oPrint:say (nL+nAddL+nPT+15,155 ,"12 "+STR0005, oFont08)  	//"EndereÁo (Logradouro, n∫, andar, apartamento)"
oPrint:say (nL+nAddL+nPT+15,1825,"13 "+STR0014, oFont08)	  	//"|04 Bairro : "
If SRA->(FieldPos("RA_NUMENDE")) # 0 .And. !Empty(SRA->RA_NUMENDE) 
	oPrint:say (nL+nAddL+nPD+15,175 ,Subs(SRA->RA_ENDEREC+', '+SRA->RA_NUMENDE+Space(40),1,40),oFont10) // "|03 Endereco + Numero de EndereÁo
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
//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥DADOS DO CONTRATO	                                                       ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
//oPrint:Box(nL, 035,nL+70+80+(nAddL*3), nColMax ) 	//-- Box p/ Tit. "DADOS DO CONTRATO"   
oPrint:FillRect( {nL, 137, nL+nSubT, nColMax}, oBrush1 )

oPrint:Line(nL,135,nL,nColMax) //Linha Horizontal
oPrint:say (nL+05,997,STR0008, oFont09n) //-- "DADOS DO CONTRATO"

nL:=nL+nSubT
oPrint:Box(nL+nTip,135,nL,nColMax) //Linha Horizontal

oPrint:say (nL+nPT,155	,STR0009	  , oFont08) //"21 Tipo de Contrato" 
oPrint:say (nL+nPD,180	,If( ( ( SRA->RA_TPCONTR=="1" ) .or. Empty(SRA->RA_TPCONTR)),;
								STR0010 ,;//"1. Contrato de trabalho por prazo indeterminado"
								If(SRA->RA_CLAURES=="1", STR0011, STR0018)), oFont10)  //"2. Contrato de trabalho por prazo determinado com cl·usula assecuratÛria de direito recÌproco de rescis„o antecipada."##"3. Contrato de trabalho por prazo determinado sem cl·usula assecuratÛria de direito recÌproco de rescis„o antecipada."

nL:=nL+nTip-5
oPrint:say (nL+nPT,155,STR0019, oFont08) //"22 Causa do Afastamento" 
If lSepCausa
	oPrint:say (nL+nPD,175,Alltrim( SubStr(cCausa,1,nCausaPos) ), oFont10)
	oPrint:say (nL+nPD+50,175,Alltrim( SubStr(cCausa,nCausaPos+1) ), oFont10)
Else
	oPrint:say (nL+nPD,175,Alltrim(cCausa), oFont10)
EndIf

oPrint:say (nL+nTip+nPT,155	,STR0020	, oFont08) //"23 RemuneraÁ„o MÍs Ant."
aAreaSRD:=GetArea()
nOrderSRD:=SRD->(DbSetOrder())

nPenunSal:= PenunSal(SRA->RA_ADMISSA, SRG->RG_DATADEM, cVerbas_Aux, /*cFolMes*/, acodfol[318,1])

IF Empty(nPenunSal)  
	nPenunSal:= SRG->RG_SALMES
Endif

oPrint:say (nL+nTip+nPD+10,180	,Transform(nPenunSal,"@E 999,999,999.99"), oFont10)  

DbSelectArea(aAreaSRD)

If VerifX32()
	fPHist82(SRA->RA_FILIAL ,"32",SRG->RG_TIPORES+'1'+"  ",57,3,@cCodAfa)
Else
	fPHist82(SRA->RA_FILIAL ,"32",SRG->RG_TIPORES+"  ",57,3,@cCodAfa)
EndIf

oPrint:say (nL+nTip+nPT,586+15,STR0021	, oFont08) //"24 Data de Admiss„o"
oPrint:say (nL+nTip+nPD+10,586+30,DtoC(SRA->RA_ADMISSA), oFont10) 
oPrint:say (nL+nTip+nPT,1002+15,STR0022, oFont08) //"25 Data do Aviso PrÈvio"
oPrint:say (nL+nTip+nPD+10,1002+30,DtoC(SRG->RG_DTAVISO), oFont10) 
oPrint:say (nL+nTip+nPT,1378+15,STR0026, oFont08)//"26 Data de Afastamento" 
oPrint:say (nL+nTip+nPD+10,1378+30,DtoC(SRG->RG_DATADEM), oFont10) 
oPrint:say (nL+nTip+nPT,1778+15,STR0155	, oFont08) //"27 CÛd. Afastamento"
oPrint:say (nL+nTip+nPD+10,1778+30,cCodAfa, oFont10) 

oPrint:line(nL+nTip,576,nL+nTip+nAddL+10,576)	//Linha Vertical Meio	
oPrint:line(nL+nTip,1002,nL+nTip+nAddL+10,1002)	//Linha Vertical Meio	
oPrint:line(nL+nTip,1378,nL+nTip+nAddL+10,1378)	//Linha Vertical Meio
oPrint:line(nL+nTip,1768,nL+nTip+nAddL+10,1768)	//Linha Vertical Meio
oPrint:line(nL+nTip,135 ,nL+nTip,nColMax) 	//Linha Horizontal
          

oPrint:say (nL+nTip+nAddL+nPT+10,155,STR0029	, oFont08) //"28 Pens„o Alim. (%) (TRCT)"
oPrint:say (nL+nTip+nAddL+nPD+10,180,Transform(nPerPensa,"@E 999.99"), oFont10) 
oPrint:say (nL+nTip+nAddL+nPT+10,572+15,STR0030	, oFont08) //"29 Pens„o Alim. (%) (FGTS)"
oPrint:say (nL+nTip+nAddL+nPD+10,572+30,Transform(nPerFGTS,"@E 999.99"), oFont10) 
oPrint:say (nL+nTip+nAddL+nPT+10,1002+15,STR0031	, oFont08)//"30 Categoria do Trabalhador" 

/*Categorias funcionarios considerados no TRCT atravÈs da portaria 1057/2012 	
01 - Empregado
03 - Trabalhador n„o vinculado ao RGPS, mas com direito ao FGTS
04 - Empregado - contrato de trab. por prazo determ. (Lei n∫ 9.601/98)
06 - Empregado DomÈstico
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

IF MV_PAR25 == 1
	cOrgao	:=	fGetOrgao(SRA->RA_SINDICA,xFilial("RCE"))
ElseIf MV_PAR25 == 2
	cOrgao	:=	fGetOrgao(MV_PAR26,xFilial("RCE"))
Else                                            
	cOrgao	:=	""
EndIf

oPrint:say (nL+nTip+(nAddL*2)+nPT+30,155	,STR0033	, oFont08) //"31 Codigo Sindical"
oPrint:say (nL+nTip+(nAddL*2)+nPT+30,576+15 ,STR0140	, oFont08) //"32 CNPJ e Nome da Entidade Sindical Laboral"
If MV_PAR25 <> 3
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
oPrint:Box(nL, 135,nL+(nSubT*3), nColMax ) 	//-- Box p/ Tit. "DISCRIMINA«√O DAS VERBAS RESCIS”RIAS"
oPrint:say (nL+05,805,STR0035, oFont09n) 	//-- "DISCRIMINA«√O DAS VERBAS RESCIS”RIAS"

Return

/*
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±⁄ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒø±±
±±≥FunáÖo    ≥fDesconto ≥ Autor ≥ Gustavo M		        ≥ Data ≥ 20/06/13 ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥DescriáÖo ≥ Quebra de linha para os descontos.						  ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥Uso       ≥ IMPRESH                                                    ≥±±
±±¿ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ*/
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
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±⁄ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒø±±
±±≥FunáÖo    ≥fAjustaLin≥ Autor ≥ Claudinei Soares      ≥ Data ≥ 27/11/13 ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥DescriáÖo ≥Ajusta a impressao,caso existam linhas em branco disponiveis≥±±
±±≥          ≥no quadro de Verbas Rescisorias ou Deducoes, utilizando uma ≥±±
±±≥          ≥unica pagina, se possivel. Verbas(3 linhas) Deduc(2 linhas).≥±±
±±≥          ≥nRubric = numero de rubricas da secao verbas                ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥Uso       ≥ IMPRESH                                                    ≥±±
±±¿ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ*/
Static Function fAjustaLin(nRubric)
                    
Local nRubDeduc := 8
Local nY		:= 0
Local nUsaLinha	:= 0
Local nLDisponi := 0

//Conta as rubricas de Deducoes

GPER140Sum(2,3,"172/170/128/058/056") 	//"100 Pens„o AlimentÌcia"
GPER140Sum(2,2,"A01") 					//"101 Adiantamento Salarial"
GPER140Sum(2,2,"A02") 					//"102 Adiantamento de 13∫ Sal·rio"
GPER140Sum(2,1,"113/972") 					//"103 Aviso-PrÈvio Indenizado"
GPER140Sum(2,1,"064/065")	 			//"112.1 PrevidÍncia Social"
GPER140Sum(2,1,"070") 					//"112.2 PrevidÍncia Social 13∫ Salario"
GPER140Sum(2,1,"066/067") 				//"114.1 IRRF"
GPER140Sum(2,1,"071")	 				//"114.2 IRRF sobre 13∫ Sal·rio"	

if Val(Alltrim(GPER140Sum(2,2,"A09") )) <> 0					//"104 Multa Art. 480/CLT"
	nRubDeduc ++
Endif
if Val(Alltrim(GPER140Sum(2,2,"A08"))) <> 0					//"105 EmprÈstimo em ConsignaÁ„o"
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
if Val(Alltrim(GPER140Sum(2,2,"A07"))) <> 0					//"109 Reembolso Vale-AlimentaÁ„o" 	                                                          
	nRubDeduc ++
Endif
if Val(Alltrim(GPER140Sum(2,2,"A11"))) <> 0					//"110 ContibuiÁ„o para o FAPI" 
	nRubDeduc ++
Endif
if Val(Alltrim(GPER140Sum(2,2,"A13"))) <> 0					//"111 ContribuiÁ„o Sindical Laboral"	   		 
	nRubDeduc ++
Endif
if Val(Alltrim(GPER140Sum(2,2,"A10"))) <> 0					//"113 ContribuiÁ„o PrevidÍncia " 		
	nRubDeduc ++
Endif
if Val(Alltrim(GPER140Sum(2,1,"152"))) <> 0					//"114.3 IRRF sobre ParticipaÁ„o nos "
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
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±⁄ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒø±±
±±≥FunáÖo    ≥fSindic≥ Autor ≥ Renan Borges    	        ≥ Data ≥ 21/08/14 ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥DescriáÖo ≥ Preenchimento do cÛdigo de sindicato.					  ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥Uso       ≥ IMPRESH                                                    ≥±±
±±¿ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ*/
Static Function fSindic(cCodSind,cNomeSind)
Local lTrabRural
Local aAreaRCE
Local cCodSind := SRA->RA_SINDICA

If MV_PAR25 == 2
	cCodSind := MV_PAR26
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
		cNomeSind := '37.115.367/0035-00 - MinistÈrio do Trabalho e Emprego - MTE'
	EndIf
	
Return   

/*
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±⁄ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒø±±
±±≥FunáÖo    ≥fSepCausa≥ Autor ≥ Renan Borges           ≥ Data ≥ 17/11/14 ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥DescriáÖo ≥ Quebra do conteudo da Causa de Afastamento                 ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥Uso       ≥ IMPRESH                                                    ≥±±
±±¿ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ*/
Static Function fSepCausa(cCausa, nCausaPos)
Local nCont	// Verificar a partir deste caracter pois ele j· pode ser um ESPA«O
Local lRet		:= .F.	// Ir· definir se separa ou n„o.

If Len(AllTrim(cCausa)) > 77 // Tamanho m·ximo de caracteres que n„o ultrapassam a margem 
	For nCont := 78 To 0 Step -1
		If Asc(Substr(Alltrim(cCausa),nCont,1)) == 32
			lRet	:= .T.
			Exit
		EndIf
	Next
EndIf

nCausaPos	:= nCont

Return lRet