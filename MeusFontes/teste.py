def corrigir_caracteres_especiais(texto):
    """
    Corrige caracteres codificados incorretamente em texto UTF-8.
    
    Args:
        texto (str): O texto a ser corrigido
                                    
    Returns:
        str: Texto com caracteres especiais corrigidos
    """
    # Mapeamento de caracteres incorretamente codificados para seus valores corretos
    mapeamento = {
        'Ã£': 'ã',    # ã -> ã
        'Ã¡': 'á',    # á -> á
        'Ã©': 'é',    # é -> é
        'Ã³': 'ó',    # ó -> ó
        'Ãº': 'ú',    # ú -> ú
        'Ã§': 'ç',    # ç -> ç
        'Ãµ': 'õ',    # õ -> õ
        'Ã¢': 'â',    # â -> â
        'Ãª': 'ê',    # ê -> ê
        'Ã´': 'ô',    # ô -> ô
        'Ã­': 'í',    # í -> í
        
        # Maiúsculas
        'Ãƒ': 'Ã',    # Ã -> Ã
        'Ã‰': 'É',    # É -> É
        'Ã"': 'Ó',    # Ó -> Ó
        'Ãš': 'Ú',    # Ú -> Ú
        'Ã‡': 'Ç',    # Ç -> Ç
        'Ãµ': 'Õ',    # Õ -> Õ (quando for maiúscula no contexto)
        'Ã‚': 'Â',    # Â -> Â
        'ÃŠ': 'Ê',    # Ê -> Ê
        'Ã"': 'Ô',    # Ô -> Ô
        'Ã': 'Í',     # Í -> Í
        
        # Símbolos específicos
        'Ã§Ã£': 'ção',  # Correção para o padrão comum "ção"
        'Ã§Ãµ': 'ções', # Correção para plural "ções"
        'Ã§Ã': 'çã',    # Correção parcial
    }
    
    # Substitui os caracteres
    texto_corrigido = texto
    for padrao, substituicao in mapeamento.items():
        texto_corrigido = texto_corrigido.replace(padrao, substituicao)
    
    return texto_corrigido

def processar_arquivo(caminho_arquivo_entrada, caminho_arquivo_saida=None):
    """
    Processa um arquivo de texto, corrigindo os caracteres.
    
    Args:
        caminho_arquivo_entrada (str): Caminho para o arquivo de entrada
        caminho_arquivo_saida (str, opcional): Caminho para o arquivo de saída
    """
    try:
        # Lê o arquivo de entrada
        with open(caminho_arquivo_entrada, 'r', encoding='utf-8') as arquivo:
            texto = arquivo.read()
        
        # Corrige os caracteres
        texto_corrigido = corrigir_caracteres_especiais(texto)
        
        # Define o caminho do arquivo de saída se não for fornecido
        if caminho_arquivo_saida is None:
            nome_base = caminho_arquivo_entrada.rsplit('.', 1)[0]
            caminho_arquivo_saida = f"{nome_base}_corrigido.txt"
        
        # Salva o texto corrigido
        with open(caminho_arquivo_saida, 'w', encoding='utf-8') as arquivo:
            arquivo.write(texto_corrigido)
            
        print(f"Arquivo processado com sucesso! Resultado salvo em: {caminho_arquivo_saida}")
        return True
    
    except Exception as e:
        print(f"Erro ao processar o arquivo: {e}")
        return False

def corrigir_texto_da_area_transferencia():
    """
    Corrige o texto da área de transferência e coloca o resultado de volta na área de transferência.
    Requer o módulo pyperclip.
    """
    try:
        import pyperclip
        texto = pyperclip.paste()
        texto_corrigido = corrigir_caracteres_especiais(texto)
        pyperclip.copy(texto_corrigido)
        print("Texto corrigido e copiado para a área de transferência!")
        return True
    except ImportError:
        print("Erro: O módulo pyperclip não está instalado. Execute 'pip install pyperclip' para instalá-lo.")
        return False
    except Exception as e:
        print(f"Erro ao processar o texto da área de transferência: {e}")
        return False

def corrigir_texto_paste(texto_paste):
    """
    Corrige o texto fornecido diretamente.
    
    Args:
        texto_paste (str): O texto a ser corrigido
    
    Returns:
        str: O texto corrigido
    """
    return corrigir_caracteres_especiais(texto_paste)

# Exemplo de como usar o código
if __name__ == "__main__":
    # Opção 1: Corrigir um arquivo
    # processar_arquivo("paste.txt", "paste_corrigido.txt")
    
    # Opção 2: Corrigir texto da área de transferência (requer pyperclip)
    # corrigir_texto_da_area_transferencia()
    
    # Opção 3: Corrigir texto fornecido diretamente
    texto_exemplo = """
    ReferÃªncia
    RazÃ£o Social
    DescriÃ§Ã£o
    % ComissÃ£o
    SÃ©rie
    """
    
    texto_corrigido = corrigir_texto_paste(texto_exemplo)
    print("Texto original:")
    print(texto_exemplo)
    print("\nTexto corrigido:")
    print(texto_corrigido)