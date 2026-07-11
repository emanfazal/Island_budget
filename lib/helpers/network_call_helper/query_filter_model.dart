class QueryFilterModel {
  final String field;
  final String operator; // e.g. 'isEqualTo', 'whereIn', 'arrayContains'
  final dynamic value;

  QueryFilterModel({
    required this.field,
    required this.operator,
    required this.value,
  });
}
