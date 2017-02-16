# Deploy
- Criar uma instância t2.micro
- Configurar ssh
- Instalar rbenv, rails e mysql
- Instalar nginx
- Gerar virtual host para desenvolvimento
- Gerar virtual host para produção

# Scaffold e layout
- Instalar o rbenv, rails e mysql no ambiente local
- Iniciar a aplicação
- Iniciar aplicação
- Escrever a primeira rota
- Instalar rubocop
- Instalar bootstrap
- Criar Navbar(sem estilos) e Footer(vazio com min-heigth 300px)

# Home page
- Criar um modelo da edição com o "name, edition, start_at, end_at address, geolocation, fb_link, in_link, mail_link, eesc_link" e uma lista de fotos
- A home page é a index para a edição atual da sec
- Criar a lista de fotos com o slideshow/carrousel

# About page
- Modelo com uma lista de subseções, sendo uma delas a principal
- Cada subseção tem "title, description, avatar"
- Ajustar posicionamento dos elementos
- Tentar abrir cada subseção com ajax

# Schedule page
- A programação é divida em categorias
- Cada categoria possui um "name, subname" e uma lista de eventos
- Cada evento possui um "title, description, avatar, start_at, end_at"
- Apresentar as categorias em paineis como *carrousel*
  * cada painel deve ter *col-md-4 col-xs-6*
    -> caso a quantidade % 3 seja igual a 1, centralizar o último elementos
- Seção do cronograma separado por dias e intervalos
- Ao clicar no evento abrir um modal com as informações do evento

# Formulário de contato
- Propor de colocar o form de contato no rodapé da página
- Usar o sendgrid(para o modelo gratuito)
- Criar job para rodar enviar o form em background
- Rodar o job periodicamente (sugestão de 5min)
- Validar o formulário
  * Verificar se é possível validar o email, não apenas por regex mas verificar se o mesmo é válido

# Partners page
- Modelo com "name, logo, link, description, position, rowsize, colsize"
- Adicionar migration no evento para texto de agradecimento
- Ao clicar na empresa abrir o modal com as informações

#
