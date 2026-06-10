import '../models/fazenda.dart';
import '../models/leitura_ndvi.dart';
import '../models/alerta.dart';

// ── Fazendas ────────────────────────────────────────────────────────────────

const _fazenda1 = Fazenda(
  id: '1',
  nome: 'Fazenda São Bento',
  produtor: 'Carlos Eduardo Souza',
  municipio: 'Sorriso',
  uf: 'MT',
  areaHectares: 1250.0,
  cultura: 'Soja',
  ndviMedio: 0.72,
  areas: ['Talhão Norte', 'Talhão Sul', 'Talhão Leste', 'Talhão Oeste'],
);

const _fazenda2 = Fazenda(
  id: '2',
  nome: 'Fazenda Boa Vista',
  produtor: 'Marcos Antônio Ferreira',
  municipio: 'Rondonópolis',
  uf: 'MT',
  areaHectares: 830.0,
  cultura: 'Milho',
  ndviMedio: 0.53,
  areas: ['Área Principal', 'Área Secundária', 'Área Norte'],
);

const _fazenda3 = Fazenda(
  id: '3',
  nome: 'Fazenda Santa Rita',
  produtor: 'Ana Paula Rodrigues',
  municipio: 'Barreiras',
  uf: 'BA',
  areaHectares: 2100.0,
  cultura: 'Algodão',
  ndviMedio: 0.47,
  areas: ['Bloco 01', 'Bloco 02', 'Bloco 03', 'Bloco 04', 'Bloco 05'],
);

const _fazenda4 = Fazenda(
  id: '4',
  nome: 'Fazenda Três Marias',
  produtor: 'Roberto Alves Mendes',
  municipio: 'Patrocínio',
  uf: 'MG',
  areaHectares: 340.0,
  cultura: 'Café',
  ndviMedio: 0.69,
  areas: ['Variedade Catuaí', 'Variedade Bourbon', 'Variedade Obatã'],
);

const _fazenda5 = Fazenda(
  id: '5',
  nome: 'Fazenda Cerrado Verde',
  produtor: 'Luciana Costa Lima',
  municipio: 'Rio Verde',
  uf: 'GO',
  areaHectares: 1870.0,
  cultura: 'Soja',
  ndviMedio: 0.33,
  areas: ['Quadrante I', 'Quadrante II', 'Quadrante III'],
);

const _fazenda6 = Fazenda(
  id: '6',
  nome: 'Fazenda Nova Esperança',
  produtor: 'José Henrique Paiva',
  municipio: 'Dourados',
  uf: 'MS',
  areaHectares: 920.0,
  cultura: 'Milho',
  ndviMedio: 0.61,
  areas: ['Setor A', 'Setor B', 'Setor C'],
);

const _fazenda7 = Fazenda(
  id: '7',
  nome: 'Fazenda Santa Cruz',
  produtor: 'Patricia Oliveira Nunes',
  municipio: 'Araçatuba',
  uf: 'SP',
  areaHectares: 760.0,
  cultura: 'Cana-de-açúcar',
  ndviMedio: 0.50,
  areas: ['Linha 1', 'Linha 2', 'Linha 3', 'Linha 4'],
);

List<Fazenda> getAllFazendas() {
  return [
    _fazenda1,
    _fazenda2,
    _fazenda3,
    _fazenda4,
    _fazenda5,
    _fazenda6,
    _fazenda7,
  ];
}

List<Fazenda> getFazendasByCultura(String cultura) {
  return getAllFazendas().where((f) => f.cultura == cultura).toList();
}

// ── Leituras NDVI ────────────────────────────────────────────────────────────

List<LeituraNdvi> getAllLeituras() {
  return [
    // Fazenda São Bento
    LeituraNdvi(id: 'l01', fazendaId: '1', area: 'Talhão Norte', data: DateTime(2025, 5, 15), valor: 0.75),
    LeituraNdvi(id: 'l02', fazendaId: '1', area: 'Talhão Sul', data: DateTime(2025, 5, 15), valor: 0.68),
    LeituraNdvi(id: 'l03', fazendaId: '1', area: 'Talhão Leste', data: DateTime(2025, 5, 15), valor: 0.74),
    LeituraNdvi(id: 'l04', fazendaId: '1', area: 'Talhão Oeste', data: DateTime(2025, 5, 15), valor: 0.61),
    LeituraNdvi(id: 'l05', fazendaId: '1', area: 'Talhão Norte', data: DateTime(2025, 4, 1), valor: 0.69),

    // Fazenda Boa Vista
    LeituraNdvi(id: 'l06', fazendaId: '2', area: 'Área Principal', data: DateTime(2025, 5, 10), valor: 0.57),
    LeituraNdvi(id: 'l07', fazendaId: '2', area: 'Área Secundária', data: DateTime(2025, 5, 10), valor: 0.48),
    LeituraNdvi(id: 'l08', fazendaId: '2', area: 'Área Norte', data: DateTime(2025, 5, 10), valor: 0.55),
    LeituraNdvi(id: 'l09', fazendaId: '2', area: 'Área Principal', data: DateTime(2025, 4, 15), valor: 0.62),

    // Fazenda Santa Rita
    LeituraNdvi(id: 'l10', fazendaId: '3', area: 'Bloco 01', data: DateTime(2025, 5, 8), valor: 0.52),
    LeituraNdvi(id: 'l11', fazendaId: '3', area: 'Bloco 02', data: DateTime(2025, 5, 8), valor: 0.49),
    LeituraNdvi(id: 'l12', fazendaId: '3', area: 'Bloco 03', data: DateTime(2025, 5, 8), valor: 0.38),
    LeituraNdvi(id: 'l13', fazendaId: '3', area: 'Bloco 04', data: DateTime(2025, 5, 8), valor: 0.51),
    LeituraNdvi(id: 'l14', fazendaId: '3', area: 'Bloco 05', data: DateTime(2025, 5, 8), valor: 0.44),

    // Fazenda Três Marias
    LeituraNdvi(id: 'l15', fazendaId: '4', area: 'Variedade Catuaí', data: DateTime(2025, 5, 12), valor: 0.71),
    LeituraNdvi(id: 'l16', fazendaId: '4', area: 'Variedade Bourbon', data: DateTime(2025, 5, 12), valor: 0.63),
    LeituraNdvi(id: 'l17', fazendaId: '4', area: 'Variedade Obatã', data: DateTime(2025, 5, 12), valor: 0.72),
    LeituraNdvi(id: 'l18', fazendaId: '4', area: 'Variedade Catuaí', data: DateTime(2025, 4, 5), valor: 0.66),

    // Fazenda Cerrado Verde
    LeituraNdvi(id: 'l19', fazendaId: '5', area: 'Quadrante I', data: DateTime(2025, 5, 20), valor: 0.28),
    LeituraNdvi(id: 'l20', fazendaId: '5', area: 'Quadrante II', data: DateTime(2025, 5, 20), valor: 0.35),
    LeituraNdvi(id: 'l21', fazendaId: '5', area: 'Quadrante III', data: DateTime(2025, 5, 20), valor: 0.37),
    LeituraNdvi(id: 'l22', fazendaId: '5', area: 'Quadrante I', data: DateTime(2025, 4, 10), valor: 0.52),

    // Fazenda Nova Esperança
    LeituraNdvi(id: 'l23', fazendaId: '6', area: 'Setor A', data: DateTime(2025, 5, 14), valor: 0.65),
    LeituraNdvi(id: 'l24', fazendaId: '6', area: 'Setor B', data: DateTime(2025, 5, 14), valor: 0.59),
    LeituraNdvi(id: 'l25', fazendaId: '6', area: 'Setor C', data: DateTime(2025, 5, 14), valor: 0.60),

    // Fazenda Santa Cruz
    LeituraNdvi(id: 'l26', fazendaId: '7', area: 'Linha 1', data: DateTime(2025, 5, 6), valor: 0.55),
    LeituraNdvi(id: 'l27', fazendaId: '7', area: 'Linha 2', data: DateTime(2025, 5, 6), valor: 0.41),
    LeituraNdvi(id: 'l28', fazendaId: '7', area: 'Linha 3', data: DateTime(2025, 5, 6), valor: 0.52),
    LeituraNdvi(id: 'l29', fazendaId: '7', area: 'Linha 4', data: DateTime(2025, 5, 6), valor: 0.54),
  ];
}

List<LeituraNdvi> getLeiturasByFazenda(String fazendaId) {
  return getAllLeituras().where((l) => l.fazendaId == fazendaId).toList();
}

// ── Alertas ──────────────────────────────────────────────────────────────────

List<Alerta> getAllAlertas() {
  return [
    Alerta(
      id: 'a1',
      fazendaNome: 'Fazenda Cerrado Verde',
      area: 'Quadrante I',
      titulo: 'Condição Crítica Detectada',
      descricao: 'NDVI caiu para 0.28 — possível seca severa ou praga de larga escala. Intervenção urgente recomendada.',
      severidade: SeveridadeAlerta.alta,
      data: DateTime(2025, 5, 22),
    ),
    Alerta(
      id: 'a2',
      fazendaNome: 'Fazenda São Bento',
      area: 'Talhão Oeste',
      titulo: 'Queda Brusca de NDVI',
      descricao: 'Redução de 0.71 para 0.61 em 45 dias. Monitorar possível estresse hídrico ou ataque localizado de pragas.',
      severidade: SeveridadeAlerta.alta,
      data: DateTime(2025, 5, 20),
    ),
    Alerta(
      id: 'a3',
      fazendaNome: 'Fazenda Santa Rita',
      area: 'Bloco 03',
      titulo: 'Desenvolvimento de Praga Suspeito',
      descricao: 'Padrão irregular de reflectância no Bloco 03 indica possível infestação de lagartas. Vistoria presencial indicada.',
      severidade: SeveridadeAlerta.media,
      data: DateTime(2025, 5, 18),
    ),
    Alerta(
      id: 'a4',
      fazendaNome: 'Fazenda Boa Vista',
      area: 'Área Secundária',
      titulo: 'Área com Baixa Cobertura Vegetal',
      descricao: 'NDVI de 0.48 abaixo da média histórica para a cultura do milho nesta fase de crescimento.',
      severidade: SeveridadeAlerta.media,
      data: DateTime(2025, 5, 12),
    ),
    Alerta(
      id: 'a5',
      fazendaNome: 'Fazenda Santa Cruz',
      area: 'Linha 2',
      titulo: 'NDVI Abaixo do Esperado',
      descricao: 'Leitura de 0.41 está abaixo do padrão esperado para cana-de-açúcar no período. Verificar irrigação.',
      severidade: SeveridadeAlerta.baixa,
      data: DateTime(2025, 5, 8),
    ),
    Alerta(
      id: 'a6',
      fazendaNome: 'Fazenda Três Marias',
      area: 'Variedade Bourbon',
      titulo: 'Anomalia de Reflectância',
      descricao: 'Variação pontual detectada na imagem Sentinel-2. Verificação confirmou sombreamento por nuvem — sem ação necessária.',
      severidade: SeveridadeAlerta.baixa,
      data: DateTime(2025, 4, 28),
      resolvido: true,
    ),
    Alerta(
      id: 'a7',
      fazendaNome: 'Fazenda Nova Esperança',
      area: 'Setor B',
      titulo: 'Leve Redução de Vigor',
      descricao: 'Setor B apresentou NDVI 0.59, ligeiramente inferior ao Setor A (0.65). Acompanhar nas próximas leituras.',
      severidade: SeveridadeAlerta.baixa,
      data: DateTime(2025, 5, 16),
    ),
  ];
}
