
/*/{Protheus.doc} MT145ADD
    (Inclusão de novos itens no array aCabs e aItens.
     LOCALIZAÇÃO : Function M145Homolo() - Responsável pela Homologacao dos A.R.E.s.
     EM QUE PONTO : Ponto de entrada para inclusão de novos itens no array aCabs e aItens.
     Programa Fonte: MATA145.PRX)
    @type  Function
    @author Willian Wamser
    @since 18/08/2023
    @version 1.0.0
    @param PARAMIXB, Array, Array com duas dimensões, onde a primeira é um array com o cabeçalho e a segunda é um array com os itens.
    @return Array, Array, Array com duas dimensões, onde a primeira é um array com o cabeçalho e a segunda é um array com os itens.
    @see (https://tdn.totvs.com/pages/releaseview.action?pageId=6085514)
    /*/

    /* OBSERVAÇÃO: Caso não seja necessário enviar um dos arrays deve ser passado Nil, no retorno do ponto de entrada.
    Exemplo: Return({Nil,aItem}) => Passando somente o array dos itensReturn({aCab,Nil})  => Passando somente o array do cabeçalho 
    Se por acaso o array tiver apenas uma dimensão, não será considerado.
    
    Ponto de entrada criado para resolver o problema do seguinte chamado: https://suporte.vedamotors.com.br/app#/chamados/ver/3492
    */

#Include "Protheus.ch"

User Function MT145ADD()

	Local aCab := PARAMIXB[1]
    Local i:=1
    Local lAchou:=.F.
    		
    While i<=Len(aCab) .and. lAchou=.F.
        If AllTrim(aCab[i][1])=='F1_FORMUL'
            aCab[i][2]:=''
            lAchou:=.T.
        EndIf
        i+=1
    EndDo
	
Return({aCab,Nil})
