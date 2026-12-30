def criar_saudacao(nome: str) -> str:
    nome = nome.strip()
    if not nome:
        raise ValueError("O nome não pode estar vazio")
    return f"Olá, {nome}!"
