Arquivos .JAVA são debugaveis agora o .class é onde o OS vai interpretar no JavaVirtualMachine 

Todo codigo java tem que iniciar tendo a classe com o nome do seu respectivo arquivo, se for main.java, o codigo começa com  

``` JAVA
public class Main {}
```

Java é orientado a objeto e suas classes tem seus respectivos metodos , e todo programa tem a o metodo main que é a primeira execução do programa. O  metodo se chama Main e não por causa da classe, a classe pode ter qualquer nome, mas o metodo Main é um só.

``` JAVA
public class Main {
    public static void main(String[]args){}
}
```

#### Variáveis

Declaração de variaveis em java

```Java

public class Main {
//------------------------------------------
// Declaração
int Sergio = "Sergio"; //Sempre será uma string

var Sergio = "Sérgio"; //Pode mudar seu valor
//-------------------------------------------

byte b = 100;
short s = 1000; 
int i = 100000;
long l = 100000L;
float f = 10.5f;
double d = 10.5;
char c = 'A'
String = "Sérgio"
boolean bool = true;

}
```

#### Condicionais

```Java

public class Main {
//------------------------------------------
// condicionais
//------------------------------------------

boolean bool = true;

if(bool = true){
system.out.println("É verdade");
}
else{
system.out.println("É Mentira");
}
//-----------------------------------

char s = 'A';

if(s = 'A'){
system.out.println("Letra A");
}
else if (s = 'B'){
system.out.println("Letra B");
}
else{
system.out.println("É uma letra");
}
}
```
#### Vetores 

```Java

public class Main {
//------------------------------------------
// Vetor
// todo vetor começa com chave, tu pode ter qualquer tipo primitivo como vetor
//------------------------------------------

int[]inteiros = {1,2,3,4,5}; // ja com valores

int[]inteiros = new int[4]; // dizendo que ele tem o tamanho 4

System.out.println(inteiro.length[1])
}
```
#### Array list

```Java
//------------------------------------------
// Array
// todo array começa com ArrayList e chave, tu pode ter qualquer tipo primitivo como array
// Os arrays tu tem que importar de uma biblioteca chamada java.util.ArrayList;
//------------------------------------------

import java.util.ArrayList;

public class Main {
ArrayList<String> nomes = new ArrayList<>(); // declara o array

nome.add("Sérgio"); //adiona indice
nome.add("Fernanda");
nome.add("Dudu");

System.out.println(nome.get(3));

nome.remove(0); // Remover um indice
nome.remove("Dudu"); // Remover um objeto

}
