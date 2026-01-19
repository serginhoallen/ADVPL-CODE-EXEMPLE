#INCLUDE "MATR650.CH"
#INCLUDE "RWMAKE.CH"
#INCLUDE "TOPCONN.CH"

/*
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±⁄ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒø±±
±±≥Programa  ≥ MATR650  ≥ Autor ≥ Marco Bianchi         ≥ Data ≥ 30/06/06 ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥DescriáÖo ≥ Relacao de Notas Fiscais por Transportadora                ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥Uso       ≥ SIGAFAT - R4                                               ≥±±
±±¿ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
*/

User Function ML_650()

//Define Variaveis
LOCAL nX           := 0
LOCAL CbTxt,titulo
LOCAL cDesc1       := "Este programa ira emitir a relacao de notas fiscais por"
LOCAL cDesc2       := "ordem de Transportadora."
LOCAL cDesc3       := ""
LOCAL CbCont,wnrel
LOCAL tamanho      := "M"
LOCAL limite       := 132
LOCAL cString      := "SF2"

PRIVATE aReturn    := { "Zebrado", 1, "Administracao", 1, 2, 1, "",1 }
PRIVATE nomeprog   := "ML_650"
PRIVATE aLinha     := {}
PRIVATE nLastKey   := 0
PRIVATE cPerg      := Padr("MLR650",Len(SX1->X1_GRUPO))
PRIVATE cVolPict   := PesqPict("SF2","F2_VOLUME1",8)
Private _aArqTrb   := {}

//Monta cabecalhos e verifica tipo de impressao
titulo := "Relacao das Notas Fiscais para as Transportadoras"

u_ArqTrb ("FechaTodos",,,,_aArqTrb)

//Variaveis utilizadas para Imporessao do Cabecalho e Rodape
cbtxt    := SPACE(10)
cbcont   := 0
li       := 80
m_pag    := 1

//Verifica as perguntas selecionadas
_ValidPerg()
Pergunte(cPerg,.F.)

//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥ Variaveis utilizadas para parametros                         ≥
//≥ mv_par01        	// Da Transportadora                        ≥
//≥ mv_par02        	// Ate a Transportadora                     ≥
//≥ mv_par03        	// Da Nota                                  ≥
//≥ mv_par04        	// Ate a Nota                               ≥
//≥ mv_par05        	// Qual moeda                               ≥
//≥ mv_par06        	// Da Emissao                               ≥
//≥ mv_par07        	// Ate Emissao                              ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ

//Envia controle para a funcao SETPRINT
wnrel:="ML_650"            //Nome Default do relatorio em Disco

wnrel:=SetPrint(cString,wnrel,cPerg,@titulo,cDesc1,cDesc2,cDesc3,.F.,"",,Tamanho)

If nLastKey==27
	dbClearFilter()
   Return
Endif

SetDefault(aReturn,cString)

If nLastKey==27
	dbClearFilter()
   Return
Endif

RptStatus({|lEnd| C650Imp(@lEnd,wnRel,cString)},Titulo)

u_ArqTrb ("FechaTodos",,,,_aArqTrb)

Return 

/*
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±⁄ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒø±±
±±≥FunáÖo    ≥ C650IMP  ≥ Autor ≥ Rosane Luciane Chene  ≥ Data ≥ 09.11.95 ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥DescriáÖo ≥ Chamada do Relatorio                                       ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥ Uso      ≥ MATR650			                                            ≥±±
±±¿ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
*/
Static Function C650Imp(lEnd,WnRel,cString)

//Define Variaveis
LOCAL CbTxt,titulo

LOCAL CbCont,cabec1,cabec2
LOCAL tamanho:="M"
LOCAL nNumNota,nTotVol,nTotQtde,nTotPeso,nTotVal,nQuant,lContinua:=.T.
LOCAL nTamNF := TamSX3("F2_DOC")[1]
LOCAL cCond  := ""

Private _aAreaQry  := {}
Private _aAreaQry2 := {}
Private cTmpAlias  := ""
Private cTmpAlias2 := ""
Private cArqTrb    := GetNextAlias()
Private _sQuery    := ""
Private sNomCF     := ""
Private sNomMun    := ""
Private sNomTrsp   := ""
Private sNomCond   := ""
Private cTransp    := "######"

Private _cMotCGC := ""
Private	_cAj1CGC := ""
Private	_cAj2CGC := ""

//Monta cabecalhos e verifica tipo de impressao
titulo := "RELACAO DAS NOTAS FISCAIS PARA AS TRANSPORTADORAS - MOEDA" + " - " + GetMv("MV_MOEDA" + STR(MV_PAR08,1)) +  " - "+ DTOC(mv_par09)+" atÈ "+DTOC(mv_par10)

cabec1 := IIF(mv_par11==1,"REC.DEP  |EMPRESA N.FISCAL   I N F O R M A C O E S  D O   C L I E N T E QUANTIDADE           VALOR  MUNICIPIO        COND. PAGAMENTO",;
                          "REC.DEP  |EMPRESA N.FISCAL   I N F O R M A C O E S  D O  CLI/FORNECEDOR QUANTIDADE           VALOR  MUNICIPIO        COND. PAGAMENTO")

cabec2 := "DATA HORA|"

nTipo  := IIF(aReturn[4]==1,15,18)

//Variaveis utilizadas para Impressao do Cabecalho e Rodape
cbtxt    := SPACE(10)
cbcont   := 0
li       := 80
m_pag    := 1

u_ArqTrb ("Cria", cArqTrb, {{"INFO01","C",002,0},;   // Filial
								    {"INFO02","C",006,0},;   // Transportadora
								    {"INFO03","C",009,0},;   // Documento
								    {"INFO04","C",003,0},;   // Serie
								    {"INFO05","C",040,0},;   // Nome Transportadora
								    {"INFO06","C",030,0},;   // Nome Cliente/Fornecedor
								    {"INFO07","C",015,0},;   // Municipio Cliente/Fornecedor
								    {"INFO08","N",014,2},;   // Quantidade
								    {"INFO09","N",014,2},;   // Moeda
								    {"INFO10","C",014,0},;   // Condicao de Pagamento
								    {"INFO11","C",006,0},;   // Cliente - (substituindo) Volumes
								    {"INFO12","N",014,2},;  // Valor
								    {"INFO13","C",006,0},;  // Rota 20171024
								    {"INFO14","C",040,0},;  // Motorista
								    {"INFO15","C",040,0},;  // Ajudante1
								    {"INFO16","C",040,0}},;  // Ajudante2
                            {"INFO01+INFO02+INFO03+INFO04","INFO01+INFO07"}, ; //INDICE -> FILIAL + TRANSPORTADORA + DOCUMENTO + SERIE
                            _aArqTrb)

_aAreaQry := GetArea()
cTmpAlias := GetNextAlias()
_sQuery   := ""
If Empty(mv_par05)
	_sQuery   := " SELECT SF2.F2_FILIAL, "
	_sQuery   += "        SF2.F2_TRANSP, "
	_sQuery   += "        SF2.F2_DOC, "
	_sQuery   += "        SF2.F2_SERIE, "
	_sQuery   += "        SF2.F2_CLIENTE, "
	_sQuery   += "        SF2.F2_LOJA, "
	_sQuery   += "        SF2.F2_EMISSAO, "
	_sQuery   += "        SF2.F2_TIPO, "
	_sQuery   += "        SF2.F2_VOLUME1, "
	_sQuery   += "        SF2.F2_VALBRUT, "
	_sQuery   += "        SF2.F2_COND, "
	_sQuery   += "        SF2.F2_PBRUTO, "
	_sQuery   += "        SF2.F2_VEND1, "
	_sQuery   += "        SF2.F2_CARGA "
	_sQuery   += "   FROM "+RetSqlName("SF2")+" SF2 "
	_sQuery   += "  WHERE SF2.D_E_L_E_T_ = '' "
	_sQuery   += "    AND SF2.F2_FILIAL  = '"+xFilial("SF2")+"'"
	_sQuery   += "    AND SF2.F2_TRANSP BETWEEN '"+mv_par01+"' AND '"+mv_par02+"' "
	_sQuery   += "    AND SF2.F2_TIPO <> 'D' "
	If mv_par11 == 1
	   _sQuery   += "    AND SF2.F2_TIPO <> 'B' "
	EndIf
	_sQuery   += "    AND SF2.F2_DOC BETWEEN '" +mv_par03+"' AND '"+mv_par04+"' "
	_sQuery   += "    AND SF2.F2_SERIE = '"+mv_par07+"'"
	_sQuery   += "    AND SF2.F2_EMISSAO BETWEEN '"+DTOS(mv_par09)+"' AND '"+DTOS(mv_par10)+"' "
	_sQuery   += " ORDER BY F2_FILIAL, "
	_sQuery   += "          F2_TRANSP, "
	_sQuery   += "          F2_DOC, "
	_sQuery   += "          F2_SERIE "
	
Else
   _sQuery   := " ( SELECT SF2.F2_FILIAL, "
	_sQuery   += "        SF2.F2_TRANSP, "
	_sQuery   += "        SF2.F2_DOC, "
	_sQuery   += "        SF2.F2_SERIE, "
	_sQuery   += "        SF2.F2_CLIENTE, "
	_sQuery   += "        SF2.F2_LOJA, "
	_sQuery   += "        SF2.F2_EMISSAO, "
	_sQuery   += "        SF2.F2_TIPO, "
	_sQuery   += "        SF2.F2_VOLUME1, "
	_sQuery   += "        SF2.F2_VALBRUT, "
	_sQuery   += "        SF2.F2_COND, "
	_sQuery   += "        SF2.F2_PBRUTO, "
	_sQuery   += "        SF2.F2_VEND1, "
	_sQuery   += "        SF2.F2_CARGA "
	_sQuery   += "   FROM "+RetSqlName("SF2")+" SF2 "
	_sQuery   += "  WHERE SF2.D_E_L_E_T_ = '' "
	_sQuery   += "    AND SF2.F2_FILIAL  = '"+xFilial("SF2")+"'"
	_sQuery   += "    AND SF2.F2_TRANSP BETWEEN '"+mv_par01+"' AND '"+mv_par02+"' "
	_sQuery   += "    AND SF2.F2_TIPO <> 'D' "
	If mv_par11 == 1
	   _sQuery   += "    AND SF2.F2_TIPO <> 'B' "
	EndIf
	_sQuery   += "    AND SF2.F2_DOC BETWEEN '" +mv_par03+"' AND '"+mv_par04+"' "
	_sQuery   += "    AND SF2.F2_SERIE = '"+mv_par07+"'"
	_sQuery   += "    AND SF2.F2_EMISSAO BETWEEN '"+DTOS(mv_par09)+"' AND '"+DTOS(mv_par10)+"' "
	_sQuery   += " GROUP BY SF2.F2_FILIAL, "
	_sQuery   += "        SF2.F2_TRANSP, "
	_sQuery   += "        SF2.F2_DOC, "
	_sQuery   += "        SF2.F2_SERIE, "
	_sQuery   += "        SF2.F2_CLIENTE, "
	_sQuery   += "        SF2.F2_LOJA, "
	_sQuery   += "        SF2.F2_EMISSAO, "
	_sQuery   += "        SF2.F2_TIPO, "
	_sQuery   += "        SF2.F2_VOLUME1, "
	_sQuery   += "        SF2.F2_VALBRUT, "
	_sQuery   += "        SF2.F2_COND, "
	_sQuery   += "        SF2.F2_PBRUTO, "
	_sQuery   += "        SF2.F2_VEND1, "
	_sQuery   += "        SF2.F2_CARGA )"
	_sQuery   += " UNION ALL "
	_sQuery   += "( SELECT SF2.F2_FILIAL, "
	_sQuery   += "        SF2.F2_TRANSP, "
	_sQuery   += "        SF2.F2_DOC, "
	_sQuery   += "        SF2.F2_SERIE, "
	_sQuery   += "        SF2.F2_CLIENTE, "
	_sQuery   += "        SF2.F2_LOJA, "
	_sQuery   += "        SF2.F2_EMISSAO, "
	_sQuery   += "        SF2.F2_TIPO, "
	_sQuery   += "        SF2.F2_VOLUME1, "
	_sQuery   += "        SF2.F2_VALBRUT, "
	_sQuery   += "        SF2.F2_COND, "
	_sQuery   += "        SF2.F2_PBRUTO, "
	_sQuery   += "        SF2.F2_VEND1, "
	_sQuery   += "        SF2.F2_CARGA "
	_sQuery   += "   FROM "+RetSqlName("SF2")+" SF2 "
	_sQuery   += "  WHERE SF2.D_E_L_E_T_ = '' "
	_sQuery   += "    AND SF2.F2_FILIAL  = '"+xFilial("SF2")+"'"
	_sQuery   += "    AND SF2.F2_TRANSP BETWEEN '"+mv_par01+"' AND '"+mv_par02+"' "
	_sQuery   += "    AND SF2.F2_TIPO <> 'D' "
	If mv_par11 == 1
	   _sQuery   += "    AND SF2.F2_TIPO <> 'B' "
	EndIf
	_sQuery   += "    AND SF2.F2_DOC BETWEEN '" +mv_par05+"' AND '"+mv_par06+"' "
	_sQuery   += "    AND SF2.F2_SERIE = '"+mv_par07+"' "
	_sQuery   += "    AND SF2.F2_EMISSAO BETWEEN '"+DTOS(mv_par09)+"' AND '"+DTOS(mv_par10)+"' "
	_sQuery   += " GROUP BY SF2.F2_FILIAL, "
	_sQuery   += "        SF2.F2_TRANSP, "
	_sQuery   += "        SF2.F2_DOC, "
	_sQuery   += "        SF2.F2_SERIE, "
	_sQuery   += "        SF2.F2_CLIENTE, "
	_sQuery   += "        SF2.F2_LOJA, "
	_sQuery   += "        SF2.F2_EMISSAO, "
	_sQuery   += "        SF2.F2_TIPO, "
	_sQuery   += "        SF2.F2_VOLUME1, "
	_sQuery   += "        SF2.F2_VALBRUT, "
	_sQuery   += "        SF2.F2_COND, "
	_sQuery   += "        SF2.F2_PBRUTO, "
	_sQuery   += "        SF2.F2_VEND1, "
	_sQuery   += "        SF2.F2_CARGA )"
EndIf
DbUseArea(.t.,'TOPCONN',TcGenQry(,,_sQuery),cTmpALias,.f.,.f.)
TcSetField(cTmpAlias,"F2_EMISSAO","D")
While !(cTmpALias)->(Eof()) .And. lContinua
	
	_aAreaSA4 := GetArea()
	DbSelectArea("SA4")
	DbSetOrder(1)
	If dbSeek(cFilial+(cTmpALias)->F2_TRANSP)
       sNomTrsp := PadR(SA4->A4_NOME,40)
   EndIf
   RestArea(_aAreaSA4)
		
	_aAreaQry2 := GetArea()
   cTmpAlias2  := GetNextAlias()
   _sQuery     := ""
   _sQuery     := " SELECT SUM(SD2.D2_QUANT) QUANT"
   _sQuery     += "   FROM "+RetSqlName("SD2")+" SD2 "
   _sQuery     += "  WHERE SD2.D_E_L_E_T_ = '' "
   _sQuery     += "    AND SD2.D2_FILIAL  = '"+xFilial("SD2")+"' "
   _sQuery     += "    AND SD2.D2_DOC     = '"+(cTmpALias)->F2_DOC+"'"
   _sQuery     += "    AND SD2.D2_SERIE   = '"+(cTmpALias)->F2_SERIE+"'"
   _sQuery     += "    AND SD2.D2_CLIENTE = '"+(cTmpALias)->F2_CLIENTE+"'"
   _sQuery     += "    AND SD2.D2_LOJA    = '"+(cTmpALias)->F2_LOJA+"'"
	DbUseArea(.t.,'TOPCONN',TcGenQry(,,_sQuery),cTmpALias2,.F.,.F.)
	If !(cTmpALias2)->(Eof())
      nQuant := (cTmpALias2)->QUANT
   EndIf
   (cTmpALias2)->(DbCloseArea())
   RestArea(_aAreaQry2)
   
	If (cTmpALias)->F2_TIPO <> "B"
		_aAreaSA1 := GetArea()
		dbSelectArea("SA1")
		dbSetOrder(1)
		IF dbSeek(cFilial+(cTmpALias)->F2_CLIENTE+(cTmpALias)->F2_LOJA)
			sNomCF  := UPPER(SUBSTR(SA1->A1_NOME,1,30))
			sNomMun := PadR(SA1->A1_MUN,15)
			sCodCli := SA1->A1_COD
		EndIF
		RestArea(_aAreaSA1)
	Else
	   _aAreaSA2 := GetArea()
		dbSelectArea("SA2")
		dbSetOrder(1)
		IF dbSeek(cFilial+(cTmpALias)->F2_CLIENTE+(cTmpALias)->F2_LOJA)
			sNomCF  := UPPER(SUBSTR(SA2->A2_NOME,1,30))
			sNomMun := PadR(SA2->A2_MUN,15)
			sCodCli := SA2->A2_COD
		EndIf
		RestArea(_aAreaSA2)
	EndIf
	
	_aAreaSE4 := GetArea()
	DbSelectArea("SE4")
	DbSetOrder(1)
	If DbSeek(xFilial("SE4")+(cTmpALias)->F2_COND)
	    sNomCond := Left(SE4->E4_DESCRI,15)	
	 EndIf
	RestArea(_aAreaSE4)
	
	_aAreaTmp := GetArea()
	DbSelectArea(cArqTrb)
	DbSetOrder(1)
	If !(Dbseek((cTmpALias)->F2_FILIAL+(cTmpALias)->F2_TRANSP+(cTmpALias)->F2_DOC+(cTmpALias)->F2_SERIE))
	   RecLock(cArqTrb, .T.)
	   (cArqTrb)->INFO01 := (cTmpALias)->F2_FILIAL  // Filial
	   (cArqTrb)->INFO02 := (cTmpALias)->F2_TRANSP  // Transportadora
	   (cArqTrb)->INFO03 := (cTmpALias)->F2_DOC     // Documento
	   (cArqTrb)->INFO04 := (cTmpALias)->F2_SERIE   // Serie
	   (cArqTrb)->INFO05 := sNomTrsp                // Nome Transportadora
	   (cArqTrb)->INFO06 := sNomCF                  // Nome Cliente/Fornecedor
	   (cArqTrb)->INFO07 := sNomMun                 // Municipio Cliente/Fornecedor
	   (cArqTrb)->INFO08 := nQuant                  // Quantidade
	   (cArqTrb)->INFO09 := xMoeda((cTmpALias)->F2_VALBRUT,1,mv_par08,(cTmpALias)->F2_EMISSAO)  // Moeda
	   (cArqTrb)->INFO10 := sNomCond                // Condicao de Pagamento
	   (cArqTrb)->INFO11 := sCodCli                 // (cTmpALias)->F2_VOLUME1  // Volumes
	   (cArqTrb)->INFO12 := (cTmpALias)->F2_VALBRUT // Valor
	   (cArqTrb)->INFO13 := (cTmpALias)->F2_VEND1   // Rota
	    
	   //Pesquisa na carga.
	   if !Empty((cTmpALias)->F2_CARGA)

	   		DbSelectArea("DAK")
	   		DbSetorder(1)
	   		if DbSeek(xFilial("DAK")+(cTmpALias)->F2_CARGA)
				(cArqTrb)->INFO14:= FBuscaCpo("DA4",1,xFilial("DA4")+DAK->DAK_MOTORI,"DA4_NOME")  // Motorista
				(cArqTrb)->INFO15:= FBuscaCpo("DAU",1,xFilial("DAU")+DAK->DAK_AJUDA1,"DAU_NOME")	// Ajudante1
				(cArqTrb)->INFO16:= FBuscaCpo("DAU",1,xFilial("DAU")+DAK->DAK_AJUDA2,"DAU_NOME")	// Ajudante2
				_cMotCGC := Posicione("DA4",1,xFilial("DA4")+DAK->DAK_MOTORI,"DA4_CGC")
				_cAj1CGC := Posicione("DAU",1,xFilial("DAU")+DAK->DAK_AJUDA1,"DAU_CGC")
	   			_cAj2CGC := Posicione("DAU",1,xFilial("DAU")+DAK->DAK_AJUDA2,"DAU_CGC")
				
			Endif
			
	   Endif
	   
	   
	   MsUnlock(cArqTrb)
	EndIf
	RestArea(_aAreaTmp)
	
	(cTmpALias)->(DbSkip())
	
	sNomCF    := ""
	sNomMun   := ""
	sNomTrsp  := ""
	sNomCond  := ""
	nQUant    := 0

End Do
(cTmpALias)->(DbCloseArea())
RestArea(_aAreaQry)

//----------
//IMPRESSAO
//----------
DbSelectArea(cArqTrb)
(cArqTrb)->(DbGoTop())

SetRegua(RecCount())

For nX:=1 To mv_par12
	
	nNumNota := 0
	nTotMun  := 0
	nTotVol  := 0
	nTotQtde := 0
	nTotVal  := 0
	li       := 80
	cTransp  := "######"
	cMun     := "###############"
	
	DbSelectArea(cArqTrb)
	DbSetOrder(1)
	(cArqTrb)->(DbGoTop())
	Do While !(cArqTrb)->(Eof())
	   
	   IF lEnd
			@PROW()+1,001 Psay "******CANCELADO PELO OPERADOR******"
			EXIT
		ENDIF
	   
	   If li > 60
			cabec(titulo,cabec1,cabec2,nomeprog,tamanho,nTipo)
		EndIf
	   
	   If cTransp != (cArqTrb)->INFO02
	      //@ li, 004 Psay '|    | ' + (cArqTrb)->INFO02 + ' - ' + (cArqTrb)->INFO05
	      //li++
	      cTransp := (cArqTrb)->INFO02
	   EndIf
	   
	   li++
	   @ li, 004 Psay '|  | '
	   @ li, 013 Psay (cArqTrb)->INFO03+"-"+(cArqTrb)->INFO04
	   //@ li, 035 Psay (cArqTrb)->INFO11 PicTure cVolPict 
	   @ li, 026 Psay (cArqTrb)->INFO13
	   @ li, 032 Psay (cArqTrb)->INFO11
	   @ li, 040 Psay (cArqTrb)->INFO06
	   @ li, 100 Psay (cArqTrb)->INFO07
	   @ li, 071 Psay (cArqTrb)->INFO08 PicTure TM((cArqTrb)->INFO08,11)
	   @ li, 083 Psay (cArqTrb)->INFO09 PicTure TM((cArqTrb)->INFO09,15)
	   @ li, 117 Psay (cArqTrb)->INFO10

	   nNumNota++
		//nTotVol += (cArqTrb)->INFO11
		nTotQtde+= (cArqTrb)->INFO08
		nTotVal += (cArqTrb)->INFO12
		
	   (cArqTrb)->(DbSkip())
	   
	   IncRegua()
	   
	EndDo
	
	If li > 60
		cabec(titulo,cabec1,cabec2,nomeprog,tamanho,nTipo)
	EndIf
	
	//li++
	//@ li,04 Psay '|    |'
	li+=2
	@ li,00 Psay __PrtFatLine()
	li++
	@ li,002 Psay "TOTAL ------->"
	@ li,018 Psay nNumNota	PicTure '999'
	@ li,035 Psay nTotVol   PicTure TM(nTotVol,11)
	@ li,071 Psay nTotQtde	PicTure TM(nTotQtde,11)
	@ li,083 Psay xMoeda(nTotVal,1,mv_par08,dDatabase)	PicTure TM(nTotVal,15)
	li++
	@ li,00 Psay __PrtFatLine()
	li++
	
	IF li > 70
		cabec(titulo,cabec1,cabec2,nomeprog,tamanho,nTipo)
	EndIF
	
	//IMPRIME RESUMO DAS CIDADES
	li++
	@ li, 035 Psay " --- Relacao de Notas por Cidades --- "
	DbSelectArea(cArqTrb)
	DbSetOrder(2)
	(cArqTrb)->(DbGoTop())
	
	_cCodMot := ''
	_cAjuda1 := ''
	_cAjuda2 := ''
	Do While !(cArqTrb)->(Eof())
	   
	   If li > 70
			cabec(titulo,cabec1,cabec2,nomeprog,tamanho,nTipo)
		EndIf
	   
	   If cMun != (cArqTrb)->INFO07
	      
	      If cMun != "###############"
	         li++
	         cMun := ALLTRIM(cMun)+Replicate(".", 25-Len(ALLTRIM(cMun)))
	         @ li, 037 Psay cMun
	         @ li, 062 Psay nTotMun Picture "@E 9999"
	      EndIf
	      
	      cMun := (cArqTrb)->INFO07
	      nTotMun := 0
	      
	   EndIf
	   
	   nTotMun++
	   
	   _cCodMot := alltrim((cArqTrb)->INFO14)
	   _cAjuda1 := Alltrim((cArqTrb)->INFO15)
	   _cAjuda2 := Alltrim((cArqTrb)->INFO16)
	     
	   (cArqTrb)->(DbSkip())
	 EndDo
	 
	 If li > 70
	  	 cabec(titulo,cabec1,cabec2,nomeprog,tamanho,nTipo)
	 EndIf
	 
	 li++
    cMun := ALLTRIM(cMun)+Replicate(".", 25-Len(ALLTRIM(cMun)))
    @ li, 037 Psay cMun
    @ li, 062 Psay nTotMun Picture "@E 9999"
	 
	 If li > 70
	    cabec(titulo,cabec1,cabec2,nomeprog,tamanho,nTipo)
	 EndIf
		
	 li+=2
	 @ li,002 Psay "Responsabilizo-me na entrega das mercadorias referentes as notas fiscais acima, bem como na cobranÁa das notas fiscais ‡ vista e"
	 li++
	 //20170922 @ li,002 Psay "comprometendo-me na prestaÁ„o de contas das mesmas no retorno ‡ empresa."
	 @ li,002 Psay "realizando seu imediato depÛsito na conta da empresa, comprometendo-me na prestaÁ„o de contas dos comprovantes no retorno ‡ empresa."
	 li++                                                                                    
	 li++
	 @ li,002 Psay "Favor justificar a falta de canhoto ao lado de cada Nota Fiscal."
	 li++
	 li++
	/* @ li,002 Psay "                                                                                          _____________________________________"
	 li++
	 @ li,002 Psay "                                                                                                  A s s i n a t u r a          "*/
	 
	 If !Empty(_cAjuda2)
		 @ li,002 Psay space(3) + Replicate("_",40) + space(3) + Replicate("_",40) + Space(3)+ Replicate("_",40) + Space(3)
		 li++
		 @ li,002 Psay space(3) + PADC("MOTORISTA",40," ") + space(3) + PADC("AJUDANTE",40," ") + Space(3)+ PADC("AJUDANTE",40," ") + Space(3)
		 li++
		 @ li,002 Psay space(3) + PADC(_cCodMot,40," ") + space(3) + PADC(_cAjuda1,40," ") + Space(3)+ PADC(_cAjuda2,40," ") + Space(3)
		 li++
		 @ li,002 Psay space(3) + PADC("CPF: " + _cMotCGC,40," ") + space(3) + PADC("CPF: " + _cAj1CGC,40," ") + Space(3)+ PADC(" CPF: " + _cAj2CGC,40," ") + Space(3)		 
		 
	 Elseif !Empty(_cAjuda1)
		  @ li,002 Psay space(10) + Replicate("_",40) + space(10) + Replicate("_",40) + Space(10)
		   li++
		 @ li,002 Psay space(3) + PADC("MOTORISTA",40," ") + space(10) + PADC("AJUDANTE",40," ") + Space(10)
		  	li++
		  	 @ li,002 Psay space(10) + PADC(_cCodMot,40," ") + space(10) + PADC(_cAjuda1,40," ") + Space(10)
		  	li++
		  	 @ li,002 Psay space(10) + PADC("CPF: " + _cMotCGC,38," ") + space(10) + PADC("CPF: " + _cAj1CGC,38," ") + Space(10)		  	 
	 Else
		  @ li,002 Psay space(10) + Replicate("_",40) + space(10)
		   li++
		 @ li,002 Psay space(10) + PADC("MOTORISTA",40," ") + space(10) 
		  	li++
		  @ li,002 Psay space(10) + PADC(_cCodMot,40," ") + space(10)
		  	li++
		  @ li,002 Psay space(10) + PADC("CPF: " + _cMotCGC,40," ") + space(10)
	 	
	 Endif

	
	 // + " CPF: " + _cMotCGC
	 // + " CPF: " + _cAj1CGC 
	/*
	"Responsabilizo-me na entrega das mercadorias referentes as notas fiscais acima, bem como na cobranÁa das notas fiscais a vista
	e realizando seu imediato depÛsito na conta da empresa, comprometendo-me na prestaÁ„o de contas dos comprovantes no retorno ‡ empresaî
	
	
	*/
Next nX

If li != 80
   roda(cbcont,cbtxt)
Endif

li := 54

If aReturn[5] = 1
	Set Printer TO 
	dbCommitAll()
	ourspool(wnrel)
Endif

MS_FLUSH()

/*/
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±⁄ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒø±±
±±≥Funcao    ≥_ValidPerg≥ Autor ≥ Jose Vergani          ≥ Data ≥30.11.2007≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥DescriáÖo ≥Cria as perguntas necesarias para o programa                ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥   DATA   ≥ Programador   ≥Manutencao Efetuada                         ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥          ≥               ≥                                            ≥±±
±±¿ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
/*/
Static Function _ValidPerg()

	local _aArea  := GetArea ()
   local _aRegs  := {}
   local _aHelps := {}
   local _i      := 0
   local _j      := 0

   _aRegs = {}
	//           GRUPO  ORDEM PERGUNT                           PERSPA PERENG VARIAVL   TIPO TAM DEC PRESEL GSC  VALID VAR01       DEF01     DEFSPA1       DEFENG1         CNT01 VAR02  DEF02       DEFSPA2       DEFENG2         CNT02 VAR03 DEF03          DEFSPA3           DEFENG3           CNT03 VAR04 DEF04          DEFSPA4          DEFENG4            CNT04 VAR05 DEF05    DEFSPA5   DEFENG5  CNT05 F3     GRPSXG
	AADD(_aRegs,{cPerg, "01","Transportadora De            ?", "",    "",    "mv_ch1", "C", 06, 0,  0,     "G", "",   "mv_par01", "",           "",           "",           "",   "",    "",           "",           "",           "",   "",   "",              "",              "",              "",   "",   "",              "",              "",              "",   "",   "",      "",      "",      "",   "SA4", ""})
	AADD(_aRegs,{cPerg, "02","Transportadora Ate           ?", "",    "",    "mv_ch2", "C", 06, 0,  0,     "G", "",   "mv_par01", "",           "",           "",           "",   "",    "",           "",           "",           "",   "",   "",              "",              "",              "",   "",   "",              "",              "",              "",   "",   "",      "",      "",      "",   "SA4", ""})	
   AADD(_aRegs,{cPerg, "03","Intervalo Nota De            ?", "",    "",    "mv_ch3", "C", 09, 0,  0,     "G", "",   "mv_par01", "",           "",           "",           "",   "",    "",           "",           "",           "",   "",   "",              "",              "",              "",   "",   "",              "",              "",              "",   "",   "",      "",      "",      "",   "",    ""})
	AADD(_aRegs,{cPerg, "04","Intervalo Nota Ate           ?", "",    "",    "mv_ch4", "C", 09, 0,  0,     "G", "",   "mv_par02", "",           "",           "",           "",   "",    "",           "",           "",           "",   "",   "",              "",              "",              "",   "",   "",              "",              "",              "",   "",   "",      "",      "",      "",   "",    ""})
	AADD(_aRegs,{cPerg, "05","Intervalo Nota De            ?", "",    "",    "mv_ch5", "C", 09, 0,  0,     "G", "",   "mv_par03", "",           "",           "",           "",   "",    "",           "",           "",           "",   "",   "",              "",              "",              "",   "",   "",              "",              "",              "",   "",   "",      "",      "",      "",   "",    ""})
	AADD(_aRegs,{cPerg, "06","Intervalo Nota Ate           ?", "",    "",    "mv_ch6", "C", 09, 0,  0,     "G", "",   "mv_par04", "",           "",           "",           "",   "",    "",           "",           "",           "",   "",   "",              "",              "",              "",   "",   "",              "",              "",              "",   "",   "",      "",      "",      "",   "",    ""})
	AADD(_aRegs,{cPerg, "07","Serie                        ?", "",    "",    "mv_ch7", "C", 03, 0,  0,     "G", "",   "mv_par05", "",           "",           "",           "",   "",    "",           "",           "",           "",   "",   "",              "",              "",              "",   "",   "",              "",              "",              "",   "",   "",      "",      "",      "",   "",    ""})
	AADD(_aRegs,{cPerg, "08","Qual Moeda                   ?", "",    "",    "mv_ch8", "N", 01, 0,  0,     "C", "",   "mv_par08", "Moeda 1",    "",           "",           "",   "",    "Moeda 2",    "",           "",           "",   "",   "Moeda 3",       "",              "",              "",   "",   "Moeda 4",       "",              "",              "",   "",   "Moeda5","",      "",      "",   "",    ""})
	AADD(_aRegs,{cPerg, "09","Da Emissao                   ?", "",    "",    "mv_ch9", "D", 08, 0,  0,     "G", "",   "mv_par02", "",           "",           "",           "",   "",    "",           "",           "",           "",   "",   "",              "",              "",              "",   "",   "",              "",              "",              "",   "",   "",      "",      "",      "",   "",    ""})
	AADD(_aRegs,{cPerg, "10","Ate Emissao                  ?", "",    "",    "mv_cha", "D", 08, 0,  0,     "G", "",   "mv_par03", "",           "",           "",           "",   "",    "",           "",           "",           "",   "",   "",              "",              "",              "",   "",   "",              "",              "",              "",   "",   "",      "",      "",      "",   "",    ""})
   AADD(_aRegs,{cPerg, "11","Considerar NF Beneficiamento ?", "",    "",    "mv_chb", "N", 01, 0,  0,     "C", "",   "mv_par08", "Nao",        "",           "",           "",   "",    "Sim",        "",           "",           "",   "",   "",              "",              "",              "",   "",   "",              "",              "",              "",   "",   "",      "",      "",      "",   "",    ""})
   AADD(_aRegs,{cPerg, "12","Numero de Copias             ?", "",    "",    "mv_chc", "N", 01, 0,  3,     "C", "",   "mv_par09", "",           "",           "",           "",   "",    "",           "",           "",           "",   "",   "",              "",              "",              "",   "",   "",              "",              "",              "",   "",   "",      "",      "",      "",   "",    ""})
   
   DbSelectArea ("SX1")
   DbSetOrder (1)
   For _i := 1 to Len (_aRegs)
      If ! DbSeek (cPerg + _aRegs [_i, 2])
         RecLock ("SX1", .T.)
      else
         RecLock ("SX1", .F.)
      endif
      For _j := 1 to FCount ()

         // Campos CNT nao sao gravados para preservar conteudo anterior.
         If _j <= Len (_aRegs [_i]) .and. left (fieldname (_j), 6) != "X1_CNT" .and. fieldname (_j) != "X1_PRESEL"
            FieldPut (_j, _aRegs [_i, _j])
         Endif
      Next
      MsUnlock ()

   Next

   // Deleta do SX1 as perguntas que nao constam em _aRegs
   DbSeek (cPerg, .T.)
   do while ! eof () .and. x1_grupo == cPerg
      if ascan (_aRegs, {|_aVal| _aVal [2] == sx1 -> x1_ordem}) == 0
         reclock ("SX1", .F.)
         dbdelete ()
         msunlock ()
      endif
      dbskip ()
   enddo
   
   // Gera helps das perguntas
	For _i := 1 to Len (_aHelps)
	   PutSX1Help ("P." + cPerg + _aHelps [_i, 1] + ".", _aHelps [_i, 2], {}, {})
	Next
   
   restarea(_aArea)

Return