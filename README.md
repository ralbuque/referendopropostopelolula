# referendopropostopelolula

Site satírico: "Brasil ou Portugal?". Página estática (GitHub Pages) com os votos guardados no Supabase.

## Arquivos

- `index.html`: a página inteira (mapa, cédula, apuração).
- `config.js`: endereço e chave pública do Supabase. **Precisa ser preenchido.**
- `supabase/schema.sql`: tabela de votos, regras de acesso e função de apuração.
- `ucrania-1991.png`: mapa do referendo ucraniano de 1991 (Wikimedia Commons).
- `CNAME`: domínio do GitHub Pages.

## Como colocar no ar

1. **Supabase**: crie um projeto, abra o SQL Editor e rode `supabase/schema.sql`.
2. **config.js**: em Project Settings > API, copie a URL do projeto e a chave pública
   (publishable/anon) para `config.js`. Não use a chave secreta.
3. **GitHub Pages**: em Settings > Pages, escolha "Deploy from a branch", branch `main`, pasta `/ (root)`.
   Em "Custom domain", informe `referendopropostopelolula.com`.
4. **DNS do domínio**: crie quatro registros A para `185.199.108.153`, `185.199.109.153`,
   `185.199.110.153` e `185.199.111.153`, e um CNAME `www` apontando para `ralbuque.github.io`.
   Depois marque "Enforce HTTPS" no GitHub.

## Como funciona

- O público só consegue inserir votos; ninguém de fora lê a tabela. O site mostra só os totais
  por estado, pela função `apuracao()`. Os nomes ficam visíveis apenas para você, no painel do Supabase.
- O limite é de um voto por navegador (marcado no próprio navegador). É uma barreira leve:
  quem limpar os dados do navegador vota de novo.
- Para zerar a urna: `truncate public.votos;` no SQL Editor.
