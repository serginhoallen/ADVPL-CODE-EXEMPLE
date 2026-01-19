#INCLUDE "PROTHEUS.ch"
#INCLUDE "TOPCONN.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณRH_PLASAU บ Autor ณ Jose Vergani       บ Data ณ  15/01/07   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Programa para geracao de calculo dos valores relacionados  บฑฑ
ฑฑบ          ณ aos planos de saude pagos pelos funcionarios e seus depen- บฑฑ
ฑฑบ          ณ dentes. Conforme cadastrado no sistema.                    บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Exclusivo para cliente Treboll Moveis                      บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function rh_plasau()

_sCodFun   := SRA->RA_MAT
_sFilial   := SRA->RA_FILIAL

//PASTA BENEFICIOS: SRA->TRPLANO (INDICA SE O FUNCIONARIO POSSUI PLANO DE SAUDE
//                                1 = SIM E 2 = NAO
_sTemPla   := SRA->RA_KBPLANO
_dIdadeFun := SRA->RA_NASC
_sTpPlaDp  := ""

_nValTit   := 0.00
_nValDep   := 0.00
_nIdade    := 0
_nAgeD     := 0

_sQuery    := ""
_sQuery2   := ""
_sQuery3   := ""
_aAreaQry  := {}
_aAreaQry2 := {}
_aAreaQry3 := {}


//BUSCA AS INFORMACOES DO PLANO DE SAUDE DO FUNCIONARIO PARA CALCULOS DE BENEFICIOS

//VERIFICA A SITUACAO DO FUNCIONARIO 
//E SE ELE POSSUI PLANO DE SAUDE
If SRA->RA_SITFOLH <> "D" .AND. _sTemPla == '1'
    
    //CALCULA A IDADE DO FUNCIONARIO
    _nIdade := _fCalcAge(_dIdadeFun)
    
    //VERIFICA EM QUAL FAIXA DE CONTRIBUICAO DO PLANO DE SAUDE O FUNCIONARIO
    //ESTA ENQUADRADO - TABELA ZZ4
    _aAreaQry := GetArea()
    _sQuery   := ""
    _sQuery   += " SELECT ZZ4.ZZ4_VALOR Cont"
    _sQuery   += "   FROM "+RetSqlName("ZZ4")+" ZZ4 "
    _sQuery   += "  WHERE ZZ4.D_E_L_E_T_ = '' "
    _sQuery   += "    AND ZZ4.ZZ4_FILIAL = '"+xFilial("ZZ4")+"'"
    _sQuery   += "    AND ZZ4.ZZ4_TPFUNC = '1' "
    _sQuery   += "    AND "+cValToChar(_nIdade)+" >= ZZ4.ZZ4_IDADEI "
    _sQuery   += "    AND "+cValToChar(_nIdade)+" <= ZZ4.ZZ4_IDADEF "
    DbUseArea(.T., 'TOPCONN', TcGenQry (,, _sQuery), '_sZ5', .F., .T.)
    If !_sZ5->(Eof())
       _nValTit := _sZ5->Cont
    EndIf
    _sZ5->(dbclosearea())
    restarea(_aAreaQry)
        
    //BUSCA O VALOR DE CONTRIBUICAO DE CADA DEPENDENTE
    _aAreaQry2 := GetArea()
    _sQuery2   := ""
    _sQuery2   += " SELECT SRB.RB_DTNASC, "
	 _sQuery2   += "        SRB.RB_MAT "
	 _sQuery2   += "   FROM "+RetSqlName("SRB")+" SRB "
	 _sQuery2   += "  WHERE SRB.D_E_L_E_T_ = '' "
	 _sQuery2   += "    AND SRB.RB_FILIAL  = '"+_sFilial+"' "
	 _sQuery2   += "    AND SRB.RB_MAT     = '"+_sCodFun+"' "
	 _sQuery2   += "    AND SRB.RB_KBPLANO = '1' "
	 DbUseArea(.T., 'TOPCONN', TcGenQry (,, _sQuery2), '_sRb', .F., .T.)
    TCSetField ("_sRb", "RB_DTNASC",  "D")
    Do While !_sRb->(Eof())
           
        //CALCULA A IDADE DO DEPENDENTE
        _nAgeD := _fCalcAge(_sRb->RB_DTNASC)
          
        //VERIFICA EM QUAL FAIXA DE CONTRIBUICAO DO PLANO DE SAUDE O DEPENDENTE
	    //ESTA ENQUADRADO - TABELA SZ5
	    _aAreaQry3 := GetArea()
	    _sQuery3   := ""
	    
	    //SE O FUNCIONARIO NAO ESTIVER AFASTADO -  CALCULO NORMAL
       If _nAgeD <= 0
          _sQuery3   += " SELECT MIN(ZZ4.ZZ4_VALOR) Cont"
       Else
          _sQuery3   += " SELECT ZZ4.ZZ4_VALOR Cont"
       EndIf
	    _sQuery3   += "   FROM "+RetSqlName("ZZ4")+" ZZ4 "
	    _sQuery3   += "  WHERE ZZ4.D_E_L_E_T_ = '' "
	    _sQuery3   += "    AND ZZ4.ZZ4_FILIAL = '"+xFilial("ZZ4")+"'"
	    _sQuery3   += "    AND ZZ4.ZZ4_TPFUNC = '2' "
	    
	    //TRATAMENTO CRIADO PARA QUANDO O DEPENDENTE ESTIVER NA PRIMEIRA FAIXA
	    //DE IDADE
	    If _nAgeD == 0
	       _sQuery3   += "    AND ZZ4.ZZ4_IDADEI <= 0 "
	    Else
	       _sQuery3   += "    AND "+cValToChar(_nAgeD)+" >= ZZ4.ZZ4_IDADEI "
          _sQuery3   += "    AND "+cValToChar(_nAgeD)+" <= ZZ4.ZZ4_IDADEF "
       EndIf
	    
	    DbUseArea(.T., 'TOPCONN', TcGenQry (,, _sQuery3), '_sZX', .F., .T.)		    
	    If !_sZX->(Eof())
           _nValDep := _nValDep + cont
	    EndIf
	    _sZX->(dbclosearea())
	    restarea(_aAreaQry3)
           
	   _sRb->(dbSkip())
	EndDo
	_sRb->(dbclosearea())
   restarea(_aAreaQry2)
    
   //GERA AS VERBAS - CONFORME O PLANO A VERBA E DIFERENCIADA       
   If _nValTit > 0 //TITULAR
      fGeraVerba("420",_nValTit,,,,,,,,,.T.)
   EndIf
       
   If _nValDep > 0 //DEPENDENTE
      fGeraVerba("421",_nValDep,,,,,,,,,.T.)
   EndIf
    
EndIf

Return(.T.)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณRH_PLASAU บAutor  ณJose Vergani        บ Data ณ  01/15/07   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณFuncao criada para calcular a idade dos funcionarios e/ou   บฑฑ
ฑฑบ          ณdependentes                                                 บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function _fCalcAge(_dNasc)
   _nVal := 0
   
   _nVal := INT( ( dDataBase - _dNasc ) / 365 )
   
Return(_nVal)