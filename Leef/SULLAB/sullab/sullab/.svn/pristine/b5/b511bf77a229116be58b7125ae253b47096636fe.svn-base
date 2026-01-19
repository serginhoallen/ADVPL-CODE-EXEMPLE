#INCLUDE "PROTHEUS.CH"
#INCLUDE "RWMAKE.CH" 

//**********************************************
//   FA060Qry
//   F060QRCP - F060COL e F060Trb 
//   F060CPBOR
// 
// 

User function F060CPBOR()    //  1º RODAR NO BORDERO 
// O ponto de entrada F060CPBOR seleciona os campos que aparecerao na tela de selecao dos titulos para gerar o bordero. 
// O retorno deve ser uma string contendo o nome dos campos que o usuario quer demonstrar.
// Exemplo:
// cCampos:='E1_NUM|E1_MOEDA|E1_VLCRUZ'
// Return(cCampos)
//
Local cCampos := ""
cCampos:='A1_BCO1|E1_PREFIXO|E1_NUM|E1_PARCELA|E1_TIPO|E1_NATUREZ|E1_CLIENTE|E1_NOMCLI|E1_EMISSAO|E1_VENCTO|E1_SITUACA|E1_VLCRUZ|E1_VALOR|E1_SALDO'
return(cCampos)

user function F060Trb() //  2º RODAR NO BORDERO 
Local aStru := PARAMIXB[1]
//MsgStop("PE --  F060Trb !")
//// Ponto de entrada que permite adicionar dados no array de campos a serem exibidos na tela de seleção de títulos. 
//// Este ponto de entrada foi incluído para que outros campos de tabelas diferentes da SE1, possam ser exibidos na tela 
//// de seleção de títulos. Para que este recurso funcione adequadamente, é necessário utilizar os Pontos de Entrada F060COL e F060QRCP
//// COMENTADO ABAIXO ASSIS - 17/02/17
AADD(aStru,{"A1_BCO1","C",3,0})
// u_zArrToTxt(aStru, .T., "E:\aStruF060Trb.txt")
RETURN(aStru)

//User Function FA060Qry() //  3º RODAR NO BORDERO 
//Local cRet := ""  // Expressao SQL de filtro que sera adicionada a clausula WHERE da Query.
////cRet := " E1_VALOR > 1000 AND "
////cRet += " E1_NATUREZ = '001' "
//cRet := " E1_PORTADO = '" + cPort060 + "' " 
//MsgStop("PE --  FA060Qry !" + chr(13) + chr(10) + " *** ESTA COM CODIGO =  " + cRet + chr(13) + chr(10) + " Expressao SQL de filtro que sera adicionada a clausula WHERE da Query.")
//Return(cRet)


USER FUNCTION F060QRCP() //  4º RODAR NO BORDERO 
// este ponto de entrada tratará a inclusão do campo A1_EST na tela de seleção.
Local aStru 	:= {}
Local cQuery	:= ""
Local nj			:= 0
Local cQryOri	:= PARAMIXB[1]  // query padrão do sistema
// MsgStop("PE --  F060QRCP ! " + chr(13) + chr(10) + cQryOri )
aStru := dbStruct()
cQuery := "SELECT "
For nj:= 1 to Len(aStru)	
    cQuery += aStru[nj,1]+", "
Next
cQuery += " SE1.R_E_C_N_O_ RECNO, A1_BCO1 "   //    RETIRADO ASSIS " , A1_EST"
cQuery += "  FROM " +	RetSqlName("SE1") + " SE1 "
cQuery += "  INNER JOIN "+	RetSqlName('SA1') + " SA1 ON E1_CLIENTE = SA1.A1_COD "
cQuery += " WHERE E1_FILIAL Between '" + cFilDe + "' AND '"+ cFilAte + "'"
cQuery += "   AND E1_NUMBOR = '      '"
cQuery += "   AND E1_EMISSAO Between '" + DTOS(dEmisDe) + "' AND '" + DTOS(dEmisAte) + "'"
cQuery += "   AND E1_CLIENTE between '" + cCliDe        + "' AND '" + cCliAte        + "'"
cQuery += "   AND E1_VENCREA between '" + DTOS(dVencIni)+ "' AND '" + DTOS(dVencFim) + "'"
cQuery += "   AND E1_MOEDA = "+ str(nmoeda)
cQuery += "   AND E1_PREFIXO Between '" + cPrefDe + "' AND '" + cPrefAte + "'"
cQuery += "   AND E1_NUM between '"     + cNumDe  + "' AND '" + cNumAte  + "'"
cQuery += "   AND ( E1_SALDO > 0  ) "
//Seleciona Tipos
// MemoWrit("E:\TIPIS.TXT",cTipos)
//If mv_par12 == 1	
//   cQuery += "   AND E1_TIPO IN " + FormatIn(cTipos,"/")
//Endif
//If !Empty(MVPROVIS) .Or. !Empty(MVRECANT) .Or. !Empty(MV_CRNEG) .Or. !Empty(MVENVBCOR)	
   cQuery += "   AND E1_TIPO NOT IN " + FormatIn("CF-/COF/CS-/CSL/CSS/IR-/IRF/IS-/ISS/NCC/PI-/PIS/PR /RA /"+MVPROVIS+"/"+MVRECANT+"/"+MV_CRNEG+"/"+MVENVBCOR,"/") 
//Endif
cQuery += "   AND E1_SITUACA IN ('0','F','G','J') "
cQuery += "   AND SE1.D_E_L_E_T_ <> '*' AND SA1.D_E_L_E_T_ <> '*'"
cQuery += "   ORDER BY "+ SqlOrder(SE1->(IndexKey()))
// MsgStop("AGORA A cQUERY F060QRCP ! " + chr(13) + chr(10) + cQuery )
Return(cQuery)   


User Function F060COL() //  5º RODAR NO BORDERO 
Local aCpo := PARAMIXB[1]                   
Local aRet := {}
Local i    := 0
for i:=1 to len(aCpo)
     if aCpo[i,1]= "E1_FILIAL"
       aadd(aRet,{"A1_BCO1","","BANCO","!!!"})
     else
       aadd(aRet,aCpo[i])
     endif
next i
Return(aRet)

