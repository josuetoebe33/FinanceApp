import '../database.dart';

class TotalEntradaTable extends SupabaseTable<TotalEntradaRow> {
  @override
  String get tableName => 'total_entrada';

  @override
  TotalEntradaRow createRow(Map<String, dynamic> data) => TotalEntradaRow(data);
}

class TotalEntradaRow extends SupabaseDataRow {
  TotalEntradaRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => TotalEntradaTable();

  String? get userId => getField<String>('user_id');
  set userId(String? value) => setField<String>('user_id', value);

  double? get valor => getField<double>('valor');
  set valor(double? value) => setField<double>('valor', value);
}
