import 'package:firebase_app/features/firebase_app/prentation/page/login_screen/login_screen.dart';
import 'package:firebase_app/features/firebase_app/prentation/page/main_screen/cubit/main_cubit.dart';
import 'package:firebase_app/features/firebase_app/prentation/page/main_screen/cubit/main_state.dart';
import 'package:firebase_app/features/firebase_app/prentation/page/main_screen/widget/main_alertDaialog.dart';
import 'package:firebase_app/features/firebase_app/prentation/page/main_screen/widget/main_appBar.dart';
import 'package:firebase_app/features/firebase_app/prentation/page/main_screen/widget/main_card.dart';
import 'package:firebase_app/features/firebase_app/prentation/page/main_screen/widget/main_fabButton.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class MainScreen extends StatelessWidget {
  const MainScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<MainCubit>();
    final userId = FirebaseAuth.instance.currentUser!.uid;

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (context.read<MainCubit>().state is! MainImageCardSuccess) {
        cubit.fetcheUserImages(userId);
      }

      cubit.loadAppbarColor();
    });

    WidgetsBinding.instance.addPostFrameCallback((_) async {
      final cubit = context.read<MainCubit>();
      final user = FirebaseAuth.instance.currentUser;

      if (cubit != null && user != null) {
        await cubit.registerFCM(user.uid);
      } else {
        print("Cubit veya kullanıcı null, FCM kaydı yapılamadı");
      }
    });

    return BlocBuilder<MainCubit, MainState>(
      buildWhen: (prev, curr) => curr is MainAppbarColorLoaded,

      builder: (context, state) {
        // 1. Varsayılan renk (Remote Config'deki default değeri)
        Color appBarColor = const Color.fromARGB(255, 255, 255, 255);

        if (state is MainAppbarColorLoaded) {
          appBarColor = state.color;
          print("renk değişti");
        }

        return Scaffold(
          // Düzeltildi: state.color yerine BlocBuilder'dan gelen appBarColor kullanıldı.
          appBar: MainAppbar(onPressed: cubit.signOut, color: appBarColor),

          floatingActionButton: MainFabbutton(
            onPressed: () {
              // Geçici olarak Controller'lar oluşturulur
              final nameController = TextEditingController();
              final desController = TextEditingController();

              showDialog(
                context: context,
                builder: (dialogContext) => MainAlertdaialog(
                  nameController: nameController,
                  descriptionController: desController,

                  onSelectPhoto: () async {
                    final userName = nameController.text.trim();
                    final description = desController.text.trim();

                    if (userName.isEmpty || description.isEmpty) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text("İlk önce isim ve açıkla giriniz"),
                        ),
                      );
                      return;
                    }

                    // Verileri cubite kaydet
                    context.read<MainCubit>().setPendingUploadData(
                      name: userName,
                      des: description,
                    );

                    // İzin iste ve galeriyi aç
                    context.read<MainCubit>().requestGalleryPermission();

                    Navigator.pop(dialogContext);
                  },

                  onUpload: () {
                    final userName = nameController.text.trim();
                    final description = desController.text.trim();

                    if (userName.isNotEmpty && description.isNotEmpty) {
                      cubit.setPendingUploadData(
                        name: userName,
                        des: description,
                      );

                      cubit.requestGalleryPermission();
                      Navigator.pop(dialogContext);
                    } else {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text(
                            "Lütfen kullanıcı adı ve açıklama girin.",
                          ),
                        ),
                      );
                    }
                  },
                ),
              );
            },
          ),

          // ÇIKIŞ İŞLEMİ
          body: BlocListener<MainCubit, MainState>(
            listenWhen: (prev, curr) =>
                curr is MainSuccess || curr is MainError,
            listener: (context, state) {
              if (state is MainSuccess) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text("Başarıyla çıkış yapıldı")),
                );
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (_) => LoginScreen()),
                );
              } else if (state is MainError) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text("Hata: ${state.message}")),
                );
              }
            },
            child: Column(
              children: [
                const SizedBox(height: 20),

                Expanded(
                  child: BlocBuilder<MainCubit, MainState>(
                    buildWhen: (prev, curr) =>
                        curr is MainImageCardLoading ||
                        curr is MainImageCardSuccess ||
                        curr is MainImageCardError ||
                        (curr is MainImageCardSuccess &&
                            prev is MainImageCardSuccess &&
                            curr.isDeleteMode != prev.isDeleteMode),
                    builder: (context, state) {
                      if (state is MainImageCardLoading) {
                        return const Center(child: CircularProgressIndicator());
                      } else if (state is MainImageCardSuccess) {
                        final List<Map<String, dynamic>> imagesData =
                            state.imageUrls;

                        final successState = state;

                        return ListView.builder(
                          itemCount: imagesData.length,
                          itemBuilder: (context, index) {
                            final item = imagesData[index];
                            return MainCard(
                              // Map'teki veriler MainCard'a iletilir
                              imagePath: item['photoUrl'] as String,
                              name: item['name'] as String? ?? '',
                              des: item['des'] as String? ?? '',
                              docId: item['docId'] as String? ?? '',
                              userId: userId,
                              isDeleteMode: successState.isDeleteMode,
                              onLongPressCallback: cubit.toggleDeleteMode,
                              onDeletePressed: cubit.triggerFatalCrash,
                            );
                          },
                        );
                      } else if (state is MainImageCardError) {
                        return Center(child: Text("Hata: ${state.message}"));
                      }
                      return const Center(child: Text("Fotoğraf bulunamadı"));
                    },
                  ),
                ),
              ],
            ),
          ),

          bottomSheet: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              BlocListener<MainCubit, MainState>(
                listenWhen: (prev, curr) =>
                    curr is GalleryPermissionGranted ||
                    curr is GalleryPermissionDenied ||
                    curr is GalleryPermissionPermanentlyDenied,
                listener: (context, state) {
                  if (state is GalleryPermissionGranted) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text("Galeri izni verildi")),
                    );

                    // İzin sonrası Cubit, sakladığı geçici veriyi (name, des) kullanır.
                    cubit.pickPhotoFromGallery(userId);
                  } else if (state is GalleryPermissionDenied) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text("İzin reddedildi")),
                    );
                  } else if (state is GalleryPermissionPermanentlyDenied) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text("İzin kalıcı red! Ayarlardan açın"),
                      ),
                    );
                  }
                },
                child: const SizedBox(),
              ),

              BlocListener<MainCubit, MainState>(
                listenWhen: (prev, curr) =>
                    curr is MainPhotoSelected ||
                    curr is MainPhotoSelectionError,
                listener: (context, state) {
                  if (state is MainPhotoSelected) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text("Fotoğraf seçildi")),
                    );
                  }
                },
                child: const SizedBox(),
              ),

              BlocListener<MainCubit, MainState>(
                listenWhen: (prev, curr) =>
                    curr is MainPhotoUploadSuccess ||
                    curr is MainPhotoUploadError,
                listener: (context, state) {
                  if (state is MainPhotoUploadSuccess) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text("Upload başarılı!")),
                    );

                    cubit.fetcheUserImages(userId);
                  } else if (state is MainPhotoUploadError) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text("Upload hatası: ${state.message}"),
                      ),
                    );
                  }
                },
                child: const SizedBox(),
              ),
            ],
          ),
        );
      },
    );
  }
}
