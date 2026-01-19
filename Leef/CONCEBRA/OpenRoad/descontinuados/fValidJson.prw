
/*__________________________________________________________________________
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦Funçào    ¦ fValidJson  ¦ Autor ¦João Elso      ¦ Data ¦ 2019/10/04	  ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦Descriçào ¦Funcao para validar os campos do JSON       	              ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦ Uso      ¦Concebra                                                    ¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
*/


user function fValidJson(oJson)
	local cError := ""
	local cEoL := "; "
	local lRet := .T.
	local oItem := nil
	local gwChave := {}
	local xCount := 1
	

	if !AttIsMemberOf( oTitulo, "PRACA"  )
		cError += "Required property 'PRACA' does not exist" + cEoL
		lRet := .F.
	else
		if Empty(oTitulo:PRACA)
			cError += "Obligatory  field 'PRACA' is Empty" + cEoL
			lRet := .F.
		endif
	endif

	if !AttIsMemberOf( oTitulo, "DESCRICAO"  )
		cError += "Required property 'DESCRICAO' does not exist" + cEoL
		lRet := .F.
	else
		if Empty(oTitulo:DESCRICAO)
			cError += "Obligatory  field 'DESCRICAO' is Empty" + cEoL
			lRet := .F.
		endif
	endif

	if !AttIsMemberOf( oTitulo, "DTCONTABIL"  )
		cError += "Required property 'DTCONTABIL' does not exist" + cEoL
		lRet := .F.
	else
		if Empty(oTitulo:DTCONTABIL)
			cError += "Obligatory  field 'DTCONTABIL' is Empty" + cEoL
			lRet := .F.
		endif
	endif

	if !AttIsMemberOf( oTitulo, "DTGERACAO"  )
		cError += "Required property 'DTGERACAO' does not exist" + cEoL
		lRet := .F.
	else
		if Empty(oTitulo:DTGERACAO)
			cError += "Obligatory  field 'DTGERACAO' is Empty" + cEoL
			lRet := .F.
		endif
	endif

	if !AttIsMemberOf( oTitulo, "ITENS"  )
		cError += "Required property 'ITENS' does not exist" + cEoL
		lRet := .F.
	else
		if Empty(oTitulo:ITENS)
			cError += "Obligatory  field 'ITENS' is Empty" + cEoL
			lRet := .F.
		endif
		/*itens do json*/
		for xCount := 1 to len(oTitulo:ITENS)
			oItem := oTitulo:itens[xCount]:item

			if aScan(gwChave, alltrim(oItem:FORMAPAGTO)+alltrim(oItem:CLIENTE)+alltrim(cValtoChar(oItem:APROVACAO))) > 0
				cError += "Duplicate item number " + cValtoChar(xCount) + " 'FORMAPAGTO': "+alltrim(oItem:FORMAPAGTO)+ ",'CLIENTE':"+alltrim(oItem:CLIENTE)+" already exists" + cEoL
				return {.F.,cError}
			endif

			if !AttIsMemberOf( oItem, "FORMAPAGTO"  )
				cError += "Required property 'FORMAPAGTO' from item number "+cValtoChar(xCount)+" does not exist" + cEoL
				lRet := .F.
			else
				if Empty(oItem:FORMAPAGTO)
					cError += "Obligatory  field 'FORMAPAGTO' from item number "+ cValtoChar(xCount) +" is Empty" + cEoL
					lRet := .F.
				endif
			endif

			/*if !AttIsMemberOf( oItem, "CATEGORIA"  )
			cError += "Required property 'CATEGORIA' from item number "+cValtoChar(xCount)+" does not exist" + cEoL
			lRet := .F.
			else
			if Empty(oItem:CATEGORIA)
			cError += "Obligatory  field 'CATEGORIA' from item number "+ cValtoChar(xCount) +" is Empty" + cEoL
			lRet := .F.
			endif
			endif*/

			if !AttIsMemberOf( oItem, "QUANTIDADE"  )
				cError += "Required property 'QUANTIDADE' from item number "+cValtoChar(xCount)+" does not exist" + cEoL
				lRet := .F.
			else
				if Empty(oItem:QUANTIDADE)
					cError += "Obligatory  field 'QUANTIDADE' from item number "+ cValtoChar(xCount) +" is Empty" + cEoL
					lRet := .F.
				endif
			endif

			if !AttIsMemberOf( oItem, "TARIFAUNIT"  )
				cError += "Required property 'TARIFAUNIT' from item number "+cValtoChar(xCount)+" does not exist" + cEoL
				lRet := .F.
			else
				if Empty(oItem:TARIFAUNIT)
					cError += "Obligatory  field 'TARIFAUNIT' from item number "+ cValtoChar(xCount) +" is Empty" + cEoL
					lRet := .F.
				endif
			endif


			/*if !AttIsMemberOf( oItem, "RESOPERA"  )
			cError += "Required property 'RESOPERA' form item number"+cValtoChar(xCount)+" does not exist" + cEoL
			lRet := .F.
			else
			if Empty(oItem:RESOPERA)
			cError += "Obligatory  field 'RESOPERA' form item number "+ cValtoChar(xCount) +" is Empty" + cEoL
			lRet := .F.
			else
			if ValType(oItem:RESOPERA ) == 'N'
			if oItem:RESOPERA > 3 .OR. oItem:RESOPERA < 1
			cError += "The value of  'RESOPERA' property is incorrect. The accepted values are: 1,2 or 3." + cEoL
			lRet := .F.
			endif
			else
			cError += "Invalid 'RESOPERA' property type. Expected numeric." + cEoL
			lRet := .F.
			endif
			endif
			endif*/

			if !AttIsMemberOf( oItem, "TARIFATOT"  )
				cError += "Required property 'TARIFATOT' form item number"+cValtoChar(xCount)+" does not exist" + cEoL
				lRet := .F.
			else
				if Empty(oItem:TARIFATOT)
					cError += "Obligatory  field 'TARIFATOT' form item number "+ cValtoChar(xCount) +" is Empty" + cEoL
					lRet := .F.
				endif
			endif
			
			if !AttIsMemberOf( oItem, "APROVACAO"  )
				cError += "Required property 'APROVACAO' form item number"+cValtoChar(xCount)+" does not exist" + cEoL
				lRet := .F.
			else
				if Empty(oItem:APROVACAO)
					cError += "Obligatory  field 'APROVACAO' form item number "+ cValtoChar(xCount) +" is Empty" + cEoL
					lRet := .F.
				else
					if ValType(oItem:APROVACAO ) == 'N'
						if oItem:APROVACAO > 3 .OR. oItem:APROVACAO < 1
							cError += "The value of  'APROVACAO' property is incorrect. The accepted values are: 1,2 or 3." + cEoL
							lRet := .F.
						endif
					else
						cError += "Invalid 'APROVACAO' property type. Expected numeric." + cEoL
						lRet := .F.
					endif
				endif
			endif*/

			/*if !AttIsMemberOf( oItem, "VALIDACAO"  )
			cError += "Required property 'VALIDACAO' form item number"+cValtoChar(xCount)+" does not exist" + cEoL
			lRet := .F.
			else
			if Empty(oItem:VALIDACAO)
			cError += "Obligatory  field 'VALIDACAO' form item number "+ cValtoChar(xCount) +" is Empty" + cEoL
			lRet := .F.
			else
			if oItem:VALIDACAO > 3 .OR. oItem:VALIDACAO < 1
			cError += "The value of  'VALIDACAO' property is incorrect. The accepted values are: 1,2 or 3." + cEoL
			lRet := .F.
			endif
			endif
			endif
			*/
			if !AttIsMemberOf( oItem, "DTPRVPAGMTO"  )
				cError += "Required property 'DTPRVPAGMTO' form item number"+cValtoChar(xCount)+" does not exist" + cEoL
				lRet := .F.
			else
				if Empty(oItem:DTPRVPAGMTO)
					cError += "Obligatory  field 'DTPRVPAGMTO' form item number "+ cValtoChar(xCount) +" is Empty" + cEoL
					lRet := .F.
				endif
			endif

			if !AttIsMemberOf( oItem, "DTPRVPAGMTO"  )
				cError += "Required property 'DTPRVPAGMTO' form item number"+cValtoChar(xCount)+" does not exist" + cEoL
				lRet := .F.
			else
				if Empty(oItem:DTPRVPAGMTO)
					cError += "Obligatory  field 'DTPRVPAGMTO' form item number "+ cValtoChar(xCount) +" is Empty" + cEoL
					lRet := .F.
				endif
			endif

			if !AttIsMemberOf( oItem, "TIPOCEDULA"  )
				cError += "Required property 'TIPOCEDULA' form item number"+cValtoChar(xCount)+" does not exist" + cEoL
				lRet := .F.
			else
				if Empty(oItem:TIPOCEDULA)
					cError += "Obligatory  field 'TIPOCEDULA' form item number "+ cValtoChar(xCount) +" is Empty" + cEoL
					lRet := .F.
				else
					if oItem:TIPOCEDULA > 3 .OR. oItem:TIPOCEDULA < 1
						cError += "The value of  'TIPOCEDULA' property is incorrect. The accepted values are: 1,2 or 3." + cEoL
						lRet := .F.
					endif
				endif
			endif

			if !AttIsMemberOf( oItem, "CLIENTE"  )
				cError += "Required property 'CLIENTE' form item number"+cValtoChar(xCount)+" does not exist" + cEoL
				lRet := .F.
			else
				if Empty(oItem:CLIENTE)
					cError += "Obligatory  field 'CLIENTE' form item number "+ cValtoChar(xCount) +" is Empty" + cEoL
					lRet := .F.
				endif
			endif
			aAdd(gwChave,alltrim(oItem:FORMAPAGTO)+alltrim(oItem:CLIENTE)+alltrim(cValtoChar(oItem:APROVACAO)))
		next xCount
	endif

return {lRet,cError}