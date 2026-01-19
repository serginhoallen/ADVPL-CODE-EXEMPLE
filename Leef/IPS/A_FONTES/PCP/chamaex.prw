#include "Protheus.ch"

User Function chamaex()
If ! ApOleClient( 'MsExcel' )
     MsgStop( "MsExcel nao instalado" )
     Return
EndIf    


cPath:="C:\APEXCEL\"  

APEXCEL()
 
/*
cPath:="C:\APEXCEL\"     
oExcelApp := MsExcel():New()
oExcelApp:WorkBooks:Open( cPath+"TESTEIPS.XLS" ) // Abre uma planilha
oExcelApp:SetVisible(.T.)
*/
return nil   

USER FUNCTION QINI(cProduto)
//PASSA O CODIGO + MV_ULMES
cDtUl:=GETMV("MV_ULMES")
cDtUl:=cDtUl+1

//SB:=POSICIONE("SB9",1,XFILIAL("SB9")+cCodigo,"B9_QINI") 
BEGINSQL ALIAS 'TMP1'
	SELECT SUM(B9_QINI) AS TOTS FROM %table:SB9% SB9
	WHERE
	B9_FILIAL=%xfilial:SB9% AND
	B9_COD=%exp:cProduto% AND
	B9_DATA=%exp:cDTUL% AND
	SB9.D_E_L_E_T_ <> '*'         
ENDSQL         
DBSELECTAREA("TMP1")   
SB:=TMP1->TOTS 

DBCLOSEAREA()

RETURN SB 

/////////////////////TRANSFERENCIA GERAL
USER FUNCTION QTRASGER(cPRODUTO,cTIPO,cDTINI,cDTFIM)     
//cProduto:='000001'
//cTIPO:='DE4'

DTINI:=DTOS(CTOD(cDTINI))
DTFIM:=DTOS(CTOD(cDTFIM))

//D3_EMISSAO
  
BEGINSQL ALIAS 'TMP1'
	SELECT SUM(D3_QUANT) AS TOTS FROM %table:SD3% SD3
	WHERE
	D3_FILIAL=%xfilial:SD3% AND
	D3_COD=%exp:cProduto% AND
	D3_CF=%exp:cTIPO% AND
	D3_EMISSAO>=%exp:DTINI% AND D3_EMISSAO<=%exp:DTFIM% AND
	SD3.D_E_L_E_T_ <> '*'         
ENDSQL         
DBSELECTAREA("TMP1")   
TS:=TMP1->TOTS
DBCLOSEAREA()

RETURN TS


//////////////////////////////////////////


/////////////////////TRANSFERENCIA DO DE4
USER FUNCTION QTRASDE4(cPRODUTO,cDTINI,cDTFIM)     
//cProduto:='000001'
cTIPO:='DE4'

DTINI:=DTOS(CTOD(cDTINI))
DTFIM:=DTOS(CTOD(cDTFIM))

//D3_EMISSAO
  
BEGINSQL ALIAS 'TMP1'
	SELECT SUM(D3_QUANT) AS TOTS FROM %table:SD3% SD3
	WHERE
	D3_FILIAL=%xfilial:SD3% AND
	D3_COD=%exp:cProduto% AND
	D3_CF=%exp:cTIPO% AND
	D3_EMISSAO>=%exp:DTINI% AND D3_EMISSAO<=%exp:DTFIM% AND
	SD3.D_E_L_E_T_ <> '*'         
ENDSQL         
DBSELECTAREA("TMP1")   
TS:=TMP1->TOTS
DBCLOSEAREA()

RETURN TS



/////////////////////   TRANSFERENCIA DO RE4
USER FUNCTION QTRASRE4(cPRODUTO,cDTINI,cDTFIM)     
//cProduto:='000001'
cTIPO:='RE4'

DTINI:=DTOS(CTOD(cDTINI))
DTFIM:=DTOS(CTOD(cDTFIM))

//D3_EMISSAO
  
BEGINSQL ALIAS 'TMP1'
	SELECT SUM(D3_QUANT) AS TOTS FROM %table:SD3% SD3
	WHERE
	D3_FILIAL=%xfilial:SD3% AND
	D3_COD=%exp:cProduto% AND
	D3_CF=%exp:cTIPO% AND
	D3_EMISSAO>=%exp:DTINI% AND D3_EMISSAO<=%exp:DTFIM% AND
	SD3.D_E_L_E_T_ <> '*'         
ENDSQL         
DBSELECTAREA("TMP1")   
TS:=TMP1->TOTS
DBCLOSEAREA()

RETURN TS


/////////////////////
/////QUANTIDADE ENTRADA DO PRODUTO NO SD1
//////////////////////////////////////////
USER FUNCTION QENTR(cPRODUTO,cDTINI,cDTFIM)     
//cProduto:='000001'
cDtUl:=GETMV("MV_ULMES")  
cDtUl:=cDtUl+1

DTINI:=DTOS(CTOD(cDTINI))
DTFIM:=DTOS(CTOD(cDTFIM))


BEGINSQL ALIAS 'TMP1'
	SELECT SUM(D1_QUANT) AS TOTE FROM %table:SD1% SD1
	WHERE
	D1_FILIAL=%xfilial:SD1% AND
	D1_COD=%exp:cProduto% AND    
	D1_DTDIGIT>=%exp:DTINI% AND D1_DTDIGIT<=%exp:DTFIM% AND
	SD1.D_E_L_E_T_ <> '*'
	//D1_DTDIGIT>=%exp:cDtUl% AND
	//SD1.D_E_L_E_T_ <> '*'         
ENDSQL         
DBSELECTAREA("TMP1")   
TE:=TMP1->TOTE     

DBCLOSEAREA()

RETURN TE

/////////////////////
USER FUNCTION QTPRO(cPRODUTO,cDTINI,cDTFIM)      
//cProduto:='000001'
cDtUl:=GETMV("MV_ULMES")
cDtUl:=cDtUl+1

DTINI:=DTOS(CTOD(cDTINI))
DTFIM:=DTOS(CTOD(cDTFIM))


cTIPO:='PR0'
  
BEGINSQL ALIAS 'TMP1'
	SELECT SUM(D3_QUANT) AS TOTS FROM %table:SD3% SD3
	WHERE
	D3_FILIAL=%xfilial:SD3% AND
	D3_COD=%exp:cProduto% AND
	D3_CF=%exp:cTIPO% AND
	D3_EMISSAO>=%exp:DTINI% AND D3_EMISSAO<=%exp:DTFIM% AND
	SD3.D_E_L_E_T_ <> '*'         
ENDSQL         
DBSELECTAREA("TMP1")   
TS:=TMP1->TOTS
DBCLOSEAREA()

RETURN TS


/////////////////////
USER FUNCTION QTPRORE0(cPRODUTO,cDTINI,cDTFIM)      
//cProduto:='000001'
cDtUl:=GETMV("MV_ULMES")
cDtUl:=cDtUl+1

DTINI:=DTOS(CTOD(cDTINI))
DTFIM:=DTOS(CTOD(cDTFIM))


cTIPO:='RE0'
  
BEGINSQL ALIAS 'TMP1'
	SELECT SUM(D3_QUANT) AS TOTS FROM %table:SD3% SD3
	WHERE
	D3_FILIAL=%xfilial:SD3% AND
	D3_COD=%exp:cProduto% AND
	D3_CF=%exp:cTIPO% AND
	D3_EMISSAO>=%exp:DTINI% AND D3_EMISSAO<=%exp:DTFIM% AND
	SD3.D_E_L_E_T_ <> '*'         
ENDSQL         
DBSELECTAREA("TMP1")   
TS:=TMP1->TOTS
DBCLOSEAREA()

RETURN TS





///////////////////////////////////////////////////////////////////////
USER FUNCTION QTDLEI(cPRODUTO,cLOCAL,CDTINI,CDTFIM)     
//cProduto:='000001'
cDtUl:=GETMV("MV_ULMES")
cDtUl:=cDtUl+1          

DTINI:=DTOS(CTOD(cDTINI))
DTFIM:=DTOS(CTOD(cDTFIM))

BEGINSQL ALIAS 'TMP1'
	SELECT SUM(ZFA_QTDLID) AS TOTLID FROM %table:ZFA% ZFA
	WHERE
	ZFA_FILIAL=%xfilial:ZFA% AND
	ZFA_DTALEI>=%exp:DTINI% AND ZFA_DTALEI<=%exp:DTFIM% AND
	ZFA_ARMAZE=%exp:cLocal% AND
	ZFA_CODIGO=%exp:cPRODUTO% AND
  ZFA_DATAVA=%exp:''% AND
  ZFA.D_E_L_E_T_ <> '*'         
ENDSQL         
DBSELECTAREA("TMP1")   
TL:=TMP1->TOTLID
DBCLOSEAREA()

RETURN TL                                                    

             
/////////////////////////////////QTD SAIDA PARA DISTRIBUIDOR////  
/////////////////////////////////APARTIR DA ULTIMA VIRADA MV_ULMES
USER FUNCTION TSAIDIS(cProduto,CDTINI,CDTFIM)     
//cProduto:='000001'
cDtUl:=GETMV("MV_ULMES")
cDtUl:=cDtUl+1

DTINI:=DTOS(CTOD(cDTINI))
DTFIM:=DTOS(CTOD(cDTFIM))

BEGINSQL ALIAS 'TMP1'
	SELECT SUM(D2_QUANT) AS TOTLID FROM %table:SD2% SD2
	WHERE
	D2_FILIAL=%xfilial:SD2% AND
	D2_EMISSAO>=%exp:DTINI% AND D2_EMISSAO<=%exp:DTFIM% AND
	D2_COD=%exp:cPRODUTO%   AND
	SD2.D_E_L_E_T_ <> '*'         
ENDSQL         
DBSELECTAREA("TMP1")   
TL:=TMP1->TOTLID
DBCLOSEAREA()

RETURN TL    
