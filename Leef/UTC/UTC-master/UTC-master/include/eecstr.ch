// ** Começamos com str99 em função de conflito em outros programas.
#IFDEF SPANISH
   #define STR9901 "Sin precio y sin diferencia"
   #define STR9902 "Con diferencia y sin precio"
   #define STR9903 "Fijo"
   #define STR9904 "Con precio inicial"
   #define STR9905 "Proxima Pagina"
   #define STR9906 "PORTUGUES"
   #define STR9907 "INGLES"
   #define STR9908 "ESPAÑOL"
#ELSE
   #IFDEF ENGLISH
      #define STR9901 "Sem preço e sem diferencial"
      #define STR9902 "Com diferencial e sem preço"
      #define STR9903 "Fixado"
      #define STR9904 "Com preço inicial"
      #define STR9905 "Próxima Página"
      #define STR9906 "PORTUGUES"
      #define STR9907 "INGLES"
      #define STR9908 "ESPANHOL"
   #ELSE
      #define STR9901 "Sem preço e sem diferencial"
      #define STR9902 "Com diferencial e sem preço"
      #define STR9903 "Fixado"
      #define STR9904 "Com preço inicial"
      #define STR9905 "Próxima Página"
      #define STR9906 "PORTUGUES"
      #define STR9907 "INGLES"
      #define STR9908 "ESPANHOL"
   #ENDIF
#ENDIF