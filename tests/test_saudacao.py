import pytest

from app.saudacao import criar_saudacao


def test_remove_espacos_do_nome():
    assert criar_saudacao("  Ana  ") == "Olá, Ana!"


def test_rejeita_nome_vazio():
    with pytest.raises(ValueError, match="nome não pode estar vazio"):
        criar_saudacao("   ")
