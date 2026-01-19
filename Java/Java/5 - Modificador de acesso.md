Um **modificador de acesso** em Java é uma palavra-chave que define o nível de visibilidade de classes, atributos, métodos e construtores.  
Eles controlam **quem pode acessar** determinado recurso no código.

- **+  public** → acessível de qualquer lugar. 
    
- **# protected** → acessível na mesma classe, no mesmo pacote e por subclasses.
    
- **default** (sem palavra-chave) → acessível apenas dentro do mesmo pacote.
    
- **- private** → acessível apenas dentro da própria classe.

Exemplo 

Telefone publico (Public), todo mundo acessa
Celular privado (Private), só seu acesso
Telefone residencial (Protected), só eu e minha familia acessamos
![[Pasted image 20250901210722.png]]
No Java, um **package** é um agrupamento lógico de classes, interfaces e subpacotes. Ele serve para **organizar o código** e **evitar conflitos de nomes**.

📌 Principais pontos:

- Funciona como uma **pasta** dentro do projeto, refletindo a estrutura do sistema de arquivos.
    
- Ajuda na **manutenção** e na **reutilização** de código.
    
- Permite aplicar **modificadores de acesso** (por exemplo, o _default_ funciona dentro do mesmo package).
    
- Usa a palavra-chave **`package`** no início do arquivo.
    
- Para usar código de outro package, utilizamos **`import`**.

``` Java
package com.meuprojeto.utils;

public class Calculadora {
    public int soma(int a, int b) {
        return a + b;
    }
}
```

E em outra classe:

``` Java
import com.meuprojeto.utils.Calculadora;

public class Main {
    public static void main(String[] args) {
        Calculadora calc = new Calculadora();
        System.out.println(calc.soma(5, 3));
    }
}
```