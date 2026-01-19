#INCLUDE "RWMAKE.CH"
#INCLUDE "FILEIO.CH"
#INCLUDE "TOPCONN.CH"
                                                                                                   
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ ML_EXSUP ³ Autor ³ Jose Vergani          ³ Data ³22/01/2009³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Exportacao de dados para palmtop Supervisores              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Utilizacao³ Especifico para Divibom                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/     

/////////// ESTE E O FONTE CORRETO DE EXPORTACAO PARA OS SUPERVISORES  27/02/2014

User Function ML_EPC()

Private _aCoord  := {}                 
Private _nContC  := 0
Private _sLocDef := ""
Private _xFim    := CHR(13)+CHR(10)
Private cArqTRB  := ""
Private sLin     := ""  

     
cPerg := Padr("MLEXPSUP",Len(SX1->X1_GRUPO))
_xFIM := chr(13)+chr(10)


_ValidPerg()

IF Pergunte(cPerg ,.T.)                                                                    

Else
	Return 
Endif


//AADD(aRegs,{cPerg ,"01","Clientes
//AADD(aRegs,{cPerg ,"02","Vendedores
//AADD(aRegs,{cPerg ,"03","Conservadoras
//AADD(aRegs,{cPerg ,"04","Titulos
//AADD(aRegs,{cPerg ,"05","Litragem
//AADD(aRegs,{cPerg ,"06","Condicao
//AADD(aRegs,{cPerg ,"07","Contatos
//AADD(aRegs,{cPerg ,"08","Mensagens
//AADD(aRegs,{cPerg ,"09","Grupos
//AADD(aRegs,{cPerg ,"10","Produtos
//AADD(aRegs,{cPerg ,"11","Semana
//AADD(aRegs,{cPerg ,"12","Contratos
//AADD(aRegs,{cPerg ,"13","Concorrentes
//AADD(aRegs,{cPerg ,"14","Concorr. X Cliente
//AADD(aRegs,{cPerg ,"15","Metas
//AADD(aRegs,{cPerg ,"16","Do vendedor
//AADD(aRegs,{cPerg ,"17","Ate o vendedor
//AADD(aRegs,{cPerg ,"18","Taxa juros mes
//AADD(aRegs,{cPerg ,"19","Percentual de multa
//AADD(aRegs,{cPerg ,"20","Ano litragem de
//AADD(aRegs,{cPerg ,"21","Ano litragem ate
//AADD(aRegs,{cPerg ,"22","Cod Supervisor de
//AADD(aRegs,{cPerg ,"23","Cod Supervisor ate
//AADD(aRegs,{cPerg ,"24","Ano/Mes Metas de
//AADD(aRegs,{cPerg ,"25","Ano/Mes Metas ate

_aAreaC := GetArea()
cAliasC := GetNextAlias()
_sQuery := ""
_sQuery += "SELECT SA3.A3_COD, "
_sQuery += "       SA3.A3_NOME "
_sQuery += "  FROM "+RetSQLName("SA3")+" SA3 "
_sQuery += " WHERE SA3.D_E_L_E_T_ = '' "
_sQuery += "   AND SA3.A3_FILIAL  = '"+xFilial("SA3")+"'"
_sQuery += "   AND SA3.A3_SUPER   = '' "
_sQuery += "   AND SA3.A3_COD NOT IN ('000   ','100   ','101   ','102   ','999   ','999001','000001' ) "
_sQuery += "   AND SA3.A3_COD BETWEEN '"+mv_par18+"' and '"+mv_par19+"' "
_sQuery += "ORDER BY SA3.A3_COD "
DbuseArea(.T.,'TOPCONN',TcGenQry(,,_sQuery),cAliasC,.T.,.F.)
Do While !(cAliasC)->(Eof())
	AADD(_aCoord, {(cAliasC)->A3_COD,(cAliasC)->A3_NOME})
	(cAliasC)->(DbSkip())
EndDo
(cAliasC)->(DbCloseArea())
RestArea(_aAreaC)

For _nContC := 1 To Len(_aCoord)
	
	//LOCAL PADRAO DOS ARQUIVOS
	_sLocDef := "C:\EXPORTA\"+AllTrim(_aCoord[_nContC,1])+"\"+AllTrim(_aCoord[_nContC,1])
	
	//CRIA DIRETORIOS, CASO NAO EXISTA
	makedir("C:\EXPORTA\")
	makedir("C:\EXPORTA\"+AllTrim(_aCoord[_nContC,1]))
	//makedir(_sLocDef)
	
	//LIMPA O DIRETORIO LOCAL CASO TENHA ALGUM LIXO
  	AEVAL(DIRECTORY("C:\EXPORTA\"+Alltrim(_aCoord[_nContC,1])+"\*.*"), { |aFile| FERASE(_sLocDef+aFile[1])})
	//LIMPA O DIRETORIO REMOTO CASO TENHA ALGUM LIXO
	AEVAL(DIRECTORY("\exporta\"+Alltrim(_aCoord[_nContC,1])+"\*.*"), { |aFile| FERASE("\exporta\"+Alltrim(_aCoord[_nContC,1])+"\"+aFile[1])})
	
	expsuperv(_aCoord[_nContC,1],_aCoord[_nContC,2])  // informacao dos coordenadores
	If mv_par01 = 1
		expcliente(_aCoord[_nContC,1]) // clientes
	Endif
	If mv_par02 = 1
		expvended(_aCoord[_nContC,1])  // vendedores
	Endif          
	If mv_par03 = 1
		expconser(_aCoord[_nContC,1])  // conservadoras
	Endif
	If mv_par04 = 1
		exptitulo(_aCoord[_nContC,1])  // titulos
	Endif      
	If mv_par05 = 1
		explitrag(_aCoord[_nContC,1])  // litragem
	Endif  
	If mv_par06 = 1
		expcondic(_aCoord[_nContC,1])  // condicao
	Endif
	If mv_par07 = 1
		expcontat(_aCoord[_nContC,1])  // contatos
	Endif
	If mv_par08 = 1
		expmensag(_aCoord[_nContC,1])  // mensagens
	Endif      
	If mv_par09 = 1
		expgrupos(_aCoord[_nContC,1])  // grupos
	Endif
	If mv_par10 = 1
		expprodut(_aCoord[_nContC,1])  // produtos
	Endif
	If mv_par11 = 1
		expsemana(_aCoord[_nContC,1])  // semana
	Endif
	If mv_par12 = 1
		expcontc(_aCoord[_nContC,1])   // contrato clientes
	Endif
	If mv_par13 = 1
		expconco(_aCoord[_nContC,1])   // concorrentes
	Endif
	If mv_par14 = 1
		expconxc(_aCoord[_nContC,1])   // concorrente x cliente
	Endif
	If mv_par15 = 1
		expmetas(_aCoord[_nContC,1])   // metas
	Endif
	If mv_par16 = 1
		expmetapr(_aCoord[_nContC,1])  // metas
	Endif
	If mv_par17 = 1
		expdiasn(_aCoord[_nContC,1])   // dias nao uteis
	Endif
	        
	_Zipa(_aCoord[_nContC,1])                   // compacta os arquivos e envia para o FTP
Next _nContC

return


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Exportacao dados supervisores                               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Static function expsuperv(_sCoord,_sNome)

Local _aArea     := GetArea()
Local nHdl       := fCreate(_sLocDef+'SUPERV.TXT',0)
Local cAliasTmp  := ""
Local _sQuery    := ""
Local _sLin      := ""

sLin := strzero(Val(ALLTRIM(_sCoord)),3)
sLin += Substr(_sNome,1,20)
sLin += StrZero (mv_par20*100,4)
sLin += StrZero (mv_par21*100,4)
sLin += DTOS(dDataBase)
sLin += _xFim

fwrite (nHdl, sLin ,len(sLin))

RestArea(_aArea)

fclose (nHdl)

Return

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Exportacao de clientes                                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
static function expcliente(_sCoord)

Local _aArea     := GetArea()
Local _Handle       := fCreate(_sLocDef+'CLIENTES.TXT',0)
Local cTmpAlias  := "TRA"
Local _sQuery    := ""
Local _sLin      := ""
(cTmpAlias)->(DbCloseArea())
_sQuery := ""
_sQuery   += " SELECT A1_COD, "
_sQuery   += "        A1_NOME, "
_sQuery   += "        A1_NREDUZ, "
_sQuery   += "        A1_END, "
_sQuery   += "        A1_CONTATO, "
_sQuery   += "        A1_BAIRRO, "
_sQuery   += "        A1_MUN, "
_sQuery   += "        A1_EST, "
_sQuery   += "        A1_TEL, " 
_sQuery   += "        A1_VEND, "
_sQuery   += "        A1_INSCR, "
_sQuery   += "        A1_CGC, "
_sQuery   += "        A1_COND, "
_sQuery   += "        A1_LC, "
_sQuery   += "        A1_ULTCOM, "
_sQuery   += "        A1_DTCAD, "
_sQuery   += "        A1_DTCANC, "
//_sQuery   += "        A1_POTENCI, " 
_sQuery   += "        A1_KPOTEN1, " 
_sQuery   += "        A1_KPOTEN2, " 
_sQuery   += "        A1_EMAIL, "
_sQuery   += "        A1_EXCLUSI, "
_sQuery   += "        A1_POSFREG, "
_sQuery   += "        A1_METR, "
_sQuery   += "        A1_MATR, "
_sQuery   += "        A1_CODCAN, "
_sQuery   += "        A1_FREQUEN "
_sQuery   += "   FROM "+RetSqlName("SA1")+" A1 "
_sQuery   += "  WHERE A1.A1_FILIAL  = '"+xFilial("SA1")+"' "
_sQuery   += "    AND A1.A1_COORDE  = '"+_sCoord+"' "
_sQuery   += "    AND A1.A1_POSFREG <> 'N' "
_sQuery   += "    AND A1.D_E_L_E_T_ = '' "
_sQuery   += " ORDER BY A1_COD "
DbuseArea(.T.,'TOPCONN',TcGenQry(,,_sQuery),cTmpAlias,.T.,.F.)
Do While !(cTmpAlias)->(Eof())
	
	incproc("Exportando Cliente ..." + (cTmpAlias)->a1_cod )

	sLin := ""
	sLin += StrZero(VAL((cTmpAlias)->A1_COD),7) //Codigo Do Cliente
	sLin += LEFT((cTmpAlias)->A1_NOME,40) //Nome do Cliente
	sLin += LEFT((cTmpAlias)->A1_NREDUZ+Replicate(Space(01),40),40) //Nome Fantasia
	sLin += LEFT((cTmpAlias)->A1_END,40) //Endereco
	sLin += LEFT((cTmpAlias)->A1_CONTATO,15) //Nome do Contato
	sLin += LEFT((cTmpAlias)->A1_BAIRRO,20) //Bairro
	sLin += LEFT((cTmpAlias)->A1_MUN+Replicate(Space(01),20),20) //Cidade
	sLin += LEFT((cTmpAlias)->A1_EST,2) //Estado
	sLin += LEFT((cTmpAlias)->A1_TEL,12) //Telefone
	sLin += LEFT((cTmpAlias)->A1_INSCR,14) //Inscricao Estadual
	sLin += StrZero(Val(alltrim((cTmpAlias)->A1_CGC)),14) //CNPJ
	sLin += StrZero(Val((cTmpAlias)->A1_COND),3) //Codigo da condicao de pagamento
	sLin += IIf((cTmpAlias)->A1_LC > 99999999,"99999999",StrZero(A1_LC * 100,8)) //Valor limite de credito
	sLin += IIf(empty((cTmpAlias)->A1_DTCANC),"0","2") //Status do cliente (0=Ativo,2=Inativo)
  	sLin += STRZERO(VAL((cTmpAlias)->A1_VEND),4)
  //	sLin += (cTmpAlias)->A1_DTCAD //Data de cadastro
   	sLin +=IIf(empty((cTmpAlias)->A1_DTCAD),Space(8),(cTmpAlias)->A1_DTCAD) 
   			
   //	sLin += (cTmpAlias)->A1_ULTCOM //Data da Ultima Compra 
	sLin +=  IIf(empty((cTmpAlias)->A1_ULTCOM),Space(8),(cTmpAlias)->A1_ULTCOM)
	
	sLin += space(20)
	sLin += StrZero(ROUND((cTmpAlias)->A1_METR,0)*100, 5) //Media de atraso
	sLin += Strzero(ROUND((cTmpAlias)->A1_MATR,0), 4) //Maior atraso
	sLin += LEFT((cTmpAlias)->A1_EMAIL,30) //Endereco de e-mail
  //	sLin += (cTmpAlias)->A1_POTENCI //Potencial do cliente 
  	sLin += alltrim((cTmpAlias)->A1_KPOTEN1) //Potencial do cliente
   //	sLin += (cTmpAlias)->A1_KPOTEN2 //Potencial do cliente
	sLin += strzero(val((cTmpAlias)->A1_FREQUEN),3) //Codigo da Frequencia de Visita
	sLin += LEFT((cTmpAlias)->A1_CODCAN + space(4),4) //Codigo do canal
	sLin += _xFim
	
	fwrite (_Handle, sLin, len(sLin))
	
	(cTmpAlias)->(DbSkip())
	
End Do                           
(cTmpAlias)->(DbCloseArea())

RestArea(_aArea)

//Do While !(cTmpAlias)->(Eof())
	fclose (_Handle)
//End Do

return


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Exportacao de vendedores                                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

Static function Expvended(_cCoord)

Local _aArea     := GetArea()
Local nHdl       := fCreate(_sLocDef+'VENDEDOR.TXT',0)
Local cTmpAlias  := "TRB"
Local _sQuery    := ""
Local _sLin      := ""

_aArea := GetArea()
cTmpAlias := GetNextAlias()
_sQuery := ""
_sQuery += "SELECT SA3.A3_COD, SA3.A3_NOME"
_sQuery += "  FROM "+RetSQLName("SA3")+" SA3 "
_sQuery += " WHERE SA3.D_E_L_E_T_ = '' "
_sQuery += "   AND SA3.A3_FILIAL  = '"+xFilial("SA3")+"'"
_sQuery += "   AND SA3.A3_SUPER   = '"+_cCoord+"' "
_sQuery += "   AND SA3.A3_COD NOT IN ('000   ','100   ','101   ','102   ','203   ','999   ','999001' ) "
_sQuery += "ORDER BY SA3.A3_COD "
DbuseArea(.T.,'TOPCONN',TcGenQry(,,_sQuery),cTmpAlias,.T.,.F.)
Do While !(cTmpAlias)->(Eof())
	
	INCPROC("Vendedores... "+SA3->A3_COD)
	
	sLin := StrZero(Val((cTmpAlias)->A3_COD),4) // Codigo do Vendedor
	sLin += LEFT((cTmpAlias)->A3_NOME,40)       // Nome do Vendedor
	sLin += _xFim
	
	fwrite(nHdl,sLin,Len(sLin))
	
	(cTmpAlias)->(DbSkip())
	
EndDo
RestArea(_aArea)

fclose(nHdl)

return

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Exportacao de conservadoras                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
static function Expconser(_cCoord)

Local _aArea     := GetArea()
Local nHdl       := fCreate(_sLocDef+'CONSERV.TXT',0)
Local cTmpAlias  := "TRC"
Local _sQuery    := ""
Local _sLin      := ""

_sQuery := " SELECT T9.T9_CLIENTE, "
_sQuery += "        T9.T9_FABRICA, "
_sQuery += "        T9.T9_CODMOD, "
_sQuery += "        T9.T9_CODBEM, "
_sQuery += "        T9.T9_SERIE "
_sQuery += " FROM "+RetSqlName("ST9")+" T9, "
_sQuery += "      "+RetSqlName("SA1")+" A1 "
_sQuery += " WHERE T9.T9_CLIENTE = A1.A1_COD "
_sQuery += "   AND T9.T9_LOJACLI = A1.A1_LOJA "
_sQuery += "   AND A1.A1_COORDE    = '"+_cCoord+"' "
_sQuery += "   AND A1.A1_FILIAL   = '"+xfilial("SA1")+"' "
_sQuery += "   AND T9.T9_FILIAL   = '"+xfilial("ST9")+"' "
_sQuery += "   AND T9.D_E_L_E_T_  = '' "
_sQuery += "   AND A1.D_E_L_E_T_  = '' "
DbUseArea(.T.,"TOPCONN",TCGENQRY(,,_sQuery),cTmpAlias,.F.,.T.)   

Do While !(cTmpAlias)->(EOF())
	
	incproc("Processando Conservadoras cliente ..." +(cTmpAlias)->t9_cliente )
	
	sLin := StrZero(VAL((cTmpAlias)->T9_CLIENTE),8) //Codigo do cliente
	sLin += LEFT((cTmpAlias)->T9_CODBEM,9) //,6) //Numero do ativo fixo
	sLin += LEFT((cTmpAlias)->T9_SERIE,8) //Numero do gabinete
	sLin += LEFT((cTmpAlias)->T9_FABRICA,6) //Marca
	sLin += LEFT((cTmpAlias)->T9_CODMOD,20) //Modelo
	sLin += _xFim
	
	fwrite(nHdl,sLin,Len(sLin))
	
	(cTmpAlias)->(DbSkip())
End Do
(cTmpAlias)->(DbCloseArea())
RestArea(_aArea)

fclose (nHdl)

return

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Exportacao de titulos                                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Static Function Exptitulo(_cCoord)

/*Local _aArea     := GetArea()
Local nHdl       := fCreate(_sLocDef+'TITULOS.TXT',0)
Local cTmpAlias  := ""
Local _sQuery    := ""
Local _sLin      := ""

_sQuery  := ""
_sQuery  := " SELECT E1.E1_CLIENTE,"
_sQuery  += "        E1.E1_NUM,"
_sQuery  += "        E1.E1_TIPO,"
_sQuery  += "        E1.E1_PREFIXO,"
_sQuery  += "	      E1.E1_PARCELA,"
_sQuery  += " 		   E1.E1_EMISSAO,"
_sQuery  += "	 	   E1.E1_VENCREA,"
_sQuery  += "	  	   E1.E1_VALOR "
_sQuery  += "   FROM "+RetSqlName("SE1")+" E1 "
_sQuery  += " WHERE E1.E1_SALDO   <> 0 "
_sQuery  += "   AND E1.E1_TIPO    <> 'NCC' "
_sQuery  += "   AND E1.E1_FILIAL  = '"+xfilial("SE1")+"' "
_sQuery  += "   AND E1.D_E_L_E_T_ = '' "
_sQuery  += "   AND E1_VEND1      = '"+AllTrim(_cVendedor)+"' "
_sQuery  += "ORDER BY E1.E1_CLIENTE, "
_sQuery  += "         E1.E1_NUM, "
_sQuery  += "         E1.E1_PREFIXO, "
_sQuery  += "         E1.E1_PARCELA "
//_sQuery := ChangeQuery(_sQuery)
DbUseArea(.T.,"TOPCONN",TCGENQRY(,,_sQuery),cTmpAlias,.F.,.T.)
Do While !(cTmpAlias)->(EOF())

cQuery := "SELECT E1.E1_SALDO, E1.E1_VEND1, E1.E1_VENCTO, E1.E1_CLIENTE, E1.E1_LOJA, E1.E1_NUM, "
cQuery := cQuery +   "E1.E1_PARCELA, E1.E1_EMISSAO, E1.E1_VENCREA, E1.E1_SALDO "
cQuery := cQuery + "FROM SE1010 E1 "
cQuery := cQuery + "WHERE E1.E1_SALDO <> 0 "
cQuery := cQuery + "AND   E1.E1_TIPO  <> 'NCC' "
cQuery := cQuery +   "AND E1.E1_VEND1 BETWEEN '" + MV_PAR16 + "' AND '" + MV_PAR17 + "' "
cQuery := cQuery +   "AND E1.E1_FILIAL   = '" + xFilial('SE1') + "' "
cQuery := cQuery +   "AND E1.D_E_L_E_T_ = '' "
cQuery := cQuery + "ORDER BY E1.E1_CLIENTE "
cQuery := changequery(cquery)
DbUseArea(.t.,'TOPCONN',TCGenQry(,,cQuery),"TEM",.f.,.f.)
TCSetField("TEM","E1_EMISSAO","D")
TCSetField("TEM","E1_VENCREA","D")

	
	incproc("Exportando Titulo..." + tem -> e1_cliente )
	
	_Linha := '0' + TEM->E1_CLIENTE  + '2'
	_Linha := _Linha + TEM->E1_NUM + '    '
	_Linha := _Linha + Dtos(TEM->E1_EMISSAO)
	_Linha := _Linha + Dtos(TEM->E1_VENCREA)
	_Linha := _Linha + StrZero(TEM->E1_SALDO*100,7)
	_Linha := _Linha + '0' + left(TEM->E1_VEND1,3)
	
	fwrite (_Handle, _Linha + chr (13) + chr (10))
	
	dbskip()
	
enddo

DbSelectArea("TEM")
DbCloseArea()

fclose (_Handle)   */

return


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Exportacao de litragem de clientes                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

static function Explitrag (_cCoord)

//nHdl  := fcreate('\EXPORTA\SUPERV\' + _aCodSup[1] + "LITRAGEM.TXT" , 0)
//nHdl  := fcreate("\EXPORTA\SUPERV\LITRAGEM.TXT" , 0)
nHdl       := fCreate(_sLocDef+'LITRAGEM.TXT',0)

aCampos := {}
AADD(aCampos, { "XCLI","C", 6,0 })
AADD(aCampos, { "XANO","C", 4,0 })                                                     
AADD(aCampos, { "XGRU","C", 4,0 })
AADD(aCampos, { "XM01","N",06,0 })
AADD(aCampos, { "XM02","N",06,0 })
AADD(aCampos, { "XM03","N",06,0 })
AADD(aCampos, { "XM04","N",06,0 })
AADD(aCampos, { "XM05","N",06,0 })
AADD(aCampos, { "XM06","N",06,0 })
AADD(aCampos, { "XM07","N",06,0 })
AADD(aCampos, { "XM08","N",06,0 })
AADD(aCampos, { "XM09","N",06,0 })
AADD(aCampos, { "XM10","N",06,0 })
AADD(aCampos, { "XM11","N",06,0 })
AADD(aCampos, { "XM12","N",06,0 })

cArq    := CriaTrab(aCampos,.T.)
cArqInd := CriaTrab(NIL,.f.)
dbUseArea (.T., , cArq, "TMP", .F., .F.)
IndRegua("TMP",cArqInd,"XCLI+XANO+XGRU",,,"Selecionando Registros...")
DbGoTop()


cQuery := " SELECT ZY_CLI, ZY_ANO, ZY_MES, "
cQuery := cQuery + " SUM(ZY_LITROS) AS LITROS, ZY_GRUPO "
cQuery := cQuery + " FROM "
cQuery := cQuery +   RetSqlName('SZY')+" ZY, "
cQuery := cQuery +   RetSqlName('SA1')+" A1"
cQuery := cQuery + " WHERE ZY.ZY_CLI    = A1.A1_COD "
cQuery := cQuery + " AND ZY.ZY_LOJA     = A1.A1_LOJA "
cQuery := cQuery + " AND ZY.ZY_ANO BETWEEN '" + mv_par22 + "' AND '" + mv_par23 + "'"
//cQuery := cQuery + " AND A1.A1_VEND BETWEEN '" + MV_PAR16 + "' AND '" + MV_PAR17 + "' "
cQuery := cQuery + " AND   A1.A1_VEND  IN (SELECT SA3.A3_COD  FROM "+RetSQLName("SA3")+" SA3 WHERE SA3.D_E_L_E_T_ = '' "
cQuery += "  							 AND SA3.A3_FILIAL  = '"+xFilial("SA3")+"'"
cQuery += "   							AND SA3.A3_SUPER   = '"+_cCoord+"' "
cQuery += "   							AND SA3.A3_COD NOT IN ('000   ','100   ','101   ','102   ','203   ','999   ','999001' )) "
cQuery := cQuery + " AND A1.A1_FILIAL   = '" + xfilial('SA1') + "' "
cQuery := cQuery + " AND ZY.ZY_FILIAL   = '" + xfilial('SZY') + "' "
cQuery := cQuery + " AND ZY.D_E_L_E_T_ <> '*' "
cQuery := cQuery + " AND A1.D_E_L_E_T_ <> '*' "
cQuery := cQuery + " GROUP BY ZY_CLI, ZY_GRUPO, ZY_ANO, ZY_MES "
cQuery := cQuery + " ORDER BY ZY_CLI, ZY_GRUPO, ZY_ANO, ZY_MES "
cQuery := changequery(cquery)
TCQuery cQuery NEW ALIAS "TEM"

DbSelectArea("TEM")
procregua (lastrec ())

do While ! Eof()
	
	incproc("Litragens do cliente..." + tem -> zy_cli )
	
	dbselectarea("TMP")
	if !dbseek(TEM->ZY_CLI+TEM->ZY_ANO+TEM->ZY_GRUPO)
		RecLock("TMP",.t.)
		Replace XCLI WITH TEM->ZY_CLI
		Replace XANO WITH TEM->ZY_ANO
		Replace XGRU WITH TEM->ZY_GRUPO
		Replace XM01 WITH IIF(TEM->ZY_MES =="01", TEM->LITROS,0)
		Replace XM02 WITH IIF(TEM->ZY_MES =="02", TEM->LITROS,0)
		Replace XM03 WITH IIF(TEM->ZY_MES =="03", TEM->LITROS,0)
		Replace XM04 WITH IIF(TEM->ZY_MES =="04", TEM->LITROS,0)
		Replace XM05 WITH IIF(TEM->ZY_MES =="05", TEM->LITROS,0)
		Replace XM06 WITH IIF(TEM->ZY_MES =="06", TEM->LITROS,0)
		Replace XM07 WITH IIF(TEM->ZY_MES =="07", TEM->LITROS,0)
		Replace XM08 WITH IIF(TEM->ZY_MES =="08", TEM->LITROS,0)
		Replace XM09 WITH IIF(TEM->ZY_MES =="09", TEM->LITROS,0)
		Replace XM10 WITH IIF(TEM->ZY_MES =="10", TEM->LITROS,0)
		Replace XM11 WITH IIF(TEM->ZY_MES =="11", TEM->LITROS,0)
		Replace XM12 WITH IIF(TEM->ZY_MES =="12", TEM->LITROS,0)
	Else
		RecLock("TMP",.f.)
		Replace XM01 WITH XM01 + IIF(TEM->ZY_MES =="01", TEM->LITROS,0)
		Replace XM02 WITH XM02 + IIF(TEM->ZY_MES =="02", TEM->LITROS,0)
		Replace XM03 WITH XM03 + IIF(TEM->ZY_MES =="03", TEM->LITROS,0)
		Replace XM04 WITH XM04 + IIF(TEM->ZY_MES =="04", TEM->LITROS,0)
		Replace XM05 WITH XM05 + IIF(TEM->ZY_MES =="05", TEM->LITROS,0)
		Replace XM06 WITH XM06 + IIF(TEM->ZY_MES =="06", TEM->LITROS,0)
		Replace XM07 WITH XM07 + IIF(TEM->ZY_MES =="07", TEM->LITROS,0)
		Replace XM08 WITH XM08 + IIF(TEM->ZY_MES =="08", TEM->LITROS,0)
		Replace XM09 WITH XM09 + IIF(TEM->ZY_MES =="09", TEM->LITROS,0)
		Replace XM10 WITH XM10 + IIF(TEM->ZY_MES =="10", TEM->LITROS,0)
		Replace XM11 WITH XM11 + IIF(TEM->ZY_MES =="11", TEM->LITROS,0)
		Replace XM12 WITH XM12 + IIF(TEM->ZY_MES =="12", TEM->LITROS,0)
	Endif
	MsUnLock()
	
	DbSelectArea("TEM")
	DbSkip()
	
Enddo

DbSelectArea("TEM")
DbCloseArea()


DbSelectArea("TMP")
DbGoTop()
Do While ! eof ()
	cLin := StrZero(Val(TMP->XCLI),7)        // cod cliente
	cLin := cLin + TMP->XANO                 // ano
	cLin := cLin + StrZero(Val(TMP->XGRU),4) // cód do grupo
	cLin := cLin + StrZero(IIf(TMP->XM01 > 999999,999999,TMP->XM01 * 100),6)
	cLin := cLin + StrZero(IIf(TMP->XM02 > 999999,999999,TMP->XM02 * 100),6)
	cLin := cLin + StrZero(IIf(TMP->XM03 > 999999,999999,TMP->XM03 * 100),6)
	cLin := cLin + StrZero(IIf(TMP->XM04 > 999999,999999,TMP->XM04 * 100),6)
	cLin := cLin + StrZero(IIf(TMP->XM05 > 999999,999999,TMP->XM05 * 100),6)
	cLin := cLin + StrZero(IIf(TMP->XM06 > 999999,999999,TMP->XM06 * 100),6)
	cLin := cLin + StrZero(IIf(TMP->XM07 > 999999,999999,TMP->XM07 * 100),6)
	cLin := cLin + StrZero(IIf(TMP->XM08 > 999999,999999,TMP->XM08 * 100),6)
	cLin := cLin + StrZero(IIf(TMP->XM09 > 999999,999999,TMP->XM09 * 100),6)
	cLin := cLin + StrZero(IIf(TMP->XM10 > 999999,999999,TMP->XM10 * 100),6)
	cLin := cLin + StrZero(IIf(TMP->XM11 > 999999,999999,TMP->XM11 * 100),6)
	cLin := cLin + StrZero(IIf(TMP->XM12 > 999999,999999,TMP->XM12 * 100),6)
	cLin := cLin + _xFIM
	
	fwrite(nHdl,cLin,Len(cLin))
	
	DbSelectArea("TMP")
	DbSkip()
	
EndDo

DbSelectarea("TMP")
DbCloseArea()
ferase(cArq)

fclose(nHdl)

return




//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Exportacao condicao de pagamento                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
static function expcondic ()

//_Handle := fcreate ("\EXPORTA\SUPERV\" + _aCodSup[1] + "CONDIC.TXT", 0)
//_Handle := fcreate ("\EXPORTA\SUPERV\CONDIC.TXT", 0)
_Handle := fCreate(_sLocDef+'CONDIC.TXT',0)


cQuery :=" SELECT E4_CODIGO, E4_DESCRI, E4_COND, E4_ACRSFIN "
cQuery := cQuery + " FROM "
cQuery := cQuery +   RetSqlName('SE4')+" E4 "
cQuery := cQuery + " WHERE E4.E4_FILIAL = '" + xfilial('SE4') + "' "
cQuery := cQuery + " AND E4.D_E_L_E_T_ <> '*' "
cQuery := cQuery + " ORDER BY 1 "
cQuery := changequery(cquery)
TCQuery cQuery NEW ALIAS "TEM"

dbselectarea("TEM")
dbgotop()
procregua (lastrec ())

do while ! eof ()
	
	incproc("Condicoes de Pagamento..." + tem -> e4_codigo )
	
	cLin := StrZero(Val( tem -> E4_CODIGO),3)
	cLin := cLin + Left(tem -> E4_DESCRI+SPACE(30),30)
	cLin := cLin + StrZero(Val(tem -> E4_COND),3)
	cLin := cLin + StrZero(tem -> E4_ACRSFIN * 100,4)
	cLin := cLin + "B"+_xFIM
	
	fwrite(_Handle,cLin,Len(cLin))   // Grava a linha no arquivo
	
	dbselectarea("TEM")
	dbskip()
	
enddo

dbselectarea("TEM")
dbclosearea()

fclose(_Handle)



//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Exportacao contatos                                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
static function expcontat ()

//_Handle := fcreate ("\EXPORTA\SUPERV\" + _aCodSup[1] + "CONTATOS.TXT", 0)  
//_Handle := fcreate ("\EXPORTA\SUPERV\CONTATOS.TXT", 0)
_Handle :=  fCreate(_sLocDef+'CONTATOS.TXT',0)

cQuery :=" SELECT ZQ_COD, ZQ_NOME "
cQuery := cQuery + " FROM "
cQuery := cQuery +   RetSqlName('SZQ')+" ZQ "
cQuery := cQuery + " WHERE ZQ.ZQ_FILIAL = '" + xfilial('SZQ') + "' "
cQuery := cQuery + " AND ZQ.D_E_L_E_T_ <> '*' "
cQuery := cQuery + " ORDER BY 1 "
cQuery := changequery(cquery)
TCQuery cQuery NEW ALIAS "TEM"

dbselectarea("TEM")
dbgotop()
procregua (lastrec ())

do while ! eof ()
	
	incproc("Remetentes e destinatarios..." + tem -> zq_cod )
	
	cLin :=  StrZero(Val(tem -> ZQ_COD),3) + LEFT(tem -> ZQ_NOME+SPACE(20),20) + _xFIM
	
	fwrite(_Handle,cLin,Len(cLin))   // Grava a linha no arquivo
	
	dbselectarea("TEM")
	dbskip()
	
enddo

dbselectarea("TEM")
dbclosearea()

fclose(_Handle)

return



//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Exportacao mensagens                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
static function expmensag ()
/*
//_Handle := fcreate ("\EXPORTA\SUPERV\" + _aCodSup[1] + "MENSAGEM.TXT", 0)  
_Handle := fcreate ("\EXPORTA\SUPERV\MENSAGEM.TXT", 0)


cQuery := "SELECT Z0_CODIGO, Z0_DATA, Z0_HORA, Z0_MENS "
cQuery := cQuery + " FROM "
cQuery := cQuery + RetSqlName('SZ0')+" Z0 "
cQuery := cQuery + "WHERE Z0.Z0_FILIAL = '" + xfilial('SZ0') + "' "
cQuery := cQuery + "AND   Z0.D_E_L_E_T_ = '' "
cQuery := cQuery + "AND   Z0.Z0_VEND = '" + _aCodSup[1] + "' "
cQuery := cQuery + "AND   Z0.Z0_DATA >= '" +Dtos(dDataBase-7) +"' "
cQuery := cQuery + "ORDER BY Z0.Z0_VEND, Z0.Z0_DATA, Z0.Z0_HORA "
cQuery := changequery(cquery)
TCQuery cQuery NEW ALIAS "TEM"

dbgotop()
procregua (lastrec ())

Do While ( !Eof() )
	
	Incproc("Mensagem..." + z0_codigo )
	
	cLin := StrZero(Val(Z0_CODIGO),3)
	cLin := cLin + Z0_DATA
	cLin := cLin + Left(Z0_HORA,2)
	cLin := cLin + Substr(Z0_HORA,4,2)
	cLin := cLin + Left(Z0_MENS+Space(120),120) + chr (13) + chr (10)
	
	fwrite(_Handle,cLin,Len(cLin))   // Grava a linha no arquivo
	
	dbselectarea("TEM")
	dbskip()
	
enddo

dbselectarea("TEM")
DbCloseArea()

fclose(_Handle)
 */
return




//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Exportacao de grupos                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
static function expgrupos ()

//_Handle := fcreate ("\EXPORTA\SUPERV\" + _aCodSup[1] + "GRUPOS.TXT", 0)
//_Handle := fcreate ("\EXPORTA\SUPERV\GRUPOS.TXT", 0)
_Handle := fCreate(_sLocDef+'GRUPOS.TXT',0)

cQuery := "SELECT BM_GRUPO, BM_DESC FROM "+RetSqlName('SBM')
cQuery := cQuery + " WHERE BM_FILIAL = '" + xfilial('SBM') + "' "
cQuery := cQuery + " AND   BM_GRUPO <= '0006' "
cQuery := cQuery + " AND   D_E_L_E_T_ = '' "
cQuery := cQuery + " ORDER BY BM_GRUPO "
cQuery := changequery(cquery)
TCQuery cQuery NEW ALIAS "TEM"

DbSelectArea("TEM")
procregua (lastrec ())

Do While ( !Eof() )
	incproc("Salvando Grupos " + bm_grupo )
	
	cLin := StrZero( Val(BM_GRUPO) ,4)
	cLin := cLin + padr (left (BM_DESC, 30), 30, " ") + chr (13) + chr (10)
	
	fwrite(_Handle,cLin,Len(cLin))   // Grava a linha no arquivo
	
	DbSelectArea("TEM")
	DbSkip()
	
Enddo

DbSelectArea("TEM")
DbCloseArea()

fclose(_Handle)

return



//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Exportacao de produtos                                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
static function expprodut ()

//_Handle := fcreate ("\EXPORTA\SUPERV\" + _aCodSup[1] + "PRODUTOS.TXT", 0) 
//_Handle := fcreate ("\EXPORTA\SUPERV\PRODUTOS.TXT", 0)
_Handle := fCreate(_sLocDef+'PRODUTOS.TXT',0)

cQuery := "SELECT B1_COD, B1_DESC, B1_GRUPO, B1_CODBAR FROM "+RetSqlName('SB1')
cQuery := cQuery + " WHERE B1_FILIAL = '" + xfilial('SB1') + "' "
cQuery := cQuery + " AND   D_E_L_E_T_ = '' "
cQuery := cQuery + " ORDER BY B1_COD "
cQuery := changequery(cquery)
TCQuery cQuery NEW ALIAS "TEM"

DbSelectArea("TEM")
procregua (lastrec ())

Do While ! eof()
	
	incproc("Salvando Produtos " + b1_cod )
	
	cLin := StrZero(Val(Left (B1_COD, 6)), 6)  // Definicao layout: numerico, 6 posicoes
	cLin := cLin + padr (left (B1_DESC, 40), 40, " ")
	cLin := cLin + StrZero( Val(B1_GRUPO), 4)
	cLin := cLin + Left(B1_CODBAR, 13)
	cLin := cLin + chr (13) + chr (10)
	
	fwrite(_Handle,cLin,Len(cLin))   // Grava a linha no arquivo
	
	dbselectArea("TEM")
	dbskip()
	
enddo

dbselectarea("TEM")
DbCloseArea()

fclose(_Handle)

return



//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Exportacao de venda semanal                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
static function expsemana (_cCoord)

//_Handle := fcreate ("\EXPORTA\SUPERV\" + _aCodSup[1] + "VENDASEM.TXT", 0) 
//_Handle := fcreate ("\EXPORTA\SUPERV\VENDASEM.TXT", 0)
_Handle := fCreate(_sLocDef+'VENDASEM.TXT',0)

aCampos := {}
AADD(aCampos, { "SEM01" ,"C" ,04,0 })   // Ano da venda
AADD(aCampos, { "SEM02" ,"C" ,02,0 })   // Semana
AADD(aCampos, { "SEM03" ,"C" ,04,0 })   // Codigo do vendedor
AADD(aCampos, { "SEM04" ,"C" ,20,0 })   // Descricao do periodo semanal
AADD(aCampos, { "SEM05" ,"C" ,04,0 })   // Codigo do grupo
AADD(aCampos, { "SEM06" ,"C" ,06,0 })   // Codigo do produto
AADD(aCampos, { "SEM07" ,"N" ,05,0 })   // Quantidade vendida
AADD(aCampos, { "SEM08" ,"N" ,07,0 })   // Litragem

cArq    := CriaTrab(aCampos,.T.)
cArqInd := CriaTrab(NIL,.f.)
cIndice := 'SEM01+SEM03+SEM02+SEM06'       // Ano+Vendedor+semana+produto
dbUseArea(.T.,,cArq,"TMP",.F.,.F.)
IndRegua("TMP",cArqInd,cIndice,,,"Selecionando Registros...")


cQuery := "SELECT SD2.D2_EMISSAO, SD2.D2_COD, SD2.D2_GRUPO, SF2.F2_VEND1, SUM(D2_QUANT) QUANT, SUM (D2_QTSEGUM) QTSEGUM "
cQuery := cQuery + "FROM "+RetSqlName('SD2') + " SD2, "
cQuery := cQuery +         RetSqlName('SF2') + " SF2"
cQuery := cQuery + " WHERE SD2.D2_FILIAL = '" + xfilial('SD2') + "' "
cQuery := cQuery + " AND   SF2.F2_FILIAL = '" + xfilial('SF2') + "' "
//cQuery := cQuery + " AND   SF2.F2_VEND1  between '" + mv_par16 + "' and '" + mv_par17 + "'"
cQuery := cQuery + " AND   SF2.F2_VEND1  IN (SELECT SA3.A3_COD  FROM "+RetSQLName("SA3")+" SA3 WHERE SA3.D_E_L_E_T_ = '' "
cQuery += "  							 AND SA3.A3_FILIAL  = '"+xFilial("SA3")+"'"
cQuery += "   							AND SA3.A3_SUPER   = '"+_cCoord+"' "
cQuery += "   							AND SA3.A3_COD NOT IN ('000   ','100   ','101   ','102   ','203   ','999   ','999001' )) "
cQuery := cQuery + " AND   substring (SD2.D2_EMISSAO, 1, 4) between '" + mv_par22 + "' and '" + mv_par23 + "'"
cQuery := cQuery + " AND   SD2.D_E_L_E_T_ = '' "
cQuery := cQuery + " AND   SF2.D_E_L_E_T_ = '' "
cQuery := cQuery + " AND   SF2.F2_DOC     = SD2.D2_DOC "
cQuery := cQuery + " AND   SF2.F2_SERIE   = SD2.D2_SERIE "
cQuery := cQuery + " AND   SF2.F2_CLIENTE = SD2.D2_CLIENTE "
cQuery := cQuery + " AND   SF2.F2_LOJA    = SD2.D2_LOJA "
cQuery := cQuery + " group BY SD2.D2_EMISSAO, SF2.F2_VEND1, SD2.D2_COD, SD2.D2_GRUPO "
cQuery := cQuery + " order BY SD2.D2_EMISSAO, SF2.F2_VEND1, SD2.D2_COD, SD2.D2_GRUPO "
cQuery := changequery (cquery)
TCQuery cQuery NEW ALIAS "TEM"
TCSetField("TEM","D2_EMISSAO","D")

DbSelectArea("TEM")
dbgotop()
procregua (lastrec ())

Do While ( !Eof() )
	
	incproc("Salvando Venda Semanal ")
	
	// Quebra por ano, para reiniciar a contagem de semanas de cada ano
	_nAno := year (tem -> d2_emissao)
	
	// Monta array de semanas do ano em questao
	_aSemanas := _Semanas (stod (strzero (_nAno, 4) + "0101"), stod (strzero (_nAno,4) + "1231"))
	
	Do While ( !Eof() ) .and. year (tem -> d2_emissao) == _nAno
		
		// Verifica em qual semana a data se encontra
		_nSemana := ascan (_aSemanas, {|_aVal| _aVal [1] <= tem -> d2_emissao .and. _aVal [2] >= tem -> d2_emissao})
		
		// Agrupa por semana no arquivo temporario.
	  /*	if tmp -> (dbseek (strzero (_nAno, 4) + _aCodSup[1] + strzero(_nSemana,2) + Left(TEM->D2_COD,6), .F.))
			RecLock ("TMP",.F.)
			TMP->SEM07 += TEM->QUANT
			TMP->SEM08 += TEM->QTSEGUM
		else
			RecLock ("TMP",.t.)
			TMP->SEM01 := strzero (_nAno, 4)
			TMP->SEM02 := strzero(_nSemana,2)
			TMP->SEM03 := '0'+_aCodSup[1]
			TMP->SEM04 := "SEMANA "+strzero(_nSemana,2)
			TMP->SEM05 := StrZero( Val(TEM->D2_GRUPO), 4)
			TMP->SEM06 := Left(TEM->D2_COD,6)
			TMP->SEM07 := TEM->QUANT
			TMP->SEM08 := TEM->QTSEGUM
		endif   */

		
		MsUnLock()
		
		DbSelectArea("TEM")
		DbSkip()
	enddo
Enddo

DbSelectArea("TMP")
dbgotop()

Do While ( !Eof() )
	cLin := TMP->SEM01
	cLin := cLin + TMP->SEM02
	cLin := cLin + TMP->SEM03
	cLin := cLin + TMP->SEM04
	cLin := cLin + TMP->SEM05
	cLin := cLin + TMP->SEM06
	cLin := cLin + StrZero(TMP->SEM07,5)  // Definicao layout: numerico, 5 posicoes
	cLin := cLin + StrZero(TMP->SEM08,7)  // Definicao layout: numerico, 7 posicoes
	cLin := cLin + chr (13) + chr (10)
	
	fwrite(_Handle,cLin,Len(cLin))   // Grava a linha no arquivo
	
	DbSelectArea("TMP")
	DbSkip()
	
Enddo

DbSelectArea("TMP")
DbCloseArea()

DbSelectArea("TEM")
DbCloseArea()

fclose(_Handle)

return



//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Exportacao contrato de clientes                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
static function expcontc (_cCoord)

//_Handle := fcreate ("\EXPORTA\SUPERV\" + _aCodSup[1] + "CONTRATO.TXT", 0) 
//_Handle := fcreate ("\EXPORTA\SUPERV\CONTRATO.TXT", 0)
_Handle := fCreate(_sLocDef+'CONTRATO.TXT',0)

cQuery := "SELECT A1_COD, A1_CTREXC, A1_DURACAO, A1_VALDE, A1_VALATE, A1_BONIFIC, "
cQuery := cQuery + "A1_METALT, A1_TERCOM, A1_TERADE, A1_TEROUT "
cQuery := cQuery + "FROM " + RetSqlName('SA1') + " A1 "
cQuery := cQuery + "WHERE A1.A1_FILIAL   = '" + xFilial('SA1') + "' "
//cQuery := cQuery + "AND A1.A1_VEND BETWEEN '" + mv_par16 +"' AND '" + mv_par17 + "' "
cQuery := cQuery + " AND   A1.A1_VEND IN (SELECT SA3.A3_COD  FROM "+RetSQLName("SA3")+" SA3 WHERE SA3.D_E_L_E_T_ = '' "
cQuery += "  							AND SA3.A3_FILIAL  = '"+xFilial("SA3")+"'"
cQuery += "   							AND SA3.A3_SUPER   = '"+_cCoord+"' "
cQuery += "   							AND SA3.A3_COD NOT IN ('000   ','100   ','101   ','102   ','203   ','999   ','999001' )) "
cQuery := cQuery + "AND   A1.A1_POSFREG <> 'N' "
cQuery := cQuery + "AND   A1.D_E_L_E_T_ <> '*' "
cQuery := cQuery + "AND   A1.A1_CTREXC = 'S' "
cQuery := cQuery + "OR    A1.A1_TERCOM = 'S' "
cQuery := cQuery + "OR    A1.A1_TERADE = 'S' "
cQuery := cQuery + "OR    A1.A1_TEROUT = 'S' "
cQuery := cQuery + "ORDER BY A1_COD"

cQuery := changequery(cquery)
TCQuery cQuery NEW ALIAS "TEM"
TCSetField("TEM","A1_VALDE","D")
TCSetField("TEM","A1_VALATE","D")

DbSelectArea("TEM")
procregua (lastrec ())

do while ! eof()
	
	incproc("Salvando Contratos " + a1_cod )
	
	if A1_CTREXC == "S" .OR. A1_TERCOM == "S" .OR. A1_TERADE == "S" .OR. A1_TEROUT == "S"
		// se houver algum tipo de contrato
		
		incproc("Selecionando Contratos por cliente...")
		
		_cTpContr := space(30)
		
		do case
			case A1_CTREXC == "S"
				_cTpContr := "EXCLUSIVO"
			case A1_TERCOM == "S"
				_cTpContr := "TERMO DE COMPROMISSO"
			case A1_TERADE == "S"
				_cTpContr := "TERMO DE ADESAO"
			case A1_TEROUT == "S"
				_cTpContr := "OUTROS TERMOS"
		endcase
		
		cLin := StrZero(VAL(A1_COD),7)
		cLin := cLin + left(_cTpContr + space(30), 30)
		cLin := cLin + Left(A1_DURACAO,10)
		cLin := cLin + DTOS(A1_VALDE)
		cLin := cLin + DTOS(A1_VALATE)
		cLin := cLin + STRZERO(A1_BONIFIC * 100 ,  9)
		cLin := cLin + STRZERO(A1_METALT  * 100 , 14)
		
		cLin := cLin + _xFIM
		
		fwrite(_Handle,cLin,Len(cLin))   // Grava a linha no arquivo
		
	endif
	
	DbSelectArea("TEM")
	DbSkip()
	
Enddo

DbSelectArea("TEM")
DbCloseArea()

fclose(_Handle)

return



//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Exportacao concorrentes                                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
static function expconco ()

//_Handle := fcreate ("\EXPORTA\SUPERV\" + _aCodSup[1] + "COREN.TXT", 0)
//_Handle := fcreate ("\EXPORTA\SUPERV\COREN.TXT", 0)
_Handle := fCreate(_sLocDef+'COREN.TXT',0) 

cQuery := "SELECT AC3.AC3_CODCON, AC3.AC3_NOME "
cQuery := cQuery + "FROM "
cQuery := cQuery + RetSqlName('AC3')+" AC3 "
cQuery := cQuery + "WHERE AC3.AC3_FILIAL = '" + xfilial('AC3') + "' "
cQuery := cQuery + "AND   AC3.D_E_L_E_T_ = '' "
cQuery := cQuery + "ORDER BY 1 "
cQuery := changequery(cquery)
TCQuery cQuery NEW ALIAS "TEM"

dbselectarea("TEM")
dbgotop()
procregua (lastrec ())

do while ! eof()
	
	incproc("Concorrentes..." + tem -> ac3_codcon )
	
	cLin := StrZero(Val(tem ->AC3_CODCON),8)
	cLin := cLin + Left(tem ->AC3_NOME+SPACE(20),20)
	cLin := cLin + _xFIM
	
	fwrite(_Handle,cLin,Len(cLin))   // Grava a linha no arquivo
	
	dbselectarea("TEM")
	dbskip()
	
enddo

dbselectarea("TEM")
dbclosearea()

fclose(_Handle)




//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Exportacao concorrentes x cliente                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
static function expconxc (_cCoord)

//nHdl := fcreate ("\EXPORTA\SUPERV\" + _aCodSup[1] + "CLIEN.TXT", 0)
//nHdl := fcreate ("\EXPORTA\SUPERV\CLIEN.TXT", 0)
nHdl := fCreate(_sLocDef+'CLIEN.TXT',0)

cQuery := "SELECT A1_COD, A1_CODCONC "
cQuery := cQuery + "FROM " + RetSqlName('SA1') + " A1 "
cQuery := cQuery + "WHERE A1.A1_FILIAL   = '" + xFilial('SA1') + "' "
//cQuery := cQuery + "AND A1.A1_VEND BETWEEN '" + mv_par16 +"' AND '" + mv_par17 + "' "
cQuery := cQuery + " AND   A1.A1_VEND IN (SELECT SA3.A3_COD  FROM "+RetSQLName("SA3")+" SA3 WHERE SA3.D_E_L_E_T_ = '' "
cQuery += "  							AND SA3.A3_FILIAL  = '"+xFilial("SA3")+"'"
cQuery += "   							AND SA3.A3_SUPER   = '"+_cCoord+"' "
cQuery += "   							AND SA3.A3_COD NOT IN ('000   ','100   ','101   ','102   ','203   ','999   ','999001' )) "
cQuery := cQuery + "AND A1.A1_POSFREG <> 'N' "
cQuery := cQuery + "AND A1.D_E_L_E_T_ = '' "
cQuery := cQuery + "AND A1.A1_CODCONC <> SPACE(06)"
cQuery := cQuery + "ORDER BY A1_COD"

cQuery := changequery(cquery)
TCQuery cQuery NEW ALIAS "CONCL"

DbSelectArea("CONCL")
procregua (lastrec ())

Do While !Eof()
	Incproc("Salvando Concorrente X cliente... " + a1_cod )
	
	DbSelectArea("CONCL")
	cLin := StrZero(VAL(A1_COD),7)
	cLin := cLin + StrZero(VAL(A1_CODCONC),8)
	cLin := cLin + _xFIM
	
	fwrite(nHdl,cLin,Len(cLin))   // Grava a linha no arquivo
	
	DbSelectArea("CONCL")
	DbSkip()
	
Enddo

DbSelectArea("CONCL")
DbCloseArea()

fclose(nHdl)

return



//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Exportacao metas                                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
static function expmetas (_cCoord)

//nHdl := fcreate ("\EXPORTA\SUPERV\" + _aCodSup[1] + "META.TXT", 0)
//nHdl := fcreate ("\EXPORTA\SUPERV\META.TXT", 0)
nHdl := fCreate(_sLocDef+'META.TXT',0)

cQuery := "SELECT ZW_COORD AS COORD, ZW_VEND AS VEND, ZW_META AS META, ZW_GRUPO AS GRUPO, ZW_ANOMES AS ANOMES "
cQuery := cQuery + "FROM " + RetSqlName('SZW') + " ZW "
cQuery := cQuery + "WHERE ZW.ZW_FILIAL   = '" + xFilial('SZW') + "' "
//cQuery := cQuery + "  AND ZW.ZW_VEND   BETWEEN '" + mv_par16 +"' AND '" + mv_par17 + "' "
cQuery := cQuery + " AND  ZW.ZW_VEND IN (SELECT SA3.A3_COD  FROM "+RetSQLName("SA3")+" SA3 WHERE SA3.D_E_L_E_T_ = '' "
cQuery += "  							AND SA3.A3_FILIAL  = '"+xFilial("SA3")+"'"
cQuery += "   							AND SA3.A3_SUPER   = '"+_cCoord+"' "
cQuery += "   							AND SA3.A3_COD NOT IN ('000   ','100   ','101   ','102   ','203   ','999   ','999001' )) "
cQuery := cQuery + "  AND ZW.ZW_COORD  BETWEEN '" + mv_par18 +"' AND '" + mv_par19 + "' "
cQuery := cQuery + "  AND ZW.ZW_ANOMES BETWEEN '" + mv_par24 +"' AND '" + mv_par25 + "' "
cQuery := cQuery + "  AND ZW.D_E_L_E_T_ = '' "
cQuery := cQuery + "ORDER BY ZW_COORD "

cQuery := changequery(cquery)
TCQuery cQuery NEW ALIAS "MET"

DbSelectArea("MET")
procregua (lastrec ())

Do While ! Eof ()
	
	Incproc("Salvando metas atingidas... " + vend )
	
	If META > 0
		cLin := StrZero(VAL(VEND),4)
		cLin := cLin + ANOMES
		cLin := cLin + GRUPO
		cLin := cLin + STRZERO(META * 1000, 13)
		cLin := cLin + STRZERO(_atingido(VEND, GRUPO, COORD) * 1000, 13)
		cLin := cLin + _xFIM
		
		fwrite(nHdl,cLin,Len(cLin))   // Grava a linha no arquivo
		
	EndIf
	
	DbSelectArea("MET")
	DbSkip()
	
Enddo

DbSelectArea("MET")
DbCloseArea()

fclose(nHdl)

return



//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Metas de venda por produto ESTIMADO X REALIZADO             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
static function expmetapr (_cCoord)

//nHdl := fcreate ("\EXPORTA\SUPERV\" + _aCodSup[1] + "METAP.TXT", 0) 
//nHdl := fcreate ("\EXPORTA\SUPERV\METAP.TXT", 0)
nHdl := fCreate(_sLocDef+'METAP.TXT',0)

cQuery := "SELECT ZM_VEND, ZM_ANOMES, ZM_COD, ZM_ESTCXS, SUM(D2_QUANT) AS QUANT "
cQuery := cQuery + "FROM "
cQuery := cQuery + RetSqlName('SZM')+" ZM,"
cQuery := cQuery + RetSqlName('SD2')+" D2,"
cQuery := cQuery + RetSqlName('SF2')+" F2,"
cQuery := cQuery + RetSqlName('SB1')+" B1 "
cQuery := cQuery + "WHERE ZM.ZM_FILIAL  = '" + xFilial('SZM') + "' "
cQuery := cQuery + "AND   D2.D2_FILIAL  = '" + xFilial('SD2') + "' "
cQuery := cQuery + "AND   F2.F2_FILIAL  = '" + xFilial('SF2') + "' "
cQuery := cQuery + "AND   B1.B1_FILIAL  = '" + xFilial('SB1') + "' "
//cQuery := cQuery + "AND   ZM.ZM_VEND   BETWEEN '" + mv_par16 +"' AND '" + mv_par17 + "' "
cQuery := cQuery + " AND   ZM.ZM_VEND IN (SELECT SA3.A3_COD  FROM "+RetSQLName("SA3")+" SA3 WHERE SA3.D_E_L_E_T_ = '' "
cQuery += "  							AND SA3.A3_FILIAL  = '"+xFilial("SA3")+"'"
cQuery += "   							AND SA3.A3_SUPER   = '"+_cCoord+"' "
cQuery += "   							AND SA3.A3_COD NOT IN ('000   ','100   ','101   ','102   ','203   ','999   ','999001' )) "
//cQuery := cQuery + "AND   F2.F2_VEND1  BETWEEN '" + mv_par16 +"' AND '" + mv_par17 + "' "
cQuery := cQuery + " AND   F2.F2_VEND1 IN (SELECT SA3.A3_COD  FROM "+RetSQLName("SA3")+" SA3 WHERE SA3.D_E_L_E_T_ = '' "
cQuery += "  							AND SA3.A3_FILIAL  = '"+xFilial("SA3")+"'"
cQuery += "   							AND SA3.A3_SUPER   = '"+_cCoord+"' "
cQuery += "   							AND SA3.A3_COD NOT IN ('000   ','100   ','101   ','102   ','203   ','999   ','999001' )) "
cQuery := cQuery + "AND   F2.F2_DOC     = D2.D2_DOC "
cQuery := cQuery + "AND   F2.F2_SERIE   = D2.D2_SERIE "
cQuery := cQuery + "AND   B1.B1_COD     = D2.D2_COD "
cQuery := cQuery + "AND   ZM.ZM_COD     = D2.D2_COD "
cQuery := cQuery + "AND   ZM.ZM_ANOMES BETWEEN '" + mv_par24 +"' AND '" + mv_par25 + "' "
cQuery := cQuery + "AND   LEFT(D2.D2_EMISSAO,6) BETWEEN '" + mv_par24 +"' AND '" + mv_par25 + "' "
cQuery := cQuery + "AND   ZM.D_E_L_E_T_ = '' "
cQuery := cQuery + "AND   D2.D_E_L_E_T_ = '' "
cQuery := cQuery + "AND   F2.D_E_L_E_T_ = '' "
cQuery := cQuery + "AND   B1.D_E_L_E_T_ = '' "
cQuery := cQuery + "GROUP BY ZM_VEND, ZM_ANOMES, ZM_COD, ZM_ESTCXS"

cQuery := changequery(cquery)
TCQuery cQuery NEW ALIAS "METAP"

DbSelectArea("METAP")
procregua (lastrec ())

Do While !Eof()
	Incproc("Meta de Vendas X Realizado..." + zm_vend )
	
	DbSelectArea("METAP")
	cLin := StrZero(VAL(ZM_VEND),4)
	cLin := cLin + ZM_ANOMES
	cLin := cLin + LEFT(ZM_COD, 6)
	cLin := cLin + STRZERO(ZM_ESTCXS, 13)
	cLin := cLin + STRZERO(QUANT , 13)
	cLin := cLin + _xFIM
	
	fwrite(nHdl,cLin,Len(cLin))   // Grava a linha no arquivo
	
	DbSelectArea("METAP")
	DbSkip()
	
Enddo

DbSelectArea("METAP")
DbCloseArea()

fclose(nHdl)

return



//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Dias nao uteis                                              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
static function expdiasn ()


//nHdl := fcreate ("\EXPORTA\SUPERV\" + _aCodSup[1] + "DIAN.TXT", 0)
//nHdl := fcreate ("\EXPORTA\SUPERV\DIAN.TXT", 0)
nHdl := fCreate(_sLocDef+'DIAN.TXT',0)
_cAno := strzero(year(ddatabase),4)

dbSelectArea("SZG")
cQuery := "SELECT ZG_DATA "
cQuery := cQuery + "FROM " + RetSqlName('SZG') + " ZG "
cQuery := cQuery + "WHERE ZG.ZG_FILIAL = '" + xFilial('SZG') + "' "
cQuery := cQuery + "AND   substring (ZG.ZG_DATA, 1, 4) = '" + _cAno + "' "
cQuery := cQuery + "AND   ZG.D_E_L_E_T_ = '' "
cQuery := cQuery + "ORDER BY ZG_DATA "

cQuery := changequery(cquery)
TCQuery cQuery NEW ALIAS "DIAN"

DbSelectArea("DIAN")
procregua (lastrec ())

Do While !Eof()
	Incproc("Salvando dias uteis... ")
	
	DbSelectArea("DIAN")
	cLin := ZG_DATA
	cLin := cLin + _xFIM
	
	fwrite(nHdl,cLin,Len(cLin))   // Grava a linha no arquivo
	
	DbSelectArea("DIAN")
	DbSkip()
	
Enddo

DbSelectArea("DIAN")
DbCloseArea()
fclose(nHdl)

return

/////////////////////////////////////////////////////////////////////////////////////////////////////
//                                 FIM DA EXPORTACAO

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ ML_IMPS  ³ Autor ³ Eleandro Casagrande   ³ Data ³ Jan/2005 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ importacao de dados para palmtop Supervisores              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Utilizacao³ Especifico para Divibom                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao Efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/


User Function ML_XPE()

If !MsgBox("Importa dados do Palm Supervisor ?","Aviso","YESNO")
	Return(.F.)
EndIf

cPerg :=Padr("ISUPER",Len(SX1->X1_GRUPO))
ValidPergS()

IF Pergunte(cPerg,.T.)
	_cVendedor  := mv_par01
	_cDir  := "\IMPORTA\"+Alltrim(_cVendedor)
	
	if mv_par03 == 1
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Cria Arquivo Trabalho - Avaliacao supervisor                 ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		aCampos := {}
		AADD(aCampos, { "AVAL01","C", 04,0 })    // Cod. vendedor - ALTERADO PARA 4 VISTO QUE ESTA DIFERENTE DO LAY-OUT
		AADD(aCampos, { "AVAL02","C", 08,0 })    // Data da avaliacao
		AADD(aCampos, { "AVAL03","C", 07,0 })    // Codigo do cliente
		AADD(aCampos, { "AVAL04","C", 01,0 })    // Tabela de preco
		AADD(aCampos, { "AVAL05","C", 01,0 })    // fifo
		AADD(aCampos, { "AVAL06","C", 01,0 })    // Mix
		AADD(aCampos, { "AVAL07","C", 01,0 })    // Atendimento
		AADD(aCampos, { "AVAL08","C", 02,0 })    // Posicao Conserv
		AADD(aCampos, { "AVAL09","C", 01,0 })    // Haste
		AADD(aCampos, { "AVAL10","C", 01,0 })    // Mobile
		AADD(aCampos, { "AVAL11","C", 01,0 })    // Limpeza interna
		AADD(aCampos, { "AVAL12","C", 01,0 })    // Limpeza externa
		AADD(aCampos, { "AVAL13","C", 01,0 })    // Impulso
		AADD(aCampos, { "AVAL14","C", 01,0 })    // Take home
		AADD(aCampos, { "AVAL15","C", 01,0 })    // Scooping
		AADD(aCampos, { "AVAL16","C", 01,0 })    // Produto estranho
		AADD(aCampos, { "AVAL17","C", 01,0 })    // Visitacao
		AADD(aCampos, { "AVAL18","C", 01,0 })    // Manutencao prev
		AADD(aCampos, { "AVAL19","C", 01,0 })    // Manutencao Corr
		AADD(aCampos, { "AVAL20","C", 01,0 })    // Indenizacao
		AADD(aCampos, { "AVAL21","C", 01,0 })    // Conser Estado
		AADD(aCampos, { "AVAL22","C", 01,0 })    // Kibon
		//AADD(aCampos, { "AVAL23","C", 01,0 })    // Outros
		//AADD(aCampos, { "AVAL24","C", 01,0 })    // Yopa
		AADD(aCampos, { "AVAL25","C", 01,0 })    // Produto vencido
		AADD(aCampos, { "AVAL26","C",120,0 })    // observacoes
		
		cPed := CriaTrab(aCampos,.T.)
		DbUseArea(.T.,,cPed,"AVAL",.T.,.F.)
		IndRegua("AVAL",cPed,"AVAL01",,,"Selecionando Registros...")
		
		_cArquivo   := _cDir+"\AVALIVEN"+"."+mv_par02
		If File(alltrim(_cArquivo))
			DbSelectArea("AVAL")
			Append From &_cArquivo SDF
			Delete all for empty(AVAL->AVAL01)
		EndIf
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Processa a importacao dos dados gerados pelo palm (supervisor) ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		Processa( {||ImportSup()} , "Processando importacao dos dados supervisor..." )
		
	endif
	
	
	if mv_par04 == 1
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Cria Arquivo Trabalho - Clientes Alterados                   ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		aCampos := {}
		AADD(aCampos, { "CLI01","C", 07,0 })   // Codigo do Cliente
		AADD(aCampos, { "CLI02","C", 15,0 })   // Nome do contato
		AADD(aCampos, { "CLI03","C", 15,0 })   // Telefone
		AADD(aCampos, { "CLI04","C", 40,0 })   // Nome fantasia
		AADD(aCampos, { "CLI05","C", 30,0 })   // Endereco de e-mail
		//AADD(aCampos, { "CLI06","C", 01,0 })   // Cliente dividido (K-Kibon,N-Nestle,G-Geral,O-Outros)
		
		cCli := CriaTrab(aCampos,.T.)
		DbUseArea(.T.,,cCli,"CLI",.T.,.F.)
		IndRegua("CLI",cCli,"CLI01",,,"Selecionando Registros...")
		
		_cArquivo   := _cDir+"\CLI"+Alltrim(_cVendedor)+"."+mv_par02
		If File(alltrim(_cArquivo))
			DbSelectArea("CLI")
			Append From &_cArquivo SDF
			Delete all for empty(CLI->CLI01)
		Endif
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Processa a importacao dos dados gerados pelo palm (supervisor) ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		Processa( {||ImportSup()} , "Processando importacao dos dados supervisor..." )
		
	endif
	
ENDIF



//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Importa dados do supervisor                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Static Function ImportSup()

if mv_par03 == 1
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Importando avaliacao   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	dbSelectArea("AVAL")
	DbGoTop()
	Do WHile (!EOF())
		If Empty(AVAL->AVAL03)
			DbSelectArea("AVAL")
			DbSkip()
		EndIf
		
		_cCliente := SUBSTR(AVAL->AVAL03,2,6)
		_cCidClie := ""
		dbselectarea("SA1")
		dbsetorder(1)
		if dbseek(xFilial("SA1")+_cCliente)
			_cLojClie := SA1->A1_LOJA
			_cNomClie := SA1->A1_NOME
			_cCidClie := SA1->A1_MUN
		endif
		
		DbSelectArea("AVAL")
		RecLock("SZF",.T.)
		SZF->ZF_CODVEN  := right(AVAL->AVAL01,3)
		SZF->ZF_DATA    := Ctod(Right(AVAL->AVAL02,02)+"/"+Subst(AVAL->AVAL02,05,02)+"/"+Left(AVAL->AVAL02,04))
		SZF->ZF_CLIENTE := _cCliente
		SZF->ZF_LOJA    := _cLojClie
		SZF->ZF_MUN     := _cCidClie
		SZF->ZF_NOMCLI  := _cNomClie
		SZF->ZF_TABELA  := AVAL->AVAL04
		SZF->ZF_FIFO    := AVAL->AVAL05
		SZF->ZF_MIX     := AVAL->AVAL06
		SZF->ZF_ATEND   := AVAL->AVAL07
		SZF->ZF_POSICAO := AVAL->AVAL08
		SZF->ZF_HASTE   := AVAL->AVAL09
		SZF->ZF_MOBILE  := AVAL->AVAL10
		SZF->ZF_LIMPINT := AVAL->AVAL11
		SZF->ZF_LIMPEXT := AVAL->AVAL12
		SZF->ZF_IMPULSO := AVAL->AVAL13
		SZF->ZF_TAKEH   := AVAL->AVAL14
		SZF->ZF_SCOOPIN := AVAL->AVAL15
		SZF->ZF_PRDESTR := AVAL->AVAL16
		SZF->ZF_VISITA  := AVAL->AVAL17
		SZF->ZF_MANPREV := AVAL->AVAL18
		SZF->ZF_MANCOR  := AVAL->AVAL19
		SZF->ZF_INDENIZ := AVAL->AVAL20
		SZF->ZF_CONSEST := AVAL->AVAL21
		SZF->ZF_KIBON   := AVAL->AVAL22
		//SZF->ZF_OUTROS  := AVAL->AVAL23
		//SZF->ZF_YOPA    := AVAL->AVAL24
		SZF->ZF_VENCIDO := AVAL->AVAL25
		SZF->ZF_OBSERV  := AVAL->AVAL26
		MsUnlock()
		
		DbSelectArea("AVAL")
		DbSkip()
		
	EndDo
	
	DbSelectArea("AVAL")
	DbCloseArea()
	
endif


if mv_par04 == 1
	
	//Regravando clientes alterados Supervisor
	
	dbSelectArea("CLI")
	dbgotop()
	do while ! eof ()
		_cCliente := Subst(CLI->CLI01,02,06)
		dbselectarea("SA1")
		dbsetorder(1)
		if dbseek(xFilial("SA1")+_cCliente)
			DbSelectArea("SA1")
			RecLock("SA1",.F.)
			SA1->A1_CONTATO := CLI->CLI02
			SA1->A1_TEL     := CLI->CLI03
			SA1->A1_NREDUZ  := CLI->CLI04
			SA1->A1_EMAIL   := CLI->CLI05
			MsUnlock()
		endif
		dbselectarea("CLI")
		dbskip()
	enddo
	
endif

return


// -------------------------------------------------------------------------
// Retorna uma array de semanas entre as datas passadas como parametro, no
// formato: {{dInicio, dFim}, {dInicio, dFim}, ...} sendo que a data inicial
// da primeira semana e a data final da ultima semana sao as datas
// informadas
// como parametros na chamada, independente de qual dia da semana sejam
// Parametros: - Data inicial a ser considerada
//             - Data final a ser considerada
// Autor: Robert Koch - 08/11/2003
// Historico de alteracoes:
// -------------------------------------------------------------------------

static function _Semanas (_dDataIni, _dDataFim)
local _dDia := _dDataIni
local _aSemanas := {}
do while _dDia <= _dDataFim
	if dow (_dDia) == 1 .or. len (_aSemanas) == 0
		aadd (_aSemanas, {_dDia, NIL})
	endif
	if dow (_dDia) == 7 .or. _dDia == _dDataFim
		_aSemanas [len (_aSemanas), 2] = _dDia
	endif
	_dDia ++
enddo

return _aSemanas


Static Function _atingido (_param1,_param2,_param3)
// atingido(VEND, GRUPO, COORD)

_ATING:= 0

cQuery := ""
cQuery := "SELECT A1.A1_VEND, D2.D2_GRUPO, SUM(D2.D2_QTSEGUM) AS LITROS "
cQuery := cQuery + " FROM "
cQuery := cQuery + RetSqlName("SD2") + " D2 ,"
cQuery := cQuery + RetSqlName("SB1") + " B1 ,"
cQuery := cQuery + RetSqlName("SA1") + " A1 ,"
cQuery := cQuery + RetSqlName("SF4") + " F4 "
cQuery := cQuery + " WHERE D2.D_E_L_E_T_ = ''"
cQuery := cQuery + " AND B1.D_E_L_E_T_ = ''"
cQuery := cQuery + " AND A1.D_E_L_E_T_ = ''"
cQuery := cQuery + " AND F4.D_E_L_E_T_ = ''"
cQuery := cQuery + " AND D2.D2_FILIAL = '"+XFILIAL("SD2")+"'"
cQuery := cQuery + " AND B1.B1_FILIAL = '"+XFILIAL("SB1")+"'"
cQuery := cQuery + " AND A1.A1_FILIAL = '"+XFILIAL("SA1")+"'"
cQuery := cQuery + " AND F4.F4_FILIAL = '"+XFILIAL("SF4")+"'"
cQuery := cQuery + " AND D2.D2_COD = B1.B1_COD "
cQuery := cQuery + " AND D2.D2_CLIENTE = A1.A1_COD "
cQuery := cQuery + " AND D2.D2_TES     = F4.F4_CODIGO "
cQuery := cQuery + " AND F4.F4_CALCLIT = 'S' "
cQuery := cQuery + " AND D2.D2_QTDEDEV = 0 "     // apenas o que foi realmente vendido
cQuery := cQuery + " AND LEFT(D2.D2_EMISSAO,6) BETWEEN '"+MV_PAR24+"' AND '"+MV_PAR25+"'"
cQuery := cQuery + " AND A1.A1_VEND    = '"+_param1+"' "
cQuery := cQuery + " AND B1.B1_GRUPO   = '"+_param2+"' "
cQuery := cQuery + " AND A1.A1_COORDE  = '"+_param3+"' "
cQuery := cQuery + " GROUP BY A1.A1_VEND, D2.D2_GRUPO"
cQuery := cQuery + " ORDER BY A1.A1_VEND, D2.D2_GRUPO"

cQuery := changequery(cquery)
TCQuery cQuery NEW ALIAS "REA"

_ating := LITROS

DbSelectArea("REA")
DbCloseArea()

return(_ating)   


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³FUNCAO QUE ZIPA OS ARQUIVOS GERADOS     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Static Function _Zipa(_cVendedor)

Local aLista     := {}

aLista := DIRECTORY("C:\EXPORTA\"+Alltrim(_cVendedor)+"\*.*")

If len(aLista) > 0
	MsgRun("Aguarde... Compactando Arquivo(s)",,{||TrataArqs(_cVendedor)})
Else
	Alert("Nao ha arquivos a compactar na pasta do vendedor "+ALLTRIM(_cVendedor)+" !")
EndIf

Return

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³COMPACTA OS ARQUIVOS E APAGA DA PASTA PARA NAO HAVER PROBLEMAS COM A PROXIMA ³
//³GERACAO DE ARQUIVOS (REPLICAR OU IMPORTAR DOBRADO...)                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Static Function TrataArqs(_cVendedor)

//2013 Local path       := "C:\Arquivos de Programas\7-zip\7za.exe"   
Local path       := "C:\Arquivos de Programas\7-zip\7z.exe"   
Local _sDirLoc   := "C:\EXPORTA\"+Alltrim(_cVendedor)+"\"
Local cFileOrg   := "C:\EXPORTA\"+Alltrim(_cVendedor)+"\"+Alltrim(_cVendedor)+"REM.ZIP"
//Local cFileDest  := "X:\ERP\PROTHEUS11\PROTHEUS_DATA\EXPORTA\"+Alltrim(_cVendedor)+"\"+Alltrim(_cVendedor)+"REM.ZIP"
Local cFileDest  := "X:\ERP\PROTHEUS12\PROTHEUS_DATA\EXPORTA\"+Alltrim(_cVendedor)+"\"+Alltrim(_cVendedor)+"REM.ZIP"
Local _sFileUp   := "\EXPORTA\"+Alltrim(_cVendedor)+"\"+Alltrim(_cVendedor)+"REM.ZIP"
Local _sComand   := path+SPACE(01)+"a -tzip"+SPACE(01)+cFileOrg+SPACE(01)+"C:\EXPORTA\"+Alltrim(_cVendedor)+"\*.txt"
Local _sTestCmd  := path+SPACE(01)+"t"      +SPACE(01)+cFileOrg+SPACE(01)+" *.txt"
            
if !File(path) //caso esteja no servidor      
	path := "C:\Program Files (x86)\7-Zip\7z.exe" 
	if File(path)
		_sComand   := path+SPACE(01)+"a -tzip"+SPACE(01)+cFileOrg+SPACE(01)+"C:\EXPORTA\"+Alltrim(_cVendedor)+"\*.txt" 
		_sTestCmd  := path+SPACE(01)+"t"      +SPACE(01)+cFileOrg+SPACE(01)+" *.txt"
	Endif
Endif

//VERIFICA SE O 7ZIP ESTA INSTALADO
If (File(path))
	
	//EXECUTA COMPACTACAO MINIMIZADO
	WaitRun(_sComand,0)
	
	//EXECUTA TESTE DO ARQUIVO COMPACTADO
	WaitRun(_sTestCmd,0)
	
	//COPIA PARA A PASTA DE EXPORTACAO CASO EXISTA O ARQUIVO
	If File(cFileOrg)
		__COPYFILE(UPPER(ALLTRIM(cFileOrg)), UPPER(ALLTRIM(cFileDest)))
		//CPYT2S(UPPER(ALLTRIM(cFileOrg)), UPPER(ALLTRIM(cFileDest)))
	EndIf
	
	//AGUARDA A FINALIZACAO DA COPIA ANTES DE APAGAR
	InKey(20)
	
	//APAGA TODOS ARQUIVOS DA PASTA SE O COMPUTADOR TIVER O 7-ZIP INSTALADO
//20131219 - 	AEVAL(DIRECTORY("C:\EXPORTA\"+Alltrim(_cVendedor)+"\*.TXT"), { |aFile| FERASE(_sDirLoc+aFile[1])})
Else
	MsgInfo("O Arquivo "+cFileOrg+" nao foi gerado. Verifique se o programa 7Zip esta instalado corretamente!")
EndIf



Return



//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria Perguntas no SX1                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
/*Static Function _ValidPerg()

local _aArea  := GetArea()
local _aRegs  := {}
local _aHelps := {}
local _i      := 0
local _j      := 0

_aRegs = {}
//           GRUPO  ORDEM PERGUNT                           PERSPA PERENG VARIAVL   TIPO TAM DEC PRESEL GSC  VALID VAR01       DEF01     DEFSPA1       DEFENG1         CNT01 VAR02 DEF02       DEFSPA2       DEFENG2         CNT02 VAR03 DEF03          DEFSPA3           DEFENG3           CNT03 VAR04 DEF04          DEFSPA4          DEFENG4            CNT04 VAR05 DEF05    DEFSPA5   DEFENG5  CNT05  F3   GRPSXG
AADD(_aRegs,{cPerg, "01", "Codigo do vendedor           ?", "",    "",    "mv_ch1", "C", 06, 0,  0,     "G", "",   "mv_par01", "",           "",           "",           "",	 "",   "",           "",           "",           "",   "",   "",              "",              "",              "",   "",   "",              "",              "",              "",   "",   "",      "",      "",      "",   "SA3", ""})
AADD(_aRegs,{cPerg, "02", "Sequencia Import             ?", "",    "",    "mv_ch2", "C", 03, 0,  0,     "G", "",   "mv_par02", "",           "",           "",           "",   "",   "",           "",           "",           "",   "",   "",              "",              "",              "",   "",   "",              "",              "",              "",   "",   "",      "",      "",      "",   "",    ""})
AADD(_aRegs,{cPerg, "03", "Importa Avaliacao            ?", "",    "",    "mv_ch3", "N", 01, 0,  0,     "C", "",   "mv_par03", "Sim",        "",           "",           "",   "",   "Nao",        "",           "",           "",   "",   "",              "",              "",              "",   "",   "",              "",              "",              "",   "",   "",      "",      "",      "",   "",    ""})
AADD(_aRegs,{cPerg, "04", "Clientes alterados           ?", "",    "",    "mv_ch4", "N", 01, 0,  0,     "C", "",   "mv_par04", "Sim",        "",           "",           "",   "",   "Nao",        "",           "",           "",   "",   "",              "",              "",              "",   "",   "",              "",              "",              "",   "",   "",      "",      "",      "",   "",    ""})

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
	MsUnlock()
Next

// Deleta do SX1 as perguntas que nao constam em _aRegs
DbSeek (cPerg, .T.)
do while ! eof () .and. x1_grupo == cPerg
	if ascan (_aRegs, {|_aVal| _aVal [2] == sx1 -> x1_ordem}) == 0
		reclock ("SX1", .F.)
		dbdelete()
		msunlock()
	endif
	dbskip()
enddo

restarea(_aArea)

Return   

                          */
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria Perguntas no SX1                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Static Function _ValidPerg () 

aRegs := {}

AADD(aRegs,{cPerg ,"01","Clientes           ?","","","mv_ch1","N",01,0,0,"C","","mv_par01","Sim","","","","","Nao","","","","","","","","","","","","","","","","","","","",""})
AADD(aRegs,{cPerg ,"02","Vendedores         ?","","","mv_ch2","N",01,0,0,"C","","mv_par02","Sim","","","","","Nao","","","","","","","","","","","","","","","","","","","",""})
AADD(aRegs,{cPerg ,"03","Conservadoras      ?","","","mv_ch3","N",01,0,0,"C","","mv_par03","Sim","","","","","Nao","","","","","","","","","","","","","","","","","","","",""})
AADD(aRegs,{cPerg ,"04","Titulos            ?","","","mv_ch4","N",01,0,0,"C","","mv_par04","Sim","","","","","Nao","","","","","","","","","","","","","","","","","","","",""})
AADD(aRegs,{cPerg ,"05","Litragem           ?","","","mv_ch5","N",01,0,0,"C","","mv_par05","Sim","","","","","Nao","","","","","","","","","","","","","","","","","","","",""})
AADD(aRegs,{cPerg ,"06","Condicao           ?","","","mv_ch6","N",01,0,0,"C","","mv_par06","Sim","","","","","Nao","","","","","","","","","","","","","","","","","","","",""})
AADD(aRegs,{cPerg ,"07","Contatos           ?","","","mv_ch7","N",01,0,0,"C","","mv_par07","Sim","","","","","Nao","","","","","","","","","","","","","","","","","","","",""})
AADD(aRegs,{cPerg ,"08","Mensagens          ?","","","mv_ch8","N",01,0,0,"C","","mv_par08","Sim","","","","","Nao","","","","","","","","","","","","","","","","","","","",""})
AADD(aRegs,{cPerg ,"09","Grupos             ?","","","mv_ch9","N",01,0,0,"C","","mv_par09","Sim","","","","","Nao","","","","","","","","","","","","","","","","","","","",""})
AADD(aRegs,{cPerg ,"10","Produtos           ?","","","mv_cha","N",01,0,0,"C","","mv_par10","Sim","","","","","Nao","","","","","","","","","","","","","","","","","","","",""})
AADD(aRegs,{cPerg ,"11","Semana             ?","","","mv_chb","N",01,0,0,"C","","mv_par11","Sim","","","","","Nao","","","","","","","","","","","","","","","","","","","",""})
AADD(aRegs,{cPerg ,"12","Contratos          ?","","","mv_chc","N",01,0,0,"C","","mv_par12","Sim","","","","","Nao","","","","","","","","","","","","","","","","","","","",""})
AADD(aRegs,{cPerg ,"13","Concorrentes       ?","","","mv_chd","N",01,0,0,"C","","mv_par13","Sim","","","","","Nao","","","","","","","","","","","","","","","","","","","",""})
AADD(aRegs,{cPerg ,"14","Concorr. X Cliente ?","","","mv_che","N",01,0,0,"C","","mv_par14","Sim","","","","","Nao","","","","","","","","","","","","","","","","","","","",""})
AADD(aRegs,{cPerg ,"15","Metas              ?","","","mv_chf","N",01,0,0,"C","","mv_par15","Sim","","","","","Nao","","","","","","","","","","","","","","","","","","","",""})
AADD(aRegs,{cPerg ,"16","Metas Por Produto  ?","","","mv_chg","N",01,0,0,"C","","mv_par16","Sim","","","","","Nao","","","","","","","","","","","","","","","","","","","",""})
AADD(aRegs,{cPerg ,"17","Dias Nao Uteis     ?","","","mv_chh","N",01,0,0,"C","","mv_par17","Sim","","","","","Nao","","","","","","","","","","","","","","","","","","","",""})
AADD(aRegs,{cPerg ,"18","Do Supervisor      ?","","","mv_chi","C",06,0,0,"G","","mv_par18","","","","","","","","","","","","","","","","","","","","","","","","","SA3",""})
AADD(aRegs,{cPerg ,"19","Ate Supervisor     ?","","","mv_chj","C",06,0,0,"G","","mv_par19","","","","","","","","","","","","","","","","","","","","","","","","","SA3",""})
AADD(aRegs,{cPerg ,"20","Taxa juros mes     ?","","","mv_chl","N",06,2,0,"G","","mv_par20","","","","","","","","","","","","","","","","","","","","","","","","","",""})
AADD(aRegs,{cPerg ,"21","Percentual de multa?","","","mv_chm","N",06,2,0,"G","","mv_par21","","","","","","","","","","","","","","","","","","","","","","","","","",""})
AADD(aRegs,{cPerg ,"22","Ano litragem de    ?","","","mv_chn","C",04,0,0,"G","","mv_par22","","","","","","","","","","","","","","","","","","","","","","","","","",""})
AADD(aRegs,{cPerg ,"23","Ano litragem ate   ?","","","mv_chk","C",04,0,0,"G","","mv_par23","","","","","","","","","","","","","","","","","","","","","","","","","",""})
AADD(aRegs,{cPerg ,"24","Ano/Mes Metas de   ?","","","mv_cho","C",06,0,0,"G","","mv_par24","","","","","","","","","","","","","","","","","","","","","","","","","",""})
AADD(aRegs,{cPerg ,"25","Ano/Mes Metas ate  ?","","","mv_chp","C",06,0,0,"G","","mv_par25","","","","","","","","","","","","","","","","","","","","","","","","","",""})

DbSelectArea("SX1")
DbSetOrder(1)
For i:=1 to Len(aRegs)
	If !DbSeek(cPerg+aRegs[i,2])
		RecLock("SX1",.T.)
		For j:=1 to FCount()
			If j<=Len(aRegs[i])
				FieldPut(j,aRegs[i,j])
			Endif
		Next
		MsUnlock()
	Endif
Next

Return




