import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'cubit/payment_cubit.dart';
import 'cubit/payment_state.dart';
import '../../di/locator.dart';
import '../../data/datasources/payment_platform_datasource.dart';
@RoutePage()
class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage>
    with AutomaticKeepAliveClientMixin {
  @override
  bool get wantKeepAlive => true;

  final TextEditingController _amountController = TextEditingController();
  final TextEditingController _cardController = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  @override
  void dispose() {
    _amountController.dispose();
    _cardController.clear();
    _cardController.dispose();
    super.dispose();
  }

  Future<void> _handlePayment(BuildContext context) async {
    // 유효성 검사
    if (!_formKey.currentState!.validate()) {
      return;
    }

    final cubit = context.read<PaymentCubit>();
    final cardNumber = _cardController.text.replaceAll(RegExp(r'\s+'), '');

    await cubit.launchPayment(
      amount: _amountController.text.trim(),
      cardNumber: cardNumber,
    );

    // 결제 성공 시 카드번호 클리어
    if (mounted && context.read<PaymentCubit>().state.resultMessage.contains('성공')) {
      _cardController.clear();
    }
  }

  void _showMessage(BuildContext context, String message, {required bool isError}) {
    if (!mounted) return;

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: isError ? Colors.red : Colors.green,
        duration: const Duration(seconds: 2),
      ),
    );
  }

  void _showInstallDialog(BuildContext context) {
    if (!mounted) return;

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('결제 앱 미설치'),
        content: const Text('결제 앱이 설치되어 있지 않습니다.\n스토어로 이동하시겠습니까?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('취소'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
            },
            child: const Text('스토어 이동'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);

    return BlocProvider(
      create: (_) => PaymentCubit(sl<PaymentPlatformDatasource>()),
      child: BlocListener<PaymentCubit, PaymentState>(
        // 로딩이 완료될 때만 listener 실행
        listenWhen: (previous, current) {
          return previous.isLoading && !current.isLoading;
        },
        listener: (context, state) {
          // 결제 결과에 따른 액션
          if (state.resultMessage.contains('성공')) {
            _showMessage(context, '결제가 완료되었습니다', isError: false);
          } else if (state.resultMessage.contains('실패')) {
            _showMessage(context, '결제에 실패했습니다', isError: true);
          } else if (state.resultMessage.contains('미설치')) {
            _showInstallDialog(context);
          }
        },
        child: Scaffold(
          appBar: AppBar(
            title: const Text('결제'),
            elevation: 2,
          ),
          body: SingleChildScrollView(
            padding: const EdgeInsets.all(24.0),
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  _buildPaymentInfoCard(),
                  const SizedBox(height: 24),
                  _buildPaymentButton(),
                  const SizedBox(height: 32),
                  _buildResultCard(),
                  const SizedBox(height: 16),
                  _buildInfoCard(),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildPaymentInfoCard() {
    return BlocBuilder<PaymentCubit, PaymentState>(
      builder: (context, state) {
        return Card(
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      '결제 정보',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Row(
                      children: [
                        const Text('테스트 모드'),
                        Switch(
                          value: state.isTestMode,
                          onChanged: (value) {
                            context.read<PaymentCubit>().toggleTestMode(value);
                          },
                        ),
                      ],
                    ),
                  ],
                ),
                const SizedBox(height: 16),

                // 카드번호 입력
                TextFormField(
                  controller: _cardController,
                  keyboardType: TextInputType.number,
                  inputFormatters: [
                    FilteringTextInputFormatter.digitsOnly,
                    CardDigitsFormatter(maxDigits: 16),
                  ],
                  decoration: const InputDecoration(
                    labelText: '카드 번호',
                    hintText: '1234 5678 9012 3456',
                    border: OutlineInputBorder(),
                    counterText: '',
                  ),
                  enableSuggestions: false,
                  autocorrect: false,
                  validator: (value) => context.read<PaymentCubit>().validateCardNumber(value),
                ),
                const SizedBox(height: 12),

                // 금액 입력
                TextFormField(
                  controller: _amountController,
                  keyboardType: TextInputType.number,
                  inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                  decoration: const InputDecoration(
                    labelText: '결제 금액',
                    hintText: '10000',
                    prefixText: '₩ ',
                    border: OutlineInputBorder(),
                    suffixText: '원',
                  ),
                  validator: (value) => context.read<PaymentCubit>().validateAmount(value),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildPaymentButton() {
    return BlocBuilder<PaymentCubit, PaymentState>(
      builder: (context, state) {
        return ElevatedButton.icon(
          onPressed: state.isLoading ? null : () => _handlePayment(context),
          icon: state.isLoading
              ? const SizedBox(
            width: 20,
            height: 20,
            child: CircularProgressIndicator(
              strokeWidth: 2,
              color: Colors.white,
            ),
          )
              : const Icon(Icons.payment),
          label: Text(state.isLoading ? '처리 중...' : '결제하기'),
          style: ElevatedButton.styleFrom(
            padding: const EdgeInsets.symmetric(vertical: 16),
            textStyle: const TextStyle(fontSize: 16),
          ),
        );
      },
    );
  }

  Widget _buildResultCard() {
    return BlocBuilder<PaymentCubit, PaymentState>(
      builder: (context, state) {
        return Card(
          color: Colors.grey[100],
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  '결제 결과',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 12),
                Text(
                  state.resultMessage,
                  style: const TextStyle(fontSize: 14),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildInfoCard() {
    return BlocBuilder<PaymentCubit, PaymentState>(
      builder: (context, state) {
        return Card(
          color: state.isTestMode ? Colors.orange : Colors.blue,
          child: Padding(
            padding: const EdgeInsets.all(12.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  state.isTestMode ? '테스트 모드 활성화' : '보안 기능',
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  state.isTestMode
                      ? '• Mock 앱 없이 시뮬레이션\n'
                      '• 2초 후 자동 성공 응답\n'
                      '• 개발/테스트용'
                      : '• 민감정보 메모리 암호화(안드로이드 네이티브)\n'
                      '• 결제 데이터 자동 정리\n'
                      '• 앱 미설치 감지\n'
                      '• 타임아웃 처리',
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

/// 숫자 기준으로 최대 자릿수를 제한하면서 4자리마다 공백을 넣어주는 포매터
class CardDigitsFormatter extends TextInputFormatter {
  CardDigitsFormatter({this.maxDigits = 16}) : assert(maxDigits > 0);

  final int maxDigits;

  @override
  TextEditingValue formatEditUpdate(
      TextEditingValue oldValue,
      TextEditingValue newValue,
      ) {
    final digits = newValue.text.replaceAll(RegExp(r'\D'), '');
    final limited =
    digits.length > maxDigits ? digits.substring(0, maxDigits) : digits;

    final buf = StringBuffer();
    for (var i = 0; i < limited.length; i++) {
      if (i != 0 && i % 4 == 0) buf.write(' ');
      buf.write(limited[i]);
    }
    final formatted = buf.toString();

    return TextEditingValue(
      text: formatted,
      selection: TextSelection.collapsed(offset: formatted.length),
      composing: TextRange.empty,
    );
  }
}