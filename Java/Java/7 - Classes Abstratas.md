Uma **classe abstrata** em Java é uma classe que **não pode ser instanciada diretamente**, servindo como **modelo** para outras classes.

📌 Características principais:

- Declarada com a palavra-chave **`abstract`**.
    
- Pode ter **métodos abstratos** (sem corpo) e **métodos concretos** (com implementação).
    
- Usada quando você quer **forçar subclasses a implementar certos métodos**, mas também fornecer **comportamentos padrão**.
    
- Diferente da **interface**, ela pode ter **atributos**, **construtores** e **métodos já implementados**.
    
- Uma classe só pode **herdar de uma classe abstrata** (herança simples), mas pode implementar várias interfaces.
    
🔹 Exemplo:
```Java
// Classe abstrata
public abstract class Animal {
    protected String nome;

    public Animal(String nome) {
        this.nome = nome;
    }

    // Método abstrato (sem corpo)
    public abstract void fazerSom();

    // Método concreto (com implementação)
    public void dormir() {
        System.out.println(nome + " está dormindo...");
    }
}

// Subclasse
public class Gato extends Animal {
    public Gato(String nome) {
        super(nome);
    }

    @Override
    public void fazerSom() {
        System.out.println("Miau!");
    }
}
```

E no uso:

```Java
public class Main {
    public static void main(String[] args) {
        Animal gato = new Gato("Felix");
        gato.fazerSom();
        gato.dormir();
    }
}
```

👉 Nesse exemplo, `Animal` é abstrata, serve de **modelo**, e o `Gato` precisa implementar o método `fazerSom()`.

