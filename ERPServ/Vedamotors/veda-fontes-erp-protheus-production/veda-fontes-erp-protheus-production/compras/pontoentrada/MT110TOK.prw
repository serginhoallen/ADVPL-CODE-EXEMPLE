/*/{Protheus.doc} MT110TOK
    (LOCALIZAÇÃO : Function A110TudOk() responsável pela validação da GetDados da Solicitação de Compras .
     EM QUE PONTO : O ponto se encontra no final da função e deve ser utilizado para validações especificas do usuario onde será controlada pelo retorno do ponto de entrada,
     o qual se for .F. o processo será interrompido e se .T. será validado.)
    @type  User Function
    @author Willian Wamser
    @since 16/10/2024
    @version version
    @param Paramixb[1], Array, Paramixb[1] = lRetorno no momento da chamada do ponto de entrada ; Paramixb[2] = Data da solicitação de compras
    @return lValido, Lógico, .T. valida e continua o processo .F. invalida e interrompe o processo.
    @see (https://tdn.totvs.com.br/display/public/PROT/MT110TOK)
/*/

User Function  MT110TOK()

	Local nPosPrd:= aScan(aHeader,{|x| AllTrim(x[2]) == 'C1_PRODUTO'})
	Local nPosCC:= aScan(aHeader,{|x| AllTrim(x[2]) == 'C1_CC'})
	Local lValido:= .T.
    Local cTipoProdu:=AllTrim(SuperGetMV("VDMT110TPR",.F.,"ME,MP,II,MX,PA,PI,PS,MZ,XE"))
    Local aTipoProdu:={}
    Local aDadosProd:={}

    aTipoProdu:=strtokarr(cTipoProdu, ",")
    aDadosProd:=U_ConsuSB1(aCols[n][nPosPrd])

    nPos := aScan(aTipoProdu, {|x| AllTrim(Upper(x)) == Upper(aDadosProd[1][4])})
    If nPos = 0
        
        If(aCols[n][nPosCC]=="" .or. Empty(aCols[n][nPosCC]))
            Aviso("Solicitação de Compra"," Por favor, preencha o campo 'C. Custo' no item na linha "+cValToChar(n)+".",{"Ok"})
            lValido:=.F.
        EndIf
    EndIf
    
Return(lValido)
