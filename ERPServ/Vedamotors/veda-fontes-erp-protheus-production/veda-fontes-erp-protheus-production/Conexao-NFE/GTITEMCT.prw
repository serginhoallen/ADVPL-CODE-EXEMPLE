#Include "Protheus.ch"

/*/{Protheus.doc} GTITEMCT
    (Utilizado para levar campos customizados ao Documento de Entrada para o tipo de documento CTe (Conhecimento de Transporte). Este ponto de entrada é chamado para cada item do CTe.)
    @type  User Function
    @author ConexãoNF-e
    @since 03/05/2022
    @version 1.0.1
    @param cOrigem, Origem 0=Entrada;1=Saída
    @param aCab, Array com informações do cabeçalho
    @param aItens, Array com informações dos itens
    @return aAddIt, Array com os campos para levar ao documento de entrada
    @see (https://atendimento.conexaonfe.com.br/pontos-de-entrada-importador-xml-protheus#GTITEMCT)
    /*/

User Function GTITEMCT()
Local aAreaAnt := GetArea()
Local cOrigem := Paramixb[1]
Local aAddIt := {}
Local cAliasQry := ""
Local cCC := ""
Local GTITEMCTR1 := AllTrim(SuperGetMV("GTITEMCTR1",.F.,"/C/D/"))
Local GTITEMCTR2 := AllTrim(SuperGetMV("GTITEMCTR2",.F.,"/C/D/"))
Local GTITEMCTR3 := AllTrim(SuperGetMV("GTITEMCTR3",.F.,"/C/D/"))
Local GTITEMCTR4 := AllTrim(SuperGetMV("GTITEMCTR4",.F.,"/C/D/"))
Local GTITEMCTID := AllTrim(SuperGetMV("GTITEMCTID",.F.,"/C/D/"))
Local GTITEMCTEX := AllTrim(SuperGetMV("GTITEMCTEX",.F.,"/C/D/"))

    Do Case
		Case cOrigem == "1" // Compra

		Case cOrigem == "2" // Venda

            cAliasQry := GetNextAlias()
            BeginSql alias cAliasQry
                SELECT SA1.A1_CTAREC, SA1.A1_EST
                  FROM %table:SA1% SA1
                 WHERE SA1.A1_FILIAL = %xfilial:SA1%
                   AND SA1.A1_COD = %exp:SD2->D2_CLIENTE%
                   AND SA1.A1_LOJA = %exp:SD2->D2_LOJA%
                   AND SA1.%notDel%
                %noparser%
            EndSql
            If (cAliasQry)->(!Eof())
                
                Do Case 
                    Case AllTrim((cAliasQry)->A1_CTAREC) == "3101300001" 
                        
                        Do Case 
                            Case "|"+AllTrim((cAliasQry)->A1_EST)+"|" $ "|RS|PR|SC|"
                                cCC := GTITEMCTR1//"1211"

                            Case "|"+AllTrim((cAliasQry)->A1_EST)+"|" $ "|GO|DF|MT|MS|AP|PA|TO|ES|RJ|"
                                cCC := GTITEMCTR2//"1212"

                            Case "|"+AllTrim((cAliasQry)->A1_EST)+"|" $ "|AL|BA|CE|MA|PB|PE|PI|RN|SE|"
                                cCC := GTITEMCTR3//"1213"       
                            
                            Case "|"+AllTrim((cAliasQry)->A1_EST)+"|" $ "|SP|MG|RO|AC|RR|AM|"
                                cCC := GTITEMCTR4//"1214"                               
                        
                        EndCase
                    Case AllTrim((cAliasQry)->A1_CTAREC) == "3101300005" 
                        
                        Do Case 
                            Case "|"+AllTrim((cAliasQry)->A1_EST)+"|" $ "|RS|PR|SC|"
                                cCC := GTITEMCTR1//"1211"

                            Case "|"+AllTrim((cAliasQry)->A1_EST)+"|" $ "|GO|DF|MT|MS|AP|PA|TO|ES|RJ|"
                                cCC := GTITEMCTR2//"1212"

                            Case "|"+AllTrim((cAliasQry)->A1_EST)+"|" $ "|AL|BA|CE|MA|PB|PE|PI|RN|SE|"
                                cCC := GTITEMCTR3//"1213"       
                            
                            Case "|"+AllTrim((cAliasQry)->A1_EST)+"|" $ "|SP|MG|RO|AC|RR|AM|"
                                cCC := GTITEMCTR4//"1214"          
                        EndCase
                    Case AllTrim((cAliasQry)->A1_CTAREC) == "3101300004"
                        cCC := GTITEMCTID//"1203"
                    Case AllTrim((cAliasQry)->A1_CTAREC) == "3101300003"
                        cCC := GTITEMCTEX//"1204"

                EndCase 

                aAdd(aAddIt,{"D1_CC", cCC , Nil})
            EndIf
            (cAliasQry)->(dbCloseArea())
			
	EndCase

RestArea(aAreaAnt)
Return aAddIt
