#include "rwmake.ch"       
//#include "topconn.ch"

User Function ETYAMAHA()     

/*
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦PROGRAMA  ¦ VED083  ¦ Autor ¦ Toni E. Degenhardt     ¦ Data ¦ 20/07/09 ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦Descriçào ¦ Programa de impressão de etiquetas especiais YAMAHA        ¦¦¦
¦¦¦          ¦                                                            ¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯
*/

cTest := "ETYAMAHA"
ValidPerg(cTest)

bT:=.F.
While !bT
	If Pergunte(cTest,.T.)
		ImpYAMAHA()  
	Else
		bT:=.T.
	Endif      
EndDo
Return

Static Function ImpYAMAHA() 
//___________________________________________________________________________
//¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦ DECLARAÇÃO DE VARIÁVEIS ¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
//¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯
Local cCodigo	 := Space(15)
Local cProduto	 := Space(15)
Local cQuant	 := Space(10)
Local cUM		 := Space(2)
Local cOP		 := Space(11)
Local cDesc		 := Space(30)
Local cPF		 := Space(4) 
Local cLocacao	 := Space(3)
Local cSuppl	 := Space(6)
Local cUser		 := Space(6)
Local cEmb		 := Space(15)
Local cPed		 := Space(6)
Local cDatNF	 := Space(10)
cLinha			 := 02
cColuna			 := 03
//___________________________________________________________________________
//¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦ CARGA DOS DADOS ¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
//¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯ 
If mv_par01 <> '' 
	cOP := mv_par01
	DbSelectArea("SC2")
	DbSetOrder(1)
	dbGoTop()
	if DbSeek(xFilial("SC2")+cOP)
		cCodigo := ALLTRIM(SC2->C2_PRODUTO)
//		cOP		:= "OF: "+cOP
	endif
endif
	
If mv_par01 = '0'
	if mv_par02 <> ''
  		cCodigo := mv_par02
// 		cOP		:= ''
 	else
 		return
 	endif
endif

If MV_PAR03 <1
	MsgBox ("Informe uma quantidade de etiquetas a imprimir.","Etiquetas Yamaha","STOP") 
	RETURN
endif
//---------------------------------------------------------------------------
dbSelectArea("SB1")
dbSetOrder(1)
dbGoTop()
If dbSeek(xFilial("SB1")+cCodigo,.T.)
	cUM		:= SB1->B1_UM
	If cUM = 'ML' 
		cQuant 	:= TRANSF((SB1->B1_QE * 1000),"@E 999999") 
	else
		cQuant 	:= TRANSF(SB1->B1_QE,"@E 999999")
	endif
Endif 

dbSelectArea("SZG")
dbSetOrder(1)
dbGoTop()
If dbSeek(xFilial("SZG")+cCodigo,.T.)
	cProduto	:= alltrim(SZG->ZG_CODPRO)
	cDesc   	:= SubStr(ALLTRIM(SZG->ZG_DESC),1,30)
	cPF 		:= (SZG->ZG_PF)
	cLocacao	:= (SZG->ZG_LOCACAO)
	cSuppl		:= (SZG->ZG_SUPPL)
	cUser		:= (SZG->ZG_USER)
Endif
 

DO CASE
	CASE mv_par04 == 1 
		cEmb := 'SACO PLASTICO'
	CASE mv_par04 == 2 
		cEmb := 'CAIXA DE PAPELAO'
		if mv_par05 > 0 
			cQuant:= TRANSF(mv_par05,"@E 999999")
		else
			MsgBox("Por favor informe a quantidade de itens da caixa.","Etiquetas Yamaha","STOP")
			Return
		endif
END

cDatNF	:= dtoc(mv_par06)
cNF		:= StrZero(Val(alltrim(mv_par07)),6)
cPed	:= StrZero(Val(alltrim(mv_par08)),6)
cSeq	:= StrZero(Val(mv_par09),5)
cLPN	:= "287A"+cNF+cSeq                     
cCSU	:= cProduto+"-"+cSuppl+"-"+cUser
If cNF = '' 
	MsgBox ('Preencha o campo NOTA FISCAL corretamente.',"Etiquetas Yamaha","STOP")
	RETURN
end
If cPed = '' 
	MsgBox ('Preencha o campo PEDIDO corretamente.',"Etiquetas Yamaha","STOP")
	RETURN
end

//MsgBox(CCODIGO+"-QTDE: "+CQUANT+"-UM: "+CUM+"- "+cdesc+"- "+cpf+"- "+clocacao+"- Data: "+cDatNF+"- NF: "+cNF+"- Pedido: "+cPed,"TESTE","STOP")  
//RETURN

//__________________________________________________________________________
//¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦ INÍCIO DA IMPRESSÃO ¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
//¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯ 

_cPorta := "LPT1:9600,n,8,1"
MSCBPRINTER("ALLEGRO",_cPorta,Nil,) 
MSCBCHKSTATUS(.F.)
MSCBBEGIN(mv_par03,4) 

//MSCBBox (cLinha, cColuna, cLinha+100, cColuna+71) // caixa
//        	lin ini  		col ini    	   	lin f      		col f
MSCBBox 	(cLinha			, cColuna		, cLinha+99		,cColuna+71) 	//caixa BASE  

//MSCBLineV (nX1mm, 		nY1mm, 			nY2mm, 			nExpessura, cCor)			
MSCBLINEV 	(cLinha+60		,cColuna+10		,cColuna+30		,2) 	//COLUNA NF / FORNECEDOR 
MSCBLINEV 	(cLinha+28		,cColuna+10		,cColuna+20		,2) 	//COLUNA QTDE / INVOICE 
MSCBLINEV 	(cLinha+72		,cColuna+40		,cColuna+50		,2) 	//COLUNA SUPPLIER / USER
MSCBLINEV 	(cLinha+52		,cColuna+40		,cColuna+50		,2) 	//COLUNA CODIGO / SUPPLIER
MSCBLINEV 	(cLinha+69		,cColuna+60		,cColuna+71		,2) 	//COLUNA LPN / QA 
//MSCBLINEV 	(cLinha+83		,cColuna+60		,cColuna+71		,2) 	//COLUNA QA / KIT 

//MSCBLineH	(nX1mm, 		nY1mm, 			nX2mm, 			nExpessura, cCor)
MSCBLINEH 	(cLinha+1		,cColuna+10		,cLinha+98		,2,) 	//LINHA 01 
MSCBLINEH 	(cLinha+1		,cColuna+20		,cLinha+98		,2,) 	//LINHA 02
MSCBLINEH 	(cLinha+1		,cColuna+30		,cLinha+98		,2,) 	//LINHA 03
MSCBLINEH 	(cLinha+1		,cColuna+40		,cLinha+98		,2,) 	//LINHA 04 
MSCBLINEH 	(cLinha+1		,cColuna+50		,cLinha+98		,2,) 	//LINHA 05 
MSCBLINEH 	(cLinha+1		,cColuna+60		,cLinha+98		,2,) 	//LINHA 06   

//--------------------------------12345678901234
MSCBSAY	(cLinha+02	,cColuna+68	,"LPN"			,"N","9","1,1")
MSCBSAY	(cLinha+02	,cColuna+48	,"CODIGO"		,"N","9","1,1")
MSCBSAY	(cLinha+54	,cColuna+48	,"SUPPLIER"		,"N","9","1,1") 
MSCBSAY	(cLinha+74	,cColuna+48	,"USER"			,"N","9","1,1")
MSCBSAY	(cLinha+02	,cColuna+28	,"NOME"			,"N","9","1,1")
MSCBSAY	(cLinha+62	,cColuna+28	,"FORNECEDOR"	,"N","9","1,1")
MSCBSAY	(cLinha+02	,cColuna+18	,"QTDE"			,"N","9","1,1")
MSCBSAY	(cLinha+30	,cColuna+18	,"NF / INVOICE"	,"N","9","1,1")
MSCBSAY	(cLinha+61	,cColuna+18	,"USO EXCLUSIVO DO FORNECEDOR","N","9","1,1")  

MSCBSAY	(cLinha+78	,cColuna+61	,"QA"			,"N","6","1,1") 
//MSCBSAY	(cLinha+84	,cColuna+61	,"KIT"			,"N","6","1,1") 

MSCBSAY	(cLinha+02	,cColuna+62	,cLPN			,"N","2","2,2")
MSCBSAYBAR(cLinha+20,cColuna+51,AllTrim(cLPN)	,"N","E",06,.F.,.T.,,,2,1.5,.F.)//"N","E",5,.F.,.T.,,,2,1.5,.F.) 
MSCBSAY	(cLinha+02	,cColuna+42	,cProduto		,"N","2","2,2") 
MSCBSAY	(cLinha+54	,cColuna+42	,cSuppl			,"N","2","2,2") 
MSCBSAY	(cLinha+74	,cColuna+42	,cUser			,"N","2","2,2")
MSCBSAYBAR(cLinha+12,cColuna+31,AllTrim(cCSU)	,"N","E",06,.F.,.T.,,,2,1.5,.F.) //"N","E",5,.F.,.T.,,,2,1.5,.F.)
MSCBSAY	(cLinha+02	,cColuna+22	,cDesc			,"N","2","1,2") 
MSCBSAY	(cLinha+65	,cColuna+22	,"VEDAMOTORS"	,"N","2","2,2") 
MSCBSAY	(cLinha+02	,cColuna+12	,cQuant			,"N","2","2,2")
MSCBSAY	(cLinha+30	,cColuna+12	,cNF			,"N","2","2,2")
MSCBSAY	(cLinha+67	,cColuna+12	,cPed+" - "+cDatNF,"N","2","1,2")
MSCBSAYBAR(cLinha+15,cColuna+01,AllTrim(cQuant) ,"N","E",06,.F.,.T.,,,2,1.5,.F.)//"N","E",5,.F.,.T.,,,2,1.5,.F.)
//MSCBSAY	(cLinha+40	,cColuna+42	,cDatNF			,"N","2","2,2")
//MSCBSAY	(cLinha+2	,cColuna+32	,cPF			,"N","2","2,2") 
//MSCBSAY	(cLinha+31	,cColuna+32	,+cLocacao		,"N","2","2,2") 
//MSCBSAY	(cLinha+50	,cColuna+32	,"Pedido: "+cPed,"N","2","2,2")   
//MSCBSAY	(cLinha+2	,cColuna+22	,cEmb			,"N","2","1,2") 
//MSCBSAY	(cLinha+3	,cColuna+2	,cDatNF			,"N","5","2,2") 

cResult := MSCBEND()
MemoWrit('ETYAMAHA',cResult) 
MSCBClosePrinter()  
Return


Static Function ValidPerg()

dbSelectArea("SX1")
dbSetOrder(1)
if !dbseek(cTest)
  //PutSx1(cGrupo,cOrdem  ,cPergunt				,cPerSpa,cPerEng ,cVar	,cTipo,nTam,nDec,nPres,cGSC,cValid	,cF3, cGrpSxg,cPyme	,cVar01		,cDef01			,cDefSpa1,cDefEng1,cCnt01,cDef02			,cDefSpa2,cDefEng2,cDef03,cDefSpa3,cDefEng3 ,cDef04	,cDefSpa4,cDefEng4, cDef05	,cDefSpa5,cDefEng5, aHelpPor,aHelpEng,aHelpSpa,cHelp)   
	PutSx1(cTest,"01"	  ,"OP"					,""		,"" 	,"mv_ch1","C"  ,11	,0		,0	,"G" ,""	,"SC2Q"	,""	 ,""	,"mv_par01"	,""	   			,""		,""		 ,""		,""	   			,""	 	,""	  ,""		,""	  	 ,""	,""		,""			,""		,""		,""		 ,""		,{""}	,{""}		,{""})
	PutSx1(cTest,"02"	  ,"Produto"			,""		,"" 	,"mv_ch2","C"  ,15	,0		,0	,"G" ,""	,"SZG"	,""	 ,""	,"mv_par02"	,""	   			,""		,""		 ,""		,""	   			,""	 	,""	  ,""		,""	  	 ,""	,""		,""			,""		,""		,""		 ,""		,{""}	,{""}		,{""})
	PutSx1(cTest,"03"	  ,"Qtd Etiquetas"		,""		,"" 	,"mv_ch3","N"  ,06	,0		,0	,"G" ,""	,""		,""	 ,""	,"mv_par03"	,""	   			,""		,""		 ,""		,""	  			,""	 	,""	  ,""		,""	  	 ,""	,""		,""			,""		,""		,""		 ,""		,{""}	,{""}		,{""})
	PutSx1(cTest,"04"	  ,"Embalagem"			,""		,"" 	,"mv_ch4","N"  ,01	,0		,1	,"C" ,""	,""		,""	 ,""	,"mv_par04"	,"EMB. PADRAO"	,""		,""		 ,""		,"CAIXA"	  	,""	 	,""	  ,""		,""	  	 ,""	,""		,""			,""		,""		,""		 ,""		,{""}	,{""}		,{""})
	PutSx1(cTest,"05"	  ,"Qtd Itens Emb"		,""		,"" 	,"mv_ch5","N"  ,06	,0		,0	,"G" ,""	,""		,""	 ,""	,"mv_par05"	,""	   			,""		,""		 ,""		,""	  			,""	 	,""	  ,""		,""	  	 ,""	,""		,""			,""		,""		,""		 ,""		,{""}	,{""}		,{""})
	PutSx1(cTest,"06"	  ,"Data NF"			,""		,"" 	,"mv_ch6","D"  ,06	,0		,0	,"G" ,""	,""		,""	 ,""	,"mv_par06"	,""	   			,""		,""		 ,""		,""	   			,""	 	,""	  ,""		,""	  	 ,""	,""		,""			,""		,""		,""		 ,""		,{""}	,{""}		,{""})
	PutSx1(cTest,"07"	  ,"Nota Fiscal"		,""		,"" 	,"mv_ch7","C"  ,08	,0		,0	,"G" ,""	,""		,""	 ,""	,"mv_par07"	,""	   			,""		,""		 ,""		,""	   			,""	 	,""	  ,""		,""	  	 ,""	,""		,""			,""		,""		,""		 ,""		,{""}	,{""}		,{""})
	PutSx1(cTest,"08"	  ,"Pedido"				,""		,"" 	,"mv_ch8","C"  ,08	,0		,0	,"G" ,""	,""		,""	 ,""	,"mv_par08"	,""	   			,""		,""		 ,""		,""	   			,""	 	,""	  ,""		,""	  	 ,""	,""		,""			,""		,""		,""		 ,""		,{""}	,{""}		,{""})
	PutSx1(cTest,"09"	  ,"Volume"				,""		,"" 	,"mv_ch9","C"  ,05	,0		,0	,"G" ,""	,""		,""	 ,""	,"mv_par09"	,""	   			,""		,""		 ,""		,""	   			,""	 	,""	  ,""		,""	  	 ,""	,""		,""			,""		,""		,""		 ,""		,{""}	,{""}		,{""})
endif                                                                                                                                                                                                                                                                                    
Return


