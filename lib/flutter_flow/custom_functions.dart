import 'dart:convert';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:timeago/timeago.dart' as timeago;
import 'lat_lng.dart';
import 'place.dart';
import 'uploaded_file.dart';
import '/backend/supabase/supabase.dart';
import '/auth/supabase_auth/auth_util.dart';

double? tranformaEmReais(String? valor) {
  // a função deve receber um valor que atenda a esse regex: ^R?\$?\s?\d{1,3}(\.\d{3})*(,\d{2})?$ , retirar R$, retirar todos os pontos, trocar a virgula por ponto.

  if (valor == null) return null;
  final regex =
      RegExp(r'^R?\$?\s?(?:\d+(?:,\d{2})?|\d{1,3}(?:\.\d{3})+(?:,\d{2})?)$');
  if (!regex.hasMatch(valor)) return null;

  // Remove 'R$', spaces, and dots
  String cleanedValue = valor.replaceAll(RegExp(r'R\$|\s|\.'), '');

  // Replace comma with dot
  cleanedValue = cleanedValue.replaceAll(',', '.');

  return double.tryParse(cleanedValue);
}

String? mostraReais(String? valor) {
  // função deve trocar ponto por virgula e a cada milhar, colocar um ponto
  if (valor == null) return null;

  // Replace comma with dot for parsing
  valor = valor.replaceAll('.', ',');

  if (!valor.contains(',')) {
    valor += ',00';
  }
  return valor;
}
