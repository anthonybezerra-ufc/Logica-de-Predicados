% 1 - Predicados

% X esta em algum lugar a esquerda de Y
a_esquerda(X, Y, L) :-
    append(_, [X|Resto], L),
    member(Y, Resto).

% X esta em algum lugar a direita de Y
a_direita(X, Y, L) :-
    a_esquerda(Y, X, L).

% X esta EXATAMENTE a esquerda de Y (vizinhos, X vem antes de Y)
imediatamente_esquerda(X, Y, L) :-
    append(_, [X, Y|_], L).

% X esta EXATAMENTE a direita de Y (vizinhos, X vem depois de Y)
imediatamente_direita(X, Y, L) :-
    imediatamente_esquerda(Y, X, L).

% X e Y sao vizinhos, em qualquer ordem
ao_lado(X, Y, L) :-
    (   imediatamente_esquerda(X, Y, L)
    ;   imediatamente_esquerda(Y, X, L)
    ).

% Y esta em algum lugar ENTRE X e Z, nessa ordem  (X ... Y ... Z)
entre(X, Y, Z, L) :-
    a_esquerda(X, Y, L),
    a_esquerda(Y, Z, L).

% X esta em uma das pontas da fila
ponta(X, L) :-
    (   L = [X|_]
    ;   last(L, X)
    ).

% ---------- Valores de uma mesma coluna nunca se repetem ----------
% Funciona tambem com a lista parcialmente preenchida: variaveis ainda
% livres sao distintas entre si; so falha se dois valores JA conhecidos
% forem iguais.

todos_diferentes(L) :-
    forall(between(1, 6, I),
           (   maplist(arg(I), L, Valores),
               sort(Valores, SemRepeticao),
               length(Valores, N),
               length(SemRepeticao, N)
           )).

% 2 - Dicas com os predicados

resolve :-
    solucao(L),
    imprime(L).

% Lista lutador = [faixa, nome, luta, peso, altura,idade]


solucao(L) :-
    
% Fila é uma lista de listas
% Lista lutador = [faixa, nome, luta, peso, altura,idade]
    
    L = [lutador(_,_,_,_,_,_), lutador(_,_,_,_,_,_), lutador(_,_,_,_,_,_),
         lutador(_,_,_,_,_,_), lutador(_,_,_,_,_,_)],

    % - Dicas que ligam atributos diretmanete
    member(lutador(_,wanderlei, _, 80, _,    _), L),   % Wanderlei pesa 80 kg
    member(lutador(_,jose,      _, 60, _,    _), L),   % Jose e o mais leve (60 kg)
    member(lutador(branca, _, _, _,  1.80, _), L),   % Faixa Branca mede 1,80 m
    member(lutador(_,_,_, 70, 1.65, _), L),   % O mais baixo pesa 70 kg
    todos_diferentes(L),

    % - Posicao absoluta 
    ponta(lutador(_,_,_,_,_,40), L),                          % 40 anos esta numa ponta
    todos_diferentes(L),

    % - Vizinho imediato
    imediatamente_direita(lutador(_,wanderlei,_,_,_,_),       % Wanderlei logo a direita de Jose
                          lutador(_,jose,_,_,_,_), L),
    
    ao_lado(lutador(_,rodrigo,_,_,_,_),                       % Rodrigo ao lado de Jose
            lutador(_,jose,_,_,_,_), L),
    
    imediatamente_direita(lutador(_,_,karate,_,_,_),          % Karate logo a direita da Azul
                          lutador(azul,_,_,_,_,_), L),
    
    imediatamente_esquerda(lutador(_,_,karate,_,_,_),         % Karate logo a esquerda do Judo
                           lutador(_,_,judo,_,_,_), L),
    
    imediatamente_direita(lutador(_,_,_,75,_,_),              % 75 kg logo a direita do Judo
                          lutador(_,_,judo,_,_,_), L),
    
    imediatamente_esquerda(lutador(_,_,_,_,1.80,_),           % 1,80 logo a esquerda do 1,70
                           lutador(_,_,_,_,1.70,_), L),
    
    ao_lado(lutador(verde,_,_,_,_,_),                         % Verde ao lado do Kung Fu
            lutador(_,_,kungfu,_,_,_), L),
    ao_lado(lutador(_,_,_,_,_,30),                            % 30 anos ao lado da Azul
            lutador(azul,_,_,_,_,_), L),
    ao_lado(lutador(_,_,_,_,_,25),                            % 25 anos ao lado da Azul
            lutador(azul,_,_,_,_,_), L),
    todos_diferentes(L),

    % -"Entre" e "em algum lugar a esquerda/direita" ---
    entre(lutador(_,_,_,_,1.75,_),                            % Azul entre 1,75 e Kickboxing
          lutador(azul,_,_,_,_,_),
          lutador(_,_,kickboxing,_,_,_), L),
    entre(lutador(_,anderson,_,_,_,_),                        % Azul entre Anderson e Kickboxing
          lutador(azul,_,_,_,_,_),
          lutador(_,_,kickboxing,_,_,_), L),
    entre(lutador(_,_,_,_,1.75,_),                            % Azul entre 1,75 e 25 anos
          lutador(azul,_,_,_,_,_),
          lutador(_,_,_,_,_,25), L),
    entre(lutador(_,_,_,65,_,_),                              % Kung Fu entre 65 kg e 60 kg
          lutador(_,_,kungfu,_,_,_),
          lutador(_,_,_,60,_,_), L),
    a_direita(lutador(_,_,_,_,_,45),                          % O mais velho a direita da Vermelha
              lutador(vermelha,_,_,_,_,_), L),
    a_esquerda(lutador(azul,_,_,_,_,_),                       % Azul a esquerda do mais alto
               lutador(_,_,_,_,1.85,_), L),
    a_direita(lutador(_,_,_,_,1.85,_),                        % 1,85 a direita da Verde
              lutador(verde,_,_,_,_,_), L),
    todos_diferentes(L),

    % - Garantir que TODOS os valores de cada coluna aparecem
    % (cada coluna tem 5 valores possiveis para 5 lutadores, entao
    %  basta exigir que cada valor exista na fila)
    member(lutador(amarela,_,_,_,_,_), L),
    member(lutador(azul,_,_,_,_,_), L),
    member(lutador(branca,_,_,_,_,_), L),
    member(lutador(verde,_,_,_,_,_), L),
    member(lutador(vermelha,_,_,_,_,_), L),
    member(lutador(_,anderson,_,_,_,_), L),
    member(lutador(_,jose,_,_,_,_), L),
    member(lutador(_,pedro,_,_,_,_), L),
    member(lutador(_,rodrigo,_,_,_,_), L),
    member(lutador(_,wanderlei,_,_,_,_), L),
    member(lutador(_,_,judo,_,_,_), L),
    member(lutador(_,_,karate,_,_,_), L),
    member(lutador(_,_,kickboxing,_,_,_), L),
    member(lutador(_,_,kungfu,_,_,_), L),
    member(lutador(_,_,taekwondo,_,_,_), L),
    member(lutador(_,_,_,60,_,_), L),
    member(lutador(_,_,_,65,_,_), L),
    member(lutador(_,_,_,70,_,_), L),
    member(lutador(_,_,_,75,_,_), L),
    member(lutador(_,_,_,80,_,_), L),
    member(lutador(_,_,_,_,1.65,_), L),
    member(lutador(_,_,_,_,1.70,_), L),
    member(lutador(_,_,_,_,1.75,_), L),
    member(lutador(_,_,_,_,1.80,_), L),
    member(lutador(_,_,_,_,1.85,_), L),
    member(lutador(_,_,_,_,_,25), L),
    member(lutador(_,_,_,_,_,30), L),
    member(lutador(_,_,_,_,_,35), L),
    member(lutador(_,_,_,_,_,40), L),
    member(lutador(_,_,_,_,_,45), L),
    todos_diferentes(L).

% 3 - função para formatar a saida

imprime(L) :-
    format("~w~t~12|~w~t~24|~w~t~38|~w~t~46|~w~t~54|~w~n",
           [faixa, nome, luta, peso, altura, idade]),
    forall(member(lutador(F,N,Lu,P,A,I), L),
           format("~w~t~12|~w~t~24|~w~t~38|~w kg~t~46|~w m~t~54|~w anos~n",
                  [F,N,Lu,P,A,I])).
