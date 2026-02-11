// ignore_for_file: prefer_const_constructors

part of '../../../home/home_page_view.dart';

class AddMore extends StatefulWidget {
  const AddMore({Key? key}) : super(key: key);

  static Widget builder(BuildContext context, List<MainCategory> addMoreList,
      CategoryName? categoryName) {
    return ChangeNotifierProvider(
      create: (context) => AddMoreProvider(context, addMoreList, categoryName),
      child: const AddMore(),
    );
  }

  @override
  State<AddMore> createState() => _AddMoreState();
}

class _AddMoreState extends State<AddMore> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // bottomNavigationBar: BottomAppBar(
      //   child: Padding(
      //       padding: EdgeInsets.only(
      //           left: 15, right: 15, bottom: context.bottomInset + 8),
      //       child: SizedBox(
      //         height: 50,
      //         child: ElevatedButton(
      //           onPressed: () {
      //             print("i am in saveeeeeeeeeeeeeeeeee");
      //
      //           },
      //           style: ElevatedButton.styleFrom(
      //             shape: RoundedRectangleBorder(
      //                 borderRadius: BorderRadius.circular(12.0)),
      //           ),
      //           child: Text(S.of(context).saveInformation,
      //               style: context.textTheme.headlineLarge?.copyWith(
      //                   fontSize: 16, color: context.colorScheme.surface)),
      //         ),
      //       )),
      // ),
      appBar: CommonAppBar(
        title: Text(""),
      ),
      body: ListView.separated(
          shrinkWrap: true,
          itemBuilder: (context, index) {
            var item = context.read<AddMoreProvider>().addMoreList[index];
            return Container(
              padding: EdgeInsetsDirectional.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    item.name,
                    style: context.textTheme.labelLarge
                        ?.copyWith(fontSize: 18, fontWeight: FontWeight.w600),
                  ),
                  Gap(20),
                  Builder(builder: (context) {
                    return Wrap(
                      spacing: 15,
                      runSpacing: 15,
                      children: List<Widget>.generate(
                        item.child!.length,
                        (int index) {
                          return ChoiceChip(
                            backgroundColor: context.colorScheme.surface,
                            selectedColor: context.theme.primaryColorDark,
                            shape: RoundedRectangleBorder(
                              borderRadius:
                                  BorderRadiusDirectional.circular(25),
                              side: BorderSide(
                                  color: context.colorScheme.outline),
                            ),
                            label: Text(item.child![index].name,
                                style: context.textTheme.labelMedium?.copyWith(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w500,
                                    color: item.child![index].isSelected
                                        ? context.colorScheme.surface
                                        : context
                                            .colorScheme.onSurfaceVariant)),
                            selected: item.child![index].isSelected,
                            onSelected: (bool selected) {
                              debugPrint('onSelected------------------>>>>>> ');
                              Navigator.of(context).pop(item.child![index]);
                            },
                          );
                        },
                      ).toList(),
                    );
                  }),
                ],
              ),
            );
          },
          separatorBuilder: (context, index) {
            return Divider();
          },
          itemCount: context.read<AddMoreProvider>().addMoreList.length),
    );
  }
}

class ClipChoice extends StatelessWidget {
  const ClipChoice(
      {Key? key, required this.label, required this.type, required this.index})
      : super(key: key);

  final String label;
  final bool type;
  final int index;

  @override
  Widget build(BuildContext context) {
    return ChoiceChip(
      backgroundColor: context.colorScheme.surface,
      selected: type,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadiusDirectional.circular(25),
        side: BorderSide(color: context.colorScheme.outline),
      ),
      label: Text(label,
          style: context.textTheme.labelMedium?.copyWith(
              fontSize: 12,
              fontWeight: FontWeight.w500,
              color: context.colorScheme.onSurfaceVariant)),
      onSelected: (value) {
        //Log.error("Value Are $value");
        // Provider.of<HomeProvider>(context, listen: false).onTapClipChoice(select: value, index: index);
      },
    );
  }
}
