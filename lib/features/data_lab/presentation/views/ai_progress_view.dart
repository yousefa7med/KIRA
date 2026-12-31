import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:kira/core/config/configrations.dart';
import 'package:kira/core/overlays/app_snackbar.dart';
import 'package:kira/core/utilities/assets.dart';
import 'package:kira/features/data_lab/controller/data_lab_cubit.dart';
import 'package:kira/features/data_lab/presentation/widgets/time_line_widget.dart';
import 'package:lottie/lottie.dart';
import 'package:material_ui/material_ui.dart';

class AiProgressView extends StatefulWidget {
  const AiProgressView({super.key});

  @override
  State<AiProgressView> createState() => _AiProgressViewState();
}

class _AiProgressViewState extends State<AiProgressView>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(vsync: this);

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            Lottie.asset(
              Assets.animationsKiraLogo,
              height: 200,
              controller: _controller,
              fit: BoxFit.contain,
              onLoaded: (composition) {
                _controller
                  ..duration = composition.duration * 2 ~/ 3
                  ..repeat();
              },
            ),

            BlocConsumer<DataLabCubit, DataLabState>(
              listenWhen: (previous, current) =>
                  current is AiTimeLineError || current is AiProgressDone,
              listener: (context, state) {
                if (state is AiTimeLineError) {
                  appSnackBar(
                    context,
                    state.errMsg,
                    state: SnakeBarState.error,
                  );
                } else if (state is AiProgressDone) {
                  context.goNamed(AppRoutesNames.kpisAndLogoForm);
                }
              },
              builder: (context, state) {
                return TimelineWidget(
                  steps: state is AiTimeLineError
                      ? state.timeLineList
                      : state is AiTimeLineUpdated
                      ? state.timeLineList
                      : [],
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
