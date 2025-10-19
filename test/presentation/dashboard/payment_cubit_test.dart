import 'package:flutter_test/flutter_test.dart';
import 'package:bloc_test/bloc_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:cubit_basic/presentation/dashboard/cubit/payment_cubit.dart';
import 'package:cubit_basic/presentation/dashboard/cubit/payment_state.dart';
import 'package:cubit_basic/data/datasources/payment_platform_datasource.dart';
import 'package:cubit_basic/data/models/payment_result_dto.dart';

// Mock 클래스
class MockPaymentPlatformDatasource extends Mock
    implements PaymentPlatformDatasource {}

void main() {
  late PaymentCubit cubit;
  late MockPaymentPlatformDatasource mockDatasource;

  setUp(() {
    mockDatasource = MockPaymentPlatformDatasource();
    cubit = PaymentCubit(mockDatasource);
  });

  setUpAll(() {
    // registerFallbackValue 등록
    registerFallbackValue(
      PaymentRequestDto(
        amount: '10000',
        orderId: 'ORDER_123',
        productName: '테스트 상품',
        testMode: false,
        cardNumber: '1234567890123456',
      ),
    );
  });

  tearDown(() {
    cubit.close();
  });

  group('PaymentCubit', () {
    test('initial state should have default values', () {
      // assert
      expect(cubit.state.resultMessage, '결제 대기 중');
      expect(cubit.state.isLoading, false);
      expect(cubit.state.isTestMode, false);
    });

    group('toggleTestMode', () {
      blocTest<PaymentCubit, PaymentState>(
        'emits state with isTestMode true when toggled on',
        build: () => cubit,
        act: (cubit) => cubit.toggleTestMode(true),
        expect: () => [
          const PaymentState(
            resultMessage: '결제 대기 중',
            isLoading: false,
            isTestMode: true,
          ),
        ],
      );

      blocTest<PaymentCubit, PaymentState>(
        'emits state with isTestMode false when toggled off',
        build: () => cubit,
        seed: () => const PaymentState(isTestMode: true),
        act: (cubit) => cubit.toggleTestMode(false),
        expect: () => [
          const PaymentState(
            resultMessage: '결제 대기 중',
            isLoading: false,
            isTestMode: false,
          ),
        ],
      );
    });

    group('launchPayment', () {
      const tAmount = '10000';
      const tCardNumber = '1234567890123456';

      blocTest<PaymentCubit, PaymentState>(
        'emits loading and success states when payment succeeds',
        build: () {
          final fixedMs = DateTime.parse('2025-01-01T00:00:00Z').millisecondsSinceEpoch;
          when(() => mockDatasource.processPayment(any())).thenAnswer(
                (_) async => PaymentResultDto(
              status: 'SUCCESS',
              message: '결제가 승인되었습니다',
              approvalNumber: 'APPR_12345678',
              timestamp: fixedMs,
            ),
          );
          return cubit;
        },
        act: (cubit) => cubit.launchPayment(
          amount: tAmount,
          cardNumber: tCardNumber,
        ),
        expect: () => [
          const PaymentState(
            resultMessage: '결제 앱 실행 중...',
            isLoading: true,
            isTestMode: false,
          ),
          predicate<PaymentState>((state) {
            return !state.isLoading &&
                state.resultMessage.contains('결제 성공') &&
                state.resultMessage.contains('승인번호: APPR_12345678');
          }),
        ],
        verify: (_) {
          verify(() => mockDatasource.processPayment(any())).called(1);
        },
      );

      blocTest<PaymentCubit, PaymentState>(
        'emits loading and cancelled states when user cancels payment',
        build: () {
          when(() => mockDatasource.processPayment(any())).thenAnswer(
                (_) async => const PaymentResultDto(
              status: 'CANCELLED',
              message: '사용자가 취소했습니다',
            ),
          );
          return cubit;
        },
        act: (cubit) => cubit.launchPayment(
          amount: tAmount,
          cardNumber: tCardNumber,
        ),
        expect: () => [
          const PaymentState(
            resultMessage: '결제 앱 실행 중...',
            isLoading: true,
            isTestMode: false,
          ),
          const PaymentState(
            resultMessage: '결제 취소\n사용자가 결제를 취소했습니다',
            isLoading: false,
            isTestMode: false,
          ),
        ],
      );

      blocTest<PaymentCubit, PaymentState>(
        'emits loading and failed states when payment fails',
        build: () {
          when(() => mockDatasource.processPayment(any())).thenAnswer(
                (_) async => const PaymentResultDto(
              status: 'FAILED',
              message: '카드 승인이 거부되었습니다',
            ),
          );
          return cubit;
        },
        act: (cubit) => cubit.launchPayment(
          amount: tAmount,
          cardNumber: tCardNumber,
        ),
        expect: () => [
          const PaymentState(
            resultMessage: '결제 앱 실행 중...',
            isLoading: true,
            isTestMode: false,
          ),
          const PaymentState(
            resultMessage: '결제 실패\n카드 승인이 거부되었습니다',
            isLoading: false,
            isTestMode: false,
          ),
        ],
      );

      blocTest<PaymentCubit, PaymentState>(
        'emits loading and error states when app is not installed',
        build: () {
          when(() => mockDatasource.processPayment(any())).thenAnswer(
                (_) async => const PaymentResultDto(
              status: 'ERROR',
              message: '결제 앱이 설치되어 있지 않습니다',
              errorCode: 'APP_NOT_INSTALLED',
            ),
          );
          return cubit;
        },
        act: (cubit) => cubit.launchPayment(
          amount: tAmount,
          cardNumber: tCardNumber,
        ),
        expect: () => [
          const PaymentState(
            resultMessage: '결제 앱 실행 중...',
            isLoading: true,
            isTestMode: false,
          ),
          const PaymentState(
            resultMessage: '결제 앱 미설치\n결제 앱이 설치되어 있지 않습니다',
            isLoading: false,
            isTestMode: false,
          ),
        ],
      );

      blocTest<PaymentCubit, PaymentState>(
        'emits loading and error states when timeout occurs',
        build: () {
          when(() => mockDatasource.processPayment(any())).thenAnswer(
                (_) async => const PaymentResultDto(
              status: 'ERROR',
              message: '시간 초과',
              errorCode: 'TIMEOUT',
            ),
          );
          return cubit;
        },
        act: (cubit) => cubit.launchPayment(
          amount: tAmount,
          cardNumber: tCardNumber,
        ),
        expect: () => [
          const PaymentState(
            resultMessage: '결제 앱 실행 중...',
            isLoading: true,
            isTestMode: false,
          ),
          const PaymentState(
            resultMessage: '시간 초과\n결제 앱 응답을 받지 못했습니다',
            isLoading: false,
            isTestMode: false,
          ),
        ],
      );

      blocTest<PaymentCubit, PaymentState>(
        'emits error state when exception occurs',
        build: () {
          when(() => mockDatasource.processPayment(any()))
              .thenThrow(Exception('네트워크 오류'));
          return cubit;
        },
        act: (cubit) => cubit.launchPayment(
          amount: tAmount,
          cardNumber: tCardNumber,
        ),
        expect: () => [
          const PaymentState(
            resultMessage: '결제 앱 실행 중...',
            isLoading: true,
            isTestMode: false,
          ),
          predicate<PaymentState>((state) {
            return !state.isLoading &&
                state.resultMessage.contains('오류 발생') &&
                state.resultMessage.contains('네트워크 오류');
          }),
        ],
      );

      blocTest<PaymentCubit, PaymentState>(
        'works correctly in test mode',
        build: () {
          final fixedMs = DateTime.parse('2025-01-01T00:00:00Z').millisecondsSinceEpoch;
          when(() => mockDatasource.processPayment(any())).thenAnswer(
                (_) async => PaymentResultDto(
              status: 'SUCCESS',
              message: '테스트 결제 성공',
              approvalNumber: 'TEST_APPR',
              timestamp: fixedMs,
            ),
          );
          return cubit;
        },
        seed: () => const PaymentState(isTestMode: true),
        act: (cubit) => cubit.launchPayment(
          amount: tAmount,
          cardNumber: tCardNumber,
        ),
        expect: () => [
          const PaymentState(
            resultMessage: '결제 앱 실행 중...',
            isLoading: true,
            isTestMode: true,
          ),
          predicate<PaymentState>((state) {
            return !state.isLoading &&
                state.isTestMode &&
                state.resultMessage.contains('결제 성공');
          }),
        ],
      );
    });

    group('validateAmount', () {
      test('returns null for valid amount', () {
        // act
        final result = cubit.validateAmount('10000');

        // assert
        expect(result, null);
      });

      test('returns error message for null input', () {
        // act
        final result = cubit.validateAmount(null);

        // assert
        expect(result, '결제 금액을 입력해주세요');
      });

      test('returns error message for empty input', () {
        // act
        final result = cubit.validateAmount('');

        // assert
        expect(result, '결제 금액을 입력해주세요');
      });

      test('returns error message for non-numeric input', () {
        // act
        final result = cubit.validateAmount('abc');

        // assert
        expect(result, '올바른 금액을 입력해주세요');
      });

      test('returns error message for zero amount', () {
        // act
        final result = cubit.validateAmount('0');

        // assert
        expect(result, '올바른 금액을 입력해주세요');
      });

      test('returns error message for negative amount', () {
        // act
        final result = cubit.validateAmount('-1000');

        // assert
        expect(result, '올바른 금액을 입력해주세요');
      });
    });

    group('validateCardNumber', () {
      test('returns null for valid 16-digit card number', () {
        // act
        final result = cubit.validateCardNumber('1234567890123456');

        // assert
        expect(result, null);
      });

      test('returns null for valid card number with spaces', () {
        // act
        final result = cubit.validateCardNumber('1234 5678 9012 3456');

        // assert
        expect(result, null);
      });

      test('returns null for 14-digit card number', () {
        // act
        final result = cubit.validateCardNumber('12345678901234');

        // assert
        expect(result, null);
      });

      test('returns null for 19-digit card number', () {
        // act
        final result = cubit.validateCardNumber('1234567890123456789');

        // assert
        expect(result, null);
      });

      test('returns error message for null input', () {
        // act
        final result = cubit.validateCardNumber(null);

        // assert
        expect(result, '카드번호를 입력해주세요');
      });

      test('returns error message for empty input', () {
        // act
        final result = cubit.validateCardNumber('');

        // assert
        expect(result, '카드번호를 입력해주세요');
      });

      test('returns error message for too short card number', () {
        // act
        final result = cubit.validateCardNumber('12345678901');

        // assert
        expect(result, '올바른 카드번호를 입력해주세요 (14-19자리)');
      });

      test('returns error message for too long card number', () {
        // act
        final result = cubit.validateCardNumber('12345678901234567890');

        // assert
        expect(result, '올바른 카드번호를 입력해주세요 (14-19자리)');
      });

      test('returns error message for non-numeric input', () {
        // act
        final result = cubit.validateCardNumber('1234abcd5678efgh');

        // assert
        expect(result, '카드번호는 숫자만 입력 가능합니다');
      });
    });

    group('getPaymentHistory', () {
      test('returns PaymentResult when transaction exists', () async {
        // arrange
        const tTransactionId = 'TXN_123';
        final fixedMs = DateTime.parse('2025-01-01T00:00:00Z').millisecondsSinceEpoch;

        final tDto = PaymentResultDto(
          status: 'SUCCESS',
          message: '결제 완료',
          approvalNumber: 'APPR_123',
          timestamp: fixedMs,
        );

        when(() => mockDatasource.getPaymentInfo(tTransactionId))
            .thenAnswer((_) async => tDto);

        // act
        final result = await cubit.getPaymentHistory(tTransactionId);

        // assert
        expect(result, isNotNull);
        expect(result!.isSuccess, true);
        expect(result.approvalNumber, 'APPR_123');
        verify(() => mockDatasource.getPaymentInfo(tTransactionId)).called(1);
      });

      test('returns null when transaction does not exist', () async {
        // arrange
        const tTransactionId = 'INVALID_TXN';

        when(() => mockDatasource.getPaymentInfo(tTransactionId))
            .thenAnswer((_) async => null);

        // act
        final result = await cubit.getPaymentHistory(tTransactionId);

        // assert
        expect(result, null);
        verify(() => mockDatasource.getPaymentInfo(tTransactionId)).called(1);
      });
    });

    group('cancelPayment', () {
      test('returns true when cancellation succeeds', () async {
        // arrange
        const tTransactionId = 'TXN_123';

        when(() => mockDatasource.cancelPayment(tTransactionId))
            .thenAnswer((_) async => true);

        // act
        final result = await cubit.cancelPayment(tTransactionId);

        // assert
        expect(result, true);
        verify(() => mockDatasource.cancelPayment(tTransactionId)).called(1);
      });

      test('returns false when cancellation fails', () async {
        // arrange
        const tTransactionId = 'TXN_123';

        when(() => mockDatasource.cancelPayment(tTransactionId))
            .thenAnswer((_) async => false);

        // act
        final result = await cubit.cancelPayment(tTransactionId);

        // assert
        expect(result, false);
        verify(() => mockDatasource.cancelPayment(tTransactionId)).called(1);
      });
    });
  });
}