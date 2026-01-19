#INCLUDE "APWEBSRV.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "TBICONN.CH"
#INCLUDE "TBICODE.CH"            

// -----------------------------------------------------------
// WEB SERVICES - RETORNAR TES/CF/CFOP / CALCULO DE IMPOSTOS 
// -----------------------------------------------------------
// ###########################################################
// Data: 		19/02/2013 
// Autor: 		William Reis Fernandes
// Empresa: 	DevelopWeb Soluções Web
// Site: 		www.developweb.com.br
// ###########################################################
// 
// Descrição:
// 
// O Web Services recebe um array de itens que devem ser 
// calculados e retornados para o PORTAL DW os impostos 
// retorandos são (ICMS, IPI, ST) o retorno ainda conta com
// código do PRODUTO e TES/CF/CFOP.
// 
// Não é preciso passar TES já que a função antes de calcular
// já busca a mesma.
// -----------------------------------------------------------


// INICIA
// -----------------------------------------------------------
// aProdutos - Array - Os itens do pedido que devem ser calculados
// 	->	cCliente 	- string - Código do cliente 
// 	->	cLoja   	- string - Loja do cliente
// 	->	cTipo   	- string - Tipo do cliente (R = Revendedor / S = Solidário)
// 	->	cProduto 	- string - Código do produto
// 	->	nQtd   		- FLOAT  - Quantidade vendida
// 	->	nPrc   		- FLOAT  - Preço de venda
//  ->	nValor   	- FLOAT  - Valor do Produto * Quantidade Vendida
// -----------------------------------------------------------
WSSTRUCT aProdutos

	WSDATA cCliente 	As string
	WSDATA cLoja   		As string
	WSDATA cTipo   		As string
	WSDATA cProduto 	As string
	WSDATA nQtd   		As FLOAT
	WSDATA nPrc   		As FLOAT
	WSDATA nValor   	As FLOAT      
 
ENDWSSTRUCT
// -----------------------------------------------------------
// aProdutos - Array
// -----------------------------------------------------------
// FIM

// INICIA
// -----------------------------------------------------------
// stAProdutos - Array  
// 	-> Itens - Array - Itens do pedido que se estande ao aProdutos
// -----------------------------------------------------------
WSSTRUCT stAProdutos    

	WSDATA Itens		As Array Of aProdutos 
	
ENDWSSTRUCT  
// -----------------------------------------------------------
// stAProdutos - Array
// -----------------------------------------------------------
// FIM

// INICIA
// -----------------------------------------------------------
// strRetornor 	- Array  - Retorno do webservices
// 	-> Produto 	- String - Código do Produto
// 	-> Tes 		- String - Tes do produto     
// 	-> Cf 		- String - CF do produto
// 	-> Cfop 	- String - CFOP do produto
// 	-> ValorST 	- Float  - Valor em R$ da ST
// 	-> ValorICM - Float  - Valor em R$ da ICM
// 	-> ValorIPI - Float  - Valor em R$ da IPI
// -----------------------------------------------------------
WSSTRUCT strRetornor
	
	WSDATA Produto 	As String
	WSDATA Tes 		As String
	WSDATA Cf 		As String
	WSDATA Cfop 	As String 
	WSDATA ValorST 	As Float
	WSDATA ValorICM As Float
	WSDATA ValorIPI As Float
	WSDATA AliqCF 	As Float
	WSDATA AliqPS 	As Float
	WSDATA AliqPS2 	As Float
	WSDATA AliqCF2 	As Float
	WSDATA DescZF 	As Float
	WSDATA ValPIS 	As Float
	WSDATA ValCOF 	As Float
	WSDATA ValDES 	As Float
 
ENDWSSTRUCT
// -----------------------------------------------------------
// strRetornor - Array
// -----------------------------------------------------------
// FIM
   
// INICIA
// -----------------------------------------------------------
// WSDWRETORNAST - É a chamada no WebServices (WSDWRETORNAST.apw?WSDL) 
// Descrição:
//            
//			O nameSpace do Web Services e sua descrição
//          assim como os parametros.
// -----------------------------------------------------------
WSSERVICE WSDWRETORNAST DESCRIPTION "Retorna TES  e os valores ST/ICMS/IPI de todos os itens do pedido"    
    
	//Parametros
	WSDATA 	nEmpresa 			As String
	WSDATA 	nFilial 			As String	
	WSDATA 	aProduto     		As stAProdutos
	WSDATA	Retorno 	   		As Array of strRetornor   
    
	//Metódo do WebService 
	WSMETHOD RetornaST DESCRIPTION "Retorna TES  e os valores ST/ICMS/IPI de todos os itens do pedido"      
	
ENDWSSERVICE
// -----------------------------------------------------------
// WSDWRETORNAST - É a chamada no WebServices (WSDWRETORNAST.apw?WSDL)
// -----------------------------------------------------------
// FIM



// INICIA
// -----------------------------------------------------------
// RetornaST - É o metódo do programa(WebServices - WSDWRETORNAST.apw?WSDL) 
// Descrição:
//            
//			O RetornaST tem como parametro o aProduto que é o 
// 			array com os itens. E responde com o Retorno que é um
// 			array de dados
// -----------------------------------------------------------
WSMETHOD RetornaST WSRECEIVE nEmpresa, nFilial, aProduto WSSEND Retorno WSSERVICE WSDWRETORNAST                         
                              
	Local 		retornoTes			:= 1
	Local 		iRetorno 			:= 1
	LOCAL 		arrImpostos			:= {0,0,0,0,0,0,0,0,0,0,0,0}  
	LOCAL  		arrSuframa			:= {0,0,0,0,0,0,0,0,0,0,0,0}
	Local i
	private 	aheader 			:= {}
	
	aadd(aheader,{	"Tipo Saida",;
					"C6_TES", "@9",;
					3,;
					0,;
					"A410MultT()",;
					"€€€€€€€€€€€€€€",;
					"C",;
					"SF4",;
					" ",;
					" ",;
					" ",;
					" ",;				
					" ",;
					" ",;
					" ",;
					" "})
	 
	 
	RPCSetType(3) 
	RpcSetEnv(nEmpresa,nFilial)

	FOR i := 1 to len(::aProduto:Itens)
	     
		cEstLoc := GetMV("MV_ESTADO")
		cEst	:= Posicione("SA1",1,xFilial("SA1")+::aProduto:Itens[i]:cCliente+::aProduto:Itens[i]:cLoja,"A1_EST")
					
	    //Buscar tes do cliente
		cTes	   		:= MaTesInt(2,;
								"01",;
								::aProduto:Itens[i]:cCliente,;
								::aProduto:Itens[i]:cLoja,;
								"C",;
								::aProduto:Itens[i]:cProduto,;
								"C6_TES")    
		
		cCf		:= Posicione("SF4",1,xFilial("SF4")+cTes,"F4_CF")
		cCfop	:= IIF(cEstLoc <> cEst,IIF(cEst=='EX','7'+SubStr(cCf,2,3),'6'+SubStr(cCf,2,3)),'5'+SubStr(cCf,2,3))
												
		//Buscar impostos						
	  	arrImpostos 	:= fImpostos(::aProduto:Itens[i]:cCliente,;
	  							::aProduto:Itens[i]:cLoja,;
	  							::aProduto:Itens[i]:cTipo,;
	  							::aProduto:Itens[i]:cProduto,;
	  							cTes,;
	  							::aProduto:Itens[i]:nQtd,;
	  							::aProduto:Itens[i]:nPrc,;
	  							::aProduto:Itens[i]:nValor)
		
		
		aadd(::Retorno,WSClassNew("strRetornor"))	
		::Retorno[iRetorno]:Produto 		:= arrImpostos[1]
		::Retorno[iRetorno]:Tes 			:= cTes
		::Retorno[iRetorno]:Cf 				:= cCf
		::Retorno[iRetorno]:Cfop 			:= cCfop
		::Retorno[iRetorno]:ValorST 		:= arrImpostos[3]     
		::Retorno[iRetorno]:ValorICM 		:= arrImpostos[4]
		::Retorno[iRetorno]:ValorIPI 		:= arrImpostos[5]
		::Retorno[iRetorno]:AliqCF 			:= arrImpostos[6] //Aliquota de calculo do COFINS
		::Retorno[iRetorno]:AliqPS 			:= arrImpostos[7] //Aliquota de calculo do PIS   
		::Retorno[iRetorno]:AliqPS2 		:= arrImpostos[8] //Aliquota de calculo do PIS 2
		::Retorno[iRetorno]:AliqCF2			:= arrImpostos[9] //Aliquota de calculo do COFINS 2
		::Retorno[iRetorno]:DescZF			:= arrImpostos[10]
		::Retorno[iRetorno]:ValPIS			:= arrImpostos[11] //Valor do PIS
		::Retorno[iRetorno]:ValCOF			:= arrImpostos[12] //Valor do COFINS
		::Retorno[iRetorno]:ValDES			:= ::aProduto:Itens[i]:nValor //Valor Total do Item - desconto Zona Franca
		
		                                      
		iRetorno +=1

	NEXT

Return .T.
// -----------------------------------------------------------
// RetornaST - É o metódo do programa(WebServices - WSDWRETORNAST.apw?WSDL) 
// -----------------------------------------------------------
// FIM

Static Function fImpostos(cCliente,cLoja,cTipo,cProduto,cTes,nQtd,nPrc,nValor)

	Local aImp := {0,0,0,0,0,0,0,0,0,0,0,0} 
	
	// -------------------------------------------------------------------
	// Realiza os calculos necessários
	// -------------------------------------------------------------------
	MaFisIni(cCliente,;                				// 1-Codigo Cliente/Fornecedor
			 cLoja,;                          		// 2-Loja do Cliente/Fornecedor
			 "C",;                          		// 3-C:Cliente , F:Fornecedor
			 "N",;                          		// 4-Tipo da NF
			 cTipo,;                          		// 5-Tipo do Cliente/Fornecedor
			 MaFisRelImp("MTR700",{"SC5","SC6"}),;  // 6-Relacao de Impostos que suportados no arquivo
			 ,;                                		// 7-Tipo de complemento
			 ,;                                		// 8-Permite Incluir Impostos no Rodape .T./.F.
			 "SB1",;                				// 9-Alias do Cadastro de Produtos - ("SBI" P/ Front Loja)
			 "MTR700")             					// 10-Nome da rotina que esta utilizando a funcao
	
	
	// -------------------------------------------------------------------
	// Monta o retorno para a MaFisRet
	// -------------------------------------------------------------------
	MaFisAdd(cProduto, cTes, nQtd, nPrc, 0, "", "",, 0, 0, 0, 0, nValor, 0)

	//Monta um array com os valores necessários	        
  
	aImp[1] := cProduto
	aImp[2] := cTes
	aImp[3] := MaFisRet(1,"IT_VALSOL")  //Valor de ST
	aImp[4] := MaFisRet(1,"IT_VALICM")	//Valor de ICMS
	aImp[5] := MaFisRet(1,"IT_VALIPI")	//Valor de IPI	
	aImp[6] := MaFisRet(1,"IT_ALIQCOF")	//Aliquota de calculo do COFINS
	aImp[7] := MaFisRet(1,"IT_ALIQPIS")	//Aliquota de calculo do PIS
	aImp[8] := MaFisRet(1,"IT_ALIQPS2")	//Aliquota de calculo do PIS 2
	aImp[9] := MaFisRet(1,"IT_ALIQCF2") //Aliquota de calculo do COFINS 2
	aImp[10]:= MaFisRet(1,"IT_DESCZF") //Valor de Desconto da Zona Franca de Manaus
	aImp[11]:= MaFisRet(1,"IT_VALPIS") //Valor do PIS
	aImp[12]:= MaFisRet(1,"IT_VALCOF") //Valor do COFINS
			
	MaFisSave()
	MaFisEnd()

Return aImp