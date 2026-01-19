#include "rwmake.ch"                             

User Function VEDX50D( _numPed) //teste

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

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Declaracao de variaveis                                                 ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู

Private cPerg  := "VED50D"

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Verifica as perguntas selecionadas                                      ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู

//ValidPerg()

if ValType( _numPed ) <> "U"
	Pergunte(cPerg, .F.)
	if alltrim(PROFALIAS->P_PROG) == 'VED50D'
		PROFALIAS->(RECLOCK('PROFALIAS',.F.))
		PROFALIAS->P_DEFS := SUBSTR(PROFALIAS->P_DEFS,1,4)+_numPed+SUBSTR(PROFALIAS->P_DEFS,11,200)
		PROFALIAS->(MSUNLOCK())
	endif
	MV_PAR01 := _numPed
	//Pergunte(cPerg,.T.)
	//return
endif


bT:=.F.
While !bT
	If Pergunte(cPerg,.T.)
		_Eti()  
	Else
		bT:=.T.
	Endif      
EndDo

Return

Static Function _Eti()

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

//***********************************************************************************************************************
_cPorta := "LPT1:9600,n,8,1"
If mv_par05 = 1         
	MSCBPRINTER("ARGOX",_cPorta,Nil,) //Seta tipo de impressora	
EndIf
MSCBCHKSTATUS(.F.)
MSCBBEGIN(mv_par03,4) //Inicio da Imagem da Etiqueta

dbSelectArea("SC5")
dbSetOrder(1)
dbGoTop()
If dbSeek(xFilial("SC5")+mv_par01,.T.)
	cCliente := SC5->C5_CLIENTE  
	cLoja	 := SC5->C5_LOJACLI 
	cTransp	 := SC5->C5_TRANSP
Endif

If mv_par04 == 1 //Modelo de Etiqueta = Normal
	dbSelectArea("SA1")
	dbSetOrder(1)
	dbGoTop()
 	If dbSeek(xFilial("SA1")+cCliente+cLoja,.T.)
		cNome  := SubStr(SA1->A1_NOME,1,60)
   		cEnd   := SubStr(SA1->A1_END,1,37)  
   		cBairro   := SubStr(SA1->A1_BAIRRO,1,30)  
   		cMun   := SubStr(SA1->A1_MUN,1,30)  
   		cEst   := SubStr(SA1->A1_EST,1,2)
   		cCep   := SubStr(SA1->A1_CEP,1,8) 
   		cTel   := SubStr(SA1->A1_TEL,1,15)   
	Endif
	dbSelectArea("SA4")
	dbSetOrder(1)
	dbGoTop()
	If dbSeek(xFilial("SA4")+cTransp,.T.)
   		cNomeTrans  := SubStr(SA4->A4_NOME,1,50)
	Endif		
	cNome 		:= ALLTRIM(cNome)+space		(60-len(alltrim(cNome)))+"."
	cEnd 		:= ALLTRIM(cEnd)+space		(37-len(alltrim(cEnd)))+"."
	cBairro 	:= ALLTRIM(cBairro)+space	(30-len(alltrim(cBairro)))+"." 
	cMun   		:= ALLTRIM(cMun)+space		(30-len(alltrim(cMun)))+"."
	cEst   		:= ALLTRIM(cEst)+space		(2-len(alltrim(cEst)))+"."
	cCep   		:= ALLTRIM(cCep)+space		(8-len(alltrim(cCep)))+"."
	cTel 		:= ALLTRIM(cTel)+space		(15-len(alltrim(cTel)))+"."
	cNomeTrans 	:= ALLTRIM(cNomeTrans)+space(50-len(alltrim(cNomeTrans)))+"."
Endif

If mv_par05 == 1 // ARGOX - RABBIT
	If mv_par04 == 1 //INICIO ETIQUETA Normal
		If mv_par02 == 1
			MSCBSAY(085,193,"VEDAMOTORS IND. E COM. DE JUNTAS LTDA",	"R","6","001,002") 
			MSCBSAY(080,193,"Destinatario:",							"R","2","001,002")
			MSCBSAY(070,193,cNome,										"R","4","001,002") 
   			MSCBSAY(062,193,"Endereco: "+" "+cEnd,						"R","2","001,002")
   			MSCBSAY(062,070,"Bairro: "+" "+cBairro,						"R","2","001,002") 
   			MSCBSAY(054,193,"Cidade/UF: "+" "+cMun+" / "+cEst,			"R","4","001,002") 
   			MSCBSAY(054,070,"CEP: "+" "+cCep,					   		"R","2","001,002") 
   			MSCBSAY(054,055,"Fone: "+" "+cTel,							"R","2","001,002") 
   			//MSCBSAY(038,193,"Transportadora: ",							"R","2","001,002") 
   			//MSCBSAY(030,193,cNomeTrans,									"R","3","001,002")  
   			MSCBSAY(30,090,"CAIXA "+mv_par07,							"R","6","001,002")  					   				   			   				   			   	   			  
   			MSCBSAYBAR(07,193,AllTrim(mv_par01),						"R","E",12,.F.,.T.,,,4,2,.F.) //monta codigo de barras caixa     			
   			MSCBSAY(07,090,(mv_par01),									"R","6","001,002")  					   				   			   				   			   	   			  
   			MSCBSAY(07,030,Dtoc(dDatabase),								"R","3","001,002")	   			
		Else  			    
			MSCBSAY(090,193,"VEDAMOTORS IND. E COM. DE JUNTAS LTDA",	"R","6","001,002") 
			MSCBSAY(080,193,"Addressee:",								"R","2","001,002")
			MSCBSAY(070,193,cNome,										"R","4","001,002") 
   			MSCBSAY(065,193,"Address: "+" "+cEnd,						"R","2","001,002")
   			MSCBSAY(060,193,"City: "+" "+cMun,							"R","2","001,002") 
   			MSCBSAY(060,080,"ZIP Code: "+" "+cCep,					   	"R","2","001,002") 
   			MSCBSAY(055,193,"Phone: "+" "+cTel,							"R","2","001,002") 
   			//MSCBSAY(040,193,"Hauler: "+" "+cTransp,			   			"R","2","001,002") 
   			//MSCBSAY(025,19,cNomeTrans,									"R","4","001,002")  
   			MSCBSAY(30,090,"BOX "+mv_par07,								"R","6","001,002")  					   				   			   				   			   	   			  
   			MSCBSAYBAR(07,193,AllTrim(mv_par01),						"R","E",12,.F.,.T.,,,4,2,.F.) //monta codigo de barras caixa     			
   			MSCBSAY(07,090,(mv_par01),									"R","6","001,002")  
   			MSCBSAY(07,030,Dtoc(dDatabase),								"R","3","001,002")	   				   				   			
		Endif
	Endif
Endif
cResult := MSCBEND()
MemoWrit('VED50D',cResult)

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

aAdd(aRegs,{cPerg,"01","Pedido"      	,"","","mv_ch1","C",15,0,0,"G","","mv_par01",""           ,"","","","",""            ,"","","","",""        ,"","","","",""         ,"","","","","","","","","SB1"})
//aAdd(aRegs,{cPerg,"02","Nr.O.Produ็ใo"	,"","","mv_ch2","C",10,0,0,"G","","mv_par02",""           ,"","","","",""            ,"","","","",""        ,"","","","",""         ,"","","","","","","","",""   })
//aAdd(aRegs,{cPerg,"03","Quantidade Emb"	,"","","mv_ch3","C",15,0,0,"G","","mv_par03",""           ,"","","","",""            ,"","","","",""        ,"","","","",""         ,"","","","","","","","",""   })
aAdd(aRegs,{cPerg,"02","Imp.Idioma"   	,"","","mv_ch2","N",01,1,0,"C","","mv_par02","Portugues"     ,"","","","","Ingles"    ,"","","","","","","","","","","","","","","","","","",""   })
aAdd(aRegs,{cPerg,"03","Nr. Etiquetas"	,"","","mv_ch3","N",04,0,0,"G","","mv_par03",""           ,"","","","",""            ,"","","","",""        ,"","","","",""         ,"","","","","","","","",""   })
aAdd(aRegs,{cPerg,"04","Modelo Etiq. "	,"","","mv_ch4","N",01,0,0,"C","","mv_par04","Normal"   ,"","","","",""    ,"","","","",""    ,"","","","",""         ,"","","","","","","","",""   })
aAdd(aRegs,{cPerg,"05","Impressora "	,"","","mv_ch5","N",01,0,0,"C","","mv_par05","ARGOX","","","","","","","","","",""        ,"","","","",""        ,"","","","","","","","",""    })
//aAdd(aRegs,{cPerg,"08","Rota็ใo "	,"","","mv_ch8","N",01,0,0,"C","","mv_par08","Normal","","","","","Rotacionado","","","","",""        ,"","","","",""        ,"","","","","","","","",""    })
//aAdd(aRegs,{cPerg,"09","Cliente"	,"","","mv_ch9","N",01,0,0,"C","","mv_par09","","","","","","","","","","",""        ,"","","","",""        ,"","","","","","","","",""    })
//aAdd(aRegs,{cPerg,"10","Loja Cli. "	,"","","mv_cha","N",01,0,0,"C","","mv_par10","","","","","","","","","","",""        ,"","","","",""        ,"","","","","","","","",""    })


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