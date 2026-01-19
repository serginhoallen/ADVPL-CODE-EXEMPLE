##INCLUDE "PROTHEUS.CH"

Aplica��o
DO() Chama um procedimento ou uma fun��o
PCOUNT() Recupera o numero de argumentos passados para a fun��o
PROCFILE() Esta fun��o sempre retorna uma string vazia.
PROCLINE() Obtem o numero da linha da fun��o atual na pilha
PROCNAME() Obtem o nome da fun��o atual na pilha
Array / Matriz
AADD() Adicionar dinamicamente um elemento a uma vetor
ACLONE() Duplica uma vetor
ACOPY() Copia os elementos de uma matriz para outra
ADEL() Apaga um elemento de uma vetor
AEVAL() Avalia o elemento subscrito de um vetor
AFILL() Preenche um array com um valor especificado
AINS() Insere um valor NIL em uma posi��o da vetor
ARRAY() Cria um vetor n�o iniciada de um tamanho especifico
ASCAN() Faz busca no vetor
ASIZE() Ajusta o tamanho de um vetor
ASORT() Ordena um vetor
ATAIL() Retorna o ultimo elemento de um matriz 
BIN2I() Convert signed short encoded bytes into Harbour numeric
BIN2L() Convert signed long encoded bytes into Harbour numeric
BIN2U() Convert unsigned long encoded bytes into Harbour numeric
BIN2W() Convert unsigned short encoded bytes into Harbour numeric
DESCEND() Inverts an expression of string, logical, date or numeric type.
I2BIN() Convert Harbour numeric into signed short encoded bytes
L2BIN() Convert Harbour numeric into signed long encoded bytes
U2BIN() Convert Harbour numeric into unsigned long encoded bytes
W2BIN() Convert Harbour numeric into unsigned short encoded bytes
WORD() Converts double to integer a
-----------------------------------------------------------------------------
Banco de Dados
AFIELDS()* Fills referenced arrays with database field information
ALIAS() Returns the alias name of a work area
BOF() Test for the beggining-of-file condition
DBAPPEND() Appends a new record to a database file.
DBCLEARFILTER() Clears the current filter condiction in a work area
DBCLOSEALL() Close all open files in all work areas.
DBCLOSEAREA() Close a database file in a work area.
DBCOMMIT() Updates all index and database buffers for a given workarea
DBCOMMITALL() Flushes the memory buffer and performs a hard-disk write
DBCREATE() Creates an empty database from a array.
DBDELETE() Marca um registro para deleção (exclusão lógica).
DBF() Alias name of a work area
DBFILTER() Return the filter expression in a work area
DBGOBOTTOM() Moves the record pointer to the bottom of the database.
DBGOTO() Posiciona em um registro específico.
DBGOTOP() Move o ponteiro para o início do arquivo.
DBRECALL() Recupera um registro marcado para exclusão.
DBRLOCK() This function locks the record based on identity
DBRLOCKLIST() This function return a list of locked records in the database work area
DBRUNLOCK() Unlocks a record based on its identifier
DBSEEK() Searches for a value based on an active index.
DBSELECTAREA() Change to another work area
DBSETDRIVER() Establishes the RDD name for the selected work area
DBSETFILTER() Establishes a filter condition for a work area.
DBSKIP() Moves the record pointer in the selected work area.
DBSTRUCT() Creates a multidimensional array of a database structure.
DBUNLOCK() Unlock a record or release a file lock
DBUNLOCKALL() Unlocks all records and releases all file locks in all work areas.
DBUSEAREA() Opens a work area and uses a database file.
DELETED() Tests the records deletion flag.
EOF() Test for end-of-file condition.
FCOUNT() Counts the number of fields in an active database.
FIELDGET() Obtains the value of a specified field
FIELDNAME() Return the name of a field at a numeric field location.
FIELDPOS() Return the ordinal position of a field.
FIELDPUT() Set the value of a field variable
FLOCK() Locks a file
FOUND() Determine the success of a previous search operation.
HEADER() Return the length of a database file header
INDEXEXT() Returns the file extension of the index module used in an application
INDEXKEY() Yields the key expression of a specified index file.
INDEXORD() Returns the numeric position of the controlling index.
LASTREC() Returns the number of records in an active work area or database.
LUPDATE() Yields the date the database was last updated.
NETERR() Tests the success of a network function
ORDBAGEXT() Returns the Order Bag extension
ORDBAGNAME() Returns the Order Bag Name.
ORDCONDSET() Set the Condition and scope for an order
ORDCREATE() Create an Order in an Order Bag
ORDDESTROY() Remove an Order from an Order Bag
ORDFOR() Return the FOR expression of an Order
ORDKEY() Return the key expression of an Order
RECCOUNT() Counts the number of records in a database.
RECNO() Returns the current record number or identity.
RECSIZE() Returns the size of a single record in an active database.
RLOCK() Lock a record in a work area
SELECT() Returns the work area number for a specified alias.
USED() Checks whether a database is in use in a work area
__FLEDIT()* Filter a database structure array
__dbCopyStruct() Create a new database based on current database structure
__dbCopyXStruct() Copy current database structure into a definition file
__dbCreate() Create structure extended file or use one to create new file
__dbDelim() Copies the contents of a database to a delimited text file or appends the contents of a delimited text file to a database.
__dbSDF() Copies the contents of a database to an SDF text file or appends the contents of an SDF text file to a database.
__dbStructFilter() Filter a database structure array
-----------------------------------------------------------------------------
Data e Hora
CDOW() Converte uma data em dia da semana
CMONTH() Retorna o nome do m�s 
CTOD() Converte uma string para o tipo data
DATE() Retorna a data atual do sisteme operacional
DAY() Retorna o numero do dia do m�s 
DAYS() Converte segundos em dias
DOW() Valor do dia da semana
DTOC() Converte tipo data em tipo character de acordo com o formato data do sistema
DTOS() Converte do tipo data para uma string "YYYYMMDD"
ELAPTIME() Calcula tempo de execu��o
MONTH() Converte um tipo data em número do m�s 
SECONDS() Returna o numero de segundos que passaram depois da meia noite
SECS() Returno o número de segundos do systema
TIME() Returna a hora do sistema em formato string
YEAR() Converte o tipo data em anos numerico
-----------------------------------------------------------------------------
Ambiente
GETE() Obtains a system environmental setting.
GETENV() Obtains a system environmental setting.
OS() Return the current operating system.
RUN() Run an external program.
SET() Changes or evaluated enviromental settings
SETMODE() Change the video mode to a specified number of rows and columns
SETTYPEAHEAD() Sets the typeahead buffer to given size.
TONE() Sound a tone with a specified frequency and duration.
VERSION() Returns the HARBOUR Version or the Harbour/Compiler Version.
__RUN() Run an external program.
__SETCENTURY() Set the Current Century
-----------------------------------------------------------------------------

Erros
BREAK() Exits from a BEGIN SEQUENCE block
ERRORSYS() Install default error handler

-----------------------------------------------------------------------------
Eventos

SETKEY() Assign an action block to a key
__QUIT() Terminates an application.
__SetFunction() Assign a character string to a function key
__WAIT() Stops the application until a key is pressed.



Execute and execution

DBEVAL() Performs a code block operation on the current Database
EVAL() Evaluate a code block

-----------------------------------------------------------------------------

Sistema de Arquivos

ADIR() Fill pre-defined arrays with file/directory information
CPYS2T() Função utilizada para copiar um arquivo do servidor para o cliente (Remote)
CPYT2S() Função utilizada para copiar um arquivo do cliente (Remote) para o servidor
CURDIR() Returns the current OS directory name.
DIRCHANGE() Changes the directory
DIRECTORY() Função de tratamento de ambiente que retorna informações a respeito dos arquivos no diretório corrente ou especificado.
DIRREMOVE() Attempt to remove an directory
DISKSPACE() Get the amount of space available on a disk
EXISTDIR() Função utilizada para determinar se um path de diretório existe e é valido.
FCLOSE() Closes an open file
FCREATE() Creates a file.
FERASE() Erase a file from disk
FERROR() Reports the error status of low-level file functions
FILE() Tests for the existence of file(s)
FILENOEXT() Função que retorna o nome de um arquivo contido em uma string, ignorando a extensão.
FOPEN() Open a file.
FREAD() Reads a specified number of bytes from a file.
FREADSTR() Reads a string from a file.
FRENAME() Renames a file
FSEEK() Positions the file pointer in a file.
FT_FEOF() Função que retorna verdadeiro (.t.) se o arquivo texto aberto pela função FT_FUSE() estiver posicionado no final do arquivo
FT_FGOTO() Função utilizada para mover o ponteiro, que indica a leitura do arquivo texto
FT_FGOTOP() Posiciona no início (primeiro caracter da primeira linha) do arquivo texto aberto pela função FT_FUSE()
FT_FLASTREC() Retorna o número total de linhas do arquivo texto aberto pela FT_FUSE
FT_FREADLN() Retorna uma linha de texto de um arquivo aberto pela FT_FUSE
FT_FRECNO() Retornar a posição do ponteiro do arquivo texto.
FT_FSKIP() Move o ponteiro do arquivo texto aberto pela FT_FUSE() para a próxima linha
FT_FUSE() Função que abre ou fecha um arquivo texto para uso das funções FT_F*
FWRITE() Writes characters to a file.
ISDISK() Verify if a drive is ready
MAKEDIR() Create a new directory
MSCOPYFILE() Faz a cópia binária de um arquivo para o destino especificado.
MSCOPYTO() Realiza a cópia dos registros de uma base de dados para outra, criando o arquivo destino de acordo com a estrutura da base de dados origem.
MSCREATE() Cria um arquivo (tabela) de acordo com a estrutura informada no parâmetro aStruct.
MSERASE() Utilizada para deletar fisicamente o arquivo especificado.
MSRENAME() Verifica a existência do arquivo especificado.
RETFILENAME() Retorna o nome de um arquivo contido em uma string, ignorando o caminho e a extensão.
__Dir()* Display listings of files

-----------------------------------------------------------------------------

Internos
CLIPINIT() Initialize various Harbour sub-systems
__MVDBGINFO() This function returns the information about the variables for debugger
__SetHelpK() Set F1 as the default help key
__TextRestore() Restore console output settings as saved by __TextSave()
__TextSave() Redirect console output to printer or file and save old settings
__XHELP() Determines whether a Help() user defined function exists.

-----------------------------------------------------------------------------

Language and Nation
ISAFFIRM() Checks if passed char is an affirmation char
ISNEGATIVE() Checks if passed char is a negation char.
Language and Nation MSG() Returns international strings messages.

-----------------------------------------------------------------------------

Matemática
ABS() Retorna o valor absoluto de um número.
EXP() Calculates the value of e raised to the passed power.
INT() Retorna a parte inteira de um valor.
LOG() Returns the natural logarithm of a number.
MAX() Retorna o valor máximo entre dois números ou datas.
MIN() Retorna o valor mínimo entre dois números ou datas.
MOD() Return the modulus of two numbers.
ROUND() Arredonda uma expressão numérica.
SQRT() Calcula a raiz quadrada de um número.

-----------------------------------------------------------------------------

RDD
FIELDBLOCK() Return a code block that sets/gets a value for a given field
FIELDWBLOCK() Return a sets/gets code block for field in a given work area

-----------------------------------------------------------------------------

Strings

ALLTRIM() Removes leading and trailing blank spaces from a string
ASC() Returns the ASCII value of a character
AT() Locates the position of a substring in a main string.
CHR() Converts an ASCII value to it character value
CVALTOCHAR() Converte valor numério em string. A diferença entre CVALTOCHAR() e STR() é que essa não adiciona espaços a esquerda
HARDCR() Replace all soft carriage returns with hard carriages returns.
ISALPHA() Checks if leftmost character in a string is an alphabetic character
ISDIGIT() Checks if leftmost character is a digit character
ISLOWER() Checks if leftmost character is an lowercased letter.
ISUPPER() Checks if leftmost character is an uppercased letter.
LEFT() Extract the leftmost substring of a character expression
LOWER() Universally lowercases a character string expression.
LTRIM() Removes leading spaces from a string
MEMOREAD() Return the text files contents as a character string
MEMOTRAN() Converts hard and soft carriage returns within strings.
MEMOWRIT() Write a memo field or character string to a text file on disk
PADC() Centers an expression for a given width
PADL() Left-justifies an expression for a given width
PADR() Right-justifies an expression for a given width
RAT() Searches for a substring from the right side of a string.
REPLICATE() Repeats a single character expression
RIGHT() Extract the rightmost substring of a character expression
RTRIM() Remove trailing spaces from a string.
SPACE() Returns a string of blank spaces
STR() Converte valor numério em string. A diferença entre CVALTOCHAR() e STR() é que essa adiciona espaços a esquerda do número.
STRTOKARR() Faz um split na string e retorna um array
STRTRAN() Translate substring value with a main string
STRZERO() Convert a numeric expression to a character string, zero padded.
SUBSTR() Returns a substring from a main string
TRANSFORM() Formats a value based on a specific picture template.
TRIM() Remove trailing spaces from a string.
UPPER() Converts a character expression to uppercase format
VAL() Convert a number from a character type to numeric

-----------------------------------------------------------------------------

Terminal

COL() Returns the current screen column position
DEVOUTPICT() Displays a value to a device using a picture template
MAXCOL() Returns the maximun number of columns in the current video mode
MAXROW() Returns the current screen row position
RESTORE SCREEN Restore screen image and coordinate from an internal buffer
ROW() Returns the current screen row position
SAVE SCREEN Save whole screen image and coordinate to an internal buffer
__TYPEFILE() Show the content of a file on the console and/or printer


-----------------------------------------------------------------------------

Interface do Usuário

ACHOICE() Allows selection of an element from an array
ALERT() Display a dialog box with a message
BROWSE() Browse a database file
DBEDIT()* Browse records in a table
INKEY() Extracts the next key code from the Harbour keyboard buffer.
LASTKEY() Get the last key extracted from the keyboard buffer.
MCOL() Returns the mouse cursor column position.
MENU TO Invoked a menu defined by set of @...PROMPT
MROW() Returns the mouse cursor row position.
NEXTKEY() Get the next key code in the buffer without extracting it.
OUTERR() Write a list of values to the standard error device
OUTSTD() Write a list of values to the standard output device
READKEY()* Determine which key terminated a READ.
READVAR() Return variable name of current GET or MENU
TBrowseDB() Create a new TBrowse object to be used with database file
__AtPrompt() Display a menu item on screen and define a message
__INPUT() Stops application
__KEYBOARD() DO NOT CALL THIS FUNCTION DIRECTLY!
__MenuTo() Invoked a menu defined by set of @...PROMPT
__NONOALERT() Override //NOALERT command line switch
__XRestScreen() Restore screen image and coordinate from an internal buffer
__XSaveScreen() Save whole screen image and coordinate to an internal buffer
dbSkipper() Helper function to skip a database

-----------------------------------------------------------------------------

Gerenciamento de Variáveis

EMPTY() Checks if the passed argument is empty.
LEN() Returns size of a string or size of an array.
MEMVARBLOCK() Returns a codeblock that sets/gets a value of memvar variable
TYPE() Retrieves the type of an expression
VALTYPE() Retrieves the data type of an expression
__MVCLEAR() This function releases all PRIVATE and PUBLIC variables
__MVEXIST() Determine if a given name is a PUBLIC or PRIVATE memory variable
__MVGET() This function returns value of memory variable
__MVPRIVATE() This function creates a PRIVATE variable
__MVPUBLIC() This function creates a PUBLIC variable
__MVPUT() This function set the value of memory variable
__MVRELEASE() This function releases PRIVATE variables
__MVSCOPE() If variable exists then returns its scope.
__MVXRELEASE() This function releases value stored in PRIVATE or PUBLIC variable
-----------------------------------------------------------------------------
