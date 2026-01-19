#include "rwmake.ch"
#include "PROTHEUS.ch"
#include "topconn.ch"


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED50D บ Autor ณ Adriano               บ Data ณ  25/01/07   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Impressao de Etiqueta de codigo de barras                  บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Sigafat                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/


User Function VED50D(cEtiq, nPeso, cAgreg) //teste
******************************************

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Declaracao de variaveis                                                 ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู

Private cPerg  := "VED50DA"

Default cEtiq:=""
Default nPeso:=0
Default cAgreg:="0001"

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Verifica as perguntas selecionadas                                      ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู

ValidPerg()

If !Empty(cEtiq)
	SetMVValue(cPerg, "MV_PAR01", cNum)
	SetMVValue(cPerg, "MV_PAR03", 1)
	SetMVValue(cPerg, "MV_PAR06", " ")
	SetMVValue(cPerg, "MV_PAR07", " ")
	SetMVValue(cPerg, "MV_PAR08", 0)
	SetMVValue(cPerg, "MV_PAR09", " ")
	SetMVValue(cPerg, "MV_PAR10", " ")
Endif

If(Pergunte(cPerg,.T.))
    
    If Empty(mv_par06) .and. Empty(cEtiq)
       Aviso("Inconsist๊ncia","Numero da etiqueta obrigat๓rio (Informe o parโmetro Caixa)!",{"Voltar"})
       //Loop
    Endif

    If !Empty(mv_par06)
	   
	   cEtiq:=mv_par06
	   
	   If Empty(mv_par07)
	   		cAgreg:="0001"
	   Else
	   		cAgreg:=MV_PAR07
	   Endif

	   cQuery:=" SELECT TOP 1 Z06_CAIXA FROM "+RetSqlTab("Z06")+" WHERE "+RetSqlCond("Z06")+" AND  ( Z06_AGREG='"+cAgreg+"' OR Z06_AGREG=' ') AND Z06_PEDIDO='"+mv_par01+"' AND ( Z06_PRODCX = ' ' OR Z06_PESOL=0 OR Z06_PESOB=0 ) "
	
		If Select("QRYETQ") <> 0
			QRYETQ->(dbCloseArea())
		Endif
		
		TCQUERY cQuery NEW ALIAS "QRYETQ"
		
		If 	QRYETQ->(!Eof()) 
            Alert("Caixa nใo finalizada pelo processo de separa็ใo! Favor finalizar a caixa na rotina de separa็ใo de pedidos.")
			QRYETQ->(dbCloseArea())
			Return
		Endif

		QRYETQ->(dbCloseArea())

	   If mv_par08==0
		   cQuery:=" SELECT TOP 1 Z06_PESOB FROM "+RetSqlTab("Z06")+" WHERE "+RetSqlCond("Z06")+" AND Z06_CAIXA='"+cEtiq+"' AND ( Z06_AGREG='"+cAgreg+"' OR Z06_AGREG=' ') AND Z06_PEDIDO='"+mv_par01+"'"
		
			If Select("QRYETQ") <> 0
				QRYETQ->(dbCloseArea())
			Endif
			
			TCQUERY cQuery NEW ALIAS "QRYETQ"
			
			If 	QRYETQ->Z06_PESOB<>0 
		   		nPeso:=QRYETQ->Z06_PESOB
			Endif
			
			QRYETQ->(dbCloseArea())
		Else
	   		nPeso:=mv_par08
		Endif
	Endif  
	
	_Eti(cEtiq,nPeso,cAgreg)  
EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED50D    บAutor  ณMicrosiga           บ Data ณ  04/12/16   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function _Eti(cEtiq,nPeso,cAgreg)
****************************************
Local cCliente	 := Space(6)
Local cLoja   	 := Space(2)
Local cTransp 	 := Space(6)
Local cNome 	 := Space(60)
Local cEnd		 := Space(37)
Local cBairro	 := Space(30)
Local cMun     	 := Space(30)
Local cEst     	 := Space(2)
Local cCep		 := Space(8)
Local cTel		 := Space(15)
Local cNomeTrans := Space(50)
Local cNomeRedes := Space(50)
Local cInvoice := Space(10)
Local cPo := Space(10)
Local i,_x

Local aEmpresa:=FWSM0Util():GetSM0Data()
//***********************************************************************************************************************
_cPorta := "LPT1:9600,n,8,1"
//_cPorta := "USB001:001,n,8,1"
If mv_par05 = 1         
	MSCBPRINTER("ARGOX",_cPorta,Nil,) //Seta tipo de impressora	
EndIf
MSCBCHKSTATUS(.F.)

/* C2 Consultoria - alterar para imprimir 1 a 1 */

If !Empty(cEtiq)
   mv_par03:=1
Endif

for _x := 1 to mv_par03
	MSCBBEGIN(1,4) //Inicio da Imagem da Etiqueta
	
    If !Empty(mv_par09)
		cTransp	 := MV_PAR09
		cRedesp	 := MV_PAR10
	Endif	

	dbSelectArea("SC5")
	dbSetOrder(1)
	dbGoTop()

	If dbSeek(xFilial("SC5")+mv_par01,.T.)
		cCliente := SC5->C5_CLIENTE  
		cLoja	 := SC5->C5_LOJACLI 
		If Empty(mv_par09)
			cTransp	 := SC5->C5_TRANSP
			cRedesp	 := SC5->C5_REDESP  
		Endif
		cInvoice:=SC5->C5_INVOICE
		cPo:=SC5->C5_PO
	Endif
	
	If mv_par04 == 1 //Modelo de Etiqueta = Normal
		dbSelectArea("SA1")
		dbSetOrder(1)
		dbGoTop()
	 	If dbSeek(xFilial("SA1")+cCliente+cLoja,.T.)
			cNome  := SubStr(SA1->A1_NOME,1,60)
	   		cEnd   := SubStr(SA1->A1_ENDENT,1,37)  
	   			   		
			If SA1->A1_EST == 'EX' //INTERNACIONAL
			   cMun   := SubStr(SA1->A1_MUN,1,30)  
			   cBairro:= SubStr(SA1->A1_BAIRRO,1,30)  
			Else
			   cMun:= SubStr(SA1->A1_MUNE,1,30)  
			   cBairro:= SubStr(SA1->A1_BAIRROE,1,30)  
	   		EndIf
			
			cEst   := SubStr(SA1->A1_ESTE,1,2)
	   		cCep   := SubStr(SA1->A1_CEPE,1,8) 
	   		cTel   := SubStr(SA1->A1_TEL,1,15)   
		Endif
		dbSelectArea("SA4")
		dbSetOrder(1)
		If dbSeek(xFilial("SA4")+cTransp,.T.)
	   		cNomeTrans  := SubStr(SA4->A4_NOME,1,50)
		Endif		
		If dbSeek(xFilial("SA4")+cRedesp,.T.)
	   		cNomeRedes  := SubStr(SA4->A4_NOME,1,50)
		Endif		

		cNome 		:= ALLTRIM(cNome)+space		(60-len(alltrim(cNome)))+"."
		cEnd 		:= ALLTRIM(cEnd)+space		(37-len(alltrim(cEnd)))+"."
		cBairro 	:= ALLTRIM(cBairro)+space	(30-len(alltrim(cBairro)))+"." 
///		cMun   		:= ALLTRIM(cMun)+space		(30-len(alltrim(cMun)))+"."
		cMun   		:= ALLTRIM(cMun)
///		cEst   		:= ALLTRIM(cEst)+space		(2-len(alltrim(cEst)))+"."
		cEst   		:= ALLTRIM(cEst)
//		cCep   		:= ALLTRIM(cCep)+space		(8-len(alltrim(cCep)))+"."
		cCep   		:= ALLTRIM(cCep)
///		cTel 		:= ALLTRIM(cTel)+space		(15-len(alltrim(cTel)))+"."
		cTel 		:= ALLTRIM(cTel)
		cNomeTrans 	:= ALLTRIM(cNomeTrans)+space(50-len(alltrim(cNomeTrans)))+"."
	Endif
	
	If mv_par05 == 1 // ARGOX - RABBIT
		If mv_par04 == 1 //INICIO ETIQUETA Normal
			If mv_par02 == 1
				
				If(aEmpresa[1][2]=="02")
					MSCBSAY(085,193,AllTrim(aEmpresa[5][2])/*"VEDAMOTORS COMPONENTES TECNICOS LTDA"*/, 	"R","5","001,002") 
				Else
					MSCBSAY(085,193,AllTrim(aEmpresa[5][2])/*"VEDAMOTORS COMPONENTES TECNICOS LTDA"*/, 	"R","6","001,002") 
				EndIf
								
				MSCBSAY(080,193,"Destinatario:",							"R","2","001,002")
				MSCBSAY(070,193,cNome,										"R","4","001,002") 
	   			MSCBSAY(062,193,"Endereco: "+" "+cEnd,						"R","2","001,002")
	   			MSCBSAY(062,070,"Bairro: "+" "+cBairro,						"R","2","001,002") 
	   			
				If (SA1->A1_EST == 'EX') //internacional
					MSCBSAY(047,193,"Cidade: "+" "+cMun,			"R","4","001,002") 
				Else
					MSCBSAY(047,193,"Cidade/UF: "+" "+cMun+" / "+cEst,			"R","4","001,002") 
				EndIf
	   			
				MSCBSAY(054,070,"CEP: "+" "+cCep,					   		"R","2","001,002") 
	   			MSCBSAY(054,040,"Fone: "+" "+cTel,							"R","2","001,002") 
	   			MSCBSAYBAR(07,193,AllTrim(mv_par01),						"R","E", 12,.F.,.T.,,,4,2,.F.) //monta codigo de barras caixa     			
	   			If !Empty(cNomeTrans)
	   				MSCBSAY(038,193,"Transp.: "+" "+cNomeTrans,					"R","2","001,002")
	   			Endif
				
				If(cInvoice<>"" .and. !Empty(cInvoice))
					MSCBSAY(14,165,"INVOICE: "+cInvoice,					"R","3","001,002")
				EndIf

				If(cPo<>"" .and. !Empty(cPo))
					MSCBSAY(07,165,"PO: "+cPo,					"R","3","001,002")
				EndIF

	   			If !Empty(cNomeRedes)
	   				MSCBSAY(038,103,"Redesp.: "+" "+cNomeRedes,					"R","2","001,002")
                Endif
	   			If !Empty(cEtiq)
	   				MSCBSAY(25,193,"Caixa: "+alltrim(cEtiq),				"R","4","001,002")  					   				   			   				   			   	   			  
	   				MSCBSAY(25,133,"Peso : "+alltrim(Transf(nPeso,"@E 9,999.99")),				"R","4","001,002")  					   				   			   				   			   	   			  
	   				MSCBSAY(25,080,"Seq. : "+alltrim(cAgreg),				"R","4","001,002")  					   				   			   				   			   	   			  
	   			Else	
	   				MSCBSAY(25,090,alltrim(str(_x,5))+'/'+alltrim(str(mv_par03,5)),									"R","6","001,002")  					   				   			   				   			   	   			  
	   			Endif
	   			MSCBSAY(07,090,(mv_par01),									"R","6","001,002")  					   				   			   				   			   	   			  
	   			MSCBSAY(07,030,Dtoc(dDatabase),								"R","3","001,002")	   			
			Else
				If(aEmpresa[1][2]=="02")
					MSCBSAY(085,193,AllTrim(aEmpresa[5][2])/*"VEDAMOTORS COMPONENTES TECNICOS LTDA"*/, 	"R","5","001,002") 
				Else
					MSCBSAY(085,193,AllTrim(aEmpresa[5][2])/*"VEDAMOTORS COMPONENTES TECNICOS LTDA"*/, 	"R","6","001,002") 
				EndIf

				MSCBSAY(080,193,"Addressee:",								"R","2","001,002")
				MSCBSAY(070,193,cNome,										"R","4","001,002") 
	   			MSCBSAY(065,193,"Address: "+" "+cEnd,						"R","2","001,002")
				MSCBSAY(065,080,"Neighborhood: "+" "+cBairro,				"R","2","001,002") 
	   			MSCBSAY(060,193,"City: "+" "+cMun,							"R","2","001,002") 
	   			MSCBSAY(060,080,"ZIP Code: "+" "+cCep,					   	"R","2","001,002") 
	   			MSCBSAY(055,193,"Phone: "+" "+cTel,							"R","2","001,002") 
	   			//MSCBSAYBAR(07,193,AllTrim(mv_par01),						"R","E",12,.F.,.T.,,,4,2,.F.) //monta codigo de barras caixa     			
				MSCBSAYBAR(07,193,AllTrim(mv_par01),						"R","E",12,.F.,.T.,,,4,2,.F.) //monta codigo de barras caixa     			

				If(cInvoice<>"" .and. !Empty(cInvoice))
					MSCBSAY(14,165,"INVOICE: "+cInvoice,					"R","3","001,002")
				EndIf

				If(cPo<>"" .and. !Empty(cPo))
					MSCBSAY(07,165,"PO: "+cPo,					"R","3","001,002")
				EndIf

	   			If !Empty(cEtiq)
	   				MSCBSAY(25,193,"Box  : "+alltrim(cEtiq),				"R","4","001,002")  					   				   			   				   			   	   			  
	   				MSCBSAY(25,133,"Weight : "+alltrim(Transf(nPeso,"@E 9,999.99")),				"R","4","001,002")  					   				   			   				   			   	   			  
	   				MSCBSAY(25,080,"Seq. : "+alltrim(cAgreg),				"R","4","001,002")  					   				   			   				   			   	   			  
	   			Else	
	   				MSCBSAY(25,090,alltrim(str(_x,5))+'/'+alltrim(str(mv_par03,5)),									"R","6","001,002")  					   				   			   				   			   	   			  
	   			Endif

	   			MSCBSAY(07,090,(mv_par01),									"R","6","001,002")  
	   			MSCBSAY(07,030,Dtoc(dDatabase),								"R","3","001,002")	   				   				   			
			Endif
		Endif
	Endif
	cResult := MSCBEND()
	MemoWrit('VED50D',cResult)
Next

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบFuno    ณVALIDPERG บ Autor ณ AP5 IDE            บ Data ณ  16/04/02   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescrio ณ Verifica a existencia das perguntas criando-as caso seja   บฑฑ
ฑฑบ          ณ necessario (caso nao existam).                             บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Programa principal                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/

Static Function ValidPerg

Local _sAlias := Alias()
Local aRegs := {}
Local i,j

dbSelectArea("SX1")
dbSetOrder(1)
cPerg := PADR(cPerg,10)

aAdd(aRegs,{cPerg,"01","Pedido"      	,"","","mv_ch1","C",15,0,0,"G","","mv_par01",""           ,"","","","",""            ,"","","","",""        ,"","","","",""         ,"","","","","","","","","SC5"})
aAdd(aRegs,{cPerg,"02","Imp.Idioma"   	,"","","mv_ch2","N",01,1,0,"C","","mv_par02","Portugues"     ,"","","","","Ingles"    ,"","","","","","","","","","","","","","","","","","",""   })
aAdd(aRegs,{cPerg,"03","Nr. Etiquetas"	,"","","mv_ch3","N",04,0,0,"G","","mv_par03",""           ,"","","","",""            ,"","","","",""        ,"","","","",""         ,"","","","","","","","",""   })
aAdd(aRegs,{cPerg,"04","Modelo Etiq. "	,"","","mv_ch4","N",01,0,0,"C","","mv_par04","Normal"   ,"","","","",""    ,"","","","",""    ,"","","","",""         ,"","","","","","","","",""   })
aAdd(aRegs,{cPerg,"05","Impressora "	,"","","mv_ch5","N",01,0,0,"C","","mv_par05","ARGOX","","","","","","","","","",""        ,"","","","",""        ,"","","","","","","","",""    })
aAdd(aRegs,{cPerg,"06","Caixa"  		,"","","mv_ch6","C",04,0,0,"G","","mv_par06",""           ,"","","","",""            ,"","","","",""        ,"","","","",""         ,"","","","","","","","",""   })
aAdd(aRegs,{cPerg,"07","Sequencia"  	,"","","mv_ch7","C",04,0,0,"G","","mv_par07",""           ,"","","","",""            ,"","","","",""        ,"","","","",""         ,"","","","","","","","",""   })
aAdd(aRegs,{cPerg,"08","Peso		"  	,"","","mv_ch8","N",08,3,0,"G","","mv_par08",""           ,"","","","",""            ,"","","","",""        ,"","","","",""         ,"","","","","","","","",""   })
aAdd(aRegs,{cPerg,"09","Transportadora" ,"","","mv_ch9","C",06,0,0,"G","","mv_par09",""           ,"","","","",""            ,"","","","",""        ,"","","","",""         ,"","","","","","","","","SA4"})
aAdd(aRegs,{cPerg,"10","Redespacho"     ,"","","mv_cha","C",06,0,0,"G","","mv_par10",""           ,"","","","",""            ,"","","","",""        ,"","","","",""         ,"","","","","","","","","SA4"})


For i:=1 to Len(aRegs)                                                                                                                                                                                                                                                                                            
	If !dbSeek(cPerg+aRegs[i,2])
		RecLock("SX1",.T.)
		For j:=1 to FCount()
			If j <= Len(aRegs[i])
				FieldPut(j,aRegs[i,j])
			Endif
		Next
		MsUnlock()
	Endif
Next

dbSelectArea(_sAlias)

Return
