#include "rwmake.ch"

User Function VED050

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED50B บ Autor ณ Adriano               บ Data ณ  13/05/03   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Impressao de Etiqueta de codigo de barras                  บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Sigafat                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Declaracao de variaveis                                                 ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู

Private cPerg  := "VED050"

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Verifica as perguntas selecionadas                                      ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู

ValidPerg()
 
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

Local cDesc1 := Space(30)
Local cDesc2 := Space(30)
Local cDesc3 := Space(30)
Local cUM    := Space(2)
Local cLoc    := Space(15) 

_cPorta := "LPT1:9600,n,8,1"
If mv_par07 = 1
	MSCBPRINTER("ALLEGRO",_cPorta,Nil,) //Seta tipo de impressora
EndIf
If mv_par07 = 2
	MSCBPRINTER("Z105S-6",_cPorta,Nil,) //Seta tipo de impressora
EndIf
MSCBCHKSTATUS(.F.)
MSCBBEGIN(mv_par05,4) //Inicio da Imagem da Etiqueta

dbSelectArea("SB1")
dbSetOrder(1)
dbGoTop()
If dbSeek(xFilial("SB1")+mv_par01,.T.)
	cUM := SB1->B1_UM
	If mv_par04 == 1
		cDesc1 := SubStr(SB1->B1_DESING,1,45)
		cDesc2 := SubStr(SB1->B1_DESING,46,45)
		cDesc3 := SubStr(SB1->B1_DESING,92,45)
		cLoc := SubStr(SB1->B1_LOCFIS,1,15)      //Adicionado por Adriano
	Endif
	If mv_par04 == 2
		cDesc1 := SubStr(SB1->B1_DESESP,1,45)
		cDesc2 := SubStr(SB1->B1_DESESP,46,45)
		cDesc3 := SubStr(SB1->B1_DESESP,92,45)
		cLoc := SubStr(SB1->B1_LOCFIS,1,15)       //Adicionado por Adriano
	EndIf
	If mv_par04 == 3
		cDesc1 := SubStr(SB1->B1_DESITA,1,45)
		cDesc2 := SubStr(SB1->B1_DESITA,46,45)
		cDesc3 := SubStr(SB1->B1_DESITA,92,45)    
		cLoc := SubStr(SB1->B1_LOCFIS,1,15)       //Adicionado por Adriano
	EndIf
	If mv_par04 == 4
		cDesc1 := SubStr(SB1->B1_DESC,1,45)
		cDesc2 := SubStr(SB1->B1_DESC,46,45)
		cDesc3 := SubStr(SB1->B1_DESC,92,45)   
		cLoc := SubStr(SB1->B1_LOCFIS,1,15)       //Adicionado por Adriano
	EndIf
Endif
If mv_par07 == 1 // Alegro - prestige 400
	If mv_par06 == 1
		If mv_par04 == 4
			MSCBSAY(04,35,"Descricao","N","2","001,002") //Imprime Texto
			MSCBSAY(25,35,"Loc.","N","1","001,002") //Imprime Localiza็ใo Fํsica (Adicionado por Adriano)			
			MSCBSAY(38,35,"Num. O.F.","N","1","001,002") //Imprime Texto         Era 32,35
		Else
			MSCBSAY(04,35,"Suitable for","N","2","001,002") //Imprime Texto  
			MSCBSAY(25,35,"Loc.","N","1","001,002") //Imprime Localiza็ใo Fํsica (Adicionado por Adriano)	
			MSCBSAY(38,35,"F.O. Number","N","1","001,002") //Imprime Texto     Era 32,35
		Endif
		
		MSCBSAY(20,35,cLoc,"N","2","001,001") //Imprime Ordem de Produ็ใo (Adicionado por Adriano)
		MSCBSAY(47,35,mv_par02,"N","2","001,001") //Imprime Ordem de Produ็ใo
		MSCBSAY(04,31,cDesc1,"N","2","001,001") //Imprime descricao
		MSCBSAY(04,27,cDesc2,"N","2","001,001") //Imprime descricao
		MSCBSAY(04,23,cDesc3,"N","2","001,001") //Imprime descricao
		MSCBSAY(04,15,AllTrim(SB1->B1_CODBAR),"N","3","001,002") //Imprime codigo produto
		MSCBSAY(04,11,"Qtd: "+StrZero(Val(mv_par03),5)+" "+cUM,"N","1","001,002") //Imprime Texto
		If mv_par04 <> 4
			MSCBSAY(04,05,"Date Product","N","1","001,002") //Imprime Texto
		Else
			MSCBSAY(04,05,"Data Producao","N","1","001,002") //Imprime Texto
		Endif
		MSCBSAY(04,01,DTOC(dDataBase),"N","2","001,001") //Imprime Texto
		MSCBSAYBAR(19,01,AllTrim(SB1->B1_CODBAR),"N","E",12,.F.,.T.,,,3,2,.F.) //monta codigo de barras caixa
		
	Else
		
		//um
		If mv_par04 <> 4
			MSCBSAY(80,66,"Suitable for","R","2","001,002") //Imprime Texto  
			MSCBSAY(80,46,"Loc.","R","1","001,002") //Imprime Localiza็ใo Fํsica (Adicionado por Adriano)
			MSCBSAY(80,25,"F.O. Number","R","1","001,002") //Imprime Texto
		Else
			MSCBSAY(80,66,"Descricao","R","2","001,002") //Imprime Texto 
		  	MSCBSAY(80,46,"Loc.","R","1","001,002") //Imprime Localiza็ใo Fํsica (Adicionado por Adriano)
			MSCBSAY(80,25,"Num. O.F.","R","1","001,002") //Imprime Texto
		Endif
		
		MSCBSAY(80,42,cLoc,"R","2","001,001") //Imprime Ordem de Produ็ใo (Adicionado por Adriano)
		MSCBSAY(80,12,mv_par02,"R","2","001,001") //Imprime Ordem de Produ็ใo
		MSCBSAY(76,66,cDesc1,"R","2","001,001") //Imprime Descri็ใo
		MSCBSAY(72,66,cDesc2,"R","2","001,001") //Imprime Descri็ใo
		MSCBSAY(68,66,cDesc3,"R","2","001,001") //Imprime Descri็ใo
		MSCBSAY(60,66,AllTrim(SB1->B1_CODBAR),"R","3","001,002") //Imprime C๓digo
		MSCBSAY(54,66,"Qtd: "+StrZero(Val(mv_par03),5)+" "+cUM,"R","1","001,002") //Imprime Texto
		If mv_par04 <> 4
			MSCBSAY(50,66,"Date Product","R","1","001,002") //Imprime Texto
		Else
			MSCBSAY(50,66,"Data Producao","R","1","001,002") //Imprime Texto
		Endif
		MSCBSAY(46,66,DTOC(dDataBase),"R","2","001,001") //Imprime Texto
		MSCBSAYBAR(46,51,AllTrim(SB1->B1_CODBAR),"R","E",12,.F.,.T.,,,3,2,.F.) //monta codigo de barras caixa
		
		//dois
		If mv_par04 <> 4
			MSCBSAY(37,66,"Suitable for","R","2","001,002") //Imprime Texto
			MSCBSAY(37,46,"Loc.","R","1","001,002") //Imprime Localiza็ใo Fํsica (Adicionado por Adriano)
			MSCBSAY(37,25,"F.O. Number","R","1","001,002") //Imprime Texto        (era 39,40)
		Else
			MSCBSAY(37,66,"Descricao","R","2","001,002") //Imprime Texto
			MSCBSAY(37,46,"Loc.","R","1","001,002") //Imprime Localiza็ใo Fํsica (Adicionado por Adriano)
			MSCBSAY(37,25,"Num. O.F.","R","1","001,002") //Imprime Texto            (era 39,40)
		Endif
		
		MSCBSAY(37,42,cLoc,"R","2","001,001") //Imprime Ordem de Produ็ใo (Adicionado por Adriano)
		MSCBSAY(37,12,mv_par02,"R","2","001,001") //Imprime Ordem de Produ็ใo              (era 39,22)
		MSCBSAY(33,66,cDesc1,"R","2","001,001") //Imprime Descri็ใo
		MSCBSAY(29,66,cDesc2,"R","2","001,001") //Imprime Descri็ใo
		MSCBSAY(25,66,cDesc3,"R","2","001,001") //Imprime Descri็ใo
		MSCBSAY(17,66,AllTrim(SB1->B1_CODBAR),"R","3","001,002") //Imprime C๓digo
		MSCBSAY(11,66,"Qtd: "+StrZero(Val(mv_par03),5)+" "+cUM,"R","1","001,002") //Imprime Texto
		If mv_par04 <> 4
			MSCBSAY(7,66,"Date Product","R","1","001,002") //Imprime Texto
		Else
			MSCBSAY(7,66,"Data Producao","R","1","001,002") //Imprime Texto
		Endif
		MSCBSAY(3,66,DTOC(dDataBase),"R","2","001,001") //Imprime Texto
		MSCBSAYBAR(3,51,AllTrim(SB1->B1_CODBAR),"R","E",12,.F.,.T.,,,3,2,.F.) //monta codigo de barras caixa
		
	Endif
Else  // ZEBRA  - Z105S-6
	If mv_par04 == 4
		MSCBSAY(01,01,"Descricao","N","B","001,002") //Imprime Texto
   		MSCBSAY(26,01,"Loc.","N","B","001,002") //Imprime Localiza็ใo Fํsica (Adicionado por Adriano)
		MSCBSAY(59,01,"Num. O.F.","N","B","001,002") //Imprime Texto
	Else
		MSCBSAY(01,01,"Suitable for","N","B","001,002") //Imprime Texto                                             
		MSCBSAY(26,01,"Loc.","N","B","001,002") //Imprime Localiza็ใo Fํsica (Adicionado por Adriano)
		MSCBSAY(59,01,"F.O. Number","N","B","001,002") //Imprime Texto
	Endif
	
	MSCBSAY(32,01,cLoc,"N","C","001,001") //Imprime Ordem de Produ็ใo (Adicionado por Adriano)
	MSCBSAY(74,01,mv_par02,"N","C","001,001") //Imprime Ordem de Produ็ใo
	MSCBSAY(01,05,cDesc1,"N","C","001,001") //Imprime descricao
	MSCBSAY(01,09,cDesc2,"N","C","001,001") //Imprime descricao
	MSCBSAY(01,12,cDesc3,"N","C","001,001") //Imprime descricao
	MSCBSAY(01,15,AllTrim(SB1->B1_CODBAR),"N","V","001,002") //Imprime codigo produto
	MSCBSAY(01,31,"Qtd: "+StrZero(Val(mv_par03),5)+ " " +cUM,"N","D","001,002") //Imprime Texto

	If mv_par04 <> 4
		MSCBSAY(01,37,"Date Product","N","B","001,002") //Imprime Texto
	Else
		MSCBSAY(01,37,"Data Producao","N","B","001,002") //Imprime Texto
	Endif
	MSCBSAY(01,41,DTOC(dDataBase),"N","C","001,001") //Imprime Texto
	MSCBSAYBAR(28,31,AllTrim(SB1->B1_CODBAR),"N","C",15,.F.,.T.,,,2,1.5,.F.) //monta codigo de barras caixa  
	//(23=posi็ใo inicial, 31 = n da linha, 15 = altura das barras, 2 = largura das barras)
EndIf

cResult := MSCBEND()
MemoWrit('VED050',cResult)

Return

/*/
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

aAdd(aRegs,{cPerg,"01","Produto"      	,"","","mv_ch1","C",15,0,0,"G","","mv_par01",""           ,"","","","",""            ,"","","","",""        ,"","","","",""         ,"","","","","","","","","SB1"})
aAdd(aRegs,{cPerg,"02","Nr.O.Produ็ใo"	,"","","mv_ch2","C",10,0,0,"G","","mv_par02",""           ,"","","","",""            ,"","","","",""        ,"","","","",""         ,"","","","","","","","",""   })
aAdd(aRegs,{cPerg,"03","Quantidade Emb"	,"","","mv_ch3","C",15,0,0,"G","","mv_par03",""           ,"","","","",""            ,"","","","",""        ,"","","","",""         ,"","","","","","","","",""   })
aAdd(aRegs,{cPerg,"04","Imp.Idioma"   	,"","","mv_ch4","N",01,1,0,"C","","mv_par04","Ingles"     ,"","","","","Espanhol"    ,"","","","","Italiano","","","","","Portugues","","","","","","","","",""   })
aAdd(aRegs,{cPerg,"05","Nr. Etiquetas"	,"","","mv_ch5","N",04,0,0,"G","","mv_par05",""           ,"","","","",""            ,"","","","",""        ,"","","","",""         ,"","","","","","","","",""   })
aAdd(aRegs,{cPerg,"06","Modelo Etiq. "	,"","","mv_ch6","N",01,0,0,"C","","mv_par06","1 Coluna"   ,"","","","","2 Coluna"    ,"","","","",""        ,"","","","",""         ,"","","","","","","","",""   })
aAdd(aRegs,{cPerg,"07","Impressora "	,"","","mv_ch7","N",01,0,0,"C","","mv_par07","Prestige 400","","","","","Zebra 170pax3","","","","",""        ,"","","","",""        ,"","","","","","","","",""    })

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
