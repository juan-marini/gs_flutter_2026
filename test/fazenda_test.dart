import 'package:flutter_test/flutter_test.dart';
import 'package:farmeye/models/fazenda.dart';

void main() {
  group('StatusFazenda.fromNdvi', () {
    test('ndvi >= 0.6 deve retornar saudavel', () {
      expect(StatusFazenda.fromNdvi(0.6), StatusFazenda.saudavel);
      expect(StatusFazenda.fromNdvi(0.75), StatusFazenda.saudavel);
      expect(StatusFazenda.fromNdvi(1.0), StatusFazenda.saudavel);
    });

    test('ndvi >= 0.4 e < 0.6 deve retornar atencao', () {
      expect(StatusFazenda.fromNdvi(0.4), StatusFazenda.atencao);
      expect(StatusFazenda.fromNdvi(0.5), StatusFazenda.atencao);
      expect(StatusFazenda.fromNdvi(0.59), StatusFazenda.atencao);
    });

    test('ndvi < 0.4 deve retornar critico', () {
      expect(StatusFazenda.fromNdvi(0.39), StatusFazenda.critico);
      expect(StatusFazenda.fromNdvi(0.2), StatusFazenda.critico);
      expect(StatusFazenda.fromNdvi(0.0), StatusFazenda.critico);
    });
  });

  group('Fazenda.status', () {
    test('fazenda com ndviMedio 0.72 deve ser saudavel', () {
      const fazenda = Fazenda(
        id: '1',
        nome: 'Teste',
        produtor: 'Produtor',
        municipio: 'Cidade',
        uf: 'SP',
        areaHectares: 100.0,
        cultura: 'Soja',
        ndviMedio: 0.72,
        areas: ['Área 1'],
      );
      expect(fazenda.status, StatusFazenda.saudavel);
    });

    test('fazenda com ndviMedio 0.33 deve ser critico', () {
      const fazenda = Fazenda(
        id: '2',
        nome: 'Teste Critico',
        produtor: 'Produtor',
        municipio: 'Cidade',
        uf: 'GO',
        areaHectares: 500.0,
        cultura: 'Soja',
        ndviMedio: 0.33,
        areas: ['Quadrante I'],
      );
      expect(fazenda.status, StatusFazenda.critico);
    });
  });

  group('Fazenda.copyWith', () {
    test('copyWith deve atualizar apenas o ndviMedio', () {
      const original = Fazenda(
        id: '1',
        nome: 'Original',
        produtor: 'Produtor',
        municipio: 'Cidade',
        uf: 'MT',
        areaHectares: 200.0,
        cultura: 'Milho',
        ndviMedio: 0.65,
        areas: ['Norte'],
      );
      final atualizado = original.copyWith(ndviMedio: 0.35);
      expect(atualizado.ndviMedio, 0.35);
      expect(atualizado.nome, original.nome);
      expect(atualizado.id, original.id);
      expect(atualizado.status, StatusFazenda.critico);
    });
  });
}
