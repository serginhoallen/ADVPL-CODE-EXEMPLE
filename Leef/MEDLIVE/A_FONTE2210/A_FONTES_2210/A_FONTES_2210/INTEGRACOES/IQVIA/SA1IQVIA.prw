#INCLUDE "RWMAKE.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "TBICONN.CH"
#INCLUDE "XMLXFUN.CH"
#INCLUDE "FILEIO.CH"
#INCLUDE "TOPCONN.CH"
#Include 'FWMVCDef.ch'                                  
/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±± Programa  : SA1IQVIA                                                    ±±
±± Autor     : Leandro - Leef tecnologia                                   ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±± Descricao: Busca o cliente                                             ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±± Uso : MDELIVE geral                                                     ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
/*/    
User Function SA1IQVIA(cCNPJ,aCLI)
// Declaração de variavel
Local aRET := {}

// Posiciona na tebale SA1
DBSELECTAREA("SA1")
DBSETORDER(3)
DBGOTOP()
If DBSEEK(xFilial("SA1")+cCNPJ)

    AADD(aRET,{A1_COD,A1_LOJA})

Else

	/*
    // BLoqueia o registro para alteração    
    If RECLOCK("SA1", .T.) 

        cCOD := GETSX8NUM("SA1","A1_COD")
        SA1->A1_FILIAL  :=  XFILIAL("SA1")
        SA1->A1_COD     :=  cCOD
        SA1->A1_LOJA    :=  '01'        
        SA1->A1_CGC     :=  cCNPJ
	    SA1->A1_NOME    :=  cDCRazaoSo	
	    SA1->A1_NREDUZ  :=  cDCNomeFan	
	    SA1->A1_BAIRRO  :=  cDCBairro	
	    SA1->A1_MUN     :=  cDCCidade	
	    SA1->A1_EST     :=  cDCUF
	    SA1->A1_CEP     :=  cDCCEP
        sa1->A1_END     :=  cDCLograd+","+cDCNumero
	    SA1->A1_EMAIL   :=  cDCEmail
        SA1->A1_COD_MUN :=  BuscaMun(cDCCidade,cDCUF)
        //SA2->A2_MSBLQL  :=  '2'

        // Destrava o registro
        MSUNLOCK()  

        ConfirmSX8()

        AADD(aRET,{cCOD,"01"})

    Endif
	*/
Endif

Return aRET

Static Function BuscaMun(_pMunic,_pEst)
Local _aArea 	:= GetArea()
Local _cAlAux 	:= GetNextAlias()
Local _cQuery 	:= ""
Local _cRet 	:= ""

// Primeiro verifica se encontra pelo nome
_cQuery := "SELECT CC2.CC2_CODMUN, CC2.CC2_MUN "
_cQuery += "  FROM " + RetSqlName("CC2") + " CC2 "
_cQuery += " WHERE CC2.CC2_FILIAL = '" + xFilial("CC2") + "' "
_cQuery += "   AND CC2.CC2_EST = '" + Alltrim(_pEst) + "' "
_cQuery += "   AND CC2.CC2_MUN LIKE '" + Alltrim(UPPER(TiraGraf(_pMunic))) + "%' "
_cQuery += "   AND CC2.D_E_L_E_T_ <> '*' "
TCQUERY _cQuery NEW ALIAS (_cAlAux)

While !(_cAlAux)->(EOF())
	If Alltrim((_cAlAux)->CC2_MUN) == Alltrim(UPPER(TiraGraf(_pMunic)))
		_cRet := (_cAlAux)->CC2_CODMUN
		Exit
	Endif
	(_cAlAux)->(dbSkip())
Enddo
(_cAlAux)->(dbCloseArea())
RestArea(_aArea)
Return(_cRet)

Static Function Limpa(cConteudo)

cConteudo := StrTran(cConteudo, "'", "")
cConteudo := StrTran(cConteudo, ".", "")
cConteudo := StrTran(cConteudo, "/", "")
cConteudo := StrTran(cConteudo, "(", "")
cConteudo := StrTran(cConteudo, ")", "")
cConteudo := StrTran(cConteudo, "#", "")
cConteudo := StrTran(cConteudo, "%", "")
cConteudo := StrTran(cConteudo, "*", "")
cConteudo := StrTran(cConteudo, "&", "E")
cConteudo := StrTran(cConteudo, ">", "")
cConteudo := StrTran(cConteudo, "<", "")
cConteudo := StrTran(cConteudo, "!", "")
cConteudo := StrTran(cConteudo, "@", "")
cConteudo := StrTran(cConteudo, "$", "")
cConteudo := StrTran(cConteudo, "(", "")
cConteudo := StrTran(cConteudo, ")", "")
cConteudo := StrTran(cConteudo, "_", "")
cConteudo := StrTran(cConteudo, "-", "")
cConteudo := StrTran(cConteudo, "=", "")
cConteudo := StrTran(cConteudo, "+", "")
cConteudo := StrTran(cConteudo, "{", "")
cConteudo := StrTran(cConteudo, "}", "")
cConteudo := StrTran(cConteudo, "[", "")
cConteudo := StrTran(cConteudo, "]", "")
cConteudo := StrTran(cConteudo, "/", "")
cConteudo := StrTran(cConteudo, "?", "")
cConteudo := StrTran(cConteudo, ".", "")
cConteudo := StrTran(cConteudo, "\", "")
cConteudo := StrTran(cConteudo, "|", "")
cConteudo := StrTran(cConteudo, ":", "")
cConteudo := StrTran(cConteudo, ";", "")
cConteudo := StrTran(cConteudo, '"', '')
cConteudo := StrTran(cConteudo, '°', '')
cConteudo := StrTran(cConteudo, 'ª', '')

Return cConteudo


/*
+----------------------------------------------------------------------------------+
! Função    ! TiraGraf     ! Autor ! Cleverson Funaki         ! Data !  26/04/2019 !
+-----------+--------------+-------+--------------------------+------+-------------+
! Parâmetros! _sOrig                                   						       !
+-----------+----------------------------------------------------------------------+
! Retorno   ! _sRet                    	                                           !
+-----------+----------------------------------------------------------------------+
! Descricao ! Remove caracteres especiais									       !
+-----------+----------------------------------------------------------------------+
*/
Static function TiraGraf (_sOrig)
	local _sRet := _sOrig
	if !empty(_sRet) .OR. _sRet <> NIL
		_sRet = strtran (_sRet, "á", "a")
		_sRet = strtran (_sRet, "é", "e")
		_sRet = strtran (_sRet, "í", "i")
		_sRet = strtran (_sRet, "ó", "o")
		_sRet = strtran (_sRet, "ú", "u")
		_SRET = STRTRAN (_SRET, "Á", "A")
		_SRET = STRTRAN (_SRET, "É", "E")
		_SRET = STRTRAN (_SRET, "Í", "I")
		_SRET = STRTRAN (_SRET, "Ó", "O")
		_SRET = STRTRAN (_SRET, "Ú", "U")
		_sRet = strtran (_sRet, "ã", "a")
		_sRet = strtran (_sRet, "õ", "o")
		_SRET = STRTRAN (_SRET, "Ã", "A")
		_SRET = STRTRAN (_SRET, "Õ", "O")
		_sRet = strtran (_sRet, "â", "a")
		_sRet = strtran (_sRet, "ê", "e")
		_sRet = strtran (_sRet, "î", "i")
		_sRet = strtran (_sRet, "ô", "o")
		_sRet = strtran (_sRet, "û", "u")
		_SRET = STRTRAN (_SRET, "Â", "A")
		_SRET = STRTRAN (_SRET, "Ê", "E")
		_SRET = STRTRAN (_SRET, "Î", "I")
		_SRET = STRTRAN (_SRET, "Ô", "O")
		_SRET = STRTRAN (_SRET, "Û", "U")
		_sRet = strtran (_sRet, "ç", "c")
		_sRet = strtran (_sRet, "Ç", "C")
		_sRet = strtran (_sRet, "à", "a")
		_sRet = strtran (_sRet, "À", "A")
		_sRet = strtran (_sRet, "º", ".")
		_sRet = strtran (_sRet, "ª", ".")
		_sRet = strtran (_sRet, "#", ".")
		_sRet = strtran (_sRet, "@", ".")
		_sRet = strtran (_sRet, '"', " ")
		_sRet = strtran (_sRet, "'", " ")
		_sRet = strtran (_sRet, "&", "E")
		_sRet = strtran (_sRet, chr (9), " ") // TAB
		_sRet = strtran (_sRet, "³", "3")
		_sRet = strtran (_sRet, "ø", "0")
		_sRet = strtran (_sRet, "”", " ")
		_sRet = strtran (_sRet, "  ", " ")
		_sRet = strtran (_sRet, "²", "2")
		_sRet = strtran (_sRet, "¼", "1/4")
		_sRet = strtran (_sRet, "<", " ")
		_sRet = strtran (_sRet, ">", " ")
		_sRet = strtran (_sRet, "€", " ")
	Endif
return _sRet
