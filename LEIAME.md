# Pagamentos

Calendário das contas mensais, com valores em real e euro e visões por semana, mês e ano.
Funciona sem internet e sincroniza entre o Mac e o celular pelo Supabase (plano grátis).

## Abrir no Mac

    ~/Projetos/pagamentos/servir.sh

Abre http://localhost:8090. Funciona sem internet; as alterações feitas offline são enviadas quando a conexão voltar.
No Chrome, o ícone "Instalar" na barra de endereço transforma em app com ícone no Dock.

## Arquivos

- index.html: o app inteiro
- config.js: endereço e chave pública (publishable) do Supabase
- supabase.sql: cria a tabela `itens` com regras de acesso por usuário (rodar uma vez no SQL Editor)
- sw.js, manifest.json, icon-*.png: funcionamento offline e ícone na tela de início
- vendor/supabase.js: biblioteca do Supabase (cópia local para funcionar offline)
- v1-artifact.html: primeira versão (claude.ai), só referência

## Cotação

Frankfurter (dados do Banco Central Europeu), buscada uma vez por dia. Em Ajustes dá para fixar uma cotação manual.
