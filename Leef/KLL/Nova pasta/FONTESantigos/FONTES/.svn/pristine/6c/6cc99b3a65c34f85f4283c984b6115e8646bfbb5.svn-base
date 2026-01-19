#include 'protheus.ch'

/*/{Protheus.doc} KLLNS004


@author Rafael Scheibler
@since 16/09/2021
@version 1.0
@type function
/*/
User Function KLLNS04()

Private _aRetun     := {}
Private oBrw
Private aHead		:= {}
Private cCadastro	:= "ZZS"
Private aRotina     := { }

Private cFiltro   := ""
Private aCores  := {;
{ "Empty(ZZS->ZZS_PEDIDO) " , "ENABLE" },;
{ "!Empty(ZZS->ZZS_PEDIDO)" , "DISABLE"} }

Private cAliasX3 := GetNextAlias()

AADD(aRotina, { "Visualizar","AxVisual"     , 0, 2 })
//AADD(aRotina, { "Re-Impressão", "u_KLLE008()" 	, 1, 0, 6 })
AADD(aRotina, { "Legenda"   ,"U_xLegZZS()"    , 1, 0, 8 })

oBrw := FWMBrowse():New()

oBrw:AddLegend( "Empty(ZZS->ZZS_PEDIDO)" , "ENABLE"      ,"Sem PV Associado" )
oBrw:AddLegend( "!Empty(ZZS->ZZS_PEDIDO)" , "DISABLE"    ,"Com PV Associado" )

OpenSXs(Nil,Nil,Nil,Nil,cEmpAnt,cAliasX3,"SX3",Nil,.F.)

dbSelectArea(cAliasX3)
(cAliasX3)->(dbSetOrder(1))

If (cAliasX3)->(dbSeek("ZZS"))

    While (cAliasX3)->(!Eof()).And.((cAliasX3)->X3_ARQUIVO == cCadastro)

        IF X3USO((cAliasX3)->X3_USADO) .AND. X3_BROWSE == "S"
            Aadd(aHead,{ AllTrim((cAliasX3)->X3_TITULO), (cAliasX3)->X3_CAMPO, (cAliasX3)->X3_PICTURE,(cAliasX3)->X3_TAMANHO,(cAliasX3)->X3_DECIMAL,"AllwaysTrue()",(cAliasX3)->X3_USADO,(cAliasX3)->X3_TIPO,(cAliasX3)->X3_ARQUIVO,(cAliasX3)->X3_CONTEXT } )
        ENDIF
        (cAliasX3)->(dbSkip())
    Enddo

EndIf

dbSelectArea("ZZS")
dbgotop()

oBrw:SetAlias("ZZS")
oBrw:SetFields(aHead)
oBrw:SetDescription("# Números de Série - Eixos KLL")
oBrw:Activate()

Return()

//Legenda
User Function xLegZZS()

	BrwLegenda(cCadastro,"Legenda" ,{;
	{"ENABLE"    	,"Sem PV Associado"  },;	
	{"DISABLE"      ,"Com PV Associado" }} )

Return()
