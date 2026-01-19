#INCLUDE "rwmake.ch"
#INCLUDE "TOPCONN.CH"
#include "ap5mail.ch"
#INCLUDE "PROTHEUS.CH"

User Function estemb()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Declaracao de Variaveis                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Private cQuery2 := ""
Private cTitulo:="Producao - "
Private cPerg := "ESTEMB"
Private cQuery  := ""
Private cArquivo := CriaTrab(,.F.)
Private cDirDocs := MsDocPath() 
validPerg()
If Pergunte("ESTEMB",.T.)

	cQuery := " SELECT Z9_PRODUTO, B1_DESC,Z9_TPEMB, COUNT(*) AS QUANTIDADE FROM SZ9020 "
	cQuery += " INNER JOIN SB1020 ON B1_COD = Z9_PRODUTO                  "
	cQuery += " WHERE Z9_NFISCAL = ''                                     "
	cQuery += " AND SZ9020.D_E_L_E_T_ = ' '                               "
	cQuery += " GROUP BY B1_DESC, Z9_PRODUTO, Z9_TPEMB                    "
	cQuery += " ORDER BY B1_DESC, Z9_PRODUTO, Z9_TPEMB                    "

	cQuery := ChangeQuery(cQuery)
	dbUseArea(.T.,"TOPCONN",TCGenQry(,,cQuery),'ESTEMB',.F.,.F.)
	
	IF Ma280FLock( "SZM" , .T. , .F. ) //Tenta obter exclusividade na Tabela
		SZM->( __dbZap() )              //Limpa todos os registros
		SZM->( dbCloseArea() )          //Fecha a Area de Trabalho
		ChkFile( "SZM" )               //Reabre em Modo Compartilhado
	EndIF	
    	
	DBSELECTAREA('ESTEMB')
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
		
	aCampos := {}
	AADD(aCampos,{"ZM_PRODUTO","Produto"})
	AADD(aCampos,{"ZM_DESC"   ,"Descricao"})
	AADD(aCampos,{"ZM_TPEMB"  ,"Embalagem"})
	AADD(aCampos,{"ZM_SALDO"  ,"Saldo"})
	
	@ 001,001 To 600,600 Dialog oDLG1 Title "Estoque por Embalagem "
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

                                                    
STATIC FUNCTION _MinhaFuncao()
//msgalert("Sem Funcao")
return