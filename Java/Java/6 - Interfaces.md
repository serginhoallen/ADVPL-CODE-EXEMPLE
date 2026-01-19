A interface vai definir um contrato que a classe vai seguir, ou seja dentro da interface vamos definir como uma classe se comporta.

 Uma **interface** é um **contrato** que define um conjunto de métodos (normalmente sem implementação) que uma classe deve obrigatoriamente implementar quando a utiliza.

📌 Características principais:

- Declarada com a palavra-chave **`interface`**.
    
- Métodos são **públicos e abstratos** por padrão (até o Java 7).
    
- A partir do Java 8, pode ter métodos **default** (com corpo) e **static**.
    
- Uma classe pode implementar várias interfaces (forma de simular herança múltipla).
    
- Garante **padronização** e facilita a **abstração**.
    

🔹 Exemplo:

```Java 
// Definição da interface
public interface Animal {
    void fazerSom(); // método abstrato
    void dormir();   // método abstrato
}

// Classe que implementa a interface
public class Cachorro implements Animal {
    @Override
    public void fazerSom() {
        System.out.println("Au au!");
    }

    @Override
    public void dormir() {
        System.out.println("O cachorro está dormindo...");
    }
}
```

E no uso:

```Java 
public class Main {
    public static void main(String[] args) {
        Animal dog = new Cachorro();
        dog.fazerSom();
        dog.dormir();
    }
}
```

👉 Assim, qualquer classe que implemente **`Animal`** precisa ter os métodos `fazerSom()` e `dormir()`.