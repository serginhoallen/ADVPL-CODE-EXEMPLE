#Include 'Protheus.ch'
#Include 'RwMake.ch'
#include "TRSINCLUDE.ch"

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ MT415EFT ³ Autor ³Alisson Rodrigues Teles     ³ Data ³ 07/07/13   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Unidade   ³ TRS              ³Contato ³ alisson.teles@totvs.com.br            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³  Rotina responsavel por validar a aprovacao dos orcamentos        ³±±
±±³          ³  			                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Especifico para cliente TRS - Medilar                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Analista  ³  Data  ³ Manutencao Efetuada                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³                                                                  '³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/


User Function MT415EFT()
	Local   aTRB    := GetArea()
	Local   lReturn := .T.
	Local   lStack  := isInCallStack('U_FB114FAT')
	Private aLog    := {}
    
    //conout( ">>> INICIO MT415EFT")
    
	// -- se for orcamento ligado a uma cotacao bionexo
	
	If !lStack .and. ! empty(SCJ->CJ_COTBION) 
		// -- atualiza status do orcamento
        
        recLock('SCJ',.F.)
        SCJ->CJ_STATUS := 'T'
        //conout( "MUDOU PARA T")
        msUnlock()

		dbSelectArea(TRB_COTA)
		dbSetOrder(3) 		// -- Z7_FILIAL+Z7_CODBION

		(TRB_COTA)->(msSeek(xFilial(TRB_COTA) + SCJ->CJ_IDBION))
		
		aLog := U_vldOrcCot(SCJ->CJ_NUM)
		
		// -- validacao adicionada para outros bloqueios
		lVldCli := U_FB001VLC(SCJ->CJ_CLIENTE,SCJ->CJ_LOJA, 'C',.F.)
		
		// -- item ou cabecalho com divergencia		
		If  !lVldCli .or. (!empty(aLog[1,1,1]) .or. !empty(aLog[2,1,2]))
			// -- bloqueio orcamento - Bloqueio Comercial
			
			// -- atualiza status do orcamento
			recLock('SCJ',.F.)
			SCJ->CJ_STATUS := 'G'
            //conout( "MUDOU PARA G")
			msUnlock()
			
			lReturn := .F.
			
			// -- envia e mail para responsavel
			wfError(u_retEmailW((TRB_COTA)->&(PRX_COTA + 'USUARIO')))
		endIf
		

	endIf

    //conout( ">>> FIM MT415EFT")
	
	RestArea(aTRB)
Return lReturn



// -- funcao para envio de worwflow quando houver erro de ws
static function wfError(cEmailCota)
	Local cDescri  := "Gera email de Orcamento com Bloqueio Comercial"
	Local cEmail   := (TRB_PARAM)->&(PRX_PARAM + "EMAIL") + if(!empty(cEmailCota),';' + alltrim(cEmailCota),'') 
	Local cSubject := "Orcamento com Bloqueio COmercial"
	Local oProcess := Nil
	Local oHTML    := Nil
	Local aCabec   := {}
	Local aItens   := {}


	// -- inicia processo que ira gerar email automatico
	oProcess := TWFProcess():New( "FB114FAT", cDescri)
	oProcess:NewTask(cDescri , "\workflow\Fontes\FB114FAT.htm" )
	
	// -- preenche dados de email a ser enviado
	oProcess:cSubject := cSubject
	oHTML := oProcess:oHTML
	
	// -- dados cabecalho
	oHtml:ValByName( "cOrc"	,SCJ->CJ_NUM)
	oHtml:ValByName( "cCota",SCJ->CJ_COTBION)
	oHtml:ValByName( "cData",dtoc(date()))
	oHtml:ValByName( "cHora",time())
	
	// -- separa array de div. Cabec. e div. Itens
	aCabec := aLog[1]
	aItens := aLog[2]
	
	dbselectarea("SX3")
	dbSetOrder(2)

	// -- inicia dados de grade com divergencias de cabecalho
	for _nx := 1 to len (aCabec)
		if !empty(aCabec[_nx,1])
			SX3->(msSeek(aCabec[_nx,1]))
			// -- descricao dos campos com erro
			aAdd( ( oHTML:ValByName( "t1.1" ) ), allTrim(SX3->X3_DESCRIC)) 
		else
			aAdd( ( oHTML:ValByName( "t1.1" ) ), '')
		endif
		
		if !empty(aCabec[_nx,3])
			SX3->(msSeek(aCabec[_nx,3]))
			aAdd( ( oHTML:ValByName( "t1.3" ) ), allTrim(SX3->X3_DESCRIC))
		else
			aAdd( ( oHTML:ValByName( "t1.3" ) ), '')
		endif
		
		// -- faz transformacoes para apresenetacao dos dados
		if valType( aCabec[_nX,3]) == 'C'
			aAdd( ( oHTML:ValByName( "t1.2" ) ), aCabec[_nX,2])
			aAdd( ( oHTML:ValByName( "t1.4" ) ), aCabec[_nX,4])
		elseif valType( aCabec[_nX,3]) == 'N'
			aAdd( ( oHTML:ValByName( "t1.2" ) ), transform(aCabec[_nX,2],x3Picture(aCabec[_nX,1])))
			aAdd( ( oHTML:ValByName( "t1.4" ) ), transform(aCabec[_nX,4],x3Picture(aCabec[_nX,3])))
		elseif valType( aCabec[_nX,3]) == 'D'
			aAdd( ( oHTML:ValByName( "t1.2" ) ), dtoc(aCabec[_nX,2]))
			aAdd( ( oHTML:ValByName( "t1.4" ) ), dtoc(aCabec[_nX,4]))
		endif

	next _nX

	// -- inicia dados de grade com divergencias de cabecalho
	for _nx := 1 to len (aItens)
		// -- descricao dos campos com erro
		aAdd( ( oHTML:ValByName( "c1.1" ) ), aItens[_nx,1])  
		
		if !empty(aItens[_nx,2])
			SX3->(msSeek(aItens[_nx,2]))
			// -- descricao dos campos com erro
			aAdd( ( oHTML:ValByName( "c1.2" ) ), allTrim(SX3->X3_DESCRIC)) 
		else
			aAdd( ( oHTML:ValByName( "c1.2" ) ), '')
		endif

		aAdd( ( oHTML:ValByName( "c1.4" ) ), aItens[_nX,4])

		if !empty(aItens[_nx,5])
			SX3->(msSeek(aItens[_nx,5]))
			aAdd( ( oHTML:ValByName( "c1.5" ) ), allTrim(SX3->X3_DESCRIC))
		else
			aAdd( ( oHTML:ValByName( "c1.5" ) ), '')
		endif
		
		
		// -- faz transformacoes para apresenetacao dos dados
		if valType( aItens[_nX,3]) == 'C'
			aAdd( ( oHTML:ValByName( "c1.3" ) ), aItens[_nX,3])
			aAdd( ( oHTML:ValByName( "c1.6" ) ), aItens[_nX,6])
		elseif valType( aItens[_nX,3]) == 'N'
			aAdd( ( oHTML:ValByName( "c1.3" ) ), transform(aItens[_nX,3],x3Picture(aItens[_nX,2])))
			aAdd( ( oHTML:ValByName( "c1.6" ) ), transform(aItens[_nX,6],x3Picture(aItens[_nX,5])))
		elseif valType( aItens[_nX,3]) == 'D'
			aAdd( ( oHTML:ValByName( "c1.3" ) ), dtoc(aItens[_nX,3]))
			aAdd( ( oHTML:ValByName( "c1.6" ) ), dtoc(aItens[_nX,6]))
		endif 

	next _nX
	

	// -- envia email
	oProcess:cTo := cEmail  //Coloque aqui o destinatario do Email.
	cID := oProcess:Start("\workflow\copia")
	oProcess:Free()
	
return nil
