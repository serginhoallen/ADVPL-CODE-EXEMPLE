#Include "Protheus.ch"

/**********************************************************************************************************
PE GCtPedCpo - Rotina customizada para passar os campos possíveis de alteração no pedido de vendas quando
este for originado pelo módulo Gestão de Contratos
EOB - Logithink - 02/02/2021
**********************************************************************************************************/
User Function GCtPedCpo 
Local aArea := GetArea()
Local aCab := {"C5_MENNOTA","C5_TRANSP", "C5_MENPAD", "C5_NATUREZ", "C5_ESTPRES", "C5_MUNPRES","C5_RECISS","C5_CONDPAG","C5_PARC1","C5_DATA1","C5_CNORCOD","C5_CNORBR","C5_CNEECLI","C5_CNEECOD","C5_CNEEBR","C5_CNORVEN"}
Local aItem := {"C6_TES","C6_ABATINS","C6_QTDLIB","C6_FDESC"}

AADD(aItem,"C6_ITEMPC")
AADD(aItem,"C6_NUMPCOM")  
          
RestArea(aArea)             

Return {aCab,aItem}

