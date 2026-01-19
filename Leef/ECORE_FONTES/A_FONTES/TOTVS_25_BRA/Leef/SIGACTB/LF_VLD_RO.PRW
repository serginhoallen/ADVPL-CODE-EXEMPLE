#INCLUDE "PROTHEUS.CH"
#INCLUDE "CTBXVLD.CH"

#ifdef SPANISH
	#define STR0001 "Fecha del asiento mayor que la fecha final de existencia del ente"
	#define STR0002 "Moneda"
	#define STR0003 "Fecha"
	#define STR0004 "bloqueada"
	#define STR0005 "Verifique bloqueo(s) o seleccione moneda(s) y rango de fecha no bloqueados."
	#define STR0006 "Registro de Monedas."
	#define STR0007 "Existen fechas bloqueadas en el periodo para la(s) moneda(s) seleccionadas."
	#define STR0008 "Visualizar?"
	#define STR0009 "Registro de Cambio de Monedas"
	#define STR0010 "Verifique bloqueo(s) o seleccione moneda(s) y rango de fecha no bloqueados."
	#define STR0011 "Monedas con Fechas Bloqueadas - "
	#define STR0012 "Registro de Cambio de Monedas"
	#define STR0013 "El rango de fechas informado no podra procesarse. "
	#define STR0014 "Verifique el rango de fechas o los calendarios en el rango."
	#define STR0015 ", el periodo "
	#define STR0016 " del calendario "
	#define STR0017 " esta Bloqueado/Encerrado."
	#define STR0018 "No se puede modificar el tipo de asiento 4 para otro tipo. "
	#define STR0019 "Es necesario borrar esa linea e incluir una nueva."
	#define STR0020 "No se puede modificar el tipo de asiento para tipo 5 o 6. "
	#define STR0021 "O todas las cuentas del prorrateo estan en ceros"
	#define STR0022 "Debito"
	#define STR0023 "Credito"
	#define STR0024 "Obligatorio rellenado del siguiente Ente Contable: "
	#define STR0025 "El centro de costo no permite asientos con el Ente: "
	#define STR0026 "El item no permite asiento con el ente "
	#define STR0027 "No se puede modificar/excluir documento generado por el computo de ganancias/perdidas.."
	#define STR0028 "Favor rodar la rutina de reembolso de computo de ganancias/perdidas.."
	#define STR0029 "No se puede utilizar una LP definida como punto de asiento"
	#define STR0030 "No se informo el Plan Gerencial del Libro. Verifique."
	#define STR0031 "¡Existe una continuacion de historial vinculada a la linea de asiento anterior!"
	#define STR0032 "No se podra recuperar esta linea, excluya primero el historial de la siguiente linea para continuar."
	#define STR0033 "No sera posible restaurar esta continuacion de historial. La secuencia de asiento anterior (linea anterior) es diferente de la secuencia de esta linea."
	#define STR0034 "Para restaurar esta continuacion de historial es necesario estar restaurando el registro de Debito o Credito borrado."
	#define STR0035 "¡Ya existe un periodo de vigencia con la fecha informada!"
	#define STR0036 "¡La fecha final del periodo no puede ser menor que la inicial!"
	#define STR0037 "¡Atencion!"
	#define STR0038 "Utilice el historial inteligente solamente en la ultima linea o por medio del Registro Manual"
	#define STR0039 "Numero de lineas de prorrateo excede la cantidad maxima de lineas permitida por documento."
	#define STR0040 "Tipo de saldo no valido para esta operação!"
	#define STR0041 "Cuenta no encontrada en el registro de empleado"
	#define STR0042 'Tipo de saldo: "'
	#define STR0043 '" bloqueado para la moneda: "'
	#define STR0044 '" en este periodo. Verifique el estatus del vinculo Moneda vs. Calendario vs. Tp. Saldo.'
	#define STR0045 "Atencion"
	#define STR0046 "Usuario esta configurado para efectuar movimiento independiente del Control Contable."
	#define STR0047 "Cta Debito: "
	#define STR0048 "Cta Credito: "
	#define STR0049 " no esta activa en la rutina de Controles Contables"
	#define STR0050 "no esta configurada para aceptar registros manuales. "
	#define STR0051 "Lote/Sublote no esta vinculado con la cuenta contable. "
	#define STR0052 "Diario no esta vinculado con la cuenta contable. "
	#define STR0053 "La Cuenta Contable no esta vinculada al archivo de Control Contable."
	#define STR0054 "El codigo del libro contable informado es invalido."
	#define STR0055 "El Libro Contable informado no se configuro con una Vision de Gestion. Verifique sus configuraciones."
	#define STR0056 "Operacion bloqueada. El asiento contable esta procesandose por el reprocesamiento de saldo en cola."
	#define STR0057 "Linea"
	#define STR0058 "No es posible seleccionar este centro de costo."
	#define STR0059 "Valor maximo permitido en el asiento: 9.999.999.999.999,99. La linea "
	#define STR0060 " del asiento se debe corregir."
	#define STR0061 "La fecha final de existencia no puede ser inferior a la fecha inicial de existencia"
	#define STR0062 "Cuenta ubicada en el archivo de vínculos (Tratamiento por excepción)"
	#define STR0063 "Utilice solamente el historial inteligente en la ultima linea o por medio del Asto. Manual"
	#define STR0064 "¡Atencion!"
	#define STR0065 "Calendario contable bloqueado. Verifique el proceso."
	#define STR0066 "No existe este historial registrado. Verifique"
	#define STR0067 "No se permite utilizar la visión de gestión y el plan referencial en la misma Config. Libro."
	#define STR0068 "Versión sin informar. Es obligatorio informar el plan referencial y la versión."
	#define STR0069 "Plan referencial no informado. Cumplimentación obligatoria del plan referencial y versión."
	#define STR0070 "Plan referencial/versión no registrado."
	#define STR0071 "No se permite utilizar el plan referencial que tenga más de una cuenta referencial vinculada a una misma cuenta contable."
	#define STR0072 "¡Este ente esta bloqueado!"
	#define STR0073 "Línea: "
	#define STR0074 "Este ente contable está bloqueado."
	#define STR0075 "Fecha del asiento es menor que la fecha de existencia del ente contable."
	#define STR0076 "La cantidad de este ítem no debe ser negativa."
	#define STR0077 "Esta línea no debe contener valor, porque es el complemento del historial."
	#define STR0078 "Criterio de conversión no válido."
	#define STR0079 "No existe ningún asiento estándar registrado"
	#define STR0080 "No se permite el vínculo entre la cuenta contable y el centro de costo en cuestión."
	#define STR0081 "No se permite el vínculo entre la cuenta contable y el ítem contable en cuestión."
	#define STR0082 "No se permite el vínculo entre la cuenta contable y la clase de valor en cuestión."
	#define STR0083 "No se permite el vínculo entre el centro de costo y el ítem contable en cuestión."
	#define STR0084 "No se permite el vínculo entre el centro de costo y la clase de valor en cuestión."
	#define STR0085 "No se permite el vínculo entre el ítem contable y la clase de valor en cuestión."
	#define STR0086 "Cuenta encontrada en el archivo de vínculos (Tratamiento por excepción)"
	#define STR0087 "Campo criterio está vacío."
	#define STR0088 "Digite uno de los tipos de asiento contable válido (1,2,3,4,5 o 6)."
	#define STR0089 "No fue posible importar todos los registros. Certifíquese de que todas las sucursales, con registros por importarse, estén con los entes contables configuradas (tengan registros en la CT0)."
#else
	#ifdef ENGLISH
		#define STR0001 "Entry date after final date of entity existence."
		#define STR0002 "Currency"
		#define STR0003 "Date"
		#define STR0004 "blocked"
		#define STR0005 "Check blockage(s) or select currency(ies) and date interval not blocked."
		#define STR0006 "Currency Register"
		#define STR0007 "There are dates blocked in the period for currency(ies) selected."
		#define STR0008 "View?"
		#define STR0009 "Register of Currency Exchange"
		#define STR0010 "Check blockage(s) or select currency(ies) and date interval not blocked."
		#define STR0011 "Currencies with Dates Blocked - "
		#define STR0012 "Register of Currency Exchange"
		#define STR0013 "Date interval indicated cannot be processed. "
		#define STR0014 "Check date interval or calendars in the interval."
		#define STR0015 ", period "
		#define STR0016 " of calendar "
		#define STR0017 " is Blocked/Closed."
		#define STR0018 "Entry 4 cannot be changed to another type. "
		#define STR0019 "This row must be deleted and a new one must be added."
		#define STR0020 "Type of entry cannot be changed to type 5 or 6. "
		#define STR0021 "Or all apportionment accounts will be zeroed."
		#define STR0022 "Debit"
		#define STR0023 "Credit"
		#define STR0024 "Filling out the following Accounting Entity is mandatory: "
		#define STR0025 "Cost center does not allow entries with the Entity: "
		#define STR0026 "The item does not enable entry with the entity. "
		#define STR0027 "Document generated by calculation of profits/losses cannot be changed/deleted."
		#define STR0028 "Please, run the routine of reversal of profit/loss calculation."
		#define STR0029 "An LP defined as point of entry cannot be used."
		#define STR0030 "Book Management Plan was not indicated. Check it out"
		#define STR0031 "There is a history continuation related to the previous entry row!"
		#define STR0032 "This row cannot be recovered. You must first delete history of the row below so you can continue."
		#define STR0033 "You cannot recover this history continuation. The previous entry sequence (row above) is different from the sequence of this row."
		#define STR0034 "To recover this history continuation you must restore the Debit or Credit record deleted."
		#define STR0035 "There is a period using the date entered!"
		#define STR0036 "Final date cannot be smaller than initial date. "
		#define STR0037 "Attention!"
		#define STR0038 "Only use intelligent history in the last row or through Manual Entry"
		#define STR0039 "Number of apportionment rows exceeds the maximum number of rows allowed per document."
		#define STR0040 "Balance type not valid for this operation!"
		#define STR0041 "Account not found in Binding Register."
		#define STR0042 'Balance Type: "'
		#define STR0043 '" blocked for Currency: "'
		#define STR0044 '" in this period. Check binding Currency x Calendar x Balance Type status.'
		#define STR0045 "Attention"
		#define STR0046 "User set to perform transaction irrespective of Accounting Control."
		#define STR0047 "Debit Acc.: "
		#define STR0048 "Credit Acc.: "
		#define STR0049 " is not activated in Accounting Controls routine"
		#define STR0050 "is not set to accept manual entries. "
		#define STR0051 "Batch/Sub-Batch is not linked to ledger account. "
		#define STR0052 "Journal is not linked to ledger account. "
		#define STR0053 "Ledger account is not linked to Accounting Control register."
		#define STR0054 "Accounting record code is invalid."
		#define STR0055 "Accounting Record is not set as Managerial View. Check configurations."
		#define STR0056 "Operation Blocked. The accounting transaction is being processed by the balance reprocessing in queue."
		#define STR0057 "Row"
		#define STR0058 "It was not possible to select this cost center."
		#define STR0059 "Maximum allowed value on transaction: 9,999,999,999,999.99. Row "
		#define STR0060 " from transaction must be corrected."
		#define STR0061 "Existence end date cannot be earlier than the existence start date"
		#define STR0062 "Account located on the bindings record (Treatment by Exception)"
		#define STR0063 "Only use intelligent history in the last row or through Entry Manual"
		#define STR0064 "Attention!!"
		#define STR0065 "Accounting Calendar Blocked. Check the process."
		#define STR0066 "History not registered. Check it"
		#define STR0067 "Unable to use managerial view and referential plan on the same book config."
		#define STR0068 "Version not completed. You must complete the referential plan and version."
		#define STR0069 "Referential plan not completed. You must complete the referential plan and version."
		#define STR0070 "Referential plan /version not registered."
		#define STR0071 "Unable to use referential plan that has more than one referential account associated to a ledger account."
		#define STR0072 "This entity is blocked."
		#define STR0073 "Line: "
		#define STR0074 "This ledger entity is blocked."
		#define STR0075 "Entry date is earlier than the existence date of the ledger entity."
		#define STR0076 "Quantity of this item cannot be negative."
		#define STR0077 "This line cannot have value, because it deals history complement."
		#define STR0078 "Invalid conversion criteria."
		#define STR0079 "There is no default entry registered."
		#define STR0080 "Binding between the Ledger Account and the Cost Center related is not allowed."
		#define STR0081 "Binding between the Ledger Account and the Ledger Item related is not allowed."
		#define STR0082 "Binding between Ledger Account and the Value Class related is not allowed."
		#define STR0083 "Binding between the Cost Center and the Ledger Item related is not allowed."
		#define STR0084 "Binding between the Cost Center and the Value Class related is not allowed."
		#define STR0085 "Binding between the Ledger Item and the Value Class related is not allowed."
		#define STR0086 "Account located on the binding register (Treatment per Exception)"
		#define STR0087 "Criteria field is empty."
		#define STR0088 "Enter one of the valid ledger entries types (1,2,3,4,5 or 6)."
		#define STR0089 "You cannot import all records. Check all branches, with records to be imported, have accounting entities configured (with records in CT0)."
	#else
		#define STR0001 If( cPaisLoc $ "ANG|PTG", "Data do lançamento maior do que a data final de existência da entidade", "Data do lancamento maior do que a data final de existencia da entidade" )
		#define STR0002 "Moeda"
		#define STR0003 "Data"
		#define STR0004 "bloqueada"
		#define STR0005 If( cPaisLoc $ "ANG|PTG", "Verifique bloqueio(s), ou seleccione moeda(s) e intervalo de data não bloqueados.", "Verifique bloqueio(s), ou selecione moeda(s) e intervalo de data não bloqueados." )
		#define STR0006 If( cPaisLoc $ "ANG|PTG", "Registo de Moedas.", "Cadastro de Moedas." )
		#define STR0007 If( cPaisLoc $ "ANG|PTG", "Existem datas bloqueadas no período para a(s) moeda(s) seleccionadas.", "Existem datas bloqueadas no período para a(s) moeda(s) selecionadas." )
		#define STR0008 "Visualizar ?"
		#define STR0009 If( cPaisLoc $ "ANG|PTG", "Registo de Câmbio de Moedas", "Cadastro de Cambio de Moedas" )
		#define STR0010 If( cPaisLoc $ "ANG|PTG", "Verifique bloqueio(s), ou seleccione moeda(s) e intervalo de datas não bloqueados.", "Verifique bloqueio(s), ou selecione moeda(s) e intervalo de datas não bloqueados." )
		#define STR0011 "Moedas com Datas Bloqueadas - "
		#define STR0012 If( cPaisLoc $ "ANG|PTG", "Registo de Câmbio de Moedas", "Cadastro de Cambio de Moedas" )
		#define STR0013 "O intervalo de datas informadas não poderá ser processado. "
		#define STR0014 "Verifique o intervalo de datas ou os calendários no intervalo."
		#define STR0015 If( cPaisLoc $ "ANG|PTG", ", o período ", ", o periodo " )
		#define STR0016 If( cPaisLoc $ "ANG|PTG", " do calendário ", " do calendario " )
		#define STR0017 " está Bloqueado/Encerrado."
		#define STR0018 "Nao é possível alterar o tipo de lançamento 4 para outro tipo. "
		#define STR0019 If( cPaisLoc $ "ANG|PTG", "É necessário apagar essa linha e incluir uma nova.", "É necessário deletar essa linha e incluir uma nova." )
		#define STR0020 "Nao é possível alterar o tipo de lançamento para tipo 5 ou 6. "
		#define STR0021 If( cPaisLoc $ "ANG|PTG", "Ou todas as contas do rateio estão zeradas.", "Ou todas as contas do rateio estao zeradas" )
		#define STR0022 If( cPaisLoc $ "ANG|PTG", "Débito", "Debito" )
		#define STR0023 If( cPaisLoc $ "ANG|PTG", "Crédito", "Credito" )
		#define STR0024 If( cPaisLoc $ "ANG|PTG", "Obrigatório preenchimento da seguinte Entidade Contábil: ", "Obrigatorio preenchimento da seguinte Entidade Contabil: " )
		#define STR0025 If( cPaisLoc $ "ANG|PTG", "O centro de custo não permite lançamentos com a Entidade: ", "O centro de custo nao permite lancamentos com a Entidade: " )
		#define STR0026 If( cPaisLoc $ "ANG|PTG", "O elemento não permite lançamento com a entidade ", "O item nao permite lancamento com a entidade " )
		#define STR0027 If( cPaisLoc $ "ANG|PTG", "Não é possível a alteração/eliminação de documento gerado pelo apuro de lucros/perdas..", "Nao é possivel a alteracao/exclusao de documento gerado pela apuracao de lucros/perdas.." )
		#define STR0028 If( cPaisLoc $ "ANG|PTG", "Favor rodar o procedimento de estorno de apuro de lucros/perdas..", "Favor rodar a rotina de estorno de apuracao de lucros/perdas.." )
		#define STR0029 If( cPaisLoc $ "ANG|PTG", "Não é possível utilizar uma LP definida como ponto de lançamento", "Não é possivel utilizar uma LP definida como ponto de lançamento" )
		#define STR0030 "Plano Gerencial do Livro não foi informado. Verifique."
		#define STR0031 If( cPaisLoc $ "ANG|PTG", "Existe uma continuação de histórico vinculada a linha de lançamento anterior!", "Existe uma continuação de historico vinculada a linha de lançamento anterior!" )
		#define STR0032 If( cPaisLoc $ "ANG|PTG", "Não será possivel recuperar essa linha, elimine antes o histórico da linha abaixo para continuar.", "Não será possivel recuperar essa linha, exclua primeiro o historico da linha abaixo para continuar." )
		#define STR0033 If( cPaisLoc $ "ANG|PTG", "Não será possível restaurar essa continuação de histórico. A sequência de lançamento anterior (linha acima) é diferente da sequência dessa linha.", "Não será possivel restaurar essa continuação de historico. A sequencia de lançamento anterior (linha acima) é diferente da sequencia dessa linha." )
		#define STR0034 If( cPaisLoc $ "ANG|PTG", "Para restaurar esta continuação de histórico é necessário restaurar o registo de Débito ou Crédito deletado.", "Para restaurar esta continuacao de historico e necessario estar restaurando o registro de Debito ou Credito deletado." )
		#define STR0035 If( cPaisLoc $ "ANG|PTG", "Já existe um período de vigência com a data informada!", "Já existe um período de vigencia com a data informada!" )
		#define STR0036 If( cPaisLoc $ "ANG|PTG", "A data final do período não pode ser menor que a inicial!", "A data final do periodo nao pode ser menor que a inicial!" )
		#define STR0037 "Atenção!"
		#define STR0038 If( cPaisLoc $ "ANG|PTG", "Utilize o histórico inteligente somente na última linha ou através do Lanç. Manual", "Utilize o historico inteligente somente na ultima linha ou atraves do Lanc. Manual" )
		#define STR0039 If( cPaisLoc $ "ANG|PTG", "Número de linhas do rateio excede a quantidade máxima de linhas permitida por documento.", "Numero de linhas do rateio excede a quantidade maxima de linhas permitida por documento." )
		#define STR0040 If( cPaisLoc $ "ANG|PTG", "Tipo de saldo inválido pra essa operação.", "Tipo de saldo inválido pra essa operação!" )
		#define STR0041 If( cPaisLoc $ "ANG|PTG", "Conta não localizada no registo de amarrações.", "Conta não localizado no cadastro de amarrações." )
		#define STR0042 If( cPaisLoc $ "ANG|PTG", 'Tipo de saldo: "', 'Tipo de Saldo: "' )
		#define STR0043 If( cPaisLoc $ "ANG|PTG", '" bloqueado para a moeda: "', '" bloqueado para a Moeda: "' )
		#define STR0044 If( cPaisLoc $ "ANG|PTG", '" neste período. Verifique o estado do vínculo Moeda X Calendário X Tp. Saldo.', '" neste periodo. Verifique o status da amarração Moeda X Calendário X Tp. Saldo.' )
		#define STR0045 "Atenção"
		#define STR0046 "Usuário está configurado para efetuar movimentação independente do Controle Contábil."
		#define STR0047 "Cta Debito: "
		#define STR0048 "Cta Crédito: "
		#define STR0049 " não está ativa na rotina de Controles Contábeis"
		#define STR0050 "não está configurada para aceitar lançamentos manuais. "
		#define STR0051 "Lote/Sublote não está vinculado com a conta contábil. "
		#define STR0052 "Diário não está vinculado com a conta contábil. "
		#define STR0053 "Conta contábil não está vinculada no cadastro de Controle Contábil."
		#define STR0054 "O código do livro contábil informado é inválido."
		#define STR0055 "O Livro Contábil informado não está configurado com uma Visão Gerencial. Verifique suas configurações."
		#define STR0056 "Operação Bloqueada. O lançamento contábil está sendo processado pelo reprocessamento de saldo em fila."
		#define STR0057 "Linha"
		#define STR0058 "Não é possivel selecionar este centro de custo."
		#define STR0059 "Valor máximo permitido no lançamento: 9.999.999.999.999,99. A linha "
		#define STR0060 " do lançamento deve ser corrigida."
		#define STR0061 "A data de fim de existência não pode ser menor que a data de inicio de existência"
		#define STR0062 "Conta localizada no cadastro de amarrações (Tratamento por Exceção)"
		#define STR0063 "Utilize o historico inteligente somente na ultima linha ou atraves do Lanc. Manual"
		#define STR0064 "Atencao!!"
		#define STR0065 "Calendário Contábil Bloqueado. Verfique o processo."
		#define STR0066 "Não existe este historico cadastrado. Verifique"
		#define STR0067 "Não é permitido utilizar visão gerencial e plano referencial na mesma config. livro."
		#define STR0068 "Versão não preenchida.Obrigatório preenchimento do plano referencial e versão."
		#define STR0069 "Plano referencial não preenchido. Obrigatório preenchimento do plano referencial e versão."
		#define STR0070 "Plano referencial /versão não cadastrado."
		#define STR0071 "Não é permitido utilizar plano referencial que possua mais de uma conta referencial associada a uma mesma conta contábil."
		#define STR0072 "Esta entidade está bloqueada."
		#define STR0073 "Linha: "
		#define STR0074 "Essa entidade contábil está bloqueada."
		#define STR0075 "Data do lançamento é menor que a data de existência da entidade contábil."
		#define STR0076 "Quantidade deste item não pode ser negativa."
		#define STR0077 "Esta linha não poderá conter valor, pois trata-se de complemento de histórico."
		#define STR0078 "Critério de conversão inválido."
		#define STR0079 "Não existe nenhum lançamento padrão cadastrado."
		#define STR0080 "A amarração entre a Conta Contábil e o Centro de Custo em questão não é permitida."
		#define STR0081 "A amarração entre a Conta Contábil e o Item Contábil em questão não é permitida."
		#define STR0082 "A amarração entre a Conta Contábil e a Classe de Valor em questão não é permitida."
		#define STR0083 "A amarração entre o Centro de Custo e o Item Contábil em questão não é permitida."
		#define STR0084 "A amarração entre o Centro de Custo e a Classe de Valor em questão não é permitida."
		#define STR0085 "A amarração entre o Item Contábil e a Classe de Valor em questão não é permitida."
		#define STR0086 "Conta localizada no cadastro de amarrações (Tratamento por Exceção)"
		#define STR0087 "Campo critério está vazio."
		#define STR0088 "Digite um dos tipos de lançamento contábil válido (1,2,3,4,5 ou 6)."
		#define STR0089 "Não foi possível importar todos os registros. Certifique-se de que todas as filiais, com registros a serem importados, estejam com as entidades contábeis configuradas (tenham registros na CT0)."
	#endif
#endif



#DEFINE BLQ_FILIAL		1
#DEFINE BLQ_ALIAS		2
#DEFINE BLQ_CODENTD		3
#DEFINE BLQ_DTBLIN		4
#DEFINE BLQ_DTBLFI		5
#DEFINE BLQ_DTEXIS		6
#DEFINE BLQ_DTEXSF		7
#DEFINE BLQ_ARRAYDT		8
#DEFINE BLQ_PLANO		9

STATIC __lConOutR
STATIC __aDtComp   		:= {}
STATIC __aDtInUse  		:= {}
STATIC __CtbAmarra 		:= {}
STATIC __CtbPosic 		:= {}
STATIC __aCtbUso		:= {}
STATIC __aCtbMInUse 	:= {}
STATIC __aCtbDtInUse	:= {}
STATIC __aCtbValidDt	:= {}
STATIC __aCtbVlDtCal    := {}

//entidades bloqueadas Conta/Centro de Custo/Item contabil/Classe de valor
STATIC _aEntdBloq		:=	{}

STATIC aCtbIni 	 		:= {}
STATIC lBlind			:= IsBlind()
STATIC lFWCodFil 		:= .T.

STATIC lOracle
STATIC lPostgres
STATIC lDB2
STATIC lInformix
STATIC cSrvType
STATIC cTipoDB
STATIC cOp_Concat  		:= Ctb_Oper_Concat()
STATIC cVerSP169		:= "001"
STATIC nQtdEntid 				//Quantidade de entidades
STATIC __cFilCTO		:= ""
Static __lCtbxAmarra
Static __aRecEAd       := {}
Static __aTpSld        := {}
Static __lNewSem       := Iif(GetRPORelease() >= "12.1.031" ,.T.,.F.) ////o semaforo só será habilitado apartir da 12.1.31
STATIC __oCQDCTG		:= NIL
STATIC __LoadCQD		:= NIL


/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³CtbObrig   ³ Autor ³ Pilar S. Albaladejo   ³ Data ³ 04.07.01³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Verifica se as amarracoes sao permitidas                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³CtbObrig(Cta,cc,Item,Clvlr,Posiciona?)					  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³.T./.F.                                   				  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Conta                                              ³±±
±±³          ³ ExpC2 = Centro de Custo                                    ³±±
±±³          ³ ExpC3 = Item                                               ³±±
±±³          ³ ExpC4 = Classe de Valor                                    ³±±
±±³          ³ ExpL1 = Indica se deve posicionar ou nao                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±ANALISTA          * ALTERAÇÕES                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±Wagner Montenegro * ADICIONADO TRATAMENTO PARA ATIVIDADES COMPLEMENTARES³±±
±±       28/04/2010 * RECEBE OS PARAM. aAtivCT1,aAtivCTD,aAtivCTH,aAtivCTT³±±
±±                  *                                                     ³±±
±±                  *                                                     ³±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/


//  uso : aRetObrig := U_LfCtbObr(	cCtq_CtPar,;
//  								cCtq_CCPar,;
//  								cCtq_ItPar,;
//  								cCtq_ClPar,;
//  								.T.,;
//									cTipo,;
//  								IIf( _lCpoEnt05, cCtq_E05Par, NIL ),;
//  								IIf( _lCpoEnt06, cCtq_E06Par, NIL ),;
//  								IIf( _lCpoEnt07, cCtq_E07Par, NIL ),;
//  								IIf( _lCpoEnt08, cCtq_E08Par, NIL ),;
//  								IIf( _lCpoEnt09, cCtq_E09Par, NIL ),;
//									nLinCsv)
//  
//  lRetObrig := aRetObrig[1]
//  cRetMsgErr:= aRetObrig[2]
//  
User Function LfCtbObr(cConta,cCusto,cItem,cClvl,lPosiciona,cTipo,cEnt5, cEnt6, cEnt7, cEnt8, cEnt9,nLinCsv)

	Local aSaveAREA := GetArea()
	Local cEntidade	:= ""
	Local cAlias    := ""
	Local aGenerico := {}

//Controle de Loop
	Local ni
	Local nj
	Local nf

	Local cSayCusto	:= CtbSayApro("CTT")
	Local cSayItem	:= CtbSayApro("CTD")
	Local cSayClVL	:= CtbSayApro("CTH")
	Local cSayEnt5  := ""
	Local lRet		:= .T.
	Local aRetInv   := {}
	Local i
	Local aQt       :={}
	Local nX        := 0
	Local cNum_Lin	:= alltrim(cValtoChar(nLinCsv))

	Default cEnt5	:= ""
	Default cEnt6	:= ""
	Default cEnt7	:= ""
	Default cEnt8	:= ""
	Default cEnt9	:= ""

	If lPosiciona
		CtbPosic(cConta,cCusto,cItem,cClvl)
	EndIF

	If cTipo != Nil
		If cTipo == "1"
			cDC :=STR0022
		Else
			cDc :=STR0023
		EndIf
	Else
		cDc := " "
	EndIf
// Testar Validacao de CT1_CCOBRG / CT1_ITOBRG / CT1_CLOBRG
	If lRet
		cEntidade := ''
		If CT1->CT1_CCOBRG == "1" .And. Empty(cCusto)
			cEntidade += cSayCusto + cDC + CRLF
			lRet := .F.
		EndIf
		If CT1->CT1_ITOBRG == "1" .And. Empty(cItem)
			cEntidade += cSayItem + cDC + CRLF
			lRet := .F.
		EndIf
		If CT1->CT1_CLOBRG == "1" .And. Empty(cClVL)
			cEntidade += cSayCLVL + cDc + CRLF
			lRet := .F.
		EndIf
		If lRet
			aRetVLEC := LFVldNEnt(cEnt5, cEnt6, cEnt7, cEnt8, cEnt9, cEntidade,cDc )
			lRet 		:= aRetVLEC[1]
			cEntidade 	:= aRetVLEC[2]
		endif
		if  !(lRet)
			cEntidade	:= "Linha ("+cNum_Lin+") Obrigatório->(CT1) "+ cEntidade
		endif
	EndIf
// Testar Validacao de CTT_ITOBRG / CTT_CLOBRG
	If lRet .And. !Empty(cCusto)
		cEntidade := STR0024
		If CTT->CTT_ITOBRG == "1" .And. Empty(cItem)
			cEntidade	+= cSayItem + cDC + CRLF
			lRet := .F.
		EndIf
		If CTT->CTT_CLOBRG == "1" .And. Empty(cClVl)
			cEntidade	+= 	cSayClVl + cDC + CRLF
			lRet := .F.
		EndIf
		if !(lRet)
			cEntidade	:= "Linha ("+cNum_Lin+") Obrigatório->(CTT) "+ cEntidade
		endif
	EndIf

// Testar Validacao de CTD_CLOBRG
	If lRet .And. !Empty(cItem)
		cEntidade := STR0024
		If CTD->CTD_CLOBRG == "1" .And. Empty(cClVl)
			cEntidade	+= 	cSayClVl + cDC + CRLF
			lRet := .F.
		EndIf
		if !(lRet)
			cEntidade	:= "Linha ("+cNum_Lin+") Obrigatório->(CTD) "+ cEntidade
		endif
	EndIf
// Testar Validacao de CT1_ACCUSTO / CT1_ACITEM / CT1_ACCLVL
// Se nao aceita entidade e entidade preenchida -> Help!!
	If lRet
		cEntidade := STR0024
		If CT1->CT1_ACCUST == "2" .And. !Empty(cCusto)
			cEntidade += cSayCusto + cDC
			lRet := .F.
		EndIf
		If lRet
			If CT1->CT1_ACITEM == "2" .And. !Empty(cItem)
				cEntidade += cSayItem + cDC
				lRet := .F.
			EndIf
		EndIf
		If lRet
			If CT1->CT1_ACCLVL == "2" .And. !Empty(cClVL)
				cEntidade += cSayCLVL + cDC
				lRet := .F.
			EndIf
		EndIf
		if !(lRet)
			cEntidade	:= "Linha ("+cNum_Lin+") Obrigatório->(CTD) "+ cEntidade
		endif
		If lRet
			nOrder 	:= CT0->(IndexOrd())
			nRecno 	:= CT0->(Recno())
			If Len(__aRecEAd) == 0
				CT0->(DbSetOrder(1))
				CT0->(DbGoTop())
				CT0->(MsSeek(xFilial("CT0")+"05"))

				While CT0->CT0_FILIAL == xFilial("CT0") .And. Val(CT0->CT0_ID) >= 5 .And. CT0->( !Eof() )

					aAdd(__aRecEAd, CT0->( Recno() ) )

					CT0->(DbSkip())

				End

			EndIf

			If Len(__aRecEAd) >  0

				For nX := 1 TO Len(__aRecEAd)

					CT0->( dbGoto( __aRecEAd[nX] ) )

					cId      := CT0->CT0_ID
					cId2     := SubStr(CT0->CT0_ID, 2, 1)

					cSayEnt5 := CtbSayApro(CT0->CT0_ALIAS,cId)

					If !Empty(cId2) .And. &("CT1->CT1_ACET"+cId) == "2" .And. !Empty(Eval(MontaBlock(  "{||cEnt"+cId2+"}" )))
						cEntidade := cSayEnt5 + cDC + CRLF
						lRet := .F.

						Exit
					EndIf

				Next
				if !(lRet)
					cEntidade	:= "Linha ("+cNum_Lin+") Aceita ->(CT1) "+ cEntidade
				endif
			EndIf
			CT0->(DbSetOrder(nOrder))
			CT0->(DbGoto(nRecno))
		EndIF
	EndIf
// Testar Validacao de CTT_ACITEM / CTT_ACCLVL
	If lRet .And. !Empty(cCusto)
		cEntidade	:= STR0025
		If CTT->CTT_ACITEM == "2" .And. !Empty(cItem)
			cEntidade += cSayItem + cDC + CRLF
			lRet := .F.
		EndIf
		If lRet
			If CTT->CTT_ACCLVL == "2" .And. !Empty(cClVl)
				cEntidade += cSayClVl + cDC + CRLF
				lRet := .F.
			EndIf
		EndIf
		if !(lRet)
			cEntidade	:= "Linha ("+cNum_Lin+") Aceita ->(CTT) "+ cEntidade + CRLF 
		endif
	EndIf
// Testar Validacao de CTD_ACCLVL
	If lRet .And. !Empty(cItem)
		cEntidade	:= STR0026  //"O item nao permite lancamento com a entidade "
		If CTD->CTD_ACCLVL == "2" .And. !Empty(cClVl)
			cEntidade += cSayClVl + cDC
			lRet := .F.
		EndIf
		if !(lRet)
			cEntidade	:= "Linha ("+cNum_Lin+") Vld CLVL->(CTD) "+ cEntidade + CRLF 
		endif
	EndIf
//****************************************************
//  Ativar quando for criado o controle de amarração *
//****************************************************
// 	If lRet .AND. cPaisLoc $"PER#COL"
// 		// Valida se entidade for obrigatoria conforme o plano de contas
// 		If CT1->CT1_05OBRG == "1"
// 			If lRet .and. cEntCTB05<>nil .and. Empty(cEntCTB05)
// 				lRet := .F.
// 			EndIf
// 
// 		EndIf
// 	EndIf
	RestAREA(aSaveArea)
Return({lRet,cEntidade})


Static Function LFVldNEnt( cEnt5, cEnt6, cEnt7, cEnt8, cEnt9, cEntidade,cDc )
	Local lRet := .T.
	Default cDc := ""
	default cEntidade := ''
	If CT1->( FieldPos( "CT1_05OBRG" ) ) > 0
		If CT1->CT1_05OBRG == "1" .And. Empty(cEnt5)
			cEntidade += Iif(!Empty(cEntidade),CRLF,"") + "05 " + cDC + " -  ENTIDOBRIG "
			lRet := .F.
		EndIf
	EndIf

	If CT1->( FieldPos( "CT1_06OBRG" ) ) > 0
		If CT1->CT1_06OBRG == "1" .And. Empty(cEnt6)
			cEntidade += Iif(!Empty(cEntidade),CRLF,"") + "06 " + cDC + " -  ENTIDOBRIG "
			lRet := .F.
		EndIf
	EndIf

	If CT1->( FieldPos( "CT1_07OBRG" ) ) > 0
		If CT1->CT1_07OBRG == "1" .And. Empty(cEnt7)
			cEntidade += Iif(!Empty(cEntidade),CRLF,"") + "07 " + cDC + " -  ENTIDOBRIG "
			lRet := .F.
		EndIf
	EndIf

	If CT1->( FieldPos( "CT1_08OBRG" ) ) > 0
		If CT1->CT1_08OBRG == "1" .And. Empty(cEnt8)
			cEntidade += Iif(!Empty(cEntidade),CRLF,"") + "08 " + cDC + " -  ENTIDOBRIG "
			lRet := .F.
		EndIf
	EndIf

	If CT1->( FieldPos( "CT1_09OBRG" ) ) > 0
		If CT1->CT1_09OBRG == "1" .And. Empty(cEnt9)
			cEntidade += Iif(!Empty(cEntidade),CRLF,"") + "09 " + cDC + " -  ENTIDOBRIG "
			lRet := .F.
		EndIf
	EndIf
Return({lRet,cEntidade})








cCtq_Rateio := CriaVar("CTQ_RATEIO") 
cCtq_Desc 	:= CriaVar("CTQ_DESC") 
cCtq_Tipo 	:= CriaVar("CTQ_TIPO") 
cCtq_CtPar 	:= CriaVar("CTQ_CTPAR") 
cCtq_CCPar 	:= CriaVar("CTQ_CCPAR") 
cCtq_ItPar 	:= CriaVar("CTQ_ITPAR") 
cCtq_ClPar 	:= CriaVar("CTQ_CLPAR")
cCtq_E05Par := If(_lCpoEnt05,CriaVar("CTQ_E05PAR"),"")
cCtq_E06Par := If(_lCpoEnt06,CriaVar("CTQ_E06PAR"),"")
cCtq_E07Par := If(_lCpoEnt07,CriaVar("CTQ_E07PAR"),"")
cCtq_E08Par := If(_lCpoEnt08,CriaVar("CTQ_E08PAR"),"")
cCtq_E09Par := If(_lCpoEnt09,CriaVar("CTQ_E09PAR"),"") 
cCtq_CtOri 	:= CriaVar("CTQ_CTORI") 
cCtq_CCOri 	:= CriaVar("CTQ_CCORI") 
cCtq_ItOri 	:= CriaVar("CTQ_ITORI") 
cCtq_ClOri 	:= CriaVar("CTQ_CLORI") 
cCtq_E05Ori := If(_lCpoEnt05,CriaVar("CTQ_E05ORI"),"")
cCtq_E06Ori := If(_lCpoEnt06,CriaVar("CTQ_E06ORI"),"")
cCtq_E07Ori := If(_lCpoEnt07,CriaVar("CTQ_E07ORI"),"")
cCtq_E08Ori := If(_lCpoEnt08,CriaVar("CTQ_E08ORI"),"")
cCtq_E09Ori := If(_lCpoEnt09,CriaVar("CTQ_E09ORI"),"")
nCtq_PerBas	:= CriaVar("CTQ_PERBAS") 
cCtq_MSBLQL := '0'

AADD(aCpoCab, {"CTQ_RATEIO",cCtq_Rateio})
AADD(aCpoCab, {"CTQ_DESC",cCtq_Desc}) 
AADD(aCpoCab, {"CTQ_TIPO",cCtq_Tipo}) 
AADD(aCpoCab, {"CTQ_CTPAR",cCtq_CtPar}) 
AADD(aCpoCab, {"CTQ_CCPAR",cCtq_CcPar}) 
AADD(aCpoCab, {"CTQ_ITPAR",cCtq_ItPar}) 
AADD(aCpoCab, {"CTQ_CLPAR",cCtq_ClPar})
AADD(aCpoCab, {"CTQ_CTORI",cCtq_CtOri}) 
AADD(aCpoCab, {"CTQ_CCORI",cCtq_CCOri}) 
AADD(aCpoCab, {"CTQ_ITORI",cCtq_ItOri}) 
AADD(aCpoCab, {"CTQ_CLORI",cCtq_ClOri}) 
AADD(aCpoCab, {"CTQ_PERBAS",nCtq_Perbas})
AADD(aCpoCab, {"CTQ_MSBLQL",cCtq_MSBLQL})


If _lCpoEnt05 .Or. _lCpoEnt06 .Or. _lCpoEnt07 .Or. _lCpoEnt08 .Or. _lCpoEnt09
	AADD(aCpoCab,{"CTQ_E05PAR",cCtq_E05Par})
	AADD(aCpoCab,{"CTQ_E06PAR",cCtq_E06Par})
	AADD(aCpoCab,{"CTQ_E07PAR",cCtq_E07Par})
	AADD(aCpoCab,{"CTQ_E08PAR",cCtq_E08Par})
	AADD(aCpoCab,{"CTQ_E09PAR",cCtq_E09Par})
	AADD(aCpoCab,{"CTQ_E05ORI",cCtq_E05Ori})
	AADD(aCpoCab,{"CTQ_E06ORI",cCtq_E06Ori})
	AADD(aCpoCab,{"CTQ_E07ORI",cCtq_E07Ori})
	AADD(aCpoCab,{"CTQ_E08ORI",cCtq_E08Ori})
	AADD(aCpoCab,{"CTQ_E09ORI",cCtq_E09Ori})
EndIf

AADD(aCpoItens, "CTQ_FILIAL")
AADD(aCpoItens, "CTQ_CTORI") 
AADD(aCpoItens, "CTQ_CCORI") 
AADD(aCpoItens, "CTQ_ITORI") 
AADD(aCpoItens, "CTQ_CLORI") 
AADD(aCpoItens, "CTQ_CTPAR") 
AADD(aCpoItens, "CTQ_CCPAR") 
AADD(aCpoItens, "CTQ_ITPAR") 
AADD(aCpoItens, "CTQ_CLPAR")
If _lCpoEnt05 .Or. _lCpoEnt06 .Or. _lCpoEnt07 .Or. _lCpoEnt08 .Or. _lCpoEnt09 
	AADD(aCpoItens,"CTQ_E05PAR")
	AADD(aCpoItens,"CTQ_E06PAR")
	AADD(aCpoItens,"CTQ_E07PAR")
	AADD(aCpoItens,"CTQ_E08PAR")
	AADD(aCpoItens,"CTQ_E09PAR")
EndIf
AADD(aCpoItens, "CTQ_SEQUEN") 
AADD(aCpoItens, "CTQ_CTCPAR") 
AADD(aCpoItens, "CTQ_CCCPAR") 
AADD(aCpoItens, "CTQ_ITCPAR") 
AADD(aCpoItens, "CTQ_CLCPAR")
If _lCpoEnt05 .Or. _lCpoEnt06 .Or. _lCpoEnt07 .Or. _lCpoEnt08 .Or. _lCpoEnt09
	AADD(aCpoItens,"CTQ_E05CP")
	AADD(aCpoItens,"CTQ_E06CP")
	AADD(aCpoItens,"CTQ_E07CP")
	AADD(aCpoItens,"CTQ_E08CP")
	AADD(aCpoItens,"CTQ_E09CP")
EndIf
 
AADD(aCpoItens, "CTQ_UM") 
AADD(aCpoItens, "CTQ_VALOR") 
AADD(aCpoItens, "CTQ_PERCEN") 
AADD(aCpoItens, "CTQ_FORMUL") 
AADD(aCpoItens, "CTQ_INTERC")
      	
CTBArqRat(@aHeadCSV,@aColsCSV,@nRegrava)
If Len(aHeadCSV) == 0 
	Return
EndIf
lRegrava		:= IIf(nRegrava == 1,.T.,.F.)
nPosRateio	:= Ascan(aHeadCSV,"CTQ_RATEIO")


Static Function Ctb270AtfPrc()

Local aArea			:= GetArea()
Local cFilCTQ 		:= xFilial("CTQ")
Local cCTQ_Rateio	:= ""
Local cAliasCTQ		:= "CTQ"
Local lUsaForm		:= .F.
Local bBlock
Local xResult

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Limpa o filtro do CTQ para o processamento                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DbSelectArea(cAliasCTQ)
DbSetOrder(1)
DbClearFilter()
DbGoTop()

DbSeek(cFilCTQ+MV_PAR01,.T.)
While (cAliasCTQ)->(!EOF()) .AND. 	(cAliasCTQ)->CTQ_FILIAL == cFilCTQ .AND.;
									(cAliasCTQ)->CTQ_RATEIO <= MV_PAR02

	IF ExistBlock( "CT270RFA" )
		ExecBlock( "CT270RFA" ,.F.,.F.,{cAliasCTQ})
	Endif

	lUsaForm 	:= .F.
	cCTQ_Rateio	:= (cAliasCTQ)->CTQ_RATEIO
	BEGIN TRANSACTION
	Do While (cAliasCTQ)->(!EOF()) .AND. 	(cAliasCTQ)->CTQ_FILIAL == cFilCTQ .AND.;
											(cAliasCTQ)->CTQ_RATEIO == cCTQ_Rateio

		IF !Empty((cAliasCTQ)->CTQ_FORMUL)

			bBlock := ErrorBlock( { |e| ChecErro(e) } )
			BEGIN SEQUENCE
				xResult := &((cAliasCTQ)->CTQ_FORMUL)
			RECOVER
				xResult := ""
			END SEQUENCE
			ErrorBlock(bBlock)

			IF ValType(xResult) == "N"
				RecLock(cAliasCTQ,.F.)
				(cAliasCTQ)->CTQ_VALOR := xResult
				MsUnlock()
				lUsaForm := .T.
			ENDIF

		ENDIF

		(cAliasCTQ)->( dbSkip() )

	EndDo

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Executa a atualizacao dos percentuais devido alteracao no fator ³
	//³ somente se o grupo de rateios utilizar formula.                 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	IF lUsaForm
		Ct270CTQPer(cFilCTQ, cAliasCTQ, cCTQ_Rateio)
	ENDIF

	END TRANSACTION

	IF ExistBlock( "CT270RFB" )
		ExecBlock( "CT270RFB" ,.F.,.F.,{cAliasCTQ})
	Endif

END

RestArea(aArea)
RETURN

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³Ct270CTQPer º Autor ³ Arnaldo Raymundo Jr.    º Data ³ 28/01/08 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Atualiza o cadastro de Grupos, refazendo os percentuais        º±±
±±º          ³ com base nos fatores informados para cada linha.               º±±
±±º          ³ Chamada externamente para recomposicao devido a uma atualizacaoº±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ CTBA270                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
ztatic Function lf270CTQPer(cFilCTQ, cAliasCTQ, cCTQ_Rateio)

Local aArea 	:= GetArea()
Local nTotPerc	:= 0
Local nDifPerc	:= 0
Local nTotFat	:= 0
Local aDados	:= {}
Local aTamPerc	:= TAMSX3("CTQ_PERCEN")
Local lRet		:= .T.
Local nX		:= 0
Local cCTQSEQ	:= Replicate("0",TAMSX3("CTQ_SEQUEN")[1])

Private lCTQ_MSBLQL	:= .T.
Private lCTQ_STATUS  := .T.

// PREPARA DADOS PARA ATUALIZACAO DO PERCENTUAL PELO FATOR
DbSelectArea(cAliasCTQ)
DbSetOrder(1)
DbSeek(cFilCTQ+cCTQ_Rateio)
While (cAliasCTQ)->(!Eof()) .AND. (cAliasCTQ)->(CTQ_FILIAL+CTQ_RATEIO) == cFilCTQ+cCTQ_Rateio

	cCTQSEQ := SOMA1(cCTQSEQ)
	AADD(aDados,{cCTQSEQ, (cAliasCTQ)->CTQ_VALOR, 0, (cAliasCTQ)->(Recno()) }) // 3- Novo percentual
	nTotFat += (cAliasCTQ)->CTQ_VALOR
	(cAliasCTQ)->(DbSkip())

End

// COMPOE PERCENTUAIS COM BASE NA RELACAO DO FATOR DA LINHA COM O TOTAL DO FATOR DO GRUPO
For nX := 1 to Len(aDados)
	aDados[nX][3] := Round(NoRound((aDados[nX][2]/nTotFat)*100,aTamPerc[2]+1),aTamPerc[2])
	nTotPerc += aDados[nX][3]
Next nX

// AJUSTA O PERCENTUAL PARA 100% CASO HAJA DIFERENCA
// REALIZA O AJUSTE SEMPRE NA ULTIMA LINHA CUJO O PERCENTUAL SUPORTE A DIFERENCA
IF nTotPerc <> 100
	nDifPerc := 100 - nTotPerc
	FOR nX := Len(aDados) TO 1 STEP -1
		IF aDados[nX][3] > ABS(nDifPerc)
			aDados[nX][3] += nDifPerc
			nTotPerc += nDifPerc
			EXIT
		ENDIF
	NEXT nX
ENDIF

For nX := 1 to Len(aDados)
	(cAliasCTQ)->(dbGoto(aDados[nX][4]))
	RECLOCK(cAliasCTQ,.F.)
	(cAliasCTQ)->CTQ_PERCEN	:= aDados[nX][3]
	If lCTQ_MSBLQL
	(cAliasCTQ)->CTQ_MSBLQL	:= IIF(nTotPerc <> 100,"1","2")
	EndIf
	If lCTQ_STATUS
	(cAliasCTQ)->CTQ_STATUS	:= IIF(nTotPerc <> 100,"2","1")
	EndIf
	MSUNLOCK()
Next nX

RestArea(aArea)
Return lRet
