#include 'protheus.ch'
#include 'parmtype.ch'
#Include "Fwmvcdef.CH"

user function MNTA084()
	/*/{Protheus.doc} MNTA084
	
	@author wanderson.torrezan
	@since 09/08/2019
	@version P12
	@description ponto de entrada para gerar workflow no cadastro e na alteração de veículos da manutenção de ativos
	@return nil
	/*/
	
	Local 	aParam   	:= PARAMIXB // Parâmetros passados pelo ponto de entrada.
    Local 	xRet     	:= .T.// Retorno da função.
    Local 	oObj     	:= "" // Objeto que receberá o modelo.
    Local 	cIdPonto 	:= "" // Identificador da chamada do ponto de entrada.
    Local 	cIdModel 	:= "" // Identificador do modelo utilizado.
    Local 	cCodBem  	:= ""
    Local 	cFilialVeic := ""
    Local 	cNome		:= ""
	Local 	cEmailPara	:= ""
	Local 	cFrom 		:= ""
	Local 	cUsuST9		:= ""
 	Local 	cAliasST9	:= ""   
 	Private	lEnviaEmail	:= .F.	
	Private cHtmlEmail	:= ""
 	
    If (aParam <> NIL) .and. (aParam[2] == 'MODELPOS') // Identifica que foram enviado os parâmetros.
        oObj     := aParam[1] // Modelo ativado.
        cIdPonto := aParam[2] // Determina o ponto de chamada.
        cIdModel := aParam[3] // Identificador do modelo.
 
        If cIdPonto == 'MODELPOS' //Novo modelo para chamada do ponto de entrada MNTA0841
            oModel 		:= oObj:GetModel('MNTA084_ST9') // Posiciona no Model
            cCodBem		:= oModel:GetValue('T9_CODBEM')
            cFilialVeic := xFilial("ST9")//oModel:GetValue('T9_FILIAL')
            cNome		:= oModel:GetValue('T9_NOME')
            cEmailPara	:= SuperGetMV("ZZ_WFCADMA",,'wanderson.torrezan@ambipar.com')
            cFrom 		:= fGetInfoU(RetCodUsr(),14)
            cUsuST9		:= AllTrim(UsrRetName(RetCodUsr()))

        	//*******************************************************************************************************************
        	// inserido para atender chamado 20190529365039 -> chassi, placa e renavam obrigatórios quando família for VC ou CC *
        	// Wanderson Torrezan - 19/08/2019                                                                                  *
        	//*******************************************************************************************************************
        		if AllTrim(oModel:GetValue('T9_CODFAMI')) $ "|VC|CC|"
        			if AllTrim(oModel:GetValue('T9_CHASSI')) == ""
						MsgAlert('Chassi obrigatório para esta família','MNTA084_PE - Checagem de regra de campo' )
						return(.f.)
        			Elseif AllTrim(oModel:GetValue('T9_PLACA')) == ""
						MsgAlert('Placa obrigatória para esta família','MNTA084_PE - Checagem de regra de campo' )
						return(.f.)
        			Elseif AllTrim(oModel:GetValue('T9_RENAVAM')) == ""
						MsgAlert('Renavam obrigatório para esta família','MNTA084_PE - Checagem de regra de campo' )
						return(.f.)
        			endif
        		Endif
        	//*******************************************************************************************************************


            If oModel:GetOperation() == MODEL_OPERATION_INSERT // Valida apenas se for inclusão
				cHtmlEmail := '<html>'
				cHtmlEmail += '<head>'
				cHtmlEmail += '<meta http-equiv="Content-Language" content="en-us">'
				cHtmlEmail += '<meta http-equiv="Content-Type"'
				cHtmlEmail += 'content="text/html; charset=iso-8859-1">'
				cHtmlEmail += '<meta name="ProgId" content="FrontPage.Editor.Document">'
				cHtmlEmail += '<meta name="GENERATOR" content="Microsoft FrontPage 12.0">'
				cHtmlEmail += '<title>Status Aprovação de Pedido</title>'
				cHtmlEmail	+=	'<style type="text/css">' 																																		 
				cHtmlEmail +=  '.auto-style1 {'
				cHtmlEmail +=  '	font-family: Arial;'
				cHtmlEmail +=  '	font-size: xx-small;'
				cHtmlEmail +=  '}'
				cHtmlEmail	+=	'.TarjaTopoCor {' 																															 
				cHtmlEmail	+=	'	text-decoration: none;height: 6px; background-color: #6699CC' 																 
				cHtmlEmail	+=	'}' 																																				 
				cHtmlEmail	+=	'.texto-layer {' 																																 
				cHtmlEmail	+=	'	font-family: Verdana, Arial, Helvetica, sans-serif; font-size: 9px; color: #000000; text-decoration: none' 	 
				cHtmlEmail	+=	'}' 																																				 
				cHtmlEmail	+=	'.titulo {' 																																	 
				cHtmlEmail	+=	'	font-family: Arial, Helvetica, sans-serif; font-size: 16px; color: #FFFFFF; text-decoration: none; font-weight: bold;' 						 
				cHtmlEmail	+=	'}' 																																				 
				cHtmlEmail	+=	'.texto {' 																																		 
				cHtmlEmail	+=	'	font-family: Arial, Helvetica, sans-serif; font-size: 12px; color: #333333; text-decoration: none; font-weight: normal;' 					 
				cHtmlEmail	+=	'}' 																																				 
				cHtmlEmail	+=	'</style>' 	
				cHtmlEmail += '</head>'
				cHtmlEmail += '<!--<body '
				cHtmlEmail += 'bgcolor="#FFFFFF" bgproperties="fixed"> -->'
				cHtmlEmail += '<font color="#000000" size="3" face="Arial">Atenção, foi cadastrado novo veículo na manutenção de ativos (frotas).</font><br><br>'
				cHtmlEmail += '<font color="#000000" size="3" face="Arial">Filial  : ' + AllTrim(cFilialVeic) + '</font><br><br>'
				cHtmlEmail += '<font color="#000000" size="3" face="Arial">Cód.Bem : ' + AllTrim(cCodBem) + ' - ' + AllTrim(cNome) + '</font><br><br>'
				cHtmlEmail += '<font color="#000000" size="3" face="Arial">Cad.por : ' + cUsuST9 + '</font><br><br>'
				cHtmlEmail	+=	'</body>' 																																		 
				cHtmlEmail	+=	'</html>'
				
				U_AmbEmail(cFrom,cEmailPara,"",'',cHtmlEmail,"*** Novo Veículo Cadatrado em Manut. Ativos - Protheus ***  [MNTA084]",Nil)
            else 
	            if oModel:GetOperation() == MODEL_OPERATION_UPDATE // Valida apenas se for Alteração
	            	oModel 		:= oObj:GetModel('MNTA084_ST9') // Posiciona no Model
		            cCodBem		:= oModel:GetValue('T9_CODBEM')
		            cFilialVeic := xFilial("ST9")
	            	cAliasST9 	:= GetNextAlias()
		            cEmailPara	:= SuperGetMV("ZZ_WFALTMA",,'wanderson.torrezan@ambipar.com')
		            cFrom 		:= fGetInfoU(RetCodUsr(),14)
		            cUsuST9		:= AllTrim(UsrRetName(RetCodUsr()))
		            cCorFont := "#000000" 
		            
					BeginSQL Alias cAliasST9
						SELECT  
							T9_FERRAME, T9_TIPMOD, T9_FABRICA, T9_CODFAMI, T9_PADRAO, T9_NOME, T9_MODELO, T9_SERIE, 
							T9_CHAPA, T9_CATBEM, T9_PLACA, T9_TIPVEI, T9_CHASSI, T9_CORVEI, T9_CIDEMPL, T9_UFEMPLA, 
							T9_RENAVAM, T9_NRMOTOR, T9_CEREVEI, T9_STATUS, T9_CALENDA, T9_CODESTO, T9_SITMAN, T9_LOCAL, 
							T9_MOVIBEM, T9_FORNECE, T9_DTCOMPR, T9_DTGARAN, T9_VALCPA, T9_DTINSTA, T9_NFCOMPR, T9_VALVENA, 
							T9_DTVENDA, T9_CUSTOHO, T9_ITEMCTA, T9_ACOPLA, T9_VALODES, T9_ANOMOD, T9_ANOFAB, T9_DTDESMO, 
							T9_PARTEDI, T9_VALPROR, T9_LUBRIFI, T9_ALUGUEL, T9_PERMANU, T9_SEGLICE, T9_VALPRES, T9_VALFAT, 
							T9_FIPE, T9_XLOCALI, T9_PRIORID, T9_INDPOND, T9_CLIENTE, T9_DESCRIC, T9_XPLACA, T9_VALANO, 
							T9_CRLVEX, T9_MSBLQL, T9_ZFILAQU, T9_ZOBS, T9_INSTALA, T9_BARCODE
						FROM 
							%TABLE:ST9% ST9
						WHERE 
							ST9.%NOTDEL% AND
							ST9.T9_FILIAL = %Exp:cFilialVeic% AND
							ST9.T9_CODBEM = %Exp:cCodBem% 
					EndSQL
					
					cHtmlEmail := '<html>'
					cHtmlEmail += '<head>'
					cHtmlEmail += '<meta http-equiv="Content-Language" content="en-us">'
					cHtmlEmail += '<meta http-equiv="Content-Type"'
					cHtmlEmail += 'content="text/html; charset=iso-8859-1">'
					cHtmlEmail += '<meta name="ProgId" content="FrontPage.Editor.Document">'
					cHtmlEmail += '<meta name="GENERATOR" content="Microsoft FrontPage 12.0">'
					cHtmlEmail += '<title>WorkFlow Cadastro de Veículos</title>'
					cHtmlEmail	+=	'<style type="text/css">' 																																		 
					cHtmlEmail +=  '.auto-style1 {'
					cHtmlEmail +=  '	font-family: Arial;'
					cHtmlEmail +=  '	font-size: xx-small;'
					cHtmlEmail +=  '}'
					cHtmlEmail	+=	'.TarjaTopoCor {' 																															 
					cHtmlEmail	+=	'	text-decoration: none;height: 6px; background-color: #6699CC' 																 
					cHtmlEmail	+=	'}' 																																				 
					cHtmlEmail	+=	'.texto-layer {' 																																 
					cHtmlEmail	+=	'	font-family: Verdana, Arial, Helvetica, sans-serif; font-size: 9px; color: #000000; text-decoration: none' 	 
					cHtmlEmail	+=	'}' 																																				 
					cHtmlEmail	+=	'.titulo {' 																																	 
					cHtmlEmail	+=	'	font-family: Arial, Helvetica, sans-serif; font-size: 16px; color: #FFFFFF; text-decoration: none; font-weight: bold;' 						 
					cHtmlEmail	+=	'}' 																																				 
					cHtmlEmail	+=	'.texto {' 																																		 
					cHtmlEmail	+=	'	font-family: Arial, Helvetica, sans-serif; font-size: 12px; color: #333333; text-decoration: none; font-weight: normal;' 					 
					cHtmlEmail	+=	'}' 																																				 
					cHtmlEmail	+=	'</style>' 	
					cHtmlEmail += '</head>'
					cHtmlEmail += '<!--<body '
					cHtmlEmail += 'bgcolor="#FFFFFF" bgproperties="fixed"> -->'
					cHtmlEmail += '<font color="#000000" size="3" face="Arial">Atenção, alteração no cadastro de veículos na manutenção de ativos (frotas).</font><br><br>'
					cHtmlEmail += '<font color="#000000" size="3" face="Arial">Filial  : ' + AllTrim(cFilialVeic) + '</font><br><br>'
					cHtmlEmail += '<font color="#000000" size="3" face="Arial">Cód.Bem : ' + AllTrim(cCodBem) + '</font><br><br>'
					cHtmlEmail += '<font color="#000000" size="3" face="Arial">Alterado por : ' + cUsuST9 + '</font><br><br>'
					cHtmlEmail	+=	'<table width="100%" border="1" align="center" bordercolor="#E5E5E5">'
					cHtmlEmail	+=	'  <tr bgcolor="#4F81BD">'
					cHtmlEmail	+=	'    <td class="titulo"><font size="3">Campo</font></td>'
					cHtmlEmail	+=	'    <td class="titulo"><font size="3">Antes</font></td>'
					cHtmlEmail	+=	'    <td class="titulo"><font size="3">Depois</font></td>'
					cHtmlEmail	+=	'    <td class="titulo"><font size="3">Ajuda do Campo</font></td>'
					cHtmlEmail	+=	'  </tr>'
					
					(cAliasST9)->(DbGoTop())
					if (cAliasST9)->(!Eof())
						if AllTrim((cAliasST9)->T9_FERRAME) != AllTrim(oModel:GetValue('T9_FERRAME'))
							fMontaHtml("Tipo (PCP)",AllTrim((cAliasST9)->T9_FERRAME),AllTrim(oModel:GetValue('T9_FERRAME')),"Indica se o Bem é uma ferramenta ou recurso do PCP.")
						endif
						if AllTrim((cAliasST9)->T9_TIPMOD) != AllTrim(oModel:GetValue('T9_TIPMOD'))
							fMontaHtml("Tipo Modelo",AllTrim((cAliasST9)->T9_TIPMOD),AllTrim(oModel:GetValue('T9_TIPMOD')),"Código do tipo de modelo do bem.")
						endif
						if AllTrim((cAliasST9)->T9_FABRICA) != AllTrim(oModel:GetValue('T9_FABRICA'))
							fMontaHtml("Fabricante",AllTrim((cAliasST9)->T9_FABRICA),AllTrim(oModel:GetValue('T9_FABRICA')),"Código de identificação do fabricante do bem. Não se trata do fornecedor. O sistema poderá fornecer informações com base neste código.")		
						endif
						if AllTrim((cAliasST9)->T9_CODFAMI) != AllTrim(oModel:GetValue('T9_CODFAMI'))
							fMontaHtml("Família",AllTrim((cAliasST9)->T9_CODFAMI),AllTrim(oModel:GetValue('T9_CODFAMI')),"Código da família de bens a que pertence este bem. Os bens deverão ser agrupados por família.")
						endif
						if AllTrim((cAliasST9)->T9_PADRAO) != AllTrim(oModel:GetValue('T9_PADRAO'))
							fMontaHtml("Padrão Fam.",AllTrim((cAliasST9)->T9_PADRAO),AllTrim(oModel:GetValue('T9_PADRAO')),"Indica se o bem irá assumir os padrões estabelecidos para a família de bens. Somente utilizável quando a família do bem tiver padrões.")
						endif
						if AllTrim((cAliasST9)->T9_NOME) != AllTrim(oModel:GetValue('T9_NOME'))
							fMontaHtml("Nome do Bem",AllTrim((cAliasST9)->T9_NOME),AllTrim(oModel:GetValue('T9_NOME')),"Nome do bem. Trata-se da identificação do bem na forma de texto.")	
						endif
						if AllTrim((cAliasST9)->T9_MODELO) != AllTrim(oModel:GetValue('T9_MODELO'))
							fMontaHtml("Modelo",AllTrim((cAliasST9)->T9_MODELO),AllTrim(oModel:GetValue('T9_MODELO')),"Informação do modelo do Bem.")
						endif
						if AllTrim((cAliasST9)->T9_SERIE) != AllTrim(oModel:GetValue('T9_SERIE'))
							fMontaHtml("Série",AllTrim((cAliasST9)->T9_SERIE),AllTrim(oModel:GetValue('T9_SERIE')),"Número de série do Bem.")
 						endif
						if AllTrim((cAliasST9)->T9_CHAPA) != AllTrim(oModel:GetValue('T9_CHAPA'))
							fMontaHtml("Chapa Imob.",AllTrim((cAliasST9)->T9_CHAPA),AllTrim(oModel:GetValue('T9_CHAPA')),"Número de chapa do bem no ativo imobilizado. Quando integrado com o módulo de ativo, este campo poderá ser alimentado.")
						endif
						if AllTrim((cAliasST9)->T9_CATBEM) != AllTrim(oModel:GetValue('T9_CATBEM'))
							fMontaHtml("Categoria",AllTrim((cAliasST9)->T9_CATBEM),AllTrim(oModel:GetValue('T9_CATBEM')),"Indica a qual categoria o bem esta relacionado. 1=Bem;2=Bem Integrado ao TMS;3=Bem Integrado a Pneus;4=Bem nao integrado ao TMS")
						endif
						if AllTrim((cAliasST9)->T9_PLACA) != AllTrim(oModel:GetValue('T9_PLACA'))
							fMontaHtml("Placa",AllTrim((cAliasST9)->T9_PLACA),AllTrim(oModel:GetValue('T9_PLACA')),"Placa do bem para veículos.")
						endif
						if AllTrim((cAliasST9)->T9_TIPVEI) != AllTrim(oModel:GetValue('T9_TIPVEI'))
							fMontaHtml("Tipo Veiculo",AllTrim((cAliasST9)->T9_TIPVEI),AllTrim(oModel:GetValue('T9_TIPVEI')),"Identifica o tipo de veículo. Ex.:Carga;Passageiro;Carreta,Etc.")
						endif
						if AllTrim((cAliasST9)->T9_CHASSI) != AllTrim(oModel:GetValue('T9_CHASSI'))
							fMontaHtml("Chassi",AllTrim((cAliasST9)->T9_CHASSI),AllTrim(oModel:GetValue('T9_CHASSI')),"Identificação do chassi do veículo.")
						endif
						if AllTrim((cAliasST9)->T9_CORVEI) != AllTrim(oModel:GetValue('T9_CORVEI'))
							fMontaHtml("Cor",AllTrim((cAliasST9)->T9_CORVEI),AllTrim(oModel:GetValue('T9_CORVEI')),"Código da cor do veículo.")
						endif
						if AllTrim((cAliasST9)->T9_CIDEMPL) != AllTrim(oModel:GetValue('T9_CIDEMPL'))
							fMontaHtml("Cid. Emplac.",AllTrim((cAliasST9)->T9_CIDEMPL),AllTrim(oModel:GetValue('T9_CIDEMPL')),"Cidade do emplacamento do veículo.")
						endif
						if AllTrim((cAliasST9)->T9_UFEMPLA) != AllTrim(oModel:GetValue('T9_UFEMPLA'))
							fMontaHtml("UF Emplac.",AllTrim((cAliasST9)->T9_UFEMPLA),AllTrim(oModel:GetValue('T9_UFEMPLA')),"Estado do emplacamento do veículo.")
						endif
						if AllTrim((cAliasST9)->T9_RENAVAM) != AllTrim(oModel:GetValue('T9_RENAVAM'))
							fMontaHtml("Renavam",AllTrim((cAliasST9)->T9_RENAVAM),AllTrim(oModel:GetValue('T9_RENAVAM')),"Número do renavam do veículo.")
						endif
						if AllTrim((cAliasST9)->T9_NRMOTOR) != AllTrim(oModel:GetValue('T9_NRMOTOR'))
							fMontaHtml("Nro do Motor",AllTrim((cAliasST9)->T9_NRMOTOR),AllTrim(oModel:GetValue('T9_NRMOTOR')),"Número do motor do veículo.")
						endif
						if AllTrim((cAliasST9)->T9_CEREVEI) != AllTrim(oModel:GetValue('T9_CEREVEI'))
							fMontaHtml("CRV?",AllTrim((cAliasST9)->T9_CEREVEI),AllTrim(oModel:GetValue('T9_CEREVEI')),"Indica se existe o Certifica de registo do veículo.1=Sim;2=Nao.")
						endif
						if AllTrim((cAliasST9)->T9_STATUS) != AllTrim(oModel:GetValue('T9_STATUS'))
							fMontaHtml("Status Bem",AllTrim((cAliasST9)->T9_STATUS),AllTrim(oModel:GetValue('T9_STATUS')),"Código do status do bem. Ex: Aplicado, Estoque, Etc.")
						endif
						if AllTrim((cAliasST9)->T9_CALENDA) != AllTrim(oModel:GetValue('T9_CALENDA'))
							fMontaHtml("Turno",AllTrim((cAliasST9)->T9_CALENDA),AllTrim(oModel:GetValue('T9_CALENDA')),"Código de identificação do calendário que informa o turno de trabalho do bem.")
						endif
						if AllTrim((cAliasST9)->T9_CODESTO) != AllTrim(oModel:GetValue('T9_CODESTO'))
							fMontaHtml("Estoque",AllTrim((cAliasST9)->T9_CODESTO),AllTrim(oModel:GetValue('T9_CODESTO')),"Código de identificação do bem no controle de estoque. Este campo poderá ser deixado em branco.")
						endif
						if AllTrim((cAliasST9)->T9_SITMAN) != AllTrim(oModel:GetValue('T9_SITMAN'))
							fMontaHtml("Sit. Manut.",AllTrim((cAliasST9)->T9_SITMAN),AllTrim(oModel:GetValue('T9_SITMAN')),"Situação do bem para a manutenção, podendo ser: A=ativo ou I=inativo.")
						endif
						if AllTrim((cAliasST9)->T9_LOCAL) != AllTrim(oModel:GetValue('T9_LOCAL'))
							fMontaHtml("Local Físico",AllTrim((cAliasST9)->T9_LOCAL),AllTrim(oModel:GetValue('T9_LOCAL')),"Código que identifica a localização física do bem na empresa. Este campo não está relacionado a nenhum outro cadastro, sendo de preenchido livre pelo usuário ou por integração com ativo imobilizado.")
						endif
						if AllTrim((cAliasST9)->T9_MOVIBEM) != AllTrim(oModel:GetValue('T9_MOVIBEM'))
							fMontaHtml("Movim. Bem",AllTrim((cAliasST9)->T9_MOVIBEM),AllTrim(oModel:GetValue('T9_MOVIBEM')),"Indica se o Bem pode ser movimentado para outro centro de custo através do programa de Rodizio de Equipamento. Assinalado com 'N' não será permitido movimentar o bem para outro Centro de Custo.")
						endif
						if AllTrim((cAliasST9)->T9_FORNECE) != AllTrim(oModel:GetValue('T9_FORNECE'))
							fMontaHtml("Fornecedor",AllTrim((cAliasST9)->T9_FORNECE),AllTrim(oModel:GetValue('T9_FORNECE')),"Código do fornecedor de quem foi comprado o bem.")
						endif
						if DtoC(StoD((cAliasST9)->T9_DTCOMPR)) != dtoc(oModel:GetValue('T9_DTCOMPR'))
							fMontaHtml("Data Compra",DtoC(StoD((cAliasST9)->T9_DTCOMPR)),dtoc(oModel:GetValue('T9_DTCOMPR')),"Data em que foi efetuada a compra do Bem.")
						endif
						if DtoC(StoD((cAliasST9)->T9_DTGARAN)) != dtoc(oModel:GetValue('T9_DTGARAN'))
							fMontaHtml("Data Garant.",DtoC(StoD((cAliasST9)->T9_DTGARAN)),dtoc(oModel:GetValue('T9_DTGARAN')),"Data limite da garantia do Bem.")
						endif
						if (cAliasST9)->T9_VALCPA != oModel:GetValue('T9_VALCPA')
							fMontaHtml("Valor Compra",Transform((cAliasST9)->T9_VALCPA,PesqPict("ST9",'T9_VALCPA')),Transform(oModel:GetValue('T9_VALCPA'),PesqPict("ST9",'T9_VALCPA')),"Valor de aquisição do Bem.")
						endif
						if DtoC(StoD((cAliasST9)->T9_DTINSTA)) != dtoc(oModel:GetValue('T9_DTINSTA'))
							fMontaHtml("Instalação",DtoC(StoD((cAliasST9)->T9_DTINSTA)),dtoc(oModel:GetValue('T9_DTINSTA')),"Data em que o Bem foi instalado na empresa. Esta data poderá ser diferente da data de aquisição.")
						endif
						if AllTrim((cAliasST9)->T9_NFCOMPR) != AllTrim(oModel:GetValue('T9_NFCOMPR'))
							fMontaHtml("NF de Compra",AllTrim((cAliasST9)->T9_NFCOMPR),AllTrim(oModel:GetValue('T9_NFCOMPR')),"Número da nota fiscal de compra do bem.")
						endif
						if (cAliasST9)->T9_VALVENA != oModel:GetValue('T9_VALVENA')
							fMontaHtml("Valor Venal",Transform((cAliasST9)->T9_VALVENA,PesqPict("ST9",'T9_VALVENA')),Transform(oModel:GetValue('T9_VALVENA'),PesqPict("ST9",'T9_VALVENA')),"Indica qual o valor venal do bem.")
						endif
						if DtoC(StoD((cAliasST9)->T9_DTVENDA)) != dtoc(oModel:GetValue('T9_DTVENDA'))
							fMontaHtml("Data Venda",DtoC(StoD((cAliasST9)->T9_DTVENDA)),dtoc(oModel:GetValue('T9_DTVENDA')),"Data da venda do bem.")
						endif
						if (cAliasST9)->T9_CUSTOHO != oModel:GetValue('T9_CUSTOHO')
							fMontaHtml("Custo Hora",Transform((cAliasST9)->T9_CUSTOHO,PesqPict("ST9",'T9_CUSTOHO')),Transform(oModel:GetValue('T9_CUSTOHO'),PesqPict("ST9",'T9_CUSTOHO')),"Valor do custo do bem. Servirá para valorizar o tempo de máquina parada quando a execução da manutenção.")
						endif
						if AllTrim((cAliasST9)->T9_ITEMCTA) != AllTrim(oModel:GetValue('T9_ITEMCTA'))
							fMontaHtml("Item Conta",AllTrim((cAliasST9)->T9_ITEMCTA),AllTrim(oModel:GetValue('T9_ITEMCTA')),"Indica qual será o Item Contábil que será utilizado para valorizar os custos com o Bem.")
						endif
						if AllTrim((cAliasST9)->T9_ACOPLA) != AllTrim(oModel:GetValue('T9_ACOPLA'))
							fMontaHtml("Acoplamento",AllTrim((cAliasST9)->T9_ACOPLA),AllTrim(oModel:GetValue('T9_ACOPLA')),"Indica se o bem pode ou não utilizar acoplamento de bens por meio do click da direita no cadastro de bens.")
						endif
						if (cAliasST9)->T9_VALODES != oModel:GetValue('T9_VALODES')
							fMontaHtml("Valor Vida",Transform((cAliasST9)->T9_VALODES,PesqPict("ST9",'T9_VALODES')),Transform(oModel:GetValue('T9_VALODES'),PesqPict("ST9",'T9_VALODES')),"Valor de controle de vida útil. Indica o limite que estabelece a vida útil do bem. Para bens implicados em Projeções e Cálculos de Locação é necessário que seja definido em horas. Ex: 12.000 Horas")
						endif
						if AllTrim((cAliasST9)->T9_ANOMOD) != AllTrim(oModel:GetValue('T9_ANOMOD'))
							fMontaHtml("Ano Modelo",AllTrim((cAliasST9)->T9_ANOMOD),AllTrim(oModel:GetValue('T9_ANOMOD')),"Indica o ano do modelo do Bem.")
						endif
						if AllTrim((cAliasST9)->T9_ANOFAB) != AllTrim(oModel:GetValue('T9_ANOFAB'))
							fMontaHtml("Ano Fabric.",AllTrim((cAliasST9)->T9_ANOFAB),AllTrim(oModel:GetValue('T9_ANOFAB')),"Indica o ano de fabricação do bem.")
						endif
						if DtoC(StoD((cAliasST9)->T9_DTDESMO)) != dtoc(oModel:GetValue('T9_DTDESMO'))
							fMontaHtml("Dt. Desmob.",DtoC(StoD((cAliasST9)->T9_DTDESMO)),dtoc(oModel:GetValue('T9_DTDESMO')),"Data Prevista de Desmobilazação do Bem.")
						endif
						if AllTrim((cAliasST9)->T9_PARTEDI) != AllTrim(oModel:GetValue('T9_PARTEDI'))
							fMontaHtml("Parte Diaria",AllTrim((cAliasST9)->T9_PARTEDI),AllTrim(oModel:GetValue('T9_PARTEDI')),"Indica se o bem tem controle de Parte Diária.")
						endif
						if (cAliasST9)->T9_VALPROR != oModel:GetValue('T9_VALPROR')
							fMontaHtml("Val. Compra.",Transform((cAliasST9)->T9_VALPROR,PesqPict("ST9",'T9_VALPROR')),Transform(oModel:GetValue('T9_VALPROR'),PesqPict("ST9",'T9_VALPROR')),"Valor de compra. Valor utilizado para o cálculo de aluguel.")
						endif
						if AllTrim((cAliasST9)->T9_LUBRIFI) != AllTrim(oModel:GetValue('T9_LUBRIFI'))
							fMontaHtml("Prod. Abast.",AllTrim((cAliasST9)->T9_LUBRIFI),AllTrim(oModel:GetValue('T9_LUBRIFI')),"Habilita a aplicação de produtos ao bem durante abastecimento nas rotinas Controle de Abastecimento (MNTA681) e Abastecimento em Lote (MNTA656).")
						endif
						if AllTrim((cAliasST9)->T9_ALUGUEL) != AllTrim(oModel:GetValue('T9_ALUGUEL'))
							fMontaHtml("Aluguel ?",AllTrim((cAliasST9)->T9_ALUGUEL),AllTrim(oModel:GetValue('T9_ALUGUEL')),"Bem participará ou não da projeção e cálculo de custos do Bem.")
						endif
						if (cAliasST9)->T9_PERMANU != oModel:GetValue('T9_PERMANU')
							fMontaHtml("% Manutenção",Transform((cAliasST9)->T9_PERMANU,PesqPict("ST9",'T9_PERMANU')),Transform(oModel:GetValue('T9_PERMANU'),PesqPict("ST9",'T9_PERMANU')),"Percentual para manutenção, para a projeção e cálculo de custos do Bem.")
						endif
						if (cAliasST9)->T9_SEGLICE != oModel:GetValue('T9_SEGLICE')
							fMontaHtml("% Seg. Lic.",Transform((cAliasST9)->T9_SEGLICE,PesqPict("ST9",'T9_SEGLICE')),Transform(oModel:GetValue('T9_SEGLICE'),PesqPict("ST9",'T9_SEGLICE')),"Seguro licenciamento. Percentual a ser aplicado no valor da aquisição, para a projeção e cálculo de custos do Bem.")
						endif
						if (cAliasST9)->T9_VALPRES != oModel:GetValue('T9_VALPRES')
							fMontaHtml("Val.Presente",Transform((cAliasST9)->T9_VALPRES,PesqPict("ST9",'T9_VALPRES')),Transform(oModel:GetValue('T9_VALPRES'),PesqPict("ST9",'T9_VALPRES')),"Valor presente.")
						endif
						if (cAliasST9)->T9_VALFAT != oModel:GetValue('T9_VALFAT')
							fMontaHtml("Val.Faturado",Transform((cAliasST9)->T9_VALFAT,PesqPict("ST9",'T9_VALFAT')),Transform(oModel:GetValue('T9_VALFAT'),PesqPict("ST9",'T9_VALFAT')),"Valor utilizado para o cáclculo de aluguel.")
						endif
						if AllTrim((cAliasST9)->T9_FIPE) != AllTrim(oModel:GetValue('T9_FIPE'))
							fMontaHtml("Codgio FIPE",AllTrim((cAliasST9)->T9_FIPE),AllTrim(oModel:GetValue('T9_FIPE')),"Codigo da tabela FIPE do bem")
						endif
						if AllTrim((cAliasST9)->T9_XLOCALI) != AllTrim(oModel:GetValue('T9_XLOCALI'))
							fMontaHtml("Localização",AllTrim((cAliasST9)->T9_XLOCALI),AllTrim(oModel:GetValue('T9_XLOCALI')),"Campo Personalizado para inserção da localização do bem.")
						endif
						if AllTrim((cAliasST9)->T9_PRIORID) != AllTrim(oModel:GetValue('T9_PRIORID'))
							fMontaHtml("Prioridade",AllTrim((cAliasST9)->T9_PRIORID),AllTrim(oModel:GetValue('T9_PRIORID')),"Valor que indica a prioridade do Bem na produção. Quanto maior o valor deste campo, maior a prioridade do bem na produção.")
						endif
						if AllTrim((cAliasST9)->T9_INDPOND) != AllTrim(oModel:GetValue('T9_INDPOND'))
							fMontaHtml("Muda Pondera",AllTrim((cAliasST9)->T9_INDPOND),AllTrim(oModel:GetValue('T9_INDPOND')),"Indicador de necessidade de mudança dos fatores de ponderação de utilização do bem. S=Altera, N=não altera. Se for optado por S, será apresentada a tela para informar as pontuações a serem consideradas.")
						endif
						if AllTrim((cAliasST9)->T9_CLIENTE) != AllTrim(oModel:GetValue('T9_CLIENTE'))
							fMontaHtml("Cliente",AllTrim((cAliasST9)->T9_CLIENTE),AllTrim(oModel:GetValue('T9_CLIENTE')),"Se a instalação for 'local', representa o código do cliente a quem o bem está diretamente relacionado e é utilizado unicamente em produção. Por exemplo: moldes. Se for em 'cliente', é o código do cliente em que está alocado.")
						endif
						if AllTrim((cAliasST9)->T9_XPLACA) != AllTrim(oModel:GetValue('T9_XPLACA'))
							fMontaHtml("Placa Aplic.",AllTrim((cAliasST9)->T9_XPLACA),AllTrim(oModel:GetValue('T9_XPLACA')),"Campo Personalizado")
						endif
						if (cAliasST9)->T9_VALANO != oModel:GetValue('T9_VALANO')
							fMontaHtml("Val Acu. Ano",Transform((cAliasST9)->T9_VALANO,PesqPict("ST9",'T9_VALANO')),Transform(oModel:GetValue('T9_VALANO'),PesqPict("ST9",'T9_VALANO')),"Valor Estimado de Gasto Anual.")
						endif
						if AllTrim((cAliasST9)->T9_CRLVEX) != AllTrim(oModel:GetValue('T9_CRLVEX'))
							fMontaHtml("CRLV EX",AllTrim((cAliasST9)->T9_CRLVEX),AllTrim(oModel:GetValue('T9_CRLVEX')),"")
						endif
						if AllTrim((cAliasST9)->T9_MSBLQL) != AllTrim(oModel:GetValue('T9_MSBLQL'))
							fMontaHtml("Bloqueado?",AllTrim((cAliasST9)->T9_MSBLQL),AllTrim(oModel:GetValue('T9_MSBLQL')),"Indica se o registro está bloqueado para uso no sistema. Pode ser 1=Sim/2=Não")
						endif
						if AllTrim((cAliasST9)->T9_ZFILAQU) != AllTrim(oModel:GetValue('T9_ZFILAQU'))
							fMontaHtml("Fil Aquisica",AllTrim((cAliasST9)->T9_ZFILAQU),AllTrim(oModel:GetValue('T9_ZFILAQU')),"Campo Personalizado. Filial de aquisição do bem.")
						endif
						if AllTrim((cAliasST9)->T9_ZOBS) != AllTrim(oModel:GetValue('T9_ZOBS'))
							fMontaHtml("Obs. Frotas",AllTrim((cAliasST9)->T9_ZOBS),AllTrim(oModel:GetValue('T9_ZOBS')),"Campo Personalizado. Observações do FROTAS")
						endif
						if AllTrim((cAliasST9)->T9_INSTALA) != AllTrim(oModel:GetValue('T9_INSTALA'))
							fMontaHtml("Instalação?",AllTrim((cAliasST9)->T9_INSTALA),AllTrim(oModel:GetValue('T9_INSTALA')),"Indica se a instalação é local ou se está alocado em algum cliente (prestação de serviço).")
						endif
						if AllTrim((cAliasST9)->T9_BARCODE) != AllTrim(oModel:GetValue('T9_BARCODE'))
							fMontaHtml("Cod. Barras",AllTrim((cAliasST9)->T9_BARCODE),AllTrim(oModel:GetValue('T9_BARCODE')),"Indica o código de barras do bem.")
						endif
						// ATENÇÃO: Campo memo. Precisa testar a comparação e transporte de dados.
						//if AllTrim((cAliasST9)->T9_DESCRIC) != AllTrim(oModel:GetValue('T9_DESCRIC'))
						//   lEnviaEmail := .T.
						//   cHtmlEmail +=	'  <tr>'
						//   cHtmlEmail +=	'    <td class="texto"><font size="2" color="'+ cCorFont +'">' + "Descrição"  + '</font> </td>'
						//   cHtmlEmail +=	'    <td class="texto"><font size="2" color="'+ cCorFont +'">' + AllTrim((cAliasST9)->T9_DESCRIC)  + '</font> </td>'
						//   cHtmlEmail +=	'    <td class="texto"><font size="2" color="'+ cCorFont +'">' + AllTrim(oModel:GetValue('T9_DESCRIC'))  + '</font> </td>'
						//   cHtmlEmail +=	'    <td class="texto"><font size="2" color="'+ cCorFont +'">' + "Descrição complementar do Bem. Trata-se de texto livre para detalhamento do Bem." + '</font> </td>'
						//   cHtmlEmail +=	'  </tr>' 																																 
						//endif
					endif
					
					cHtmlEmail +=	'</table>'
					cHtmlEmail	+=	'</body>' 																																		 
					cHtmlEmail	+=	'</html>'
					
					if lEnviaEmail
						U_AmbEmail(cFrom,cEmailPara,"",'',cHtmlEmail,"*** Alteração de Caadastro de Veículo em Manut. Ativos - Protheus ***  [MNTA084]",Nil)
					endif
	            endif
            EndIf
        EndIf
    EndIf
Return xRet //Retorno do ponto de entrada.

//********************************************
STATIC FUNCTION fGetInfoU(cCodUser,nOP)   
	Local aInfo 	:= {}
	Local cRet		:= ""

	PswOrder(1)
	If PswSeek( cCodUser, .T. )  
		aInfo := PswRet(1)
	EndIf

	If Len(aInfo) > 0
		cRet := aInfo[01,nOP]
	EndIf

Return(cRet)

//************************************************************
STATIC FUNCTION fMontaHtml(cCampo,cAntes,cDepois,cAjuda)  
	Default cCampo 	:= ""
	Default	cAntes	:= ""
	Default	cDepois	:= ""
	Default	cAjuda	:= ""
	
	lEnviaEmail := .T.

	cHtmlEmail += '  <tr>'
	cHtmlEmail += '    <td class="texto"><font size="2" color="'+ cCorFont +'">' + cCampo  + '</font> </td>'
	cHtmlEmail += '    <td class="texto"><font size="2" color="'+ cCorFont +'">' + cAntes  + '</font> </td>'
	cHtmlEmail += '    <td class="texto"><font size="2" color="'+ cCorFont +'">' + cDepois + '</font> </td>'
	cHtmlEmail += '    <td class="texto"><font size="2" color="'+ cCorFont +'">' + cAjuda  + '</font> </td>'
	cHtmlEmail += '  </tr>' 																																 
Return