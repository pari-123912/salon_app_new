part of '../salon_detail.dart';
class _SalonImageCell extends StatelessWidget {
  const _SalonImageCell({super.key});

  @override
  Widget build(BuildContext context) {
    return   Stack(
      children: [
        ShaderMask(
          shaderCallback: (bounds) {
            return LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.center,
              colors: [
                context.colorScheme.shadow.withColorOpacity(.5),
                Colors.transparent,
              ],
            ).createShader(bounds);
          },
          blendMode: BlendMode.darken,
          child: NetworkImageBuilder(
            imageUrl:
            "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRD4Yi-_5SKn657DiMfnKaX2JQFq_XQOvcVjvs5OBebaQ&s=10",
            height: 304,
            width: context.width,
            boxFit: BoxFit.cover,
          ),
        ),
        HouseOfBeautyAppBar(
          actions: [
            Padding(
              padding: const EdgeInsets.only(right: Spacing.normal),
              child: Container(
                padding: EdgeInsets.all(Spacing.normal),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: context.colorScheme.primaryContainer,
                ),
                child: Assets.icons.salonDetail.icShare.svg(),
              ),
            ),
          ],
        ),
      ],
    );
  }
}

