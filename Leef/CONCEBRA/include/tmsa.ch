//Arquivo de configuracao do SERVER do Protheus
#Define  _SERVER_INI  "mp8srv.ini"

//Informacoes do usuario (funcao "getInfoUsuario()" no arquivo "tmlfun001")
#define USER_COD   01
#define USER_LOGIN 02
#define USER_NOME  04
#define USER_SETOR 12
#define USER_FUNC  13
#define USER_EMAIL 14

//Substitui as chamadas a "CriaTrab" para "CriaDBF" para direcionar os arquivos criados
#Translate CriaTrab( => U_CriaDBF(