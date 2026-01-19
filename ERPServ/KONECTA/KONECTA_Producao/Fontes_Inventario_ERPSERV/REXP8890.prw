#include 'protheus.ch'
#include 'parmtype.ch'
#include 'totvs.ch'
#include 'topconn.ch'
#include 'rwmake.ch'
#include "tbiconn.ch"                                       
#INCLUDE "FWMVCDEF.CH"
#Define ENTER Chr(10) + Chr (13)

user function REXP8890()
Local oDlg1
Local oBold
Local oFont
Local oComboBo1
Local _nCombo1
Local lContinua := .F.
Local lDrive 	:= .T.
Local _DTCompI 	:= Space(07)
Local _FILDE    := XFILIAL("CT2")
Local _FILPA    := XFILIAL("CT2")

Static aCC 		:= {}
Static _VPER 	:= .F. 
//Alimenta a Data
_DTCompI := substring(DTOS(dDatabase),5,2)+'/'+substring(DTOS(dDatabase),1,4)


///TELA para interacao junto ao usuАrio
DEFINE MSDIALOG oDlg1 FROM 010,042 TO 380,520 TITLE OemToAnsi("Exporta TXT CT2 (REXP8890N) ") PIXEL
DEFINE FONT oBold NAME "Arial" SIZE 0, -12 BOLD

@ 10,25  SAY oSay2 PROMPT  "Tipo de LanГamento: "    SIZE 100, 100 OF oDlg1 PIXEL
@ 10,120 MSCOMBOBOX oComboBo1 VAR _nCombo1 ITEMS {"AMBOS","CREDITO","DEBITO"}  SIZE 100,10  OF oDlg1  PIXEL
@ 30,25  SAY oSay2 PROMPT  "Informe o PerМodo de (MM/AAAA): "    SIZE 100, 100 OF oDlg1   PIXEL
@ 30,120 MSGET _DTCompI VALID (_VALMES(_DTCompI)) SIZE 100,10 PICTURE("99/9999") OF oDlg1 PIXEL 
@ 50,25  SAY oSay2 PROMPT  "Informe a Filial Inicial: "    SIZE 100, 100 OF oDlg1   PIXEL
@ 50,120 MSGET _FILDE SIZE 100,10 F3 "SM0" OF oDlg1 PIXEL
@ 70,25  SAY oSay2 PROMPT  "Informe a Filial Final: "    SIZE 100, 100 OF oDlg1   PIXEL
@ 70,120 MSGET _FILPA SIZE 100,10 F3 "SM0" OF oDlg1 PIXEL
@100,100 BUTTON "Processa"   SIZE 55 ,15   		FONT oDlg1:oFont  OF oDlg1 PIXEL ACTION (lContinua := .T.,ODlg1:End())
@100,165 BUTTON "Cancela" 	 SIZE 55 ,15   		FONT oDlg1:oFont  OF oDlg1 PIXEL ACTION (lContinua := .F.,ODlg1:End())
ACTIVATE MSDIALOG oDlg1 CENTERED
 	
IF lContinua
	_DTCompI := SUBSTRING(_DTCompI,4,4)+SUBSTRING(_DTCompI,1,2)+'01'
	IF _FILDE == '' .and. _FILPA == ''
		_FILDE := XFILIAL("CT2")
		_FILPA := XFILIAL("CT2")
	Elseif _FILDE <> '' .and. _FILPA == ''
		_FILPA := _FILDE
	
	Elseif _FILDE == '' .and. _FILPA <> ''
		_FILDE := _FILPA
	Endif


	 	Processa({|| _GERTRB(_DTCompI,_nCombo1,_FILDE,_FILPA)}, "Aguarde estamos localizando os dados ... ")
	 	
	 	
	 	IF REXP->(!EOF())  
	 		   		  
	 		     Processa({|| GARCREXP(_DTCompI,_nCombo1,_FILDE,_FILPA)}, "Aguarde estamos exportando os dados ... ")
	 	Else
	 	  MSGALERT("Verifique os dados solicitados, pois nЦo foi localizado dados com os filtros informados!","Erro ")
	 	  Return
	 	Endif	


ENDIF

return

///valida periodo
STATIC FUNCTION _VALMES(_MES)
  Local _vMES := ALLTRIM(_MES)
  Local _LRET := .F.
	IF LEN(_vMES) < 7
		MSALERT('Verifique o Preenchimento do Periodo',"Valida Periodo")
	ELSE	
		IF !(SUBSTRING(_vMES,1,2)  $ ("01|02|03|04|05|06|07|08|09|10|11|12"))
				MSgALERT('Verifique o Preenchimento do Periodo',"Valida Periodo")
		ELSE	
		    
		     _LRET := .T.
		ENDIF
	ENDIF
RETURN _LRET


STATIC FUNCTION _GERTRB(_DTCompI,_nCombo1,_FILDE,_FILPA)
Local _PERIODO := _DTCompI
Local _TIPO    := _nCombo1
Local _FILINI  := _FILDE
Local _FILFIM  := _FILPA
Local _LOTE	   := SUPERGETMV("ES_LTREXP", .F., '008890')
Local _QRY	   := ''
Local _EMP     := {}
Local _xF	
	
//pega filiais
OpenSm0()
	DBSELECTAREA("SM0")
	SM0->(DBSETORDER(1))
	SM0->(DBGOTOP())

WHILE SM0->(!EOF())
	IF cEMPANT == M0_CODIGO
		IF ALLTRIM(M0_CODFIL) >= ALLTRIM(_FILINI) .AND. ALLTRIM(M0_CODFIL) <= ALLTRIM(_FILFIM)
			AADD(_EMP,{M0_CODFIL})
		ENDIF
	ENDIF	
SM0->(DBSKIP())	
ENDDO	

IF _TIPO == "AMBOS"

FOR _xF := 1 to LEN(_EMP) 

IF _xF == 1	
	///CREDITO
	_QRY := " SELECT DISTINCT CT2_LINHA AS LINHA,CT2_FILIAL AS FILIAL,CTT_DESC02 AS CC, CT2_CREDIT AS CONTA,'C' AS TIPO,"
	_QRY +=" SUBSTRING(CT2_HIST,1,6) AS HP, CT2_VALOR AS VALOR FROM "+RETSQLNAME("CT2")+" CT2 "
	_QRY += " INNER JOIN "+RETSQLNAME("CTT")+" CTT ON CTT_CUSTO = CT2_CCC AND CTT.D_E_L_E_T_ = '' "
	_QRY += " WHERE CT2.D_E_L_E_T_ = '' "
	_QRY += " AND CT2_FILIAL = '"+ALLTRIM(_EMP[_xF][1])+ "' "
	_QRY += " AND SUBSTRING(CT2_DATA,1,6)='"+ SUBSTRING(_PERIODO,1,6) +"' "
	_QRY += " AND CT2_LOTE='"+_LOTE+"' "
	_QRY += " AND CT2_CREDIT <> ''  "
//	_QRY += " AND CT2_DOC = (" +ENTER
//	_QRY += " SELECT MAX(CT2_DOC) FROM "+RETSQLNAME("CT2") +ENTER
//	_QRY += " WHERE D_E_L_E_T_ = '' " +ENTER
//  _QRY += " AND CT2_FILIAL = '"+ALLTRIM(_EMP[_xF][1])+ "' "
//	_QRY += " AND SUBSTRING(CT2_DATA,1,6)='"+ SUBSTRING(_PERIODO,1,6) +"' " +ENTER
//	_QRY += " AND CT2_LOTE='"+_LOTE+"' " +ENTER
//	_QRY += ") "
	//////UNION
	_QRY += " UNION ALL "  +ENTER
	///DEBITO
	_QRY += " SELECT  DISTINCT  CT2_LINHA AS LINHA,CT2_FILIAL AS FILIAL,CTT_DESC02 AS CC, CT2_DEBITO AS CONTA,'D' AS TIPO " +ENTER
	_QRY += ", SUBSTRING(CT2_HIST,1,6) AS HP, CT2_VALOR AS VALOR FROM "+RETSQLNAME("CT2")+" CT2 " +ENTER
	_QRY += " INNER JOIN "+RETSQLNAME("CTT")+" CTT ON CTT_CUSTO = CT2_CCD AND CTT.D_E_L_E_T_ = '' " +ENTER
	_QRY += " WHERE CT2.D_E_L_E_T_ = '' " +ENTER
	_QRY += " AND CT2_FILIAL = '"+ALLTRIM(_EMP[_xF][1])+ "' "
	_QRY += " AND SUBSTRING(CT2_DATA,1,6)='"+ SUBSTRING(_PERIODO,1,6) +"' " +ENTER
	_QRY += " AND CT2_LOTE='"+_LOTE+"' " +ENTER
	_QRY += " AND CT2_DEBITO <> ''  " +ENTER
//	_QRY += " AND CT2_DOC = (" +ENTER
//	_QRY += " SELECT MAX(CT2_DOC) FROM "+RETSQLNAME("CT2") +ENTER
//	_QRY += " WHERE D_E_L_E_T_ = '' " +ENTER
//	_QRY += " AND CT2_FILIAL = '"+ALLTRIM(_EMP[_xF][1])+ "' "
//	_QRY += " AND SUBSTRING(CT2_DATA,1,6)='"+ SUBSTRING(_PERIODO,1,6) +"' " +ENTER
//	_QRY += " AND CT2_LOTE='"+_LOTE+"' " +ENTER
//	_QRY += ") "
	ELSEIF _xF > 1 .AND. _xF <= LEN(_EMP)  
	_QRY += " UNION ALL "  +ENTER
	///CREDITO
	_QRY += " SELECT DISTINCT CT2_LINHA AS LINHA,CT2_FILIAL AS FILIAL,CTT_DESC02 AS CC, CT2_CREDIT AS CONTA,'C' AS TIPO,"
	_QRY +=" SUBSTRING(CT2_HIST,1,6) AS HP, CT2_VALOR AS VALOR FROM "+RETSQLNAME("CT2")+" CT2 "
	_QRY += " INNER JOIN "+RETSQLNAME("CTT")+" CTT ON CTT_CUSTO = CT2_CCC AND CTT.D_E_L_E_T_ = '' "
	_QRY += " WHERE CT2.D_E_L_E_T_ = '' "
	_QRY += " AND CT2_FILIAL = '"+ALLTRIM(_EMP[_xF][1])+ "' "
	_QRY += " AND SUBSTRING(CT2_DATA,1,6)='"+ SUBSTRING(_PERIODO,1,6) +"' "
	_QRY += " AND CT2_LOTE='"+_LOTE+"' "
	_QRY += " AND CT2_CREDIT <> ''  "
//	_QRY += " AND CT2_DOC = (" +ENTER
//	_QRY += " SELECT MAX(CT2_DOC) FROM "+RETSQLNAME("CT2") +ENTER
//	_QRY += " WHERE D_E_L_E_T_ = '' " +ENTER
//  _QRY += " AND CT2_FILIAL = '"+ALLTRIM(_EMP[_xF][1])+ "' "
//	_QRY += " AND SUBSTRING(CT2_DATA,1,6)='"+ SUBSTRING(_PERIODO,1,6) +"' " +ENTER
//	_QRY += " AND CT2_LOTE='"+_LOTE+"' " +ENTER
//	_QRY += ") "
	//////UNION
	_QRY += " UNION ALL "  +ENTER
	///DEBITO
	_QRY += " SELECT  DISTINCT  CT2_LINHA AS LINHA,CT2_FILIAL AS FILIAL,CTT_DESC02 AS CC, CT2_DEBITO AS CONTA,'D' AS TIPO " +ENTER
	_QRY += ", SUBSTRING(CT2_HIST,1,6) AS HP, CT2_VALOR AS VALOR FROM "+RETSQLNAME("CT2")+" CT2 " +ENTER
	_QRY += " INNER JOIN "+RETSQLNAME("CTT")+" CTT ON CTT_CUSTO = CT2_CCD AND CTT.D_E_L_E_T_ = '' " +ENTER
	_QRY += " WHERE CT2.D_E_L_E_T_ = '' " +ENTER
	_QRY += " AND CT2_FILIAL = '"+ALLTRIM(_EMP[_xF][1])+ "' "
	_QRY += " AND SUBSTRING(CT2_DATA,1,6)='"+ SUBSTRING(_PERIODO,1,6) +"' " +ENTER
	_QRY += " AND CT2_LOTE='"+_LOTE+"' " +ENTER
	_QRY += " AND CT2_DEBITO <> ''  " +ENTER
//	_QRY += " AND CT2_DOC = (" +ENTER
//	_QRY += " SELECT MAX(CT2_DOC) FROM "+RETSQLNAME("CT2") +ENTER
//	_QRY += " WHERE D_E_L_E_T_ = '' " +ENTER
//	_QRY += " AND CT2_FILIAL = '"+ALLTRIM(_EMP[_xF][1])+ "' "
//	_QRY += " AND SUBSTRING(CT2_DATA,1,6)='"+ SUBSTRING(_PERIODO,1,6) +"' " +ENTER
//	_QRY += " AND CT2_LOTE='"+_LOTE+"' " +ENTER
//	_QRY += ") "
	
	ENDIF
NEXT _xF

ELSEIF _TIPO == "CREDITO"
FOR _xF := 1 to LEN(_EMP) 
IF _xF == 1	
	_QRY := " SELECT DISTINCT CT2_LINHA AS LINHA,CT2_FILIAL AS FILIAL,CTT_DESC02 AS CC, CT2_CREDIT AS CONTA,'C' AS TIPO,"
	_QRY +=" SUBSTRING(CT2_HIST,1,6) AS HP, CT2_VALOR AS VALOR FROM "+RETSQLNAME("CT2")+" CT2 "
	_QRY += " INNER JOIN "+RETSQLNAME("CTT")+" CTT ON CTT_CUSTO = CT2_CCC AND CTT.D_E_L_E_T_ = '' "
	_QRY += " WHERE CT2.D_E_L_E_T_ = '' "
	_QRY += " AND CT2_FILIAL = '"+ALLTRIM(_EMP[_xF][1])+ "' "
	_QRY += " AND SUBSTRING(CT2_DATA,1,6)='"+ SUBSTRING(_PERIODO,1,6) +"' "
	_QRY += " AND CT2_LOTE='"+_LOTE+"' "
	_QRY += " AND CT2_CREDIT <> ''  "
//	_QRY += " AND CT2_DOC = (" +ENTER
//	_QRY += " SELECT MAX(CT2_DOC) FROM "+RETSQLNAME("CT2") +ENTER
//	_QRY += " WHERE D_E_L_E_T_ = '' " +ENTER
//  _QRY += " AND CT2_FILIAL = '"+ALLTRIM(_EMP[_xF][1])+ "' "
//	_QRY += " AND SUBSTRING(CT2_DATA,1,6)='"+ SUBSTRING(_PERIODO,1,6) +"' " +ENTER
//	_QRY += " AND CT2_LOTE='"+_LOTE+"' " +ENTER
//	_QRY += ") "
ELSEIF _xF > 1 .AND. _xF <= LEN(_EMP)  
	_QRY += " UNION ALL "  +ENTER
	///
	_QRY += " SELECT DISTINCT CT2_LINHA AS LINHA,CT2_FILIAL AS FILIAL,CTT_DESC02 AS CC, CT2_CREDIT AS CONTA,'C' AS TIPO,"
	_QRY +=" SUBSTRING(CT2_HIST,1,6) AS HP, CT2_VALOR AS VALOR FROM "+RETSQLNAME("CT2")+" CT2 "
	_QRY += " INNER JOIN "+RETSQLNAME("CTT")+" CTT ON CTT_CUSTO = CT2_CCC AND CTT.D_E_L_E_T_ = '' "
	_QRY += " WHERE CT2.D_E_L_E_T_ = '' "
	_QRY += " AND CT2_FILIAL = '"+ALLTRIM(_EMP[_xF][1])+ "' "
	_QRY += " AND SUBSTRING(CT2_DATA,1,6)='"+ SUBSTRING(_PERIODO,1,6) +"' "
	_QRY += " AND CT2_LOTE='"+_LOTE+"' "
	_QRY += " AND CT2_CREDIT <> ''  "
//	_QRY += " AND CT2_DOC = (" +ENTER
//	_QRY += " SELECT MAX(CT2_DOC) FROM "+RETSQLNAME("CT2") +ENTER
//	_QRY += " WHERE D_E_L_E_T_ = '' " +ENTER
//  _QRY += " AND CT2_FILIAL = '"+ALLTRIM(_EMP[_xF][1])+ "' "
//	_QRY += " AND SUBSTRING(CT2_DATA,1,6)='"+ SUBSTRING(_PERIODO,1,6) +"' " +ENTER
//	_QRY += " AND CT2_LOTE='"+_LOTE+"' " +ENTER
//	_QRY += ") "
ENDIF
NEXT


ELSEIF _TIPO == "DEBITO"
FOR _xF := 1 to LEN(_EMP) 
IF _xF == 1	
	///DEBITO
	_QRY := " SELECT  DISTINCT  CT2_LINHA AS LINHA,CT2_FILIAL AS FILIAL,CTT_DESC02 AS CC, CT2_DEBITO AS CONTA,'D' AS TIPO " +ENTER
	_QRY += ", SUBSTRING(CT2_HIST,1,6) AS HP, CT2_VALOR AS VALOR FROM "+RETSQLNAME("CT2")+" CT2 " +ENTER
	_QRY += " INNER JOIN "+RETSQLNAME("CTT")+" CTT ON CTT_CUSTO = CT2_CCD AND CTT.D_E_L_E_T_ = '' " +ENTER
	_QRY += " WHERE CT2.D_E_L_E_T_ = '' " +ENTER
	_QRY += " AND CT2_FILIAL = '"+ALLTRIM(_EMP[_xF][1])+ "' "
	_QRY += " AND SUBSTRING(CT2_DATA,1,6)='"+ SUBSTRING(_PERIODO,1,6) +"' " +ENTER
	_QRY += " AND CT2_LOTE='"+_LOTE+"' " +ENTER
	_QRY += " AND CT2_DEBITO <> ''  " +ENTER
//	_QRY += " AND CT2_DOC = (" +ENTER
//	_QRY += " SELECT MAX(CT2_DOC) FROM "+RETSQLNAME("CT2") +ENTER
//	_QRY += " WHERE D_E_L_E_T_ = '' " +ENTER
//	_QRY += " AND CT2_FILIAL = '"+ALLTRIM(_EMP[_xF][1])+ "' "
//	_QRY += " AND SUBSTRING(CT2_DATA,1,6)='"+ SUBSTRING(_PERIODO,1,6) +"' " +ENTER
//	_QRY += " AND CT2_LOTE='"+_LOTE+"' " +ENTER
//	_QRY += ") "


ELSEIF _xF > 1 .AND. _xF <= LEN(_EMP) 
	_QRY += " UNION ALL "  +ENTER
///DEBITO
	_QRY += " SELECT  DISTINCT  CT2_LINHA AS LINHA,CT2_FILIAL AS FILIAL,CTT_DESC02 AS CC, CT2_DEBITO AS CONTA,'D' AS TIPO " +ENTER
	_QRY += ", SUBSTRING(CT2_HIST,1,6) AS HP, CT2_VALOR AS VALOR FROM "+RETSQLNAME("CT2")+" CT2 " +ENTER
	_QRY += " INNER JOIN "+RETSQLNAME("CTT")+" CTT ON CTT_CUSTO = CT2_CCD AND CTT.D_E_L_E_T_ = '' " +ENTER
	_QRY += " WHERE CT2.D_E_L_E_T_ = '' " +ENTER
	_QRY += " AND CT2_FILIAL = '"+ALLTRIM(_EMP[_xF][1])+ "' "
	_QRY += " AND SUBSTRING(CT2_DATA,1,6)='"+ SUBSTRING(_PERIODO,1,6) +"' " +ENTER
	_QRY += " AND CT2_LOTE='"+_LOTE+"' " +ENTER
	_QRY += " AND CT2_DEBITO <> ''  " +ENTER
//	_QRY += " AND CT2_DOC = (" +ENTER
//	_QRY += " SELECT MAX(CT2_DOC) FROM "+RETSQLNAME("CT2") +ENTER
//	_QRY += " WHERE D_E_L_E_T_ = '' " +ENTER
//	_QRY += " AND CT2_FILIAL = '"+ALLTRIM(_EMP[_xF][1])+ "' "
//	_QRY += " AND SUBSTRING(CT2_DATA,1,6)='"+ SUBSTRING(_PERIODO,1,6) +"' " +ENTER
//	_QRY += " AND CT2_LOTE='"+_LOTE+"' " +ENTER
//	_QRY += ") "
ENDIF
NEXT

ENDIF

MEMOWRITE("C:\TEMP\REXP8890.TXT",_QRY)
			IF SELECT("REXP") >0
			   REXP->(DBCLOSEAREA())    	
			ENDIF 
							
//			dbUseArea(.T.,"TOPCONN",TcGenQry(,,_QRY),"REXP", .T., .F. )
_QRY := CHANGEQUERY(_QRY)

MPSysOpenQuery(_QRY ,"REXP")


RETURN

STATIC FUNCTION GARCREXP(_DTCompI,_nCombo1,_FILDE,_FILPA)
Local _NArq 	:= "REXP8890_TIPO_"+_nCombo1+"_PER_"+SUBSTRING(_DTCompI,1,6)+"_FIL_"+_FILDE+"_A_"+_FILPA+"_GERADO_"+ DTOS(DATE()) + "_" +STRTRAN(TIME(),":","") +".TXT"
Local nHandle 	:= '' //FCreate(_Loc+_NArq)
Local _PL   	:= CHR(13)+ CHR(10)
Local _conta 	:= 0
Local _total 	:= 0
Local _LOC 		:= "C:\TEMP\"
Local _LTXT		:= ''
Local _VALOR	:= ''
Local _HP		:= '0'
Local _CONTA	:= ''
//Valida e Cria diretСrio 
  cDIR :=  LJDIRECT(_LOC,.T.)
  IF !cDIR
  	MSGALERT("NЦo foi possivel localizar/criar o diretСrio ("+_LOC+"), verifique a permissao do usuario. ","Erro CTBA01")
  	return
  Endif

	//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//ЁnHandle - A funГЦo FCreate retorna o handle, que indica se foi possМvel ou nЦo criar o arquivo. Se o valor for     Ё
		//Ёmenor que zero, nЦo foi possМvel criar o arquivo.                                                                  Ё
		//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	    nHandle :=  FCreate(_Loc+_NArq)
		
		If nHandle < 0
			MsgAlert("Erro durante criaГЦo do arquivo.")
			return
		
		Endif

	/////GERA TXT
	/////CABECALHO
				
	
	FWrite(nHandle,_LTXT   )
	
	While REXP->(!eof())
			//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			//ЁFWrite - Comando reponsavel pela gravaГЦo do texto.                                                                Ё
			//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
				_LTXT := '000100'//REXP->FILIAL 	//FILIAL	
				_LTXT += ALLTRIM(REXP->CC)+SPACE(20-LEN(ALLTRIM(REXP->CC))) 		//CENTRO CUSTO
				
					_CONTA :=SUBSTRING(REXP->CONTA,1,1)+'.'
					_CONTA +=SUBSTRING(REXP->CONTA,2,1)+'.'
					_CONTA +=SUBSTRING(REXP->CONTA,3,2)+'.'
					_CONTA +=SUBSTRING(REXP->CONTA,5,2)+'.'
					_CONTA +=SUBSTRING(REXP->CONTA,7,16)
					
				_LTXT += SUBSTRING(_CONTA,1,20)  	//CONTA
				
				
				
				IF ALLTRIM(REXP->HP)<>''
					_HP := REXP->HP
				ENDIF
				_LTXT += STRZERO(VAL(_HP),6)		//HISTORICO
				
				///valor
				 	_VALOR	:= STR(REXP->VALOR,16,2)
				 	_VALOR	:= STRTRAN(_VALOR,".","")
				_LTXT += REPL('0',16-LEN(Alltrim(_VALOR)))+alltrim(_VALOR)
				
				_LTXT += REXP->TIPO     //D = debito e C = credito
				_LTXT += CHR(13)+CHR(10)
			FWrite(nHandle,_LTXT   )//+CRLF
		REXP->(dbskip())
	Enddo
	//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//ЁFClose - Comando que fecha o arquivo, liberando o uso para outros programas.                                       Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	FClose(nHandle)

	MSGINFO("ARQUIVO GERADO COM SUCESSO! "+CHR(13)+CHR(10)+"("+_Loc+_NArq+")")
	
RETURN	
	