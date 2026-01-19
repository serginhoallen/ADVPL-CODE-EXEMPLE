#include 'totvs.ch'
#include "rwmake.ch"
#include "Topconn.ch"
#INCLUDE "PROTHEUS.CH"

User Function SPEDREGD()

	Local _aArea  := GetArea()
	Local cAlias		:=	PARAMIXB[1]
	Local aFiliais    :=  PARAMIXB[2]
	Local cQry := ""

	// Contem todas as filiais do arquivo
	Local	aAreaSM0	:=	SM0->(GetArea ())
	Local	nPos		:= 0
	Local	cAliasSFT	:=	"SFT"
	Local	aRegD300	:=	{}
	
	Local	nPos310	:=	0
	Local	aRegD310	:=	{}
	
	Local	dDataDe	 := FirstDate(MonthSub(Date(),1))		
	Local	dDataAte   := LastDate(MonthSub(Date(),1))
	
					
	DEFINE MSDIALOG _oDlg TITLE "SPED" STYLE DS_MODALFRAME FROM 000,000 TO 270,430 PIXEL	
	nLin := 8
	@ nLin,010 Say "Informe abaixo o período para geraçao dos movimentos D300. " Size 280,008 PIXEL OF _oDlg
	nLin += 18					
	@ nlin,010 Say "Data Inicial: " Size 280,008 PIXEL OF _oDlg
	nLin += 11
	@ nlin,010 MSGET oDataDe VAR dDataDe     Size 080,010 PIXEL OF _oDlg //F3 "SA4" VALID ExistCpo("SA4",cTransp)
	nLin += 18
	@ nlin,010 Say "Data Final: " Size 280,008 PIXEL OF _oDlg
	nLin += 11
	@ nlin,010 MSGET oDataAte VAR dDataAte     Size 080,010 PIXEL OF _oDlg //F3 "SA4" VALID ExistCpo("SA4",cTransp)			
	nLin += 30	
	@ nlin,080 Button "Confirmar"              Size 047,012 PIXEL OF _oDlg Action ( lOk := .T. , _oDlg:End() )
	ACTIVATE MSDIALOG _oDlg CENTERED
	
	dbSelectArea("SA1")
	SA1->(dbSetOrder(1))
	
	
	// Query das notas que geram o registro D300
	cQry := " SELECT * FROM "+RetSQLName("SFT")+" SFT "
	cQry += " WHERE SFT.D_E_L_E_T_ = '' "
	cQry += " AND FT_FILIAL = '" + xFilial("SFT") + "' "
	cQry += " AND FT_ESPECIE = 'RMD' "
	cQry += " AND FT_EMISSAO BETWEEN '"+ DTOS(dDataDe) +"' AND '"+ DTOS(dDataAte) +"' "
	//cQry += " AND FT_EMISSAO BETWEEN '20160401' AND '20160430' "
	cQry += " ORDER BY FT_SERIE, FT_NFISCAL " 
	
	MemoWrite("C:\Temp\SPEDREGD.txt", cQry)
	
	TcQuery cQry NEW Alias "TRB1"
	dbSelectArea("TRB1")
		
	//U_ShowTRB("TRB1")
	
	TRB1->(dbGoTop())
	nRegs := 1
	While ! TRB1->(EOF()) 
		
		aAdd(aRegD300, {})		
		
		nPos :=	Len(aRegD300)		
		aAdd (aRegD300[nPos], "D300"			)	//00 - REG//Tipo do Registro
		aAdd (aRegD300[nPos], "13"				)	//
		aAdd (aRegD300[nPos], TRB1->FT_SERIE	)	//
		aAdd (aRegD300[nPos], " "	) 	//
		//aAdd (aRegD300[nPos], SubStr(Alltrim(TRB1->FT_NFISCAL),3,6)	)	//
		//aAdd (aRegD300[nPos], SubStr(Alltrim(TRB1->FT_NFISCAL),3,6)	)	//
		aAdd (aRegD300[nPos], SubStr(Alltrim(STRZERO(VAL(TRB1->FT_NFISCAL),6)),1,6)	)	//
		aAdd (aRegD300[nPos], SubStr(Alltrim(TRB1->FT_NFISCAL),1,9)	)	//
		
		aAdd (aRegD300[nPos], Alltrim(TRB1->FT_CLASFIS)		)	//
		aAdd (aRegD300[nPos], Alltrim(TRB1->FT_CFOP)		)	//
		aAdd (aRegD300[nPos], TRB1->FT_ALIQICM			)	//
		aAdd (aRegD300[nPos], SubStr(TRB1->FT_ENTRADA,7,2) + SubStr(TRB1->FT_ENTRADA,5,2) + SubStr(TRB1->FT_ENTRADA,1,4)  			)	//
		aAdd (aRegD300[nPos], LTrim(Transform(TRB1->FT_TOTAL,"@E 99999999.99"))			)	//
		aAdd (aRegD300[nPos], LTrim(Transform(TRB1->FT_DESCONT,"@E 99999999.99"))			)	//
		aAdd (aRegD300[nPos], LTrim(Transform(TRB1->FT_TOTAL,"@E 99999999.99"))			)	//
		aAdd (aRegD300[nPos], 0.00			)	//
		aAdd (aRegD300[nPos], 0.00			)	//
		aAdd (aRegD300[nPos], LTrim(Transform(TRB1->FT_BASEICM,"@E 99999999.99"))			)	//
		aAdd (aRegD300[nPos], LTrim(Transform(TRB1->FT_VALICM,"@E 99999999.99"))			)	//
		aAdd (aRegD300[nPos], LTrim(Transform(TRB1->FT_VALCONT - TRB1->FT_BASEICM,"@E 99999999.99"))			)	//
		aAdd (aRegD300[nPos], " "			)	//
		aAdd (aRegD300[nPos], TRB1->FT_CONTA			)	//				
				
		SA1->(dbSeek(xFilial("SA1") + TRB1->FT_CLIEFOR + TRB1->FT_LOJA ))
		
		//nPos310 := nRegs  		
		aAdd(aRegD310, {})	
		nPos :=	Len(aRegD310)
		aAdd (aRegD310[nPos], nPos		) 	   	//
		aAdd (aRegD310[nPos], "D310"		) 	   	//
		aAdd (aRegD310[nPos], "43" + Alltrim(SA1->A1_COD_MUN)	)	 	//
		aAdd (aRegD310[nPos], LTrim(Transform(TRB1->FT_TOTAL,"@E 99999999.99"))	   		) 	   	//
		aAdd (aRegD310[nPos], LTrim(Transform(TRB1->FT_BASEICM,"@E 99999999.99"))			)	 	//
		aAdd (aRegD310[nPos], LTrim(Transform(TRB1->FT_VALICM,"@E 99999999.99"))			) 	   	//		
										 			
		TRB1->(dbSkip())
		nRegs ++
		//Gravação dos registros na tabela temporária.	
		//SPEDRegs(cAlias,{aRegD300,aRegD310})
		
	EndDo
	
	SPEDRegs(cAlias,{aRegD300,aRegD310})

	TRB1->(dbCloseArea())
	//U_ShowTRB(cAlias)

	RestArea(_aArea)
  
 Return
 
 // Documentação da Function SPEDRegs
 /*Observação: Suponhamos o cabecalho e os itens do documento fiscal, onde o cabecalho é o pai e os itens são os filhos, portanto tenho
 varios itens para um pai. Para que esta função interprete este caso, a primeira posição do registro filho indica a posição do registro pai,
 ou seja, leio a primeira posição do array pai e procuro todos os registros itens que possuem na primeira posição a posição lida do registro
 pai.*/

 /* Function Function
 SPEDRegs(cAlias,aRegs)
 Parâmetros:		cAlias    -> Alias do TRB em processamento para gravar as informacoes		
					aRegs     -> Array com as informacoes dos registros a serem gravados
					Observação: 1) Os array a serem passados devem seguir a ordem hierarquica de gravação
					2) Para os registros que estiverem na sequencia mais nao corresponderem
					a hierarquia informada, deve ser passado no seguinte formato,  Ex: (aReg,2}
					a) O primeiro nivel corresponde ao registro;
					b) O segundo corresponde ao pai deste registro que nao é o antecessorDocumentacao da tabela temporaria
					TRB_TPREG",	"C", 	004,		0	//Tipo do Registro
					TRB_RELAC",	"C", 	015,		0	//Codigo de relacionamento entre um registro e outro. 
					Ex: Para cada C320 tenho um C321, portanto para estes dois registros este codigo deve ser igual e unico.
					TRB_FLAG",	"C", 	001,		0	

					//Campo utilizado internamente pelo SPED Fiscal, deve ser deixado em branco	TRB_CONT",	"C", 	999,		0	

//Campo com a linha de todo o registro.	TRB_ITEM",	"N", 	005,		0	
//Nao utilizado	Indice desta tabela temporaria	"TRB_TPREG+TRB_RELAC+StrZero (TRB_ITEM, 5, 0)"*/	
