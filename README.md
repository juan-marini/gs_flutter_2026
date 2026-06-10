# FarmEye — Agricultura de Precisao via Satelite

O FarmEye e uma plataforma mobile de monitoramento agricola que utiliza imagens multiespectrais do satelite Sentinel-2 da ESA para calcular o indice NDVI de cada fazenda, identificar anomalias na vegetacao e emitir alertas automaticos ao produtor rural. O app foi desenvolvido em Flutter e conta com quatro telas principais acessadas por uma barra de navegacao inferior: Inicio, Fazendas, Alertas e Sobre. A interface usa o verde como cor principal, transmitindo a conexao direta com o campo e a natureza.

Ao abrir o app o usuario chega na tela de visao geral, onde encontra um resumo completo da situacao de todas as propriedades monitoradas. Sao exibidos o total de fazendas cadastradas, a area total em hectares, o NDVI medio do conjunto e a quantidade de alertas abertos. Um grafico de barras verticais mostra a distribuicao das fazendas por status, divididas entre Saudavel, Atencao e Critico, com uma legenda explicando os intervalos de NDVI que definem cada categoria.

![Dashboard](imgs/image.png)

Na tela de fazendas o usuario ve a lista completa de todas as propriedades cadastradas. Cada card exibe o nome da fazenda, a cultura plantada, a area em hectares, o municipio e estado, e um badge colorido com o valor de NDVI e o status atual. Na parte superior ha chips de filtro por tipo de cultura, permitindo que o usuario veja rapidamente apenas as fazendas de soja, milho, algodao, cafe ou cana-de-acucar.

![Fazendas — Todas](imgs/image2.png)

Filtrando por Soja aparecem as fazendas com essa cultura, como a Fazenda Sao Bento com status Saudavel e NDVI de 0.72 e a Fazenda Cerrado Verde com status Critico e NDVI de 0.33, mostrando o contraste entre propriedades em bom estado e as que precisam de atencao urgente.

![Fazendas — Soja](imgs/image3.png)

Filtrando por Milho aparecem a Fazenda Boa Vista em situacao de Atencao com NDVI 0.53 e a Fazenda Nova Esperanca em situacao Saudavel com NDVI 0.61.

![Fazendas — Milho](imgs/image4.png)

Filtrando por Algodao aparece a Fazenda Santa Rita em situacao de Atencao com NDVI de 0.47, indicando que a vegetacao precisa de acompanhamento mais proximo.

![Fazendas — Algodao](imgs/image5.png)

Filtrando por Cafe aparece a Fazenda Tres Marias localizada em Patrocinio, Minas Gerais, com status Saudavel e NDVI de 0.69, indicando vegetacao densa e em bom estado.

![Fazendas — Cafe](imgs/image6.png)

Filtrando por Cana-de-acucar aparece a Fazenda Santa Cruz localizada em Aracatuba, Sao Paulo, com status de Atencao e NDVI de 0.50, sinalizando que a producao requer monitoramento.

![Fazendas — Cana-de-acucar](imgs/image7.png)

Ao tocar em qualquer card de fazenda o usuario e levado para a tela de detalhe daquela propriedade. A tela exibe o nome do responsavel, o municipio, o NDVI medio com uma barra de progresso colorida, e um card com as informacoes completas como cultura, area total e quantidade de areas monitoradas. Logo abaixo aparece o historico de leituras NDVI dividido por talhoes ou linhas, com a data de cada medicao e a classificacao da vegetacao encontrada naquela area.

![Detalhe da Fazenda](imgs/image8.png)

Na tela de alertas o usuario acompanha todas as notificacoes geradas automaticamente pelas leituras de satelite. Os alertas sao exibidos com icone de severidade, nivel de prioridade em badge colorido, nome da fazenda e area especifica, data do registro e uma descricao detalhada do problema identificado. Cada alerta tem um botao para marcar como resolvido, e e possivel filtrar por nivel de prioridade usando os chips no topo da tela.

![Alertas](imgs/image9.png)

Na tela Sobre o usuario encontra o contexto completo do projeto. A tela apresenta o logo do FarmEye, uma descricao de como o sistema usa imagens do satelite Sentinel-2 para calcular o NDVI e detectar anomalias com inteligencia artificial antes do dano se tornar visivel. Tambem explica o tema do projeto Global Solution FIAP 2026, relacionado a Industria Espacial e Economia Espacial, com alinhamento aos ODS 2, 9 e 13 da ONU, e lista os integrantes da equipe.

![Sobre o FarmEye](imgs/image10.png)
