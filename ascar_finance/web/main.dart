import 'package:web/web.dart' as web;

const defaultPercentPerMonth = 5.0;

void main() {
  final amountEl = web.document.querySelector('#amount')! as web.HTMLInputElement;
  final monthsEl = web.document.querySelector('#months')! as web.HTMLInputElement;
  final customMarkupEl =
      web.document.querySelector('#customMarkup')! as web.HTMLInputElement;
  final monthlyEl = web.document.querySelector('#monthly')! as web.HTMLSpanElement;
  final totalEl = web.document.querySelector('#total')! as web.HTMLSpanElement;

  void recalculate() {
    final amount = double.tryParse(amountEl.value) ?? 0;
    final months = int.tryParse(monthsEl.value) ?? 0;
    final percentPerMonth = percentFromInput(customMarkupEl.value);

    if (amount <= 0 || months <= 0) {
      monthlyEl.textContent = '—';
      totalEl.textContent = '—';
      return;
    }

    final markup = amount * (percentPerMonth / 100) * months;
    final total = amount + markup;
    final monthly = total / months;

    monthlyEl.textContent = formatRub(monthly);
    totalEl.textContent = formatRub(total);
  }

  for (final el in [amountEl, monthsEl, customMarkupEl]) {
    el.onInput.listen((_) => recalculate());
  }

  recalculate();
}

double percentFromInput(String raw) {
  final trimmed = raw.trim();
  if (trimmed.isEmpty) return defaultPercentPerMonth;
  return double.tryParse(trimmed) ?? defaultPercentPerMonth;
}

String formatRub(double value) {
  final n = value.round();
  final digits = n.abs().toString();
  final buf = StringBuffer();
  for (var i = 0; i < digits.length; i++) {
    if (i > 0 && (digits.length - i) % 3 == 0) {
      buf.write('\u00a0');
    }
    buf.write(digits[i]);
  }
  final sign = n < 0 ? '−' : '';
  return '$sign$buf ₽';
}
