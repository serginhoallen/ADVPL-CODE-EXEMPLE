#Include 'protheus.ch'
#Include 'topconn.ch'
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ PS601FIN ³ Autor ³ Gustavo Cornelli      ³ Data ³28/05/2012³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Unidade   ³ PRIMME           ³Contato ³                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Relatório de movimentações do caixinha. Adiantamentos x    ³±±
±±³          ³ despesas                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Aplicacao ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Clientes PRIMME                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Analista Resp.³  Data  ³ Bops ³ Manutencao Efetuada                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³              ³  /  /  ³      ³                                        ³±±
±±³              ³  /  /  ³      ³                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

User Function PS601FIN()
Local _aAreax := U_SALVAAMB()
Private cPerg := Padr("PS601FIN",len(SX1->X1_GRUPO)," ")


ValidPerg(cPerg)
If Pergunte(cPerg,.T.)
	RptStatus({|lEnd| RunReport(@lEnd)})
Endif

U_SALVAAMB(_aAreax)
Return()            

Static Function RunReport(lEnd)
Local _cQuery 	:= ""
Local _cChave	:= ""
Local _cNome	:= ""
Local _nTotDesp := 0
Local _nSaldo := 0
Private _nMaxLi	:= 3300
Private _nLi 	:= 3700
Private _nMar 	:= 50
Private _nPag 	:= 0
Private _nA 	:= 50
Private nFlags	:= PD_ISTOTVSPRINTER+ PD_DISABLEORIENTATION + PD_DISABLEPAPERSIZE + PD_DISABLEPREVIEW + PD_DISABLEMARGIN
Private oPrint	:= TMSPrinter():New("Relatório de Despesas de Viagem")
Private oSetup	:= FWPrintSetup():New(nFlags, "BOLETO")
Private oFont12 := TFont():New("Courier", 12, 12, , .f., , , , , .f. )
Private oFont12N := TFont():New("Courier", 12, 12, , .t., , , , , .f. )
Private oFont14 := TFont():New("Courier", 14, 14, , .t., , , , , .f. )


if !oPrint:setup()     // Escolher a impressora
	Return()
Endif
//oPrint:SetLandscape()
oPrint:SetPortrait()
oPrint:SetPaperSize(9)    			// Seta para Papel A4
_nVer := oPrint:nVertRes()-_nMar
_nHor := oPrint:nHorzRes()-_nMar

//MSBAR("CODE128", 1.45, 17, _TRB->OP, oPrint, Nil, Nil, Nil, nil, 1 ,Nil,Nil,Nil,.F.)    

_cQuery := " SELECT SEU.*, B.ET_NOME, B.ET_CODVEI,B.ET_DFUNCAO, 
_cQuery += " (SELECT COUNT(1) FROM "+RetSqlName("SEU")+" B WHERE B.D_E_L_E_T_ = '' AND B.EU_FILIAL = '"+xFilial("SEU")+"' AND B.EU_NROADIA = SEU.EU_NUM AND B.EU_TIPO = '00' AND B.EU_EMISSAO BETWEEN '"+DTOS(MV_PAR01)+"' AND '"+DTOS(MV_PAR02)+"' ) NROREGS FROM "
_cQuery += RetSqlName("SEU")+" SEU,"
_cQuery += RetSqlName("SET")+" B " //MUDEI DE ALIAS POIS DAVA PAU NO SQL
_cQuery += " WHERE "
_cQuery += RetSqlCond("SEU")
_cQuery += " AND B.D_E_L_E_T_ = '' "
_cQuery += " AND B.ET_FILIAL = '"+xFilial("SET")+"' "
_cQuery += " AND B.ET_CODIGO = SEU.EU_CAIXA "
_cQuery += " AND SEU.EU_CAIXA BETWEEN '"+MV_PAR04+"' AND '"+MV_PAR05+"' "
_cQuery += " AND SEU.EU_EMISSAO BETWEEN '"+DTOS(MV_PAR01)+"' AND '"+DTOS(MV_PAR02)+"' "
_cQuery += " AND SEU.EU_TIPO  = '01' "
_cQuery += " ORDER BY SEU.EU_CAIXA, SEU.EU_EMISSAO, SEU.EU_TIPO DESC "

_cQuery := ChangeQuery(_cQuery)

memowrite("PS601FIN.TXT",_cQuery)

TcQuery _cQuery new alias _TRB

_TRB->(DbGoTop())

Count to _nReg

SetRegua(_nReg)

_TRB->(DbGoTop())
_cChave := ""
Do While !_TRB->(Eof())
	IncRegua()

	If _TRB->EU_TIPO == '01' .and. _nTotDesp >0
			oPrint:Say(_nLi, _nMar+5,"Observação:   "+MV_PAR06 , oFont12n, 100)	     			
			_nLi += _nA
			oPrint:Say(_nLi, _nMar+1550,"Total Despesas: "+Transform(_nTotDesp,"@E 99,999.99") , oFont12n, 100)	     			
			_nLi += _nA
			oPrint:Say(_nLi, _nMar+5,"Saldo:        "+transform(_TRB->EU_DSALVIN,"@E 99,999.99") , oFont12n, 100)	     			
			_nLi += _nA			     
			oPrint:Say(_nLi, _nMar+5,"Adiantamento: "+transform(_TRB->EU_VALOR - _TRB->EU_DSALVIN,"@E 99,999.99") , oFont12n, 100)	     			
			_nLi += _nA			     
			oPrint:Say(_nLi, _nMar+5,"Total:        "+Transform(_TRB->EU_VALOR,"@E 99,999.99"), oFont12n, 100)	     			
			_nLi += _nA * 7
			if _nLi >= _nMaxLi
				oPrint:EndPage()
				_nPag++
				_Cabec()      
			Endif			  
			oPrint:Line(_nLi, _nMar+300, _nLi, _nMar+1000 )  // Horizontal			
			oPrint:Line(_nLi, _nMar+1050, _nLi, _nMar+2100 )  // Horizontal			
			oPrint:Say(_nLi, _nMar+300,_cNome, oFont12, 100)	     			
			oPrint:Say(_nLi, _nMar+1050,SM0->M0_NOMECOM, oFont12, 100)	     					
			_nLi += _nA * 7
			oPrint:Say(_nLi, _nMar+5,alltrim(SM0->M0_CIDCOB)+", "+alltrim(str(day(MV_PAR03)))+" de "+alltrim(mesextenso(month(MV_PAR03)))+" de "+alltrim(str(Year(MV_PAR03))), oFont12, 100)	     						
			_nTotDesp := 0		          							
			_nSaldo := 0
	Endif

	if (_nLi >= _nMaxLi) .or. (_cChave <> _TRB->EU_CAIXA+_TRB->EU_NROADIA)
		if _TRB->NROREGS > 0
		oPrint:EndPage()
		_nPag++
		_Cabec()          
		oPrint:Say(_nLi, _nMar+5,"Funcionário:     "+_TRB->ET_NOME, oFont12n, 100)	     		
		_nLi += _nA                                           
		DbSelectArea("DA3")
		oPrint:Say(_nLi, _nMar+5,"Veículo (Placa): "+fBuscaCpo("DA3",1,xfilial("DA3")+_TRB->ET_CODVEI,"DA3_PLACA"), oFont12n, 100)	     		
		_nLi += _nA                                                                      
		oPrint:Say(_nLi, _nMar+5,"Motivo:          "+IIF(_TRB->ET_DFUNCAO =='1','Vendedor',iif(_TRB->ET_DFUNCAO == '2','Motorista','')), oFont12n, 100)	     				
		_nLi += _nA                                                                      
		oPrint:Say(_nLi, _nMar+5,"Do dia "+dtoc(MV_PAR01)+" ao dia "+dtoc(MV_PAR02), oFont12n, 100)	     				
		_nLi += _nA * 2          
		if _nLi >= _nMaxLi
			oPrint:EndPage()
			_nPag++
			_Cabec()          
		Endif		                            

			oPrint:Say(_nLi, _nMar+5,"Semana Anterior:    "+Transform(_TRB->EU_DSALVIN,"@E 99,999.99"), oFont12n, 100)	     
			_nLi += _nA                                                                      		
			oPrint:Say(_nLi, _nMar+5,"Adiantamento Caixa: "+Transform(_TRB->EU_VALOR - _TRB->EU_DSALVIN,"@E 99,999.99"), oFont12n, 100)	     
			_nLi += _nA                                                                      		
			oPrint:Say(_nLi, _nMar+5,"Total Anterior:     "+Transform(_TRB->EU_VALOR,"@E 99,999.99"), oFont12n, 100)	     		
			_nLi += _nA                                                                                                       
			_nSaldo := _TRB->EU_VALOR		
		Endif
	Endif

	if _TRB->NROREGS > 0
		_cQuery := " SELECT * FROM "+RetSqlName("SEU")+" SEU WHERE "+RetSqlCond("SEU")
		_cQuery += " AND SEU.EU_NROADIA = '"+_TRB->EU_NUM+"' "
		_cQuery += " AND SEU.EU_CAIXA  = '"+_TRB->EU_CAIXA+"'"
		_cQuery += " AND SEU.EU_TIPO = '00' "
		_cQuery += " ORDER BY SEU.EU_EMISSAO "
		TcQuery _cQuery New alias _ITE
		_ITE->(DbGoTop())
		Do While !_ITE->(EOF())
			oPrint:Say(_nLi, _nMar+100,dToc(Stod(_ITE->EU_EMISSAO))+space(10)+_ITE->EU_HISTOR +space(10)+Transform(_ITE->EU_VALOR,"@E 99,999.99"), oFont12, 100)	     
			_nTotDesp += _ITE->EU_VALOR
			_nLi += _nA				
			_ITE->(DbSkip())
		Enddo             
		_ITE->(DbCloseArea())
	Endif

	_cChave  := _TRB->EU_CAIXA+_TRB->EU_NROADIA
	_cNome	:= _TRB->ET_NOME
	
	_TRB->(DbSkip())
Enddo            
_TRB->(DbCloseArea())

If _nTotDesp > 0 //terminou sem ter um novo adiantamento
	oPrint:Say(_nLi, _nMar+5,"Observação: "+MV_PAR06 , oFont12n, 100)	     			
	_nLi += _nA
	oPrint:Say(_nLi, _nMar+1550,"Total Despesas: "+Transform(_nTotDesp,"@E 99,999.99") , oFont12n, 100)	     			
	_nLi += _nA
	oPrint:Say(_nLi, _nMar+30,"Saldo:      "+Transform(_nSaldo - _nTotDesp,"@E 99,999.99") , oFont12n, 100)	     			
	_nLi += _nA * 7
	if _nLi >= _nMaxLi
		oPrint:EndPage()
		_nPag++
		_Cabec()      
	Endif			                                                         
	
	oPrint:Line(_nLi, _nMar+300, _nLi, _nMar+1000 )  // Horizontal			
	oPrint:Line(_nLi, _nMar+1050, _nLi, _nMar+2100 )  // Horizontal			
	oPrint:Say(_nLi, _nMar+300,_cNome, oFont12, 100)	     			
	oPrint:Say(_nLi, _nMar+1050,SM0->M0_NOMECOM, oFont12, 100)	     			
	_nLi += _nA * 7
	oPrint:Say(_nLi, _nMar+5,alltrim(SM0->M0_CIDCOB)+", "+alltrim(str(day(MV_PAR03)))+" de "+alltrim(mesextenso(month(MV_PAR03)))+" de "+alltrim(str(Year(MV_PAR03))), oFont12, 100)	     						
	_nTotDesp := 0		          			
Endif


oPrint:EndPage()
oPrint:Preview()                 // Visualiza Impressão

Return
                                        


Static Function _Cabec()
Local _cLogo      := FisxLogo("1")
oPrint:StartPage()       // Inicia uma nova página

_nLi := 50
//oPrint:Box(_nLi, _nMar, 200, _nHor)
oPrint:SayBitmap(_nLi+20,_nMar+20,_cLogo,362,123)

oPrint:Say(_nLi+20, _nMar+900,"RELATÓRIO DE DESPESAS DE VIAGEM", oFont14, 100)
_nLi += _nA
oPrint:Say(_nLi+20, _nMar+900,SM0->M0_NOMECOM, oFont14, 100)	                                                      
_nLi += _nA*3

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ VALIDPERG ³ Autor ³ Gustavo Cornelli     ³ Data ³25/01/2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Cria perguntas no SX1. Se a pergunta ja existir, atualiza. ³±±
±±³          ³ Se houver mais perguntas no SX1 do que as definidas aqui,  ³±±
±±³          ³ deleta as excedentes do SX1.                               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function ValidPerg()
local _aArea  := GetArea ()
local _aRegs  := {}
local _aHelps := {}
local _i      := 0
local _j      := 0

_aRegs = {}
//           GRUPO  ORDEM PERGUNT                           PERSPA PERENG VARIAVL   TIPO TAM DEC PRESEL GSC  VALID         VAR01       DEF01              DEFSPA1             DEFENG1             CNT01 VAR02 DEF02             DEFSPA2             DEFENG2            CNT02 VAR03 DEF03   DEFSPA3  DEFENG3  CNT03 VAR04 DEF04  DEFSPA4  DEFENG4  CNT04 VAR05 DEF05   DEFSPA5   DEFENG5  CNT05  F3   PYME   GRPSXG   HELP   PICTURE
AADD(_aRegs,{cPerg, "01", "Data De                       ", "",    "",    "mv_ch1", "D", 08, 0,  0,     "G", "",           "mv_par01", "",                 "",                 "",                 "",   "",   "",                "",                "",                "",   "",   "",     "",      "",      "",   "",   "",    "",      "",      "",   "",   "",      "",      "",      "",   "",   "S",   "",	   "",    ""            })
AADD(_aRegs,{cPerg, "02", "Data Até                      ", "",    "",    "mv_ch2", "D", 08, 0,  0,     "G", "",           "mv_par02", "",                 "",                 "",                 "",   "",   "",                "",                "",                "",   "",   "",     "",      "",      "",   "",   "",    "",      "",      "",   "",   "",      "",      "",      "",   "",   "S",   "",	   "",    ""            })
AADD(_aRegs,{cPerg, "03", "Data Acerto                   ", "",    "",    "mv_ch3", "D", 08, 0,  0,     "G", "",           "mv_par03", "",                 "",                 "",                 "",   "",   "",                "",                "",                "",   "",   "",     "",      "",      "",   "",   "",    "",      "",      "",   "",   "",      "",      "",      "",   "",   "S",   "",	   "",    ""            })
AADD(_aRegs,{cPerg, "04", "Caixa De:                     ", "",    "",    "mv_ch4", "C", 08, 0,  0,     "G", "",           "mv_par04", "",                 "",                 "",                 "",   "",   "",                "",                "",                "",   "",   "",     "",      "",      "",   "",   "",    "",      "",      "",   "",   "",      "",      "",      "",   "SET",   "S",   "",	   "",    ""            })
AADD(_aRegs,{cPerg, "05", "Caixa Até:                    ", "",    "",    "mv_ch5", "C", 08, 0,  0,     "G", "",           "mv_par05", "",                 "",                 "",                 "",   "",   "",                "",                "",                "",   "",   "",     "",      "",      "",   "",   "",    "",      "",      "",   "",   "",      "",      "",      "",   "SET",   "S",   "",	   "",    ""            })
AADD(_aRegs,{cPerg, "06", "Observação:                   ", "",    "",    "mv_ch6", "C", 60, 0,  0,     "G", "",           "mv_par06", "",                 "",                 "",                 "",   "",   "",                "",                "",                "",   "",   "",     "",      "",      "",   "",   "",    "",      "",      "",   "",   "",      "",      "",      "",   "",   "S",   "",	   "",    ""            })

// Definicao de textos de help (versao 7.10 em diante): uma array para cada linha.
_aHelps = {}
//              Ordem   1234567890123456789012345678901234567890    1234567890123456789012345678901234567890    1234567890123456789012345678901234567890
//AADD (_aHelps, {"01", {"                                        ", "                                        ", "                                        "}})

DbSelectArea ("SX1")
DbSetOrder (1)
For _i := 1 to Len (_aRegs)
    If ! DbSeek (cPerg + _aRegs [_i, 2])
       RecLock("SX1", .T.)
    Else
       RecLock("SX1", .F.)
    Endif
    For _j := 1 to FCount ()
       // Campos CNT nao sao gravados para preservar conteudo anterior.
       If _j <= Len (_aRegs [_i]) .and. left (fieldname (_j), 6) != "X1_CNT" .and. fieldname (_j) != "X1_PRESEL"
          FieldPut(_j, _aRegs [_i, _j])
       Endif
    Next
    MsUnlock()
Next

// Deleta do SX1 as perguntas que nao constam em _aRegs
DbSeek (cPerg, .T.)
do while ! eof () .and. x1_grupo == cPerg
   if ascan (_aRegs, {|_aVal| _aVal [2] == sx1 -> x1_ordem}) == 0
      reclock("SX1", .F.)
      dbdelete()
      msunlock()
   endif
   dbskip()
enddo

// Gera helps das perguntas
For _i := 1 to Len (_aHelps)
   PutSX1Help ("P." + AllTrim(cPerg) + _aHelps [_i, 1] + ".", _aHelps [_i, 2], {}, {})
Next

Restarea(_aArea)

Return