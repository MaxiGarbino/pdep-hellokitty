%1

%bebida(nombre,temperatura,tamaño).
%pasteleria(nombre,capas,ingerdientes).
%merchandising(nombre,persona).
pedido(kuromi,bebida(mocca,frio,chico)).
pedido(kuromi,pasteleria(torta,2,[chocolate,crema])).
pedido(melody,bebida(latte,caliente,grande)).
pedido(melody,pasteleria(torta,1,[frutilla,cereza,vainilla,crema])).
pedido(cinnamoroll,pasteleria(cinnamonRoll,1,[canela,crema,vainilla])).
pedido(pompompurin,bebida(cafeConLeche,caliente,chico)).
pedido(chococat,pasteleria(torta,3,[chocolate])).
pedido(dearDaniel,bebida(matchaLatteLabubu,caliente,grande)).
pedido(dearDaniel,pasteleria(torta,3,[anana,durazno,vainilla])).
pedido(badtzMaru,bebida(cafeNegro,caliente,mediano)).
pedido(keroppi,agua).
pedido(cinnamoroll,merchandising(taza,cinnamoroll)).
pedido(dearDaniel,merchandising(taza,helloKitty)).

%2

precio(bebida(_,_,chico),4000).
precio(bebida(_,_,mediano),6000).
precio(bebida(_,_,grande),8000).
precio(agua,0).
precio(pasteleria(_,Capas,Sabores),Precio):-
    length(Sabores,CantSabores),
    Precio is 2000 * Capas + 800 * Sabores.
precio(merchandising(_,Pj),6000):-
    pedido(_,merchandising(_,Pj)),
    Pj \= helloKitty,
    Pj \= kuromi.
precio(merchandising(_,helloKitty),8000).
precio(merchandising(_,kuromi),8000).

%3
cantComprado(Cliente,CantidadPedidos):-
    pedido(Cliente,_),
    findall(Pedido,pedido(Cliente,Pedido),Pedidos),
    length(Pedidos,CantidadPedidos).

%4
noCrema(Cliente):-
    pedido(Cliente,pasteleria(_,_,Ingredientes)),
    not(member(crema,Ingredientes)).

%5
precioPedido(Cliente,Precio):-
    pedido(Cliente,Pedido),
    precio(Pedido,Precio).
clienteCaro(Cliente):-
    preciosPedidosCliente(Cliente,Precio),
    Precio > 6500.

preciosPedidosCliente(Cliente,SumaPrecios):-
    pedido(Cliente,_),
    findall(Precio,precioPedido(Cliente,Precio),Precios),
    sumlist(Precios,SumaPrecios).
%6

clienteMasCaro(Cliente):-
    preciosPedidosCliente(Cliente,SumaPrecios),
    forall(preciosPedidosCliente(Cliente2,SumaPrecios2),SumaPrecios >= SumaPrecios2).    