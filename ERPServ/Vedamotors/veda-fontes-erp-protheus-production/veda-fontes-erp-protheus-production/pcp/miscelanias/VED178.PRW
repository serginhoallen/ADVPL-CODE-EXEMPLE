#include "rwmake.ch"
#include "TbiConn.ch"
#include "TopConn.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED178    บAutor  ณFabricio Cargnin    บ Data ณ  08/21/18   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Agendamento email de altera็๕es de estrutura e roteiro     บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User function VED178()
**********************
Local cQuery:=""
Local cEmail:="cpd@vedamotors.com.br"
Local i
Local cGrupoEM:="000012"
Local j
RPCSETENV("01","01")   

aUsers:=AllUsers()

For i:=1 to len(aUsers)
    aGrupos:=aUsers[i][1][10]
	For j:=1 to len(aGrupos)
		If aGrupos[j]==cGrupoEM 
			cEmail+=";"+Alltrim(aUsers[i][1][14])
		Endif    
	Next j	
Next i

cProcess := "105002"
cStatus  := "105002"

//cProcess := "VD_VED178"
///cStatus  := "VD_VED178"
oProcess := TWFProcess():New(cProcess,OemToAnsi("Altera็๕es de Produtos"))
oProcess:NewTask(cStatus,"\WORKFLOW\AlteracaoProd.HTM")

RastreiaWF(oProcess:fProcessID+"."+oProcess:fTaskID,cProcess,cStatus,"Selecionando Itens","WorkFlow")
oProcess:cSubject := "Alteracoes de Produtos"
oProcess:bReturn  := ""
oHTML := oProcess:oHTML

oHtml:ValByName("EMISSAO",DTOC(DDATABASE-1))


cQuery:= " SELECT  'Rot.Operacใo(SG2)' AS TABELA ,  TTAT_FIELD, TTAT_COLD, TTAT_CNEW, TTAT_USER, TTAT_OPERATI,  TTAT_UNQ FROM "+RetSqlName("SG2")+"_TTAT_LOG "
cQuery+= "  WHERE CONVERT(char, TTAT_DTIME, 112) >= '"+DTOS(DDATABASE-1)+"' AND   TTAT_FIELD NOT LIKE 'G2_USER%' "

If Select("TAUD") <> 0
	TAUD->(dbCloseArea())
End

DbUseArea(.T.,'TOPCONN',TCGenQry(,,cQuery),"TAUD",.T.,.F.)


While TAUD->(!Eof())
    If Alltrim(TAUD->TTAT_FIELD)=="G2_PRODUTO" .and. Empty(TAUD->TTAT_COLD).and. TAUD->TTAT_OPERATI<>"X"

		AAdd((oHtml:ValByName("it.tabela")) ,TAUD->TABELA)
		AAdd((oHtml:ValByName("it.produto" )),SUBS(TAUD->TTAT_UNQ,3,15))
		AAdd((oHtml:ValByName("it.usuario" )) ,ALLTRIM(TAUD->TTAT_USER))
		AAdd((oHtml:ValByName("it.tipo" )) ,"Inclusใo")
		AAdd((oHtml:ValByName("it.chave" )),ALLTRIM(TAUD->TTAT_UNQ))
		AAdd((oHtml:ValByName("it.campo" )),ALLTRIM(TAUD->TTAT_FIELD))
		AAdd((oHtml:ValByName("it.infoold" )),ALLTRIM(TAUD->TTAT_COLD))
		AAdd((oHtml:ValByName("it.infonew" )),ALLTRIM(TAUD->TTAT_CNEW))
    
    ElseIf TAUD->TTAT_FIELD=="G2_PRODUTO" .and. TAUD->TTAT_OPERATI=="X"  /// Exclusao

		AAdd((oHtml:ValByName("it.tabela")) ,TAUD->TABELA)
		AAdd((oHtml:ValByName("it.produto" )),SUBS(TAUD->TTAT_UNQ,3,15))
		AAdd((oHtml:ValByName("it.usuario" )) ,ALLTRIM(TAUD->TTAT_USER))
		AAdd((oHtml:ValByName("it.tipo" )) ,"Exclusใo")
		AAdd((oHtml:ValByName("it.chave" )),ALLTRIM(TAUD->TTAT_UNQ))
		AAdd((oHtml:ValByName("it.campo" )),ALLTRIM(TAUD->TTAT_FIELD))
		AAdd((oHtml:ValByName("it.infoold" )),ALLTRIM(TAUD->TTAT_COLD))
		AAdd((oHtml:ValByName("it.infonew" )),ALLTRIM(TAUD->TTAT_CNEW))
    
    
    ElseIf Alltrim(TAUD->TTAT_FIELD)$"G2_TEMPAD/G2_LOTEPAD/G2_RECURSO/G2_MAT01/G2_MAT02" .and. !Empty(TAUD->TTAT_COLD).and. TAUD->TTAT_OPERATI<>"X".AND.TAUD->TTAT_COLD<>TAUD->TTAT_CNEW
       

		If !Alltrim(TAUD->TTAT_FIELD)$"G2_TEMPAD/G2_LOTEPAD" .or.Val(TAUD->TTAT_COLD)<>0   /// Apenas imprime os campos G2_TEMPAD/G2_LOTEPAD quando forem diferentes de 0 (bug que grava como diferente de inclusใo o campo)
		
			AAdd((oHtml:ValByName("it.tabela")) ,TAUD->TABELA)
			AAdd((oHtml:ValByName("it.produto" )),SUBS(TAUD->TTAT_UNQ,3,15))
			AAdd((oHtml:ValByName("it.usuario" )) ,ALLTRIM(TAUD->TTAT_USER))
			AAdd((oHtml:ValByName("it.tipo" )) ,"Altera็ใo")
			AAdd((oHtml:ValByName("it.chave" )),ALLTRIM(TAUD->TTAT_UNQ))
			AAdd((oHtml:ValByName("it.campo" )),ALLTRIM(TAUD->TTAT_FIELD))
			AAdd((oHtml:ValByName("it.infoold" )),ALLTRIM(TAUD->TTAT_COLD))
			AAdd((oHtml:ValByName("it.infonew" )),ALLTRIM(TAUD->TTAT_CNEW))
	
		Endif
    
    
    Endif
    
	TAUD->(DbSkip())
End


cQuery:= " SELECT  'Estruturas(SG1)' AS TABELA ,  TTAT_FIELD, TTAT_COLD, TTAT_CNEW, TTAT_USER, TTAT_OPERATI,  TTAT_UNQ FROM "+RetSqlName("SG1")+"_TTAT_LOG "
cQuery+= "  WHERE CONVERT(char, TTAT_DTIME, 112) >= '"+DTOS(DDATABASE-1)+"'  AND TTAT_FIELD NOT LIKE 'G1_USER%' "

If Select("TAUD") <> 0
	TAUD->(dbCloseArea())
End

DbUseArea(.T.,'TOPCONN',TCGenQry(,,cQuery),"TAUD",.T.,.F.)

While TAUD->(!Eof())
    If (Alltrim(TAUD->TTAT_FIELD)=="G1_COMP".OR. Alltrim(TAUD->TTAT_FIELD)=="G1_COD" ).and. Empty(TAUD->TTAT_COLD).and. TAUD->TTAT_OPERATI<>"X"

		AAdd((oHtml:ValByName("it.tabela")) ,TAUD->TABELA)
		AAdd((oHtml:ValByName("it.produto" )),SUBS(TAUD->TTAT_UNQ,3,15))
		AAdd((oHtml:ValByName("it.usuario" )) ,ALLTRIM(TAUD->TTAT_USER))
		AAdd((oHtml:ValByName("it.tipo" )) ,"Inclusใo")
		AAdd((oHtml:ValByName("it.chave" )),ALLTRIM(TAUD->TTAT_UNQ))
		AAdd((oHtml:ValByName("it.campo" )),ALLTRIM(TAUD->TTAT_FIELD))
		AAdd((oHtml:ValByName("it.infoold" )),ALLTRIM(TAUD->TTAT_COLD))
		AAdd((oHtml:ValByName("it.infonew" )),ALLTRIM(TAUD->TTAT_CNEW))
    
    ElseIf TAUD->TTAT_FIELD=="G1_COD" .and. TAUD->TTAT_OPERATI=="X"  /// Exclusao

		AAdd((oHtml:ValByName("it.tabela")) ,TAUD->TABELA)
		AAdd((oHtml:ValByName("it.produto" )),SUBS(TAUD->TTAT_UNQ,3,15))
		AAdd((oHtml:ValByName("it.usuario" )) ,ALLTRIM(TAUD->TTAT_USER))
		AAdd((oHtml:ValByName("it.tipo" )) ,"Exclusใo")
		AAdd((oHtml:ValByName("it.chave" )),ALLTRIM(TAUD->TTAT_UNQ))
		AAdd((oHtml:ValByName("it.campo" )),ALLTRIM(TAUD->TTAT_FIELD))
		AAdd((oHtml:ValByName("it.infoold" )),ALLTRIM(TAUD->TTAT_COLD))
		AAdd((oHtml:ValByName("it.infonew" )),ALLTRIM(TAUD->TTAT_CNEW))
    
    
    ElseIf Alltrim(TAUD->TTAT_FIELD)$"G1_QUANT/G1_REVINI/G1_REVFIM" .and. !Empty(TAUD->TTAT_COLD).and. TAUD->TTAT_OPERATI<>"X".AND.TAUD->TTAT_COLD<>TAUD->TTAT_CNEW

		AAdd((oHtml:ValByName("it.tabela")) ,TAUD->TABELA)
		AAdd((oHtml:ValByName("it.produto" )),SUBS(TAUD->TTAT_UNQ,3,15))
		AAdd((oHtml:ValByName("it.usuario" )) ,ALLTRIM(TAUD->TTAT_USER))
		AAdd((oHtml:ValByName("it.tipo" )) ,"Altera็ใo")
		AAdd((oHtml:ValByName("it.chave" )),ALLTRIM(TAUD->TTAT_UNQ))
		AAdd((oHtml:ValByName("it.campo" )),ALLTRIM(TAUD->TTAT_FIELD))
		AAdd((oHtml:ValByName("it.infoold" )),ALLTRIM(TAUD->TTAT_COLD))
		AAdd((oHtml:ValByName("it.infonew" )),ALLTRIM(TAUD->TTAT_CNEW))
    
    
    Endif
    
	TAUD->(DbSkip())
End

oProcess:cTo := cEmail
oProcess:Start()

U_VDGRAVLG("SCHALTPROD",cEmail,"Altera็๕es de Produtos","","I")


RpcClearEnv()

Return               


#include "protheus.ch"
#include "topconn.ch"


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED140    บAutor  ณFabricio Cargnin    บ Data ณ  03/30/17   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Relat๓rio de acompanhamento de produ็ใo                    บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function VED178R()
**********************
Local oReport
Local cPerg	:= 'VED178R'


fAjusSX1(cPerg)

Pergunte(cPerg,.F.)

oReport := ReportDef()
oReport:PrintDialog()

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED140    บAutor  ณFabricio Cargnin    บ Data ณ  03/30/17   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณCria estrutura do relat๓rio                                 บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function ReportDef()
***************************
Local oReport
Local oSection1
Local oSection2
oReport := TReport():New('VED178R',"Relatorio de Altera็๕es por Produto",'VED178R',{|oReport| PrintReport(oReport)},"Relatorio de Altera็๕es por Produto")
oReport:SetLandscape() 

//oReport:nFontBody	:= 9 // Define o tamanho da fonte.
///oReport:nLineHeight	:= 50 // Define a altura da linha.
///oReport:nOrientation:=2 //SetPortrait() //SetLansCape()
//รรรรรรรรรรรรรรรรรรรรรรรรรรรรรรรรรรรรรรรรรรรรรรรรรรรรรรรรรรรรรรรยฟ
//ยณ Sessao 1 (oSection1)                                         ยณ
//ร€รรรรรรรรรรรรรรรรรรรรรรรรรรรรรรรรรรรรรรรรรรรรรรรรรรรรรรรรรรรรรรร

oSection1 := TRSection():New(oReport,/*Descricao da Sessรฃo*/,{"TAUD"},/*{Array com as ordens do relatรณrio}*/,/*Campos do SX3*/,/*Campos do SIX*/)
///oSection1:SetLineStyle() //Define a impressao da secao em linha
oSection1:SetHeaderPage()
oSection1:SetReadOnly()

///TRCell():New(oSection1, "B1_FILIAL"	, "QRY", 'FILIAL'	,PesqPict('SB1',"B1_FILIAL"),TamSX3("B1_FILIAL")[1]+1,/*lPixel*/,/*{|| code-block de impressao }*/)

TRCell():New(oSection1,"TABELA"			,"TAUD","Tabela"	   	,/*Picture*/,20,.F.,/*{|| code-block de impressao }*/)
TRCell():New(oSection1,"TTAT_COD"		,"TAUD","Produto"	   	,/*Picture*/,15,.F.,/*{|| code-block de impressao }*/)
TRCell():New(oSection1,"TTAT_FIELD"		,"TAUD","Campo"	   		,/*Picture*/,10,.F.,/*{|| code-block de impressao }*/)
TRCell():New(oSection1,"TTAT_COLD"		,"TAUD","Info Anterior"	,/*Picture*/,30,.F.,/*{|| code-block de impressao }*/)
TRCell():New(oSection1,"TTAT_CNEW"		,"TAUD","Info Nova"	   	,/*Picture*/,30,.F.,/*{|| code-block de impressao }*/)
TRCell():New(oSection1,"TTAT_USER"		,"TAUD","Usuario"	   	,/*Picture*/,15,.F.,/*{|| code-block de impressao }*/)
TRCell():New(oSection1,"TTAT_OPERATI"	,"TAUD","Operacao"	   	,/*Picture*/,5,.F.,/*{|| code-block de impressao }*/)
TRCell():New(oSection1,"TTAT_UNQ"		,"TAUD","Chave"	   		,/*Picture*/,20,.F.,/*{|| code-block de impressao }*/)

Return oReport

Static Function PrintReport(oReport,cPerg,cAlias)
************************************************* 
Local aTabelas  := {}
Local aOrdem    := {}
 
Local cFilter   := ""
Local cOrdem    := ""
Local cOpIn     := ""
Local cAftFilter:= ""
 
Local nOrder    := 0
 
Local oSection
 
FWMsgRun(,{||  } ,  fBuscaDados() , "Consultando banco de dados..." ) // "Consultando banco de dados..."
 
oReport:Section(1):cAlias := "TAUD"
oReport:Section(1):Print()
 
Return


Static Function fBuscaDados()
*****************************

cQuery:= " SELECT  'Rot.Operacใo(SG2)' AS TABELA ,  SUBSTRING(TTAT_UNQ,5,15) TTAT_COD, TTAT_FIELD, TTAT_COLD, TTAT_CNEW, TTAT_USER, TTAT_OPERATI,  TTAT_UNQ FROM "+RetSqlName("SG2")+"_TTAT_LOG "
cQuery+= "  	WHERE CONVERT(char, TTAT_DTIME, 112) BETWEEN '"+DTOS(mv_par03)+"' AND '"+DTOS(mv_par04)+"' AND  TTAT_FIELD NOT LIKE 'G2_USER%' AND "
cQuery+= "   		 ( (TTAT_FIELD='G2_PRODUTO' AND TTAT_OPERATI='X')   OR 
cQuery+= "   		   ( TTAT_FIELD='G2_PRODUTO' AND TTAT_COLD=' ' AND TTAT_OPERATI<>'X') OR
cQuery+= "   		   ( TTAT_FIELD IN ('G2_TEMPAD','G2_LOTEPAD','G2_RECURSO','G2_MAT01','G2_MAT02','G2_OBS') AND  TTAT_COLD<>' '  AND TTAT_OPERATI<>'X' AND TTAT_COLD<>TTAT_CNEW ) )
cQuery+= " 			AND  SUBSTRING(TTAT_UNQ,5,15) BETWEEN '"+mv_par01+"' AND '"+mv_par02+"'
cQuery+= " UNION ALL "
cQuery+= " SELECT  'Estruturas(SG1)' AS TABELA , SUBSTRING(TTAT_UNQ,3,15) TTAT_COD, TTAT_FIELD, TTAT_COLD, TTAT_CNEW, TTAT_USER, TTAT_OPERATI,  TTAT_UNQ FROM "+RetSqlName("SG1")+"_TTAT_LOG "
cQuery+= "  	WHERE CONVERT(char, TTAT_DTIME, 112) BETWEEN '"+DTOS(mv_par03)+"' AND '"+DTOS(mv_par04)+"' AND  TTAT_FIELD NOT LIKE 'G1_USER%' AND  "
cQuery+= "   		 ( (TTAT_FIELD='G1_COMP' AND TTAT_OPERATI='X')   OR 
cQuery+= "   		   ( TTAT_FIELD IN ('G1_COD','G1_COMP') AND TTAT_COLD=' ' AND TTAT_OPERATI<>'X') OR
cQuery+= "   		   ( TTAT_FIELD IN ('G1_QUANT','G1_PERDA','G1_REVINI','G1_REVFIM') AND  TTAT_COLD<>' '  AND TTAT_OPERATI<>'X' AND TTAT_COLD<>TTAT_CNEW ) )
cQuery+= " 			AND  SUBSTRING(TTAT_UNQ,3,15) BETWEEN '"+mv_par01+"' AND '"+mv_par02+"'

If Select("TAUD") <> 0
	TAUD->(dbCloseArea())
End

DbUseArea(.T.,'TOPCONN',TCGenQry(,,cQuery),"TAUD",.T.,.F.)

Return 

Static Function fAjusSX1(cPerg)
********************************
Local aArea := GetArea()                                                                         '
Local aHelpPor:={}
Local aHelpEng:={}
Local aHelpSpa:={}

aadd(aHelpEng,"");aadd(aHelpEng,"")
aadd(aHelpSpa,"");aadd(aHelpSpa,"")

aadd(aHelpPor,"Produto ate");aadd(aHelpPor,"")
U_XPutSx1(cPerg,"01","Produto de"			,"","","mv_ch1","C",15,0,1,"G","","SB1"	,"","","mv_par01","","","","","","","","","","","","","","","","",aHelpPor,aHelpEng,aHelpSpa)

aHelpPor:={}; aadd(aHelpPor,"Informe o Produto Final");aadd(aHelpPor,"")
U_XPutSx1(cPerg,"02","Produto ate"			,"","","mv_ch2","C",15,0,1,"G","","SB1"	,"","","mv_par02","","","","","","","","","","","","","","","","",aHelpPor,aHelpEng,aHelpSpa)


aHelpPor:={}; aadd(aHelpPor,"Data Inicial");aadd(aHelpPor,"")
U_XPutSx1(cPerg,"03","Data de"			,"","","mv_ch3","D",8,0,1,"G","",""	,"","","mv_par03","","","","","","","","","","","","","","","","",aHelpPor,aHelpEng,aHelpSpa)

aHelpPor:={}; aadd(aHelpPor,"Data Final");aadd(aHelpPor,"")
U_XPutSx1(cPerg,"04","Data ate"			,"","","mv_ch4","D",8,0,1,"G","",""	,"","","mv_par04","","","","","","","","","","","","","","","","",aHelpPor,aHelpEng,aHelpSpa)


Return