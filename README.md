# Docker

Criar imagem do rails

$ docker build -t rails-image .

Criar container a partir da imagem criada

$ docker run -td --name rails-app -v /home/rafael/Projects/SEC/:/media -p 3000:3000 rails-image


# Deploy
- Criar uma instância t2.micro
- Configurar ssh
- Instalar rbenv, rails e mysql
- Instalar nginx
- Gerar virtual host para desenvolvimento
- Gerar virtual host para produção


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
- A ideia é que exista um grid de 6 colunas
- exemplos: http://www.jqueryscript.net/demo/Responsive-Fluid-Drag-and-Drop-Grid-Layout-with-jQuery-gridstack-js

#
