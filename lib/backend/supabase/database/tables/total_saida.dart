import '../database.dart';

class TotalSaidaTable extends SupabaseTable<TotalSaidaRow> {
  @override
  String get tableName => 'total_saida';

  @override
  TotalSaidaRow createRow(Map<String, dynamic> data) => TotalSaidaRow(data);
}

class TotalSaidaRow extends SupabaseDataRow {
  TotalSaidaRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => TotalSaidaTable();

  String? get userId => getField<String>('user_id');
  set userId(String? value) => setField<String>('user_id', value);

  double? get valor => getField<double>('valor');
  set valor(double? value) => setField<double>('valor', value);
}
