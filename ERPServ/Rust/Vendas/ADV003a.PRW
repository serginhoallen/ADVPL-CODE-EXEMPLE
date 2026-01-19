#INCLUDE "rwmake.ch"
#INCLUDE "TOPCONN.CH"
#include "ap5mail.ch"
#INCLUDE "PROTHEUS.CH"

User Function ADV003A()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Declaracao de Variaveis                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Private cQuery2 := ""
Private cTitulo:="Alerta de Inatividade - Excel"
Private cPerg := "ADV003"
Private cQuery  := ""
Private cArquivo := CriaTrab(,.F.)
Private cDirDocs := MsDocPath() 
validPerg()
If Pergunte("ADV003",.T.)

	cQuery1 := "SELECT DISTINCT A1_COD,A1_LOJA,A1_NOME,A1_MUN,A1_EST,A1_REGIAO,A1_VEND,A1_CONTATO,A1_DDD,A1_TEL,A1_FAX,A1_EMAIL, DATEDIFF(MONTH, MAX(C5_EMISSAO), GETDATE()) as MESES,"
	cQuery1 += "MAX(C5_EMISSAO) AS ULTPED,COUNT(C5_CLIENTE)AS PEDIDOS,"
	cQuery1 += "MEDIA = (SELECT SUM(C6_VALOR) FROM " + retsqlname("SC6") + " WHERE A1_COD = C6_CLI AND A1_LOJA = C6_LOJA AND "+retsqlname("SC6")+".D_E_L_E_T_ <> '*')/ COUNT(A1_NOME),"
	cQuery1 += "TOTAL = (SELECT SUM(C6_VALOR) FROM " + retsqlname("SC6") + " WHERE A1_COD = C6_CLI AND A1_LOJA = C6_LOJA AND "+retsqlname("SC6")+".D_E_L_E_T_ <> '*') "
	cQuery1 += " FROM "+retsqlname("SA1")+" INNER JOIN "+ retsqlname("SC5") +" ON A1_COD = C5_CLIENTE "
	cQuery1 += " WHERE  C5_NUM = ANY (SELECT C6_NUM FROM "+ retsqlname("SC6") +" INNER JOIN "+retsqlname("SF4")+" ON C6_TES = F4_CODIGO WHERE F4_DUPLIC = 'S') AND "
	cQuery1 += " A1_SATIV1 >= '"+(MV_PAR02)+"'  AND A1_SATIV1 <= '"+(MV_PAR03)+"' AND A1_ULTCOM <> ' ' AND "+ retsqlname("SA1") +".D_E_L_E_T_ <> '*' AND C5_EMISSAO >= '"+DTOS(MV_PAR01)+"' AND "
	cQuery1 += " C5_VEND1 >= '"+(MV_PAR04)+"' AND C5_VEND1 <= '" +(MV_PAR05)+ "'"
	cQuery1 += " GROUP BY A1_COD,A1_LOJA,A1_NOME,A1_MUN,A1_EST,A1_REGIAO,A1_VEND,A1_CONTATO,A1_DDD,A1_TEL,A1_FAX,A1_EMAIL "
	cQuery1 += " ORDER BY MESES DESC "

	cQuery := ChangeQuery(cQuery)
	dbUseArea(.T.,"TOPCONN",TCGenQry(,,cQuery),'ADV003A',.F.,.F.)
/*
	IF Ma280FLock( "SZM" , .T. , .F. ) // Tenta obter exclusividade na Tabela
		SZM->( __dbZap() )             // Limpa todos os registros
		SZM->( dbCloseArea() )         // Fecha a Area de Trabalho
		ChkFile( "SZM" )               // Reabre em Modo Compartilhado
	EndIF	
*/
	aCampos := {}
	AADD(aCampos,{"CODCLI","Produto"})
	AADD(aCampos,{"LOJA","Descricao"})
	AADD(aCampos,{"NOME","Embalagem"})
	AADD(aCampos,{"MESES","Saldo"})
	AADD(aCampos,{"ULTPED","Saldo"})
	AADD(aCampos,{"PEDIDOS","Saldo"})
	AADD(aCampos,{"MESES","Saldo"})
	AADD(aCampos,{"MESES","Saldo"})
	AADD(aCampos,{"MESES","Saldo"})
	AADD(aCampos,{"MESES","Saldo"})
	AADD(aCampos,{"MESES","Saldo"})
	AADD(aCampos,{"MESES","Saldo"})
	AADD(aCampos,{"MESES","Saldo"})
	AADD(aCampos,{"MESES","Saldo"})
	AADD(aCampos,{"MESES","Saldo"})





    	
	DBSELECTAREA('ADV003A')
	dbgotop()
	while .not. eof()
		dbselectarea("SZM")
		reclock("SZM",.T.)
		zm_filial  := xfilial("SZM")
		zm_produto := estemb->z9_produto
		zm_desc    := estemb->b1_desc
		zm_tpemb   := estemb->z9_tpemb
		zm_saldo   := estemb->quantidade
		msunlock()
		dbcommit()
		dbselectarea("ESTEMB")
		DBSKIP()
	end
	DBSELECTAREA("SZM")
	
	@ 001,001 To 600,600 Dialog oDLG1 Title "Estoque por Embalagem"
	@ 005,005 TO 270,280 BROWSE "SZM" FIELDS aCampos object _oTeste
	_oTeste:oBrowse:bLDblClick := {|| _MinhaFuncao()}
	
	@ 028,010 Button "Exp Excel" Size 50,10 Action (ExpExcel("SZM"))
	
	Activate Dialog oDLG1 
	
	////////////////////////
	ESTEMB->(dbCloseArea())
	SZM->(dbCloseArea())
	//	EnviaEmail()
EndIf
Return

Static Function ValidPerg()
Private i,j
dbSelectArea("SX1")
dbSetOrder(1)
cPerg := PADR("ESTEMB",6)
aRegs:={}
// Grupo/Ordem/Pergunta/Perg.Espanhol/Perg.Ingles/Variavel/Tipo/Tamanho/Decimal/Presel/GSC/Valid/Var01/Def01/DefSPA1/DefIng1/Cnt01/Var02/Def02/DefSPA2/DefIng2/Cnt02/Var03/Def03/DefSPA3/DefIng3/Cnt03/Var04/Def04/DefSPA4/DefIng4/Cnt04/Var05/Def05/DefSPA5/DefIng5/Cnt05/Alias/Grupo
AADD(aRegs,{cPerg,"01","Do Produto ?","","","mv_ch01","C",15,0,0,"G","","mv_par01","","","","","","","","","","","","","","","","","","","","","","","","","","",""})
AADD(aRegs,{cPerg,"02","Ate o Produto ?","","","mv_ch02","C",15,0,0,"G","","mv_par02","","","","","","","","","","","","","","","","","","","","","","","","","","",""})
For i:=1 to Len(aRegs)
	If !dbSeek(cPerg+aRegs[i,2])
		RecLock("SX1",.t.)
		For j:=1 to len(aRegs[i])
			FieldPut(j,aRegs[i,j])
		Next
		MsUnlock()
		dbCommit()
	Endif
Next
Return


STATIC FUNCTION EXPEXCEL(AREA)
Local cPath	   := AllTrim(GetTempPath())
Local oExcelApp
Local cArquivo := "OPS"
dbSelectArea(AREA)             
X := cDirDocs+"\"+cArquivo+".DBF"
COPY TO &X VIA "DBFCDXADS"
CpyS2T( cDirDocs+"\"+cArquivo+".DBF" , cPath, .T. ) 
////
If ! ApOleClient( 'MsExcel' )
  MsgStop('MsExcel nao instalado') 
  Return Nil
EndIf
oExcelApp := MsExcel():New()
msgalert("Abrir Arquivo: "+cPath+cArquivo+".DBF")
oExcelApp:WorkBooks:Open( cPath+cArquivo+".DBF" ) // Abre uma planilha  
oExcelApp:SetVisible(.T.)
Return Nil

                                            
