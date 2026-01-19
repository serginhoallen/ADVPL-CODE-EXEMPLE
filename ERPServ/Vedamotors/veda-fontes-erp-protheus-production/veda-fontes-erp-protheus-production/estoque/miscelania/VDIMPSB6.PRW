#include "protheus.ch"
#include "topconn.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³VDIMPSB6  ºAutor  ³Fabricio Cargnin    º Data ³  07/25/19   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Importação de notas de entrada Servitec                     º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/


User function VdImpSB6(cNumNf , cSerie , cCliente, cLoja)
********************************************************
Local cErro 			:= ""
Local aArea				:= getArea()
Local aAreaSB1			:= SB1->(getArea())
Local aAreaSC7			:= SC7->(getArea())
Local aAreaSD1			:= SD1->(getArea())
Local i					:= 0
Local cQuery			:= ""
Local cChaveD1			:= ""
Local cTesEntSV			:= "139"

Private aItens			:= {}
Private aItem			:= {}
Private aCab			:= {}

Private	lMsHelpAuto 	:= .T.
Private	lMsErroAuto 	:= .F.
Private lAutoErrNoFile 	:= .T.

cQuery:=" SELECT B6_DOC, B6_SERIE, F2_FILIAL, F2_DOC, F2_SERIE, F2_EMISSAO, F2_CLIENTE, F2_CHVNFE, F2_LOJA, F2_COND, D2_COD, B6_SALDO, D2_UM, D2_PRCVEN, D2_LOCAL, D2_FILIAL FROM SB6010 "
cQuery+="  INNER JOIN SF2010 ON F2_FILIAL=B6_FILIAL AND F2_DOC=B6_DOC AND F2_SERIE=B6_SERIE AND F2_CLIENTE=B6_CLIFOR AND F2_LOJA=B6_LOJA AND SF2010.D_E_L_E_T_<>'*' "
cQuery+="  INNER JOIN SD2010 ON D2_FILIAL=B6_FILIAL AND D2_DOC=B6_DOC AND D2_SERIE=B6_SERIE AND D2_CLIENTE=B6_CLIFOR AND D2_LOJA=B6_LOJA AND D2_IDENTB6=B6_IDENT AND SD2010.D_E_L_E_T_<>'*' "
cQuery+="  WHERE "
cQuery+="  B6_FILIAL='01' AND B6_CLIFOR='005720' AND B6_SALDO>0 AND B6_PODER3='R' AND SB6010.D_E_L_E_T_<>'*'  "
cQuery+="  AND NOT EXISTS (SELECT F1_DOC FROM SF1990 WHERE F1_FILIAL='01' AND F1_DOC=B6_DOC AND F1_SERIE=B6_SERIE AND F1_FORNECE=B6_CLIFOR AND F1_LOJA=B6_LOJA AND SF1990.D_E_L_E_T_<>'*') "
cQuery+="  ORDER BY B6_DOC, B6_SERIE "

If !Empty(Select("VED"))
	dbSelectArea("VED")
	dbCloseArea()
Endif

TCQuery cQuery NEW ALIAS "VED"

TCSetField("VED","F2_EMISSAO","D",08,0)

cDoc	:=""
cSer	:=""

While VED->(!Eof())
	
	If cDoc+cSer<>VED->B6_DOC+VED->B6_SERIE
		
		If !Empty(cDoc)
			MSExecAuto({|x,y,z| MATA103(x,y,z)} , aCab , aItens , 3)
			If lMsErroAuto
				cErro := ""
				aErro := GetAutoGRLog()
				For i := 1 To Len(aErro)
					cErro += aErro[i] + Chr(13)+Chr(10)
				Next i
				ALERT(CERRO)
				///				MostraErro()
			EndIf
		Endif
		cDoc:=VED->B6_DOC
		cSer:=VED->B6_SERIE
		
		aCab:={}
		
		AAdd( aCab, { "F1_FILIAL"     	, VED->F2_FILIAL 		, Nil } )	// FILIAL NF : Obrigatorio
		AAdd( aCab, { "F1_TIPO"   		, "N"					, Nil } )	// Tipo da NF   : Obrigatorio
		AAdd( aCab, { "F1_FORMUL"   	, "N"					, Nil } )	// Tipo da NF   : Obrigatorio
		AAdd( aCab, { "F1_DOC"    		, VED->F2_DOC			, Nil } )	// Numero da NF : Obrigatorio
		AAdd( aCab, { "F1_SERIE"  		, VED->F2_SERIE			, Nil } )	// Serie da NF  : Obrigatorio
		AAdd( aCab, { "F1_EMISSAO"		, VED->F2_EMISSAO 	 	, Nil } )	// Emissao da NF        : Obrigatorio
		AAdd( aCab, { "F1_FORNECE"		, VED->F2_CLIENTE  		, Nil } )	// Codigo do Fornecedor : Obrigatorio
		AAdd( aCab, { "F1_LOJA"   		, VED->F2_LOJA			, Nil } )	// Loja do Fornecedor   : Obrigatorio
		///		AAdd( aCab, { "F1_COND"   		, VED->F2_COND    	  	, Nil } )	// Condicao do Fornecedor
		AAdd( aCab, { "F1_ESPECIE"		, "NF"				, Nil } )  	// Especie
		///		AAdd( aCab, { "F1_CHVNFE"		, VED->F2_CHVNFE		, Nil } )  	// chave eletronica
		
		aItens:={}
		
	Endif
	
	aItem := {}
	SB1->(DBSetOrder(1))
	SB1->(DbSeek(xFilial('SB1') + VED->D2_COD))
	
	AAdd( aItem, { "D1_FILIAL"  , VED->D2_FILIAL    , Nil })
	AAdd( aItem, { "D1_COD"    	, VED->D2_COD	   , Nil })
	AAdd( aItem, { "D1_UM"     	, VED->D2_UM 		, Nil })
	AAdd( aItem, { "D1_QUANT"  	, VED->B6_SALDO		, Nil })
	AAdd( aItem, { "D1_VUNIT"  	, VED->D2_PRCVEN	, Nil })
	AAdd( aItem, { "D1_TOTAL"  	, VED->D2_PRCVEN*VED->B6_SALDO		, Nil })  ///comentado pois estava apresentando erro 12/05/2014 */
	AAdd( aItem, { "D1_LOCAL"  	, VED->D2_LOCAL  	, Nil })
	AAdd( aItem, { "D1_TES" 	, cTesEntSV			, Nil })
	AAdd( aItem, { "D1_TOTAL"  	, VED->D2_PRCVEN*VED->B6_SALDO		, Nil })  ///comentado pois estava apresentando erro 12/05/2014 */
	
	SB2->(DBSetOrder(1))
	If !SB2->(DBSeek(xFilial("SB2")+VED->D2_COD+VED->D2_LOCAL))
		CriaSB2(VED->D2_COD,VED->D2_LOCAL)
	Endif
	
	AAdd(aItens , aItem)
	VED->(DbSkip())
	
End

If !Empty(cDoc)
	MSExecAuto({|x,y,z| MATA103(x,y,z)} , aCab , aItens , 3)
			If lMsErroAuto
				cErro := ""
				aErro := GetAutoGRLog()
				For i := 1 To Len(aErro)
					cErro += aErro[i] + Chr(13)+Chr(10)
				Next i
				ALERT(CERRO)
				///				MostraErro()
			EndIf
Endif


RestArea(aAreaSB1)
RestArea(aAreaSD1)
RestArea(aArea)

Return !lMsErroAuto


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³VDIMPSB6  ºAutor  ³Microsiga           º Data ³  08/01/19   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Importacao NF de Saida gera Entrada 99                     º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/


User function VDIntSer(cEmpOri,cEmpDes,cFilOri, cFilDes,cNumNF,cSerNF,cCliente,cLoja)
**************************************************************************************
Local lReturn

StartJob("U_VDGerSF1",GetEnvServer(),.F.,cEmpOri,cEmpDes,cFilOri, cFilDes,cNumNF,cSerNF,cCliente,cLoja)

Return lReturn


User Function VDGerSF1(cEmpOri,cEmpDes,cFilOri, cFilDes,cNumNF,cSerNF,cCliente,cLoja)
***************************************************************************************

RpcSetEnv(cEmpDes,cFilDes)

Conout("INICIO JOB  Importacao NF Saida "+Time())

U_VdImpSF2(cEmpOri,cEmpDes,cFilOri, cFilDes,cNumNF,cSerNF,cCliente,cLoja)

Conout("FINAL JOB Importacao NF Saida  "+Time())

RpcClearEnv()


Return

User function VdImpSF2(cEmpOri,cEmpDes,cFilOri, cFilDes,cNumNF,cSerNF,cCliente,cLoja)
*************************************************************************************
Local cErro 			:= ""
Local aArea				:= getArea()
Local aAreaSB1			:= SB1->(getArea())
Local aAreaSC7			:= SC7->(getArea())
Local aAreaSD1			:= SD1->(getArea())
Local i					:= 0
Local cQuery			:= ""
Local cChaveD1			:= ""
Local cTesEntSV			:= "139"

Private aItens			:= {}
Private aItem			:= {}
Private aCab			:= {}

Private	lMsHelpAuto 	:= .T.
Private	lMsErroAuto 	:= .F.
Private lAutoErrNoFile 	:= .T.

cQuery:=" SELECT  F2_FILIAL, F2_DOC, F2_SERIE, F2_EMISSAO, F2_CLIENTE, F2_CHVNFE, F2_LOJA, F2_COND, D2_COD, D2_QUANT , D2_UM, D2_PRCVEN, D2_LOCAL, D2_FILIAL, D2_ITEM FROM SF2"+cEmpOri+"0 SF2 "
cQuery+="  INNER JOIN SD2"+cEmpOri+"0 SD2 ON D2_FILIAL=F2_FILIAL AND D2_DOC=F2_DOC AND D2_SERIE=F2_SERIE AND SD2.D_E_L_E_T_<>'*' "
cQuery+="  WHERE "
cQuery+="  F2_FILIAL='"+cFilOri+"' AND F2_CLIENTE='"+cCliente+"' AND F2_LOJA='"+cLoja+"' AND  SF2.D_E_L_E_T_<>'*'  AND F2_DOC='"+cNumNF+"' AND F2_SERIE='"+cSerNF+"' "
cQuery+="  AND NOT EXISTS (SELECT F1_DOC FROM SF1"+cEmpDes+"0  SF1 WHERE F1_FILIAL='"+cFilDes+"' AND F1_DOC=F2_DOC AND F1_SERIE=F2_SERIE AND F1_FORNECE=F2_CLIENTE AND F1_LOJA=F2_LOJA AND SF1.D_E_L_E_T_<>'*') "
cQuery+="  ORDER BY F2_DOC, F2_SERIE, D2_ITEM "

If !Empty(Select("VED"))
	dbSelectArea("VED")
	dbCloseArea()
Endif

TCQuery cQuery NEW ALIAS "VED"

TCSetField("VED","F2_EMISSAO","D",08,0)

aCab:={}

AAdd( aCab, { "F1_FILIAL"     	, VED->F2_FILIAL 		, Nil } )	// FILIAL NF : Obrigatorio
AAdd( aCab, { "F1_TIPO"   		, "N"					, Nil } )	// Tipo da NF   : Obrigatorio
AAdd( aCab, { "F1_FORMUL"   	, "N"					, Nil } )	// Tipo da NF   : Obrigatorio
AAdd( aCab, { "F1_DOC"    		, VED->F2_DOC			, Nil } )	// Numero da NF : Obrigatorio
AAdd( aCab, { "F1_SERIE"  		, VED->F2_SERIE			, Nil } )	// Serie da NF  : Obrigatorio
AAdd( aCab, { "F1_EMISSAO"		, VED->F2_EMISSAO 	 	, Nil } )	// Emissao da NF        : Obrigatorio
AAdd( aCab, { "F1_FORNECE"		, VED->F2_CLIENTE  		, Nil } )	// Codigo do Fornecedor : Obrigatorio
AAdd( aCab, { "F1_LOJA"   		, VED->F2_LOJA			, Nil } )	// Loja do Fornecedor   : Obrigatorio
///		AAdd( aCab, { "F1_COND"   		, VED->F2_COND    	  	, Nil } )	// Condicao do Fornecedor
AAdd( aCab, { "F1_ESPECIE"		, "NF"				, Nil } )  	// Especie
///		AAdd( aCab, { "F1_CHVNFE"		, VED->F2_CHVNFE		, Nil } )  	// chave eletronica

aItens:={}


While VED->(!Eof())
	
	
	aItem := {}
	SB1->(DBSetOrder(1))
	SB1->(DbSeek(xFilial('SB1') + VED->D2_COD))
	
	AAdd( aItem, { "D1_FILIAL"  , VED->D2_FILIAL    , Nil })
	AAdd( aItem, { "D1_COD"    	, VED->D2_COD	   , Nil })
	AAdd( aItem, { "D1_UM"     	, VED->D2_UM 		, Nil })
	AAdd( aItem, { "D1_QUANT"  	, VED->D2_QUANT		, Nil })
	AAdd( aItem, { "D1_VUNIT"  	, VED->D2_PRCVEN	, Nil })
	AAdd( aItem, { "D1_TOTAL"  	, VED->D2_PRCVEN*VED->D2_QUANT		, Nil })  ///comentado pois estava apresentando erro 12/05/2014 */
	AAdd( aItem, { "D1_LOCAL"  	, VED->D2_LOCAL  	, Nil })
	AAdd( aItem, { "D1_TES" 	, cTesEntSV			, Nil })
	
	SB2->(DBSetOrder(1))
	If !SB2->(DBSeek(xFilial("SB2")+VED->D2_COD+VED->D2_LOCAL))
		CriaSB2(VED->D2_COD,VED->D2_LOCAL)
	Endif
	
	AAdd(aItens , aItem)
	VED->(DbSkip())
	
End

MSExecAuto({|x,y,z| MATA103(x,y,z)} , aCab , aItens , 3)

If lMsErroAuto
	cErro := ""
	aErro := GetAutoGRLog()
	For i := 1 To Len(aErro)
		cErro += aErro[i] + Chr(13)+Chr(10)
	Next i
	Conout(CERRO)
	
	u_VDEnvMail(cErro,"Erro na Importação NF de Entrada SERVITEC - "+cNumNF," cpd@vedamotors.com.br ; contabil@vedamotors.com.br ",,,"SF1SERVITEC")
	
Else
	Conout("NF "+cNumNF+" importada com sucesso ")
EndIf

RestArea(aAreaSB1)
RestArea(aAreaSD1)
RestArea(aArea)

Return !lMsErroAuto


User Function TESTE26()
***********************
Local aRegs:= {159547,159841,159861,160097,160212,160938,160980,160985,160986,161145}
Local i

For i:=1 to len(aRegs)
	SF2->(DBGoto(aRegs[i]))
	U_VDIntSer("01","99","01", "01",SF2->F2_DOC,SF2->F2_SERIE,SF2->F2_CLIENTE,SF2->F2_LOJA)
Next i

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³VDIMPSB6  ºAutor  ³Microsiga           º Data ³  08/01/19   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Importação NF de entrada para saida 99                     º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

User Function TESTE25()
***********************

SF1->(DBGoto(171316))
///U_VDIntSF1("01","99","01", "01","123456789","123","005720","01")
U_VdImpSF1("01","99","01", "01","123456789","123","005720","01")

Return



User function VDIntSF1(cEmpOri,cEmpDes,cFilOri, cFilDes,cNumNF,cSerNF,cCliente,cLoja)
**************************************************************************************
Local lReturn

StartJob("U_VDGerSF2",GetEnvServer(),.F.,cEmpOri,cEmpDes,cFilOri, cFilDes,cNumNF,cSerNF,cCliente,cLoja)

Return lReturn


User Function VDGerSF2(cEmpOri,cEmpDes,cFilOri, cFilDes,cNumNF,cSerNF,cCliente,cLoja)
***************************************************************************************

RpcSetEnv(cEmpDes,cFilDes)

Conout("INICIO JOB  Importacao NF Entrada "+Time())

U_VdImpSF1(cEmpOri,cEmpDes,cFilOri, cFilDes,cNumNF,cSerNF,cCliente,cLoja)

Conout("FINAL JOB Importacao NF Entrada  "+Time())

RpcClearEnv()


Return
                       

User function VdImpSF1(cEmpOri,cEmpDes,cFilOri, cFilDes,cNumNF,cSerNF,cCliente,cLoja)
*************************************************************************************
Local aCabec:=aItem:=aItens:={}
Local cTes	:="589"
Local cErro 			:= ""
Local aArea				:= getArea()
Local aAreaSB1			:= SB1->(getArea())
Local aAreaSC6			:= SC6->(getArea())
Local aAreaSD2			:= SD2->(getArea())
Local i					:= 0
Local cQuery			:= ""
Local cChaveD1			:= ""
Local cTesEntSV			:= "550"

Private aItens			:= {}
Private aItem			:= {}
Private aCab			:= {}

Private	lMsHelpAuto 	:= .T.
Private	lMsErroAuto 	:= .F.
////Private lAutoErrNoFile 	:= .T.

cQuery:=" SELECT  F1_FILIAL, F1_DOC, F1_SERIE, F1_EMISSAO, F1_FORNECE,  F1_LOJA, F1_COND,  D1_COD, D1_QUANT , D1_UM, D1_VUNIT, D1_LOCAL, D1_FILIAL, D1_ITEM, D1_NFORI, D1_SERIORI, D1_ITEMORI FROM SF1"+cEmpOri+"0 SF1 "
cQuery+="  INNER JOIN SD1"+cEmpOri+"0 SD1 ON D1_FILIAL=F1_FILIAL AND D1_DOC=F1_DOC AND D1_SERIE=F1_SERIE AND SD1.D_E_L_E_T_<>'*' "
cQuery+="  WHERE "
cQuery+="  F1_FILIAL='"+cFilOri+"' AND F1_FORNECE='"+cCliente+"' AND F1_LOJA='"+cLoja+"' AND  SF1.D_E_L_E_T_<>'*'  AND F1_DOC='"+cNumNF+"' AND F1_SERIE='"+cSerNF+"' "
cQuery+="  AND NOT EXISTS (SELECT F2_DOC FROM SF2"+cEmpDes+"0  SF2 WHERE F2_FILIAL='"+cFilDes+"' AND F2_DOC=F1_DOC AND F1_SERIE=F2_SERIE AND F1_FORNECE=F2_CLIENTE AND F1_LOJA=F2_LOJA AND SF2.D_E_L_E_T_<>'*') "
cQuery+="   AND D1_COD NOT IN " 
cQuery+="   	('20.50.10', "     
cQuery+="   	'20.55.08',  "   
cQuery+="   	'20.55.104', "  
cQuery+="   	'20.55.12',  "    
cQuery+="   	'20.80.20','20.60.36') AND D1_COD NOT LIKE '%-SE' "       
cQuery+="  ORDER BY F1_DOC, F1_SERIE, D1_ITEM "
                       
If !Empty(Select("VED"))
	dbSelectArea("VED")
	dbCloseArea()
Endif

TCQuery cQuery NEW ALIAS "VED"

TCSetField("VED","F1_EMISSAO","D",08,0)

Begin Transaction

dDataBASE:=VED->F1_EMISSAO

aCabec := {{"C5_TIPO"    ,"B"            ,Nil},;
{"C5_CLIENTE" ,VED->F1_FORNECE 			,Nil},;
{"C5_LOJACLI" ,VED->F1_LOJA 			,Nil},;
{"C5_CONDPAG" ,"999" 					,Nil}}
///{"C5_TABELA"  ,"STD"  					,Nil}}
cItem:="00"

While VED->(!EOF())	
	///	cItem   :=Soma1(cItem)
	cQuery:=" SELECT B6_IDENT FROM SB6"+cEmpDes+"0 SB6 WHERE B6_FILIAL='01' AND B6_DOC='"+VED->D1_NFORI+"' AND B6_SERIE='"+VED->D1_SERIORI+"' AND SB6.D_E_L_E_T_<>'*' AND B6_PRODUTO='"+VED->D1_COD+"' AND B6_SALDO>="+STR(VED->D1_QUANT,10,2)+" "

	If !Empty(Select("VED2"))
		dbSelectArea("VED2")
		dbCloseArea()
	Endif
	
	TCQuery cQuery NEW ALIAS "VED2"


	cItem:=Soma1(cItem)
	aItem := {{"C6_PRODUTO",VED->D1_COD			,Nil},;
	{"C6_ITEM",				cItem				,".T."},;
	{"C6_OPER",				"  "				,".T."},;
	{"C6_IDENTB6",			VED2->B6_IDENT 		,".T."},;
	{"C6_NFORI",			VED->D1_NFORI 		,".T."},;
	{"C6_SERIORI",			VED->D1_SERIORI 	,".T."},;
	{"C6_ITEMORI",			VED->D1_ITEMORI 	,".T."},;
	{"C6_PRUNIT",			VED->D1_VUNIT 		,".T."},;
	{"C6_QTDVEN",			VED->D1_QUANT 		,".T."},;
	{"C6_PRCVEN",			VED->D1_VUNIT 		,".T."},;
	{"C6_VALOR",			ROUND(VED->D1_QUANT*VED->D1_VUNIT,2),NIL},;
	{"C6_QTDLIB",			VED->D1_QUANT 		,".T."},;
	{"C6_TES",				cTes 				,Nil}}


	
	aadd(aItens,aItem)
	VED->(DBSKIP())		

END

MSExecAuto({|x,y,z| MATA410(x,y,z)},aCabec,aItens,3)

If lMsErroAuto
	DisarmTransaction()
	MostraErro()
/*
	cErro := ""
	aErro := GetAutoGRLog()
	For i := 1 To Len(aErro)
		cErro += aErro[i] + Chr(13)+Chr(10)
	Next i
	Conout(CERRO)
*/
///	u_VDEnvMail(cErro,"Erro na geracao da NF de Saida SERVITEC (PEDIDO)- "+cNumNF," cpd@vedamotors.com.br ; contabil@vedamotors.com.br ",,,"SF1SERVITEC")

Else
	cPedido:=SC5->C5_NUM
	
	SC5->(dbSetOrder(1)) //C9_FILIAL+C9_PEDIDO+C9_ITEM+C9_SEQUEN
	SC5->(dbSeek(xFilial("SC5")+cPedido))
	
	SA1->(dbSetOrder(1)) //C9_FILIAL+C9_PEDIDO+C9_ITEM+C9_SEQUEN
	SA1->(dbSeek(xFilial("SA1")+SC5->(C5_CLIENTE+C5_LOJACLI)))
	
	SC9->(dbSetOrder(1)) //C9_FILIAL+C9_PEDIDO+C9_ITEM+C9_SEQUEN
	SC9->(dbSeek(xFilial("SC9") + SC5->C5_Num))
	
	SC6->(dbSetOrder(1)) //C6_FILIAL+C6_NUM+C6_ITEM+C6_PRODUTO
	SC6->(dbSeek(xFilial("SC6")+SC9->(C9_Pedido+C9_Item+C9_Produto)))
	
	SB1->(dbSetOrder(1)) //B1_FILIAL+B1_COD
	SB1->(dbSeek(xFilial("SB1")+SC6->C6_Produto))
	
	SF4->(dbSetOrder(1)) //F4_FILIAL+F4_CODIGO
	SF4->(dbSeek(xFilial("SF4")+SC6->C6_Tes))
	
	aPedidos:={}
	While SC9->(!Eof()) .And. SC9->(C9_Filial+C9_Pedido) == xFilial("SC9")+SC5->C5_Num
		
		If  Empty(SC9->C9_NFISCAL)

			SC6->(dbSetOrder(1)) //C6_FILIAL+C6_NUM+C6_ITEM+C6_PRODUTO
			SC6->(dbSeek(xFilial("SC6")+SC9->(C9_Pedido+C9_Item+C9_Produto)))
			
			SE4->(dbSetOrder(1)) //E4_FILIAL+E4_CODIGO
			SE4->(dbSeek(xFilial("SE4")+SC5->C5_CondPag))
			
			SB1->(dbSetOrder(1)) //B1_FILIAL+B1_COD
			SB1->(dbSeek(xFilial("SB1")+SC6->C6_Produto))
			
			SB2->(dbSetOrder(1)) //B2_FILIAL+B2_COD+B2_LOCAL
			SB2->(dbSeek(xFilial("SB2")+SC6->(C6_Produto+C6_Local)))
			
			SF4->(dbSetOrder(1)) //F4_FILIAL+F4_CODIGO
			SF4->(dbSeek(xFilial("SF4")+SC6->C6_Tes))
			
			aAdd(aPedidos,{SC9->C9_Pedido,;
			SC9->C9_Item,;
			SC9->C9_Sequen,;
			SC9->C9_QtdLib,;
			SC9->C9_PrcVen,;
			SC9->C9_Produto,;
			.F.,;
			SC9->(Recno()),;
			SC5->(Recno()),;
			SC6->(Recno()),;
			SE4->(Recno()),;
			SB1->(Recno()),;
			SB2->(Recno()),;
			SF4->(Recno())})
			
		Endif
		SC9->(dbSkip())
		
	End
	//Ordena os pedidos para faturar
	
	If Len(aPedidos)>0
		
		aSort(aPedidos,,,{|x, y| x[1]+x[2]+x[3] < y[1]+y[2]+y[3]})
		
		Private __cNSerie := "100"
		Private __cNDocVd := cNumNF
		//+------------------------------------------------+
		//|            Geração da nota fiscal              |
		//+------------------------------------------------+
		
		Conout("Chamada Inicio geração NF "+FunName()+"  "+Time())
		cNFiscal := MaPvlNfs(aPedidos,__cNSerie,.F.,.F.,.F.,.T.,.F.,0,0,.T.,.F.,"")
		Conout("Chamada Final geração NF "+FunName()+"  "+Time())
		
		If Empty(cNFiscal)
			disarmTransaction()
			dbUnlockAll()
			Conout( "Não foi possível faturar o pedido!"+aPedidos[1][1]+" Função "+FunName()+" Hora "+Time())
		EndIf
		
	Else                                                                                                     
		disarmTransaction()
		Conout( "Não foi possível faturar o pedido!"+aPedidos[1][1]+" Função "+FunName()+" Hora "+Time())
	EndIf

	
EndIf

End Transaction

Return !lMsErroAuto


User Function VDImpF1()
***********************
Local cQuery:=" "
Local cPerg:="VDImpF1"

If cEmpAnt<>"99"
	Alert("Esta função é de uso exclusivo da empresa 99 (TESTE Servitec).")
	Return
Endif


fAjusSX1(cPerg)

If Pergunte(cPerg,.T.)

	cQuery+=" SELECT DISTINCT F1_DOC, F1_SERIE, F1_FORNECE, F1_LOJA "  
	cQuery+=" FROM SF1010 SF1 "
	cQuery+=" INNER JOIN SD1010 SD1 ON D1_FILIAL=F1_FILIAL AND D1_DOC=F1_DOC AND D1_SERIE=F1_SERIE AND D1_FORNECE=F1_FORNECE AND D1_SERIE=F1_SERIE AND SD1.D_E_L_E_T_<>'*' "
	cQuery+=" INNER JOIN SF4010 SF4 ON F4_FILIAL=' ' AND F4_CODIGO=D1_TES AND SF4.D_E_L_E_T_<>'*' AND F4_PODER3='D' " 
	cQuery+=" WHERE "
	cQuery+=" F1_FILIAL='01' AND F1_FORNECE='005720' AND " 
	cQuery+=" SF1.D_E_L_E_T_<>'*'  AND "
	cQuery+=" F1_DOC BETWEEN '"+mv_par01+"' AND '"+mv_par02+"' AND "
	cQuery+=" F1_EMISSAO BETWEEN '"+Dtos(mv_par03)+"' AND '"+Dtos(mv_par04)+"' AND "
	cQuery+=" NOT EXISTS (SELECT F2_DOC FROM SF2990 SF2 WHERE F2_FILIAL='01' AND F2_DOC=F1_DOC AND F2_SERIE=F1_SERIE AND SF2.D_E_L_E_T_<>'*') "  

	If !Empty(Select("QRYSF1"))
		dbSelectArea("QRYSF1")
		dbCloseArea()
	Endif
	
	TCQuery cQuery NEW ALIAS "QRYSF1"
	
	While QRYSF1->(!Eof())

		MsgRun( "Aguarde", "Importando NF "+QRYSF1->F1_DOC, {|| U_VdImpSF1("01","99","01", "01",QRYSF1->F1_DOC,QRYSF1->F1_SERIE,QRYSF1->F1_FORNECE,QRYSF1->F1_LOJA) } ) 
		///VdImpSF1(cEmpOri,cEmpDes,cFilOri, cFilDes,cNumNF,cSerNF,cCliente,cLoja)
		QRYSF1->(DBSkip())
	End

	


Endif


Return




Static Function fAjusSX1(cPerg)
********************************
Local aArea := GetArea()                                                                         '
Local aHelpPor:={}
Local aHelpEng:={}
Local aHelpSpa:={}

aadd(aHelpEng,"");aadd(aHelpEng,"")
aadd(aHelpSpa,"");aadd(aHelpSpa,"")

aadd(aHelpPor,"Documento Inicial");aadd(aHelpPor,"")
U_XPutSx1(cPerg,"01","Documento de"			,"","","mv_ch1","C",9,0,1,"G","",""	,"","","mv_par01","","","","","","","","","","","","","","","","",aHelpPor,aHelpEng,aHelpSpa)

aadd(aHelpPor,"Documento Final");aadd(aHelpPor,"")
U_XPutSx1(cPerg,"02","Documento Ate"			,"","","mv_ch2","C",9,0,1,"G","",""	,"","","mv_par02","","","","","","","","","","","","","","","","",aHelpPor,aHelpEng,aHelpSpa)

aadd(aHelpPor,"Emissao Inicial");aadd(aHelpPor,"")
U_XPutSx1(cPerg,"03","Emissao de"			,"","","mv_ch3","D",8,0,1,"G","",""	,"","","mv_par02","","","","","","","","","","","","","","","","",aHelpPor,aHelpEng,aHelpSpa)

aadd(aHelpPor,"Documento Final");aadd(aHelpPor,"")
U_XPutSx1(cPerg,"04","Emissao Ate"			,"","","mv_ch4","D",8,0,1,"G","",""	,"","","mv_par02","","","","","","","","","","","","","","","","",aHelpPor,aHelpEng,aHelpSpa)


Return





User function VdImpERR(cNumNf , cSerie , cCliente, cLoja)
********************************************************
Local cErro 			:= ""
Local aArea				:= getArea()
Local aAreaSB1			:= SB1->(getArea())
Local aAreaSC7			:= SC7->(getArea())
Local aAreaSD1			:= SD1->(getArea())
Local i					:= 0
Local cQuery			:= ""
Local cChaveD1			:= ""
Local cTesEntSV			:= "159"

Private aItens			:= {}
Private aItem			:= {}
Private aCab			:= {}

Private	lMsHelpAuto 	:= .T.
Private	lMsErroAuto 	:= .F.

cQuery:=" SELECT D2_DOC, D2_SERIE, F2_FILIAL, F2_DOC, F2_SERIE, F2_EMISSAO, F2_CLIENTE, F2_CHVNFE, F2_LOJA, F2_COND, D2_COD, D2_QUANT, D2_UM, D2_PRCVEN, D2_LOCAL, D2_FILIAL FROM SD2010 "
cQuery+="  INNER JOIN SF2010 ON F2_FILIAL=D2_FILIAL AND F2_DOC=D2_DOC AND F2_SERIE=D2_SERIE AND SF2010.D_E_L_E_T_<>'*' "
cQuery+="  WHERE "
cQuery+="  D2_FILIAL='03' AND D2_DOC IN ('001877') AND SD2010.D_E_L_E_T_<>'*'   "
cQuery+="  "
cQuery+="  ORDER BY D2_DOC, D2_SERIE "

If !Empty(Select("VED"))
	dbSelectArea("VED")
	dbCloseArea()
Endif

TCQuery cQuery NEW ALIAS "VED"

TCSetField("VED","F2_EMISSAO","D",08,0)

cDoc	:=""
cSer	:=""
aBlq:={}
While VED->(!Eof())
	
	If cDoc+cSer<>VED->D2_DOC+VED->D2_SERIE
		
		If !Empty(cDoc)
			MSExecAuto({|x,y,z| MATA103(x,y,z)} , aCab , aItens , 3)
			If lMsErroAuto
				cErro := ""
				aErro := GetAutoGRLog()
				For i := 1 To Len(aErro)
					cErro += aErro[i] + Chr(13)+Chr(10)
				Next i
				ALERT(CERRO)
			EndIf
		Endif
		cDoc:=VED->D2_DOC
		cSer:=VED->D2_SERIE

		For i:=1 to len(aBlq)
			SB1->(DBSetOrder(1))
			SB1->(DbSeek(xFilial('SB1') + aBlq[i]))
			Reclock("SB1",.F.)
			SB1->B1_MSBLQL:="1"
			SB1->(MSUnlock())
		Next i
		
		aCab:={}
		aBlq:={}
		AAdd( aCab, { "F1_FILIAL"     	, VED->F2_FILIAL 		, Nil } )	// FILIAL NF : Obrigatorio
		AAdd( aCab, { "F1_TIPO"   		, "N"					, Nil } )	// Tipo da NF   : Obrigatorio
		AAdd( aCab, { "F1_FORMUL"   	, "N"					, Nil } )	// Tipo da NF   : Obrigatorio
		AAdd( aCab, { "F1_DOC"    		, VED->F2_DOC			, Nil } )	// Numero da NF : Obrigatorio
		AAdd( aCab, { "F1_SERIE"  		, VED->F2_SERIE			, Nil } )	// Serie da NF  : Obrigatorio
		AAdd( aCab, { "F1_EMISSAO"		, VED->F2_EMISSAO 	 	, Nil } )	// Emissao da NF        : Obrigatorio
		AAdd( aCab, { "F1_FORNECE"		, "000487"  		, Nil } )	// Codigo do Fornecedor : Obrigatorio
		AAdd( aCab, { "F1_LOJA"   		, "03"			, Nil } )	// Loja do Fornecedor   : Obrigatorio
		///		AAdd( aCab, { "F1_COND"   		, VED->F2_COND    	  	, Nil } )	// Condicao do Fornecedor
		AAdd( aCab, { "F1_ESPECIE"		, "SPED"				, Nil } )  	// Especie
		AAdd( aCab, { "F1_CHVNFE"		, VED->F2_CHVNFE		, Nil } )  	// chave eletronica
		
		aItens:={}
		
	Endif
	
	aItem := {}
	SB1->(DBSetOrder(1))
	SB1->(DbSeek(xFilial('SB1') + VED->D2_COD))
	If SB1->B1_MSBLQL=="1"
		aadd(aBlq,SB1->B1_COD)
		Reclock("SB1",.F.)
		SB1->B1_MSBLQL:=" "
		SB1->(MSUnlock())
	Endif
	AAdd( aItem, { "D1_FILIAL"  , VED->D2_FILIAL    , Nil })
	AAdd( aItem, { "D1_COD"    	, VED->D2_COD	   , Nil })
	AAdd( aItem, { "D1_UM"     	, VED->D2_UM 		, Nil })
	AAdd( aItem, { "D1_QUANT"  	, VED->D2_QUANT		, Nil })
	AAdd( aItem, { "D1_VUNIT"  	, VED->D2_PRCVEN	, Nil })
	AAdd( aItem, { "D1_TOTAL"  	, VED->D2_PRCVEN*VED->D2_QUANT		, Nil })  ///comentado pois estava apresentando erro 12/05/2014 */
	AAdd( aItem, { "D1_LOCAL"  	, VED->D2_LOCAL  	, Nil })
	AAdd( aItem, { "D1_TES" 	, cTesEntSV			, Nil })
	AAdd( aItem, { "D1_TOTAL"  	, VED->D2_PRCVEN*VED->D2_QUANT		, Nil })  ///comentado pois estava apresentando erro 12/05/2014 */
		
	SB2->(DBSetOrder(1))
	If !SB2->(DBSeek(xFilial("SB2")+VED->D2_COD+VED->D2_LOCAL))
		CriaSB2(VED->D2_COD,VED->D2_LOCAL)
	Endif
	
	AAdd(aItens , aItem)
	VED->(DbSkip())
	
End

If !Empty(cDoc)
	MSExecAuto({|x,y,z| MATA103(x,y,z)} , aCab , aItens , 3)
			If lMsErroAuto
				cErro := ""
				aErro := GetAutoGRLog()
				For i := 1 To Len(aErro)
					cErro += aErro[i] + Chr(13)+Chr(10)
				Next i
				ALERT(CERRO)
				///				MostraErro()
			EndIf

		For i:=1 to len(aBlq)
			SB1->(DBSetOrder(1))
			SB1->(DbSeek(xFilial('SB1') + aBlq[i]))
			Reclock("SB1",.F.)
			SB1->B1_MSBLQL:="1"
			SB1->(MSUnlock())
		Next i

Endif


RestArea(aAreaSB1)
RestArea(aAreaSD1)
RestArea(aArea)

Return !lMsErroAuto





