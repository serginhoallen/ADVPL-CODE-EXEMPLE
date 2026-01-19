
// Source code is decompiled from a .class file using FernFlower decompiler (from Intellij IDEA).
import javax.swing.JButton;
import javax.swing.JFrame;
import javax.swing.JPanel;
import javax.swing.JTextArea;
import javax.swing.JTextField;
import javax.swing.JLabel;

import java.awt.event.ActionEvent;
import java.awt.event.ActionListener;

public class main {
    public static void main(String[] args) throws Exception {
        JFrame janela = new JFrame("Login"); // Cria uma janela
        janela.setLayout(null); // Define que as funções ajustem as posições

        // ============================================================================================

        JLabel pass = new JLabel("Senha:"); // Cria texto
        JLabel login = new JLabel("Nome:"); // Cria texto
        JLabel criaAcesso = new JLabel("Não tem acesso? Crie um ou relembre sua senha!"); // Cria texto
        JTextField textoLogin = new JTextField(); // Cria caixa de texto
        JTextField textoPass = new JTextField(); // Cria caixa de texto

        // ============================================================================================

        JButton okButton = new JButton("Ok"); // Cria o botão
        JButton CancButton = new JButton("Cancelar"); // Cria o botão
        JButton CriaButton = new JButton("Criar Acesso"); // Cria o botão
        JButton AltButton = new JButton("Alterar a Senha"); // Cria o botão

        // ============================================================================================

        login.setBounds(130, 80, 100, 50); // Define a posição do texto
        pass.setBounds(129, 120, 120, 20); // Define a posição do texto
        textoLogin.setBounds(180, 95, 120, 20); // Define a posição da caixa de texto
        textoPass.setBounds(180, 120, 120, 20); // Define a posição da caixa de texto
        criaAcesso.setBounds(101, 135, 300, 50);// Define a posição do texto

        // ==============================================================================================

        okButton.setBounds(390, 250, 60, 20); // Define o tamanho
        okButton.addActionListener(new ActionListener() {
            @Override
            public void actionPerformed(ActionEvent e) {
                System.out.println("Acessou");
            }

        });

        CancButton.setBounds(280, 250, 90, 20); // Define o tamanho
        CancButton.addActionListener(new ActionListener() {
            @Override
            public void actionPerformed(ActionEvent e) {
                System.exit(0);
            }

        });

        CriaButton.setBounds(245, 180, 113, 25); // Define o tamanho3
        CriaButton.addActionListener(new ActionListener() {
            @Override
            public void actionPerformed(ActionEvent e) {
                System.exit(0);
            }

        });
        AltButton.setBounds(105, 180, 122, 25); // Define o tamanho
        AltButton.addActionListener(new ActionListener() {
            @Override
            public void actionPerformed(ActionEvent e) {
                System.exit(0);
            }

        });
        // ============================================================================================
        janela.add(okButton); // Adiciona o botão
        janela.add(CancButton); // Adiciona o botão
        janela.add(CriaButton); // Adiciona o botão
        janela.add(criaAcesso); // Adiciona o botão
        janela.add(login); // Adiciona o Texto
        janela.add(textoLogin); // Adiciona o Caixa de Texto
        janela.add(textoPass); // Adiciona o Caixa de Texto
        janela.add(pass); // Adiciona o Texto
        janela.add(AltButton); // Adiciona o Texto
        // ============================================================================================
        janela.setSize(480, 320); // Tamanho da janela
        janela.setLocation(720, 320); // Posição da janela na tela
        janela.setDefaultCloseOperation(JFrame.EXIT_ON_CLOSE); // Fechar a janela encerra o programa
        janela.setVisible(true); // Torna a janela visível

    }
}
