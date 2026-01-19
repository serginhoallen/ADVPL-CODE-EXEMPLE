#include "rwmake.ch"       
//#include "topconn.ch"

User Function VED083()     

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

cTest := "VED083"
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
Local cDesc1	 := Space(30)
Local cDesc		 := Space(30)
Local cPF		 := Space(4) 
Local cLocacao	 := Space(3)
Local cSuppl	 := Space(6)
Local cUser		 := Space(6)
Local cEmb		 := Space(15)
Local cPed		 := Space(6)
Local cDatNF	 := Space(10)
cLinha			 := 03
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
		cOP		:= "OF: "+cOP
	endif
endif
	
If mv_par01 = '0'
	if mv_par02 <> ''
  		cCodigo := mv_par02
  		cOP		:= ''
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
		cQuant 	:= TRANSF((SB1->B1_QE * 1000),"@E 999,999") 
	else
		cQuant 	:= TRANSF(SB1->B1_QE,"@E 999,999")
	endif
Endif 

dbSelectArea("SZG")
dbSetOrder(1)
dbGoTop()
If dbSeek(xFilial("SZG")+cCodigo,.T.)
	cProduto	:= (SZG->ZG_CODPRO)
	cDesc1		:= ALLTRIM(SZG->ZG_DESC)  
	cDesc   	:= SubStr(cDesc1,1,30)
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
			cQuant:= TRANSF(mv_par05,"@E 999,999")
		else
			MsgBox("Por favor informe a quantidade de itens da caixa.","Etiquetas Yamaha","STOP")
			Return
		endif
END
cDatNF	:= dtoc(mv_par06)
cNF		:= alltrim(mv_par07)
cPed	:= alltrim(mv_par08)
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
MSCBBox 	(cLinha			, cColuna		, cLinha+100	, cColuna+71) 	//caixa BASE  

//MSCBLineV (nX1mm, 		nY1mm, 			nY2mm, 			nExpessura, cCor)			
MSCBLINEV 	(cLinha+48		,cColuna+1		,cColuna+40		,2) 	//COLUNA DATA / POSTO 
MSCBLINEV 	(cLinha+24		,cColuna+30		,cColuna+40		,2) 	//COLUNA PF / LOCACAO 
MSCBLINEV 	(cLinha+33		,cColuna+40		,cColuna+50		,2) 	//COLUNA QTDE / DATA
MSCBLINEV 	(cLinha+67		,cColuna+40		,cColuna+50		,2) 	//COLUNA DATA / NF
MSCBLINEV 	(cLinha+57		,cColuna+50		,cColuna+60		,2) 	//COLUNA NOME / FORNECEDOR 
MSCBLINEV 	(cLinha+50		,cColuna+60		,cColuna+71		,2) 	//COLUNA CODIGO / SUPPLIER 
MSCBLINEV 	(cLinha+75		,cColuna+60		,cColuna+71		,2) 	//COLUNA SUPPLIER / USER

//MSCBLineH	(nX1mm, 		nY1mm, 			nX2mm, 			nExpessura, cCor)
MSCBLINEH 	(cLinha+48		,cColuna+10		,cLinha+99		,2,) 	//LINHA POSTO / LOTE 
MSCBLINEH 	(cLinha+1		,cColuna+20		,cLinha+99		,2,) 	//LINHA DATA / EMBALAGEM
MSCBLINEH 	(cLinha+1		,cColuna+30		,cLinha+99		,2,) 	//LINHA EMBALAGEM / PF
MSCBLINEH 	(cLinha+1		,cColuna+40		,cLinha+99		,2,) 	//LINHA QTDE / NOME 
MSCBLINEH 	(cLinha+1		,cColuna+50		,cLinha+99		,2,) 	//LINHA PF / QTDE 
MSCBLINEH 	(cLinha+1		,cColuna+60		,cLinha+99		,2,) 	//LINHA QTDE / NOME   

//--------------------------------12345678901234
MSCBSAY	(cLinha+2	,cColuna+68	,"CODIGO"		,"N","9","1,1")
MSCBSAY	(cLinha+58	,cColuna+68	,"SUPPLIER"		,"N","9","1,1")
MSCBSAY	(cLinha+84	,cColuna+68	,"USER"			,"N","9","1,1") 
MSCBSAY	(cLinha+2	,cColuna+58	,"NOME"			,"N","9","1,1")
MSCBSAY	(cLinha+59	,cColuna+58	,"FORNECEDOR"	,"N","9","1,1")
MSCBSAY	(cLinha+15	,cColuna+48	,"QTDE"			,"N","9","1,1")
MSCBSAY	(cLinha+46	,cColuna+48	,"DATA"			,"N","9","1,1")
MSCBSAY	(cLinha+78	,cColuna+48	,"NF / INVOICE"	,"N","9","1,1")
MSCBSAY	(cLinha+2	,cColuna+38	,"P/F"			,"N","9","1,1")  
MSCBSAY	(cLinha+32	,cColuna+38	,"LOCACAO"		,"N","9","1,1") 
MSCBSAY	(cLinha+57	,cColuna+38	,"USO EXCLUSIVO DO FORNECEDOR","N","9","1,1") 
MSCBSAY	(cLinha+2	,cColuna+28	,"EMBALAGEM"	,"N","9","1,1") 
MSCBSAY	(cLinha+22	,cColuna+18	,"DATA"			,"N","9","1,1") 

MSCBSAY	(cLinha+50	,cColuna+22	,"MOD.:"		,"N","2","2,2") 
MSCBSAY	(cLinha+50	,cColuna+12	,"LOTE:"		,"N","2","2,2") 
MSCBSAY	(cLinha+50	,cColuna+2	,"POSTO:"		,"N","2","2,2")   

MSCBSAY	(cLinha+37	,cColuna+21	,"QA"			,"N","6","1,1") 

MSCBSAY	(cLinha+2	,cColuna+62	,cProduto		,"N","2","2,2") 
MSCBSAY	(cLinha+57	,cColuna+62	,cSuppl			,"N","2","2,2") 
MSCBSAY	(cLinha+82	,cColuna+62	,cUser			,"N","2","2,2") 
MSCBSAY	(cLinha+2	,cColuna+52	,cDesc			,"N","2","1,2") 
MSCBSAY	(cLinha+59	,cColuna+52	,"VEDAMOTORS"	,"N","2","2,2") 
MSCBSAY	(cLinha+12	,cColuna+42	,cQuant			,"N","2","2,2")
MSCBSAY	(cLinha+40	,cColuna+42	,cDatNF			,"N","2","2,2")
MSCBSAY	(cLinha+75	,cColuna+42	,cNF			,"N","2","2,2")
MSCBSAY	(cLinha+2	,cColuna+32	,cPF			,"N","2","2,2") 
MSCBSAY	(cLinha+31	,cColuna+32	,+cLocacao		,"N","2","2,2") 
MSCBSAY	(cLinha+50	,cColuna+32	,"Pedido: "+cPed,"N","2","2,2")   
MSCBSAY	(cLinha+2	,cColuna+22	,cEmb			,"N","2","1,2") 
MSCBSAY	(cLinha+3	,cColuna+2	,cDatNF			,"N","5","2,2") 

cResult := MSCBEND()
MemoWrit('VED083',cResult) 
MSCBClosePrinter()  
Return


Static Function ValidPerg()

dbSelectArea("SX1")
dbSetOrder(1)
if !dbseek(cTest)
  //PutSx1(cGrupo,cOrdem  ,cPergunt				,cPerSpa,cPerEng ,cVar	,cTipo,nTam,nDec,nPres,cGSC,cValid	,cF3, cGrpSxg,cPyme	,cVar01		,cDef01			,cDefSpa1,cDefEng1,cCnt01,cDef02			,cDefSpa2,cDefEng2,cDef03,cDefSpa3,cDefEng3 ,cDef04	,cDefSpa4,cDefEng4, cDef05	,cDefSpa5,cDefEng5, aHelpPor,aHelpEng,aHelpSpa,cHelp)   
	PutSx1(cTest,"01"	  ,"OP"					,""		,"" 	,"mv_ch1","C"  ,11	,0		,0	,"G" ,""	,"SC2Q"	,""	 ,""	,"mv_par01"	,""	   			,""		,""		 ,""		,""	   			,""	 	,""	  ,""		,""	  	 ,""	,""		,""			,""		,""		,""		 ,""		,{""}	,{""}		,{""})
	PutSx1(cTest,"02"	  ,"Produto"			,""		,"" 	,"mv_ch2","C"  ,15	,0		,0	,"G" ,""	,"SB1"	,""	 ,""	,"mv_par02"	,""	   			,""		,""		 ,""		,""	   			,""	 	,""	  ,""		,""	  	 ,""	,""		,""			,""		,""		,""		 ,""		,{""}	,{""}		,{""})
	PutSx1(cTest,"03"	  ,"Qtd Etiquetas"		,""		,"" 	,"mv_ch3","N"  ,06	,0		,0	,"G" ,""	,""		,""	 ,""	,"mv_par03"	,""	   			,""		,""		 ,""		,""	  			,""	 	,""	  ,""		,""	  	 ,""	,""		,""			,""		,""		,""		 ,""		,{""}	,{""}		,{""})
	PutSx1(cTest,"04"	  ,"Embalagem"			,""		,"" 	,"mv_ch4","N"  ,01	,0		,1	,"C" ,""	,""		,""	 ,""	,"mv_par04"	,"EMB. PADRAO"	,""		,""		 ,""		,"CAIXA"	  	,""	 	,""	  ,""		,""	  	 ,""	,""		,""			,""		,""		,""		 ,""		,{""}	,{""}		,{""})
	PutSx1(cTest,"05"	  ,"Qtd Itens Emb"		,""		,"" 	,"mv_ch5","N"  ,06	,0		,0	,"G" ,""	,""		,""	 ,""	,"mv_par05"	,""	   			,""		,""		 ,""		,""	  			,""	 	,""	  ,""		,""	  	 ,""	,""		,""			,""		,""		,""		 ,""		,{""}	,{""}		,{""})
	PutSx1(cTest,"06"	  ,"Data NF"			,""		,"" 	,"mv_ch6","D"  ,06	,0		,0	,"G" ,""	,""		,""	 ,""	,"mv_par06"	,""	   			,""		,""		 ,""		,""	   			,""	 	,""	  ,""		,""	  	 ,""	,""		,""			,""		,""		,""		 ,""		,{""}	,{""}		,{""})
	PutSx1(cTest,"07"	  ,"Nota Fiscal"		,""		,"" 	,"mv_ch7","C"  ,08	,0		,0	,"G" ,""	,""		,""	 ,""	,"mv_par07"	,""	   			,""		,""		 ,""		,""	   			,""	 	,""	  ,""		,""	  	 ,""	,""		,""			,""		,""		,""		 ,""		,{""}	,{""}		,{""})
	PutSx1(cTest,"08"	  ,"Pedido"				,""		,"" 	,"mv_ch8","C"  ,08	,0		,0	,"G" ,""	,""		,""	 ,""	,"mv_par08"	,""	   			,""		,""		 ,""		,""	   			,""	 	,""	  ,""		,""	  	 ,""	,""		,""			,""		,""		,""		 ,""		,{""}	,{""}		,{""})
endif                                                                                                                                                                                                                                                                                    
Return


