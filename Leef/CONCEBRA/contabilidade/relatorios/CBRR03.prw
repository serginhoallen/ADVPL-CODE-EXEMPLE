#include "protheus.ch"
#include "prtopdef.ch"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³CBRR003   ºAutor  ³Rafael Barbosa      º Data ³             º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Relatorio de Retencao de Impostos                          º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ SIGACOM                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function CBRR003()
Local oReport

MsgInfo("Relatorio substituido por CBRR05! Solicite ao T.I. alterar seu Menu para novo relatorio. ","Relatorio Desativado")
return(.F.)

If TRepInUse()
	Pergunte("CBRR03",.T.)

	IF Empty(mv_par07)
		MsgInfo("Por favor informe pelo menos um tipo de titulo!","Do Tipo?")
		return .F.
	endif
		
	oReport := ReportDef()
	oReport:PrintDialog()
EndIf         

Return                              

// combo box da pergunta tipo de tit      
User Function fTipoTit()

Local cTitulo:="Tipo de retenção"
Local MvPar
Local MvParDef:=""
Local oWnd
Local MvRetor     := ""
Local MvParam     := ""
Local nAuxFor     := 1
Private aSit:={} 
mvRetor  := '%('
//l1Elem := If (l1Elem = Nil , .F. , .T.)
l1Elem := .F.

oWnd := GetWndDefault()

cAlias    := Alias()               // Salva Alias Anterior
MvPar     := &(Alltrim(ReadVar())) // Carrega Nome da Variavel do Get em Questao
mvRet     := Alltrim(ReadVar())    // Iguala Nome da Variavel ao Nome variavel de Retorno

If !l1Elem
   For nFor := 1 TO Len(alltrim(MvPar))
      Mvparam += Subs(MvPar,nAuxFor,1)
      MvParam += Replicate("*",1)
      nAuxFor := (nFor * 1) + 1
   Next
Endif    

DbSelectArea("SX5")
SX5->(DbSetOrder(1))
if SX5->(DbSeek(xFilial("SX5")+'05' ))
 cChave := SX5->(X5_FILIAL+X5_TABELA)
 
 While !SX5->(Eof()) .And. cChave == SX5->(X5_FILIAL+X5_TABELA)
 
  mvPar     := MvParam
  Aadd(aSit,AllTrim(SX5->X5_CHAVE)+" -  "+AllTrim(SX5->X5_DESCRI))
  MvParDef+=Left(SX5->X5_CHAVE,3)
 
  SX5->(DbSkip())
 
 End
 
 f_Opcoes(@MvPar,cTitulo,aSit,MvParDef,12,49,l1Elem,3,40)

 For I=1 to len(mvpar) step 3
     If substr(mvpar,I,3) # "*"        
        mvRetor += "'"     
        mvRetor += substr(mvpar,I,3)
        mvRetor += "',"
     Endif
 Next   
 mvRetor += "'"  
 mvRetor += "'"  
 mvRetor += ")%"  

 &MvRet :=alltrim(Mvretor)  // Devolve Resultado
 dbSelectArea(cAlias)       // Retorna Alias
 
Endif 
Return .T.

Static Function ReportDef()
Local oReport
Local oSection
Local oBreak

oReport := TReport():New("CBRR03","Relatorio de Retencao de Impostos","CBRR03",{|oReport| PrintReport(oReport)},"Retencao de Impostos")

oSection := TRSection():New(oReport,"Retencao de Impostos",{"SE2","SA2","CC2","SED","SF1"})

TRCell():New(oSection,"E2_PREFIXO","SE2","PREFIXO")
TRCell():New(oSection,"E2_PARCELA","SE2","PARCELA")
TRCell():New(oSection,"E2_NUM","SE2","N.TITULO")
TRCell():New(oSection,"E2_TIPO","SE2","TIPO")
TRCell():New(oSection,"E2_VLCRUZ","SE2","VALOR")
TRCell():New(oSection,"E2_EMISSAO","SE2","DT.EMISSAO RET.")
TRCell():New(oSection,"E2_EMIS1","SE2","DT.EMISSAO PAI")
TRCell():New(oSection,"E2_VENCREA","SE2","DT.VENC")
TRCell():New(oSection,"A2_COD","SA2","COD. FORNEC")
TRCell():New(oSection,"A2_LOJA","SA2","LOJA. FORNEC")
TRCell():New(oSection,"A2_CGC","SA2","CNPJ FORNEC")
TRCell():New(oSection,"A2_NOME","SA2","DESC FORNEC")
TRCell():New(oSection,"CC2_MUN","CC2","MUNICIPIO")
TRCell():New(oSection,"CC2_EST", "CC2","ESTADO")
TRCell():New(oSection,"F1_CODNFE","SF1","COD. VER. NOTA") 
TRCell():New(oSection,"E2_NATUREZ","SE2","NATUREZA")
TRCell():New(oSection,"ED_DESCRIC","SED","DESC.NATUREZA")
TRCell():New(oSection,"E2_CODRET","SE2","COD.RETENC")
TRCell():New(oSection,"E2_SALDO","SE2","SALDO")
TRCell():New(oSection,"E2_ACRESC","SE2","ACRESCIMO")
TRCell():New(oSection,"E2_DECRESC","SE2","DECRESCIMO")
TRCell():New(oSection,"E2_BAIXA","SE2","DT BAIXA")
TRCell():New(oSection,"E2_ORIGEM","SE2","ORIGEM")
TRCell():New(oSection,"E2_HIST","SE2","HISTORICO")

// Adicionado Tarcisio - 27/02/2017
TRCell():New(oSection,"E2_BASEIRF","SE2","BASE IRRF")
TRCell():New(oSection,"E2_BASECSL","SE2","BASE CSLL")
TRCell():New(oSection,"E2_BASEPIS","SE2","BASE PIS")
TRCell():New(oSection,"E2_BASECOF","SE2","BASE COFINS")
TRCell():New(oSection,"E2_BASEISS","SE2","BASE ISS")
//
//oBreak := TRBreak():New(oSection,oSection:Cell("CC2_MUN"),"Totalização p/ Municipio")

//TRFunction():New(oSection:Cell("E2_NUM"),NIL,"COUNT",oBreak)
TRFunction():New(oSection:Cell("E2_VLCRUZ"),NIL,"SUM",oBreak)

Return oReport

Static Function PrintReport(oReport)
Local oSection1 := oReport:Section(1)
Local cPart
Local cFiltro   := ""

//Transforma parametros do tipo Range em expressao SQL para ser utilizada na query
MakeSqlExpr(oReport:uParam)

oSection1:BeginQuery()

BeginSql alias "TMPFILE"

SELECT SE2INS.E2_PREFIXO,SE2INS.E2_PARCELA,SE2INS.E2_NUM,SE2INS.E2_TIPO,SE2INS.E2_VLCRUZ,SE2INS.E2_EMISSAO,SE2.E2_EMISSAO AS E2_EMIS1,SE2INS.E2_VENCREA,SA2.A2_COD,
SA2.A2_LOJA,SA2.A2_CGC,SA2.A2_NOME, CC2.CC2_MUN,CC2.CC2_EST,SF1.F1_CODNFE,
SE2INS.E2_NATUREZ,SED.ED_DESCRIC,SE2INS.E2_CODRET,SE2INS.E2_SALDO,SE2INS.E2_BAIXA,SE2INS.E2_ORIGEM,SE2INS.E2_HIST,SE2INS.E2_ACRESC,SE2INS.E2_DECRESC,
SE2.E2_BASEIRF,
SE2.E2_BASECSL,
SE2.E2_BASEPIS,
SE2.E2_BASECOF,
SE2.E2_BASEISS   
FROM  %table:SE2% SE2 
INNER JOIN ( SELECT  SE2INS.E2_FILIAL,SE2INS.E2_NATUREZ,SE2INS.E2_CODRET,SE2INS.E2_SALDO,SE2INS.E2_BAIXA,SE2INS.E2_ORIGEM,SE2INS.E2_TITPAI,SE2INS.E2_PREFIXO,SE2INS.E2_PARCELA,SE2INS.E2_NUM,
SE2INS.E2_TIPO,SE2INS.E2_VLCRUZ,SE2INS.E2_EMISSAO,SE2INS.E2_VENCREA,SE2INS.E2_HIST,SE2INS.E2_ACRESC,SE2INS.E2_DECRESC,
SE2INS.E2_BASEIRF,
SE2INS.E2_BASECSL,
SE2INS.E2_BASEPIS,
SE2INS.E2_BASECOF,
SE2INS.E2_BASEISS
			 FROM  %table:SE2% SE2INS 
			 WHERE E2_FILIAL = ' ' 
			 AND D_E_L_E_T_ = ' '  
			 AND E2_TIPO IN %exp:mv_par07%  
			 AND E2_MSFIL BETWEEN %exp:mv_par01% AND %exp:mv_par02% 
             AND E2_VENCREA BETWEEN %exp:mv_par05% AND %exp:mv_par06% 
             AND E2_NUM BETWEEN %exp:mv_par03% AND %exp:mv_par04% 
             AND E2_EMISSAO BETWEEN %exp:mv_par14% AND %exp:mv_par15% 
			 AND SE2INS.D_E_L_E_T_ = ' ' )                              
			 SE2INS ON (  SE2INS.E2_FILIAL = ' ' AND  REPLACE( SE2.E2_PREFIXO+SE2.E2_NUM+SE2.E2_PARCELA+SE2.E2_TIPO+SE2.E2_FORNECE+SE2.E2_LOJA,' ','') =  REPLACE( SE2INS.E2_TITPAI,' ','') ) 
LEFT JOIN  %table:SA2%  SA2 ON ( SE2.E2_FILIAL  = ' ' AND SA2.D_E_L_E_T_ = ' ' AND SE2.E2_FORNECE = A2_COD AND SE2.E2_LOJA = A2_LOJA AND SA2.A2_COD  BETWEEN %exp:mv_par10% AND %exp:mv_par11% AND SA2.A2_LOJA BETWEEN %exp:mv_par12% AND %exp:mv_par13%) 
LEFT JOIN  %table:SF1%  SF1 ON ( SF1.D_E_L_E_T_ = ' ' AND SE2.E2_MSFIL = SF1.F1_FILIAL AND SE2.E2_PREFIXO = SF1.F1_SERIE AND SE2.E2_NUM = SF1.F1_DOC AND SF1.F1_FORNECE = SE2.E2_FORNECE AND SF1.F1_LOJA=SE2.E2_LOJA) 
LEFT JOIN  %table:CC2%  CC2 ON ( CC2.CC2_FILIAL = ' ' AND CC2.D_E_L_E_T_ = ' ' AND CC2.CC2_CODMUN = SF1.F1_INCISS AND CC2.CC2_EST = SF1.F1_EST AND CC2.CC2_CODMUN BETWEEN %exp:mv_par08% AND %exp:mv_par09% ) 
LEFT JOIN  %table:SED%  SED ON ( SED.ED_FILIAL = ' ' AND SED.ED_CODIGO = SE2INS.E2_NATUREZ AND SED.D_E_L_E_T_ = SE2.D_E_L_E_T_ )
WHERE SE2.D_E_L_E_T_ = ' ' 

UNION ALL

SELECT SE2INS.E2_PREFIXO,SE2INS.E2_PARCELA,SE2INS.E2_NUM,SE2INS.E2_TIPO,SE2INS.E2_VLCRUZ,SE2INS.E2_EMISSAO,SE2INS.E2_EMISSAO AS E2_EMIS1, SE2INS.E2_VENCREA,SA2.A2_COD,
SA2.A2_LOJA,SA2.A2_CGC,SA2.A2_NOME, ' ' AS CC2_MUN, '' CC2_EST, '' F1_CODNFE,
SE2INS.E2_NATUREZ,SED.ED_DESCRIC,SE2INS.E2_CODRET,SE2INS.E2_SALDO,SE2INS.E2_BAIXA,SE2INS.E2_ORIGEM,SE2INS.E2_HIST,SE2INS.E2_ACRESC,SE2INS.E2_DECRESC,
SE2INS.E2_BASEIRF,
SE2INS.E2_BASECSL,
SE2INS.E2_BASEPIS,
SE2INS.E2_BASECOF,
SE2INS.E2_BASEISS  

FROM  %table:SE2%  SE2INS 
LEFT JOIN  %table:SA2%  SA2 ON ( SE2INS.E2_FILIAL = ' ' AND SA2.D_E_L_E_T_ = ' ' AND SE2INS.E2_FORNECE = A2_COD AND SE2INS.E2_LOJA = A2_LOJA ) 
LEFT JOIN  %table:SED%  SED ON ( SED.ED_FILIAL = ' ' AND SED.ED_CODIGO = SE2INS.E2_NATUREZ AND SED.D_E_L_E_T_ = SE2INS.D_E_L_E_T_ )
WHERE SE2INS.D_E_L_E_T_ = ' ' 
AND E2_FILIAL = ' ' 
AND E2_TIPO IN %exp:mv_par07%  
AND E2_MSFIL BETWEEN %exp:mv_par01% AND %exp:mv_par02% 
AND E2_VENCREA BETWEEN %exp:mv_par05% AND %exp:mv_par06% 
AND E2_NUM BETWEEN %exp:mv_par03% AND %exp:mv_par04% 
AND E2_EMISSAO BETWEEN %exp:mv_par14% AND %exp:mv_par15% 
AND SE2INS.D_E_L_E_T_ = ' ' 
AND SE2INS.E2_TITPAI = ' '
AND SA2.A2_COD  BETWEEN %exp:mv_par10% AND %exp:mv_par11% 
AND SA2.A2_LOJA BETWEEN %exp:mv_par12% AND %exp:mv_par13%

GROUP BY  SE2INS.E2_PREFIXO,SE2INS.E2_PARCELA,SE2INS.E2_NUM,SE2INS.E2_TIPO,SE2INS.E2_VLCRUZ,SE2INS.E2_EMISSAO,SE2INS.E2_VENCREA,SA2.A2_COD,SA2.A2_LOJA,SA2.A2_CGC,SA2.A2_NOME,SE2INS.E2_NATUREZ,
	SED.ED_DESCRIC,SE2INS.E2_CODRET,SE2INS.E2_SALDO,SE2INS.E2_BAIXA,SE2INS.E2_ORIGEM,SE2INS.E2_HIST,SE2INS.E2_ACRESC,SE2INS.E2_DECRESC,
E2_BASEIRF,
E2_BASECSL,
E2_BASEPIS,
E2_BASECOF,
E2_EMISSAO ,
E2_BASEISS                                                                     
ORDER BY E2_NUM,E2_TIPO,E2_PARCELA,E2_VLCRUZ

EndSql       

//aLastQuery    := GetLastQuery()
//cLastQuery    := aLastQuery[2]
/*
Prepara relatorio para executar a query gerada pelo Embedded SQL passando como
parametro a pergunta ou vetor com perguntas do tipo Range que foram alterados
pela funcao MakeSqlExpr para serem adicionados a query
*/

oSection1:EndQuery()
oSection1:SetParentQuery(.T.) 
//MemoWrite("C:\temp\cbrr03.sql",oSection1:GetQuery())
oSection1:Print()
TMPFILE->( DBCloseArea() )
Return