import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'cubit/scanner_cubit.dart';
import 'cubit/scanner_state.dart';
import '../../di/locator.dart';
import '../../domain/navigate_if_valid_usecase.dart';
import '../../app_router.dart';

@RoutePage()
class ScannerPage extends StatefulWidget {
  const ScannerPage({super.key});

  @override
  State<ScannerPage> createState() => _ScannerPageState();
}

class _ScannerPageState extends State<ScannerPage> {
  final _controller = TextEditingController();
  final _focusNode = FocusNode();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _focusNode.requestFocus();
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      // DI: UseCase 주입
      create: (_) => ScannerCubit(sl<NavigateIfValidUseCase>()),
      child: BlocListener<ScannerCubit, ScannerState>(
        // navigateToId 변경에만 반응
        listenWhen: (prev, curr) => prev.navigateToId != curr.navigateToId,
        listener: (context, state) async {
          final id = state.navigateToId;
          if (id == null) return;
          final cubit = context.read<ScannerCubit>();
          // 이동 직전 UX 정리
          _focusNode.unfocus();
          _controller.clear();
          cubit
            ..setInput('')
            ..setError(null)
            ..setProcessing(false);
          // 상세로 이동 (뒤로가기 시 스캐너로 복귀)
          await context.router.push(DetailRoute(id: id));

          // 복귀 후 포커스 & one-shot 신호 소거
          if (mounted) {
            _focusNode.requestFocus();
            context.read<ScannerCubit>().ackNavigation();
          }
        },
        child: Scaffold(
          appBar: AppBar(
            title: const Text('QR Scanner'),
            actions: [
              BlocBuilder<ScannerCubit, ScannerState>(
                builder: (context, state) {
                  if (state.input.isNotEmpty) {
                    return IconButton(
                      icon: const Icon(Icons.clear),
                      onPressed: () {
                        _controller.clear();
                        final cubit = context.read<ScannerCubit>();
                        cubit
                          ..setInput('')
                          ..clear()
                          ..setError(null);
                        _focusNode.requestFocus();
                      },
                    );
                  }
                  return const SizedBox.shrink();
                },
              ),
            ],
          ),
          body: BlocBuilder<ScannerCubit, ScannerState>(
            builder: (context, state) {
              return Padding(
                padding: const EdgeInsets.all(24.0),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.qr_code_scanner,
                      size: 120,
                      color: Theme.of(context).colorScheme.primary,
                    ),
                    const SizedBox(height: 40),
                    Text(
                      'QR 코드 스캔 시뮬레이션',
                      style: Theme.of(context).textTheme.headlineSmall,
                    ),
                    const SizedBox(height: 12),
                    Text(
                      '유효한 ID를 입력하세요',
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: Theme.of(context)
                            .colorScheme
                            .onSurfaceVariant,
                      ),
                    ),
                    const SizedBox(height: 32),
                    TextField(
                      controller: _controller,
                      focusNode: _focusNode,
                      decoration: InputDecoration(
                        labelText: 'Item ID',
                        hintText: 'A001, B002, QR-777, C003',
                        prefixIcon: const Icon(Icons.qr_code),
                        border: const OutlineInputBorder(),
                        errorText: state.error,
                        suffixIcon: state.isProcessing
                            ? const Padding(
                          padding: EdgeInsets.all(12.0),
                          child: SizedBox(
                            width: 20,
                            height: 20,
                            child: CircularProgressIndicator(
                              strokeWidth: 2,
                            ),
                          ),
                        )
                            : null,
                      ),
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        letterSpacing: 2,
                      ),
                      onChanged: (value) {
                        final cubit = context.read<ScannerCubit>();
                        cubit
                          ..setInput(value)
                          ..setError(null); // 입력 바뀌면 에러 숨김
                      },
                      onSubmitted: (_) {
                        if (!state.isProcessing) {
                          context.read<ScannerCubit>().scan();
                        }
                      },
                    ),
                    const SizedBox(height: 24),
                    FilledButton.icon(
                      onPressed: state.isProcessing
                          ? null
                          : () => context.read<ScannerCubit>().scan(),
                      icon: const Icon(Icons.search),
                      label: const Text('스캔 & 이동'),
                      style: FilledButton.styleFrom(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 32,
                          vertical: 16,
                        ),
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}
