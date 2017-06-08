# Docker

Criar imagem do rails

$ docker build -t rails-image .

Criar container a partir da imagem criada

$ docker run -td --name rails-app -v /home/rafael/Projects/SEC/:/media -p 3000:3000 rails-image


# Configurando a Cloud

A máquina carece de alguns requisitos para rodar a aplicação. Basicamente é recomendado rodar a aplicação com os seguintes requisitos:

- ruby 2.4.0p0
- rbenv
- passenger
- nginx

A seguiter será apresentado um guia enxuto de como instalar o ambiente na cloud em uma máquina *virgem* com ubuntu 16.04.

### Considerações iniciais

Primeiramente é ideal criar um usuário específico para deploy. Vamos criar um usuário chamado *deploy*, vamos adicioná-lo ao grupo *sudo* e ao grupo *www-data*

```
sudo adduser deploy
usermod -aG sudo deploy
usermod -aG www-data deploy
```

Agora logue no usuário deploy para seguir os próximos passos.


### Dependências externas

```
sudo apt-get update
sudo apt-get install git-core curl zlib1g-dev build-essential libssl-dev libreadline-dev libyaml-dev libsqlite3-dev sqlite3 libxml2-dev libxslt1-dev libcurl4-openssl-dev python-software-properties libffi-dev nodejs
```

### Rbenv

```
cd
git clone https://github.com/rbenv/rbenv.git ~/.rbenv
echo 'export PATH="$HOME/.rbenv/bin:$PATH"' >> ~/.bashrc
echo 'eval "$(rbenv init -)"' >> ~/.bashrc
exec $SHELL

git clone https://github.com/rbenv/ruby-build.git ~/.rbenv/plugins/ruby-build
echo 'export PATH="$HOME/.rbenv/plugins/ruby-build/bin:$PATH"' >> ~/.bashrc
exec $SHELL

rbenv install 2.4.0
rbenv global 2.4.0
ruby -v

gem install bundler
```

### Nginx e Passenger

```
sudo apt-key adv --keyserver hkp://keyserver.ubuntu.com:80 --recv-keys 561F9B9CAC40B2F7
sudo apt-get install -y apt-transport-https ca-certificates

# Add Passenger APT repository
sudo sh -c 'echo deb https://oss-binaries.phusionpassenger.com/apt/passenger xenial main > /etc/apt/sources.list.d/passenger.list'
sudo apt-get update

# Install Passenger & Nginx
sudo apt-get install -y nginx-extras passenger
```

Altere o arquivo de configuração do nginx em */etc/nginx/nginx.conf* descomentando a linha do Phusion Passenger como descrito abaixo. Não se esqueça do sudo

```
##
# Phusion Passenger
##
# Uncomment it if you installed ruby-passenger or ruby-passenger-enterprise
##

include /etc/nginx/passenger.conf;
```

Agora altere a configuração do passenger para apontar para o local correto onde está instalado a rbenv removendo(ou comentando) a linha do ```passenger_ruby```. O arquivo para alteração é o *vim /etc/nginx/passenger.conf*

```
passenger_ruby /home/deploy/.rbenv/shims/ruby; # If you use rbenv
```

### Virtual Host

Apague ou comente todas as linhas do arquivo ** e adicione o virtual host para a aplicação desejada

```
server {
        listen 80;
        listen [::]:80 ipv6only=on;

        server_name <defined-domain>;
        passenger_enabled on;
        rails_env    development;
        root         /home/applications/<app-path>/public;

        # redirect server error pages to the static page /50x.html
        error_page   500 502 503 504  /50x.html;
        location = /50x.html {
            root   html;
        }
}
```

### Production mode

Instalar o mysql e iniciar o serviço do mysql
```
apt-get install mysql-server
service mysql start
```

Gerar secrets e adicionar ele e as configurações do banco em config/application.yml
```
RAILS_ENV=production rake secret
```

Compilar os assets
```
RAILS_ENV=production bundle exec rake assets:clean assets:precompile
```

Rodar o bootstrap do banco de dados
```
RAILS_ENV=production rake db:create db:migrate db:seed
```

### Finalizando

Não se esqueça de instalar as dependências da aplicação através do bundler e rodas as migrações.

```
bundle install
rails db:create db:migrate db:seed
```


Para finalizar reinicie o servidor com o comando

```
sudo service nginx restart
```


# Referências

- https://gorails.com/deploy/ubuntu/16.04
- http://www.jqueryscript.net/demo/Responsive-Fluid-Drag-and-Drop-Grid-Layout-with-jQuery-gridstack-js
