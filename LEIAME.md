# Como colocar o site da frota no ar (grátis, com usuário e senha)

Leva uns 15 minutos. Você só faz isso uma vez.

## 1. Criar o banco de dados (Supabase)
1. Entre em https://supabase.com e clique em **Start your project**. Crie a conta (pode usar o Google).
2. Clique em **New project**. Nome: `frota`. Crie uma senha para o banco (guarde). Região: **South America (São Paulo)**. Clique em **Create new project** e espere uns 2 minutos.
3. No menu da esquerda, abra **SQL Editor**, clique em **New query**, cole todo o conteúdo do arquivo `supabase-setup.sql` e clique em **Run**. Deve aparecer "Success".
4. No menu, vá em **Authentication > Sign In / Providers** (ou **Providers**) e, em **Email**, desligue **Allow new users to sign up** e salve. Assim ninguém cria conta sozinho; só você.

## 2. Criar os usuários
1. Vá em **Authentication > Users > Add user > Create new user**.
2. Email: o nome do usuário seguido de `@frota.app` (ex.: `valdivino@frota.app`). Senha: a que a pessoa vai usar.
3. Marque **Auto Confirm User** e clique em **Create user**.
4. Para entrar no site, a pessoa digita só `valdivino` (sem o @frota.app) e a senha.

Repita para cada pessoa que puder acessar. Para tirar o acesso de alguém, apague o usuário nessa mesma tela.

## 3. Ligar o site ao banco
1. No Supabase, vá em **Project Settings > API** (ou **Data API** / **API Keys**).
2. Copie a **Project URL** e a chave **anon public**.
3. Abra o arquivo `index.html` no Bloco de Notas, procure `COLE_AQUI` no início e troque pelos dois valores copiados (mantenha as aspas simples). Salve.

## 4. Publicar o site (Netlify)
1. Crie uma conta grátis em https://app.netlify.com/signup.
2. Abra https://app.netlify.com/drop e arraste a **pasta** `frota-site` inteira para a página.
3. Em poucos segundos aparece o endereço do seu site (ex.: `https://nome-aleatorio.netlify.app`). Em **Site configuration > Change site name** você pode trocar para algo como `offroadrionegro.netlify.app`.

Pronto: abra o endereço em qualquer navegador ou celular, digite usuário e senha. No celular, use "Adicionar à tela inicial" para virar um app.

## Para atualizar o site depois
Se eu mandar uma versão nova do `index.html`, troque os dois valores do passo 3 nela de novo e, no Netlify, abra o site > **Deploys** e arraste a pasta outra vez. Os dados ficam no Supabase e não se perdem.

## Observações
- O plano grátis do Supabase pausa o projeto se ficar **7 dias sem nenhum acesso**. Basta entrar no supabase.com e clicar em **Restore**. Com uso diário isso não acontece.
- A chave "anon public" pode ficar no arquivo: sem login, ela não lê nem grava nada.
