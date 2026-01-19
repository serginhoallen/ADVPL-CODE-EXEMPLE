#Include "Rwmake.ch"
#Include "GPER040.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³GPEA040DETºAutor  ³                    º Data ³  15/09/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Altera o conteudo a ser impresso na primeira ou segunda     º±±
±±º          ³linha do relatorio da Folha de Pagamento.                   º±±
±±º          ³                                                            º±±
±±º          ³O relatorio podera ser impresso alterando o conteudo da     º±±
±±º          ³primeira ou da segunda linha, e ate adicionar linhas        º±±
±±º          ³adicionais com dados especificos conforme a programacao do  º±±
±±º          ³RDMAKE.                                                     º±±
±±º          ³                                                            º±±
±±º          ³Se o conteudo das informacoes a serem exibidas estiver      º±±
±±º          ³contido em uma linha apenas, pode-se retornar apenas o      º±±
±±º          ³conteudo desta linha numa variavel do tipo caractere.       º±±
±±º          ³                                                            º±±
±±º          ³Se houver a necessidade de quebrar as informacoes em duas ouº±±
±±º          ³mais linhas, eh necessario retornar em uma variavel do tipo º±±
±±º          ³array o conteudo de cada linha como elemento deste array.   º±±
±±º          ³                                                            º±±
±±º          ³O exemplo abaixo esta utilizando a impressao quebrando as   º±±
±±º          ³informacoes em duas linhas.                                 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function GP040DET()  

Local aString := {} 
ccfuncao := ""
ccdescri := "" 

fLocalFunc(dDataRef,SRA->RA_MAT) 
cDescc     := AllTrim( Subs( If(nOrdem # 4 .and. nOrdem # 6, SRA->RA_CC, cCcto) + Space(20), 1, 20) ) +" - "+ DescCc( If( nOrdem # 4 .and. nOrdem # 6, SRA->RA_CC, cCcto ), cFilAnterior, 40)

//cDescFunc  := LEFT( fDesc( "SRJ", SRA->RA_CODFUNC, "RJ_DESC", , SRA->RA_FILIAL ), 20 ) //Retorna a descricao do C.Custo

/*/ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   ³Insercao de linha adicional - Utiliza variavel tipo Array               ³
   ³                                                                        ³
   ³Neste exemplo, o C.Custo esta c/ 40 caracteres, por isso, sera impresso ³   
   ³o Centro de Custo e Descricao numa unica linha e as demais informacoes  ³
   ³ficarao na linha abaixo. A informacao de cada linha deve ser guardada   ³   
   ³em um array.                                                            ³   
   ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ/*/
If paramixb[1]=="1"           
   aAdd( aString, ( "C.CUSTO: " + cDescc ) ) 
   aAdd( aString, ( "MAT.: "    + SRA->RA_MAT + " " +Subs(SRA->RA_NOMECMP,1,50) + " FUNCAO: " + ccfuncao + " " + ccDescri) )            //Alterei (SRA->RA_NOME,1,30) para (SRA->RA_NOMECMP,1,50)
Endif   

Return( aString )


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao	 ³DescCc 	³ Autor ³                       ³ Data ³ 15/09/08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Retorna a Descricao do Centro de Custo                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ AP                                                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß/*/
STATIC Function DescCc( cCodigo, cFil, nBytes )

Local cAlias := Alias()

If nBytes = Nil
	nBytes := 40
Endif

dbSelectArea( "CTT" ) //-->Prioriza a utilizacao da tabela CTT
If !EOF()
	If ( cFil # Nil .And. cFilial == "  " ) .Or. cFil == Nil
		cFil := cFilial
	Endif
	If dbSeek( cFil + cCodigo )
		cRet := Left( CTT_DESC01 + Space( nBytes ), nBytes )
	Else
		cRet := Left( STR0011 + Space( nBytes ), nBytes )  //"** Nao Cadastrado **"
	Endif
Else
	dbSelectArea( "SI3" ) //-->Utiliza a tabela SI3 caso a tabela CTT esteja vazia
		If ( cFil # Nil .And. cFilial == "  " ) .Or. cFil == Nil
			cFil := cFilial
		Endif
		If dbSeek( cFil + cCodigo )
			cRet := Left( I3_DESC + Space( nBytes ), nBytes )
		Else
			cRet := Left( STR0011 + Space( nBytes ), nBytes )  //"** Nao Cadastrado **"
		Endif
EndIf

dbSelectArea( cAlias )

Return( cRet )      


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao	 ³FLocalFunc³ Autor ³                       ³ Data ³ 15/09/08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Retorna a Descricao do Centro de Custo                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ AP                                                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß/*/

Static Function  fLocalFunc(dDataDe,cMATRICULA)
Local aRecno	:= {}
Local nPos 		:= 0 
Local lCateg	:= .F.

lDataRef 	:= .T.   

nTamFunc	:= 38
nTamCateg   := 25
                           
//-- Verifica se foi passado o codigo da categoria para buscar a sua descricao 
//lCateg		:= (cCatFunc <> NIL) 				
cCatFunc	:= ""
cDescCateg	:= SPACE(nTamCateg)

If SR7->( dbSeek( SRA->(RA_FILIAL + RA_MAT) )  )
	While SR7->(!EOF()) .and. If(lDataRef, (MesAno(SR7->R7_DATA)	<= MesAno(dDataDe) ), ( SR7->R7_DATA	<= dDataDe) ) .AND.;
								SR7->R7_FILIAL 	== SRA->RA_FILIAL .AND. ;
								SR7->R7_MAT   	== SRA->RA_MAT
		AADD(aRecno, {DTOS(SR7->R7_DATA), strzero(SR7->(Recno()),10) , SR7->R7_FUNCAO, SUBSTR(SR7->R7_CPLFUN,1,38), SR7->R7_CATFUNC }) 
		SR7->(dbSkip())
	EndDo 
	If Len(aRecno) > 0 
		aSort( aRecno,,,{ |x,y| x[1] + x[2] < y[1] + y[2]  } ) 
		nPos 		:= Len( aRecno ) 
		ccfuncao 	:=	aRecno[nPos,3]+ space(1)
		ccdescri 	:= 	aRecno[nPos,4]									//-- 20 Bytes
		cCatFunc	:= 	aRecno[nPos,5]
	Endif
Endif

//-- Se nao encontrou a funcao na data solicitada, assume a do Cadastro de Funcionarios
If  Empty( Len(aRecno) )
	ccfuncao 	:=	SRA->RA_CODFUNC + space(1)
	ccdescri	:=  LEFT(fDesc("SRJ",SRA->RA_CODFUNC,"RJ_CPLFUN",,SRA->RA_FILIAL),nTamFunc) 
	cCatFunc	:=  SRA->RA_CATFUNC
Endif
	
//-- Se foi passado o Codigo de Categoria, busca a descricao 
//cDescCateg	:=   If( lCateg , DescCateg(cCatFunc, nTamCateg), cDescCateg )						//-- 25 Bytes	
	
Return 

