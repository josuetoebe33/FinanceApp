import '../database.dart';

class TotalSaldoTable extends SupabaseTable<TotalSaldoRow> {
  @override
  String get tableName => 'total_saldo';

  @override
  TotalSaldoRow createRow(Map<String, dynamic> data) => TotalSaldoRow(data);
}

class TotalSaldoRow extends SupabaseDataRow {
  TotalSaldoRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => TotalSaldoTable();

  double? get saldo => getField<double>('saldo');
  set saldo(double? value) => setField<double>('saldo', value);

  String? get userId => getField<String>('user_id');
  set userId(String? value) => setField<String>('user_id', value);

  double? get entrada => getField<double>('entrada');
  set entrada(double? value) => setField<double>('entrada', value);

  double? get saida => getField<double>('saida');
  set saida(double? value) => setField<double>('saida', value);
}
