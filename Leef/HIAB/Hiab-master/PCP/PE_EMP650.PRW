/*
Ponto de Entrada : EMP650
Function MontEstru() - Responsável por montar array com estrutura do produto.
 EM QUE PONTO : É chamado antes de iniciar a gravação dos empenhos na abertura de uma ordem de produção. 
 Utilizado para incluir, alterar ou excluir itens que sejam empenhados na abertura da Ordem de Produção.
 Finalidade: Alteração de Itens Empenhados na Abertura da OP.
Eventos 
Programa Fonte 
MATA650.PRX
Sintaxe 
EMP650 - Edição de Itens Empenhados na Abertura da OP ( [ ] ) 
Parâmetros: 
Array aCols

Observações:
Não recebe parâmetros, porém neste momento o array aCols que é apresentado na alteração de empenhos 
quando se abre uma Ordem de Produção está disponível para alterações.
O aCols apresenta neste momento as linhas e colunas preenchidas, de acordo com o empenho padrão a ser efetuado no Sistema.
Basta alterar ou incluir o conteúdo deste array para alterar as informações dos empenhos. 

A estrutura básica do array aCols é apresentada da seguinte forma:
aCols[n,npos] - Onde o n e o  número da linha  e nPos  pode ser:
nPosCod          - Código do Produto a ser empenhado
nPosQuant      - Quantidade do empenho
nPosLocal        - Almoxarifado do empenho
nPosTrt            - Sequência do componente na estrutura (Campo G1_TRT)
nPosLote          - Sub-Lote utilizado no empenho (Somente deve ser preenchido se o produto utilizar rastreabilidade do tipo "S")
nPosLotCTL      - Lote utilizado no empenho (Somente deve ser preenchido se o produto utilizar rastreabilidade)
nPosDValid      - Data de validade do Lote (Somente deve ser preenchido se o produto utilizar rastreabilidade)
nPosPotenc      - Potência de lote (Somente deve ser preenchido se o produto utilizar rastreabilidade)
nPosLocLz        - Localização utilizada no empenho (Somente deve ser preenchido se o produto utilizar controle de localização física) 
nPosnSerie       - Número de Série (Somente deve ser preenchido se o produto utilizar controle de localização física)
nPosUM           - 1a. Unidade de Medida do Produto
nPosQtSegum - Quantidade do Empenho na 2a. Unidade de Medida
nPos2UM         - 2a. Unidade de Medida do Produto
nPosDescr       - Descrição do produto
nPosOper        - Produto Original  
nPosPrdOrg    - Operação vinculada ao produto
nPosIsAlt         - Produto Alternativo

Na acols a ultima coluna define se a linha está deletada (.T.) ou não (.F.)
Como a rotina sofreu alterações, e passou a ter alguma colunas dinâmicas, para pegar a posição da ultima coluna, indicamos utilizar a busca pelo Acols através da função Len  Exemplo:
 LEN(ACOLS[n])
################################# ABAIXO SEGUEM EXEMPLOS  #################################################

#INCLUDE 'PROTHEUS.CH'

User function EMP650()

    Local aArea  := GetArea()
    local nx 
    For nx := 1 to len(Acols) // Percorre todas as linhas da acols
        IF ! Acols[nx][len(acols[nx])] // Verifica se linha nao esta Deletada
            Conout("Linha não deletada: "+ cValTochar(nx))
        EndIF
       Conout("Produto :"+ acols[nx,nPoscod] + " Descrição : " +acols[nx,nPosDescr] )
    Next nx
    RestArea(aArea)

Return


Também fica disponível o array aOpcCam, que deve ser atualizado juntamente com o array aCols, para correto cálculo de opcionais.
Exemplo:
#include "rwmake.ch"

User Function EMP650()
Local nQtdDel := Len(aColsDele)
Local nx      := 0
    If Len(aColsDele) > 0
        For nx:= nQtdDel To 1 Step -1
        aDel(aCols, aColsDele[nx])
        aDel(aOpcCam, aColsDele[nx])
        Next nx
    aSize(aCols, Len(aCols) - Len (aColsDele))
    aSize(aOpcCam, Len(aOpcCam) - Len (aColsDele))
    aSize(aColsDele,0)
    EndIf
Return
*/

/*################### INICIO DO CODIGO #####################
  ###             LEEF  TECNOLOGIA DE NEGOCIOS           ###
  ###              TICKET´S 41524/44927/43660            ###
  ##########################################################
*/

User function EMP650()
    Local aArea  := GetArea()
    local nx
    Local cProduto_MOD :=""
    // Alert("EMP650 ! "+SC2->C2_PRODUTO)
    /// assis em 13/02/20 46988
    SB1->(DbSetOrder(1))
    SB1->(DbSeek(xFilial("SB1")+SC2->C2_PRODUTO))
    RecLock("SC2",.F.)
    //Conout("C2- O Item Cod.: "+cProduto_MOD + " Gravando UGB = "+SB1->B1_UGB)
    SC2->C2_UGB:=SB1->B1_UGB
    SC2->(msUnlock())

    // final assis
// Conout("Lendo aCols =" + str(len(acols)))
//    For nx := 1 to len(Acols) // Percorre todas as linhas da acols
//    cProduto_MOD := acols[nx,nPoscod]  //  Verifica se linha o CC(p1) está no cProduto_MOD
//    	if LF_CCB1("122008",cProduto_MOD)
//    	   Conout("O Item Cod.: "+cProduto_MOD + " Tem CC 122008, esta com Qt = "+str(acols[nx,nPosQuant]))
//    	  //	acols[nx,nPosQuant]:=0
//    	   Conout("Agora O Item Cod.: "+cProduto_MOD + " Tem Qt = "+str(acols[nx,nPosQuant]))
//    	endIF
//    Next nx
    RestArea(aArea)
Return


/*
Static Function LF_CCB1(_Mod4Seek,_cMODPrd)
    Local aB1Area  := SB1->(GetArea())
	Local lRet:=.F.
	SB1->(DbSetOrder(1))
    if SB1->(DbSeek(xFilial("SB1")+_cMODPrd))
        if alltrim(SB1->B1_CC)=alltrim(_Mod4Seek)
			lRet:=.T.
        endif
    endif
    RestArea(aB1Area)
Return(lRet)
*/
/*
User Function A650PROC
Local nRegistros
Local aArea  := GetArea()
local nx 
Local cProduto_MOD :=""
cQuery := "  SELECT DISTINCT C2_NUM,R_E_C_N_O_ FROM " + RetSqlName("SC2") + " SC2  "
cQuery += "  WHERE SC2.C2_FILIAL = '" + xFilial("SC2") + "' "
cQuery += "  AND SC2.C2_EMISSAO ='" + Dtos(date()) +"'"  
cQuery += "  AND SC2.D_E_L_E_T_ = ' ' " 
dbUseArea( .T., 'TOPCONN', TCGENQRY(,,cQuery), "TMPLF", .F., .T.) 
Count to nRegistros
    if nRegistros>0
	TMPLF->(DbGotop())
        While !(TMPLF->(Eof()))
	    xNUM:=TMPLF->C2_NUM
		Conout("C2- Numero da OP : "+xNUM )
		SD4->(DbSetOrder(2))
		SD4->(DbSeek(xFilial("SD4")+xNUM))
            Do While left(SD4->D4_OP,6)=xNUM
			cProduto_MOD := SD4->D4_COD  //  Verifica se linha o CC(p1) está no cProduto_MOD
                if LF_CCB1("122008",cProduto_MOD)
				Conout("D4- O Item Cod.: "+cProduto_MOD + " Tem CC 122008, esta com Qt = "+str(SD4->D4_QUANT))
				RecLock("SD4",.F.)
				SD4->D4_QUANT:=0
				//SD4->D4_QTDEORI:=0
				SD4->(msUnlock())
				Conout("D4- Agora O Item Cod.: "+cProduto_MOD + " Tem Qt = "+str(SD4->D4_QUANT))
                EndIF
			SD4->(DbSkip())
            enddo                                                                      -
        TMPLF->(DbSkip())		
        enddo
    endif
TMPLF->(DbCloseArea())
RestArea(aArea)
Return 
