import os
import sys
import tkinter as tk
from tkinter import filedialog, messagebox
import subprocess

# Caminho específico do FFmpeg
FFMPEG_PATH = r"D:\Codigo\Git\MyCode\Estudo\ConversorHEVC\ffmpeg-7.1.1\ffmpeg-7.1.1\bin\ffmpeg.exe"

class HevcConverter:
    def __init__(self, master):
        self.master = master
        master.title("Conversor HEVC para MP4")
        master.geometry("400x350")
        master.configure(bg='#f0f0f0')

        # Estilo dos botões
        button_style = {
            'font': ('Arial', 12),
            'bg': '#4CAF50', 
            'fg': 'white',
            'padx': 20,
            'pady': 10
        }

        # Título
        self.label = tk.Label(
            master, 
            text="Conversor HEVC para MP4", 
            font=('Arial', 16, 'bold'),
            bg='#f0f0f0'
        )
        self.label.pack(pady=20)

        # Botão Selecionar Arquivo
        self.select_button = tk.Button(
            master, 
            text="Selecionar Vídeo HEVC", 
            command=self.select_file,
            **button_style
        )
        self.select_button.pack(pady=10)

        # Opções de qualidade
        self.quality_label = tk.Label(
            master, 
            text="Qualidade de Conversão:", 
            bg='#f0f0f0'
        )
        self.quality_label.pack(pady=5)

        self.quality_var = tk.StringVar(value='medium')
        self.quality_options = ['ultrafast', 'superfast', 'veryfast', 'faster', 'fast', 'medium', 'slow', 'slower', 'veryslow']
        self.quality_menu = tk.OptionMenu(
            master, 
            self.quality_var, 
            *self.quality_options
        )
        self.quality_menu.pack(pady=5)

        # Label de status
        self.status_label = tk.Label(
            master, 
            text="Pronto para converter", 
            bg='#f0f0f0'
        )
        self.status_label.pack(pady=10)

    def select_file(self):
        # Abre diálogo de seleção de arquivo
        file_path = filedialog.askopenfilename(
            filetypes=[
                ("Arquivos de Vídeo", "*.hevc *.mkv *.mov *.mp4"),
                ("Todos os Arquivos", "*.*")
            ]
        )
        
        if not file_path:
            return

        try:
            # Prepara o caminho de saída
            output_path = os.path.splitext(file_path)[0] + "_convertido.mp4"
            
            # Executa conversão com FFmpeg
            comando = [
                FFMPEG_PATH, 
                '-i', file_path,  # Arquivo de entrada
                '-c:v', 'libx264',  # Codec de vídeo de saída
                '-preset', self.quality_var.get(),  # Preset de conversão selecionado
                '-crf', '23',  # Qualidade (0-51, menor = melhor qualidade)
                output_path  # Arquivo de saída
            ]
            
            # Atualiza status
            self.status_label.config(text="Convertendo...")
            self.master.update()
            
            # Executa o comando
            processo = subprocess.Popen(
                comando, 
                stdout=subprocess.PIPE, 
                stderr=subprocess.PIPE, 
                text=True
            )
            
            # Aguarda conclusão
            stdout, stderr = processo.communicate()
            
            # Verifica se conversão foi bem-sucedida
            if processo.returncode == 0:
                messagebox.showinfo(
                    "Sucesso", 
                    f"Vídeo convertido com sucesso!\nSalvo em: {output_path}"
                )
                self.status_label.config(
                    text=f"Convertido: {os.path.basename(output_path)}"
                )
            else:
                messagebox.showerror("Erro", f"Falha na conversão: {stderr}")
                self.status_label.config(text="Erro na conversão")

        except Exception as e:
            messagebox.showerror("Erro", str(e))
            self.status_label.config(text="Erro")

def main():
    root = tk.Tk()
    converter = HevcConverter(root)
    root.mainloop()

if __name__ == "__main__":
    main()