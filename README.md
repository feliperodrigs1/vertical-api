# README

## Problema
Processar um determinado arquivo .txt, contendo uma série de pedidos, e formatá-lo, transformando em um arquivo .json.
Seguindo o padrão informado para retorno do endpoint.

## Tecnologias Usadas
- Ruby 3.2.3
- Rails 7.2.1
- Banco de Dados SQLite3

## Padrões de Projeto
- Service
- Serializer
- ORM (ActiveRecords)
- Skinny Controllers

## Modelo de Arquitetura
- API REST

## Postman
Antes de seguir com o restante do README, aqui está uma documentação no Postman mostrando as possíveis requisições para os endpoints que serão apresentados abaixo.
Para cada exemplo, também inclui o retorno para o arquivo `data_1.txt`.

Link: http://documenter.getpostman.com/view/42231128/2sB2qZEN5H

## Demonstração do Funcionamento

*A aplicação web está rodando na porta 3000, então por padrão o path_name aqui vai ser http://localhost:3000*

### Tabelas

Para o desenvolvimento do projeto, foram criadas 4 tabelas, com relacionamento entre si, sendo elas:
- Users
  - id
  - name

- Orders
  - id
  - user_id
  - date

- Products
  - id
 
- OrderProducts
  - id
  - order_id
  - product_id
  - value
  

### Upload do arquivo

O upload do .txt é feito a partir de um POST realizado para a rota: ```path_name/api/v1/upload_txt```, nesse exemplo de requisição feita pelo Postman, o arquivo é passado dentro do body e ```form-data```:
![image](https://github.com/user-attachments/assets/c5f50312-3715-461d-93bf-21ef8eb5f804)

O endpoint recebe o arquivo e faz a chamada para um service para realizar o tratamento dos dados.
Dentro desse service, para cada linha do arquivo é feito um trabalho com substring para extrair cada informação, com base na documentação. Mais especificamente, feita nessa parte:
app/services/orders_processor.rb#parse_line
```ruby
def parse_line(line)
  {
    user_id:     line[0..9].to_i,
    user_name:   line[10..54].strip,
    order_id:    line[55..64].to_i,
    product_id:  line[65..74].to_i,
    value:       line[75..86].strip.to_f,
    date:        Date.strptime(line[87..94], '%Y%m%d')
  }
end
```
Seguindo a documentação:
![image](https://github.com/user-attachments/assets/43eb7eb2-e9a2-4a3c-a06a-d32a83fde0c2)

Depois que já temos as informações corretas em formato de atributos, são feitas as inserções no banco, criando ou atualizando (se o registro já existe).

### Consultas

As consultas dos registros são feitas a partir de um GET realizado para a rota: ```path_name/api/v1/user_orders```.
Se a requisição for feita sem nenhum parâmetro adicional, o endpoint retorna o registro de todos os pedidos, separados por usuário:

https://github.com/user-attachments/assets/5a899124-ab2f-42bb-8835-0e3284aee034

Já as consultas por parâmetros podem ser feitas da seguinte forma:
1. Passando um `order_id`, e pesquisando por uma compra especifica
  
https://github.com/user-attachments/assets/bb285f92-3981-43ca-9319-881381a6c131

2. Passando `start_date` e `end_date`, e pesquisando por pedidos feitos no determinado range

https://github.com/user-attachments/assets/97825084-cdae-4b19-8f46-678848a51a67

A query de consulta é montada com base nos parâmetros passados, adicionado um `where` por `id` se existir o parâmetro `order_id`, e um `where` com `between` no caso das datas. Isso é feito em: ```app/controllers/api/v1/user_orders_controller.rb#filter```

A formatação dos dados fica por responsabilidade dos `Serializers`, definindo um atributo e podendo sobrescrever eles com um método do mesmo nome

