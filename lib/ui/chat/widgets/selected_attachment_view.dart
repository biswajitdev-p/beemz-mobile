import 'dart:io';

import 'package:beemz/ui/chat/model/media_file_model.dart';
import 'package:flutter/material.dart';
import 'package:helpers/helpers.dart';
import 'package:layout/layout.dart';
import 'package:path/path.dart';
import 'package:resources/resources.dart';

class SelectedAttachmentView extends StatefulWidget {
  final MediaFileModel selectedMediaFileModel;
  final VoidCallback callback;
  const SelectedAttachmentView({
    super.key, required this.selectedMediaFileModel, required this.callback,
  });

  @override
  State<SelectedAttachmentView> createState() => _SelectedAttachmentViewState();
}

class _SelectedAttachmentViewState extends State<SelectedAttachmentView> {
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 100,
      width: MediaQuery.of(context).size.width,
      child: ListView.builder(
          itemCount: widget.selectedMediaFileModel.selectedLocalFiles.length,
          scrollDirection: Axis.horizontal,
          shrinkWrap: true,
          itemBuilder: (ctx, fileIndex) {
            if (widget.selectedMediaFileModel.type == 'image') {
              return ClipRRect(
                borderRadius: BorderRadius.circular(10),
                child: Container(
                  clipBehavior: Clip.hardEdge,
                  margin: const EdgeInsets.all(4),
                  padding: EdgeInsets.zero,
                  height: 90,
                  width: 90,
                  alignment: Alignment.topRight,
                  decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10),
                      border:
                          Border.all(color: context.colorScheme.surfaceVariant),
                      image: DecorationImage(
                          image: FileImage(File(widget.selectedMediaFileModel
                              .selectedLocalFiles[fileIndex])),
                          fit: BoxFit.cover)),
                  child: InkWell(
                    onTap: () {
                      setState(() {
                       widget. selectedMediaFileModel.selectedLocalFiles
                            .removeAt(fileIndex);
                            if (widget.selectedMediaFileModel.selectedLocalFiles
                                .length <=
                            1) {
                          widget.callback();
                        }
                      });
                    },
                    child: Padding(
                      padding: const EdgeInsets.all(2.0),
                      child: ClipOval(
                        child: Container(
                          color: context.colorScheme.onSecondary,
                          height: 18,
                          width: 18,
                          child: Icon(
                            Icons.close,
                            color: context.colorScheme.onPrimary,
                            size: 14,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              );
            } else if (widget.selectedMediaFileModel.type == 'video') {
              return ClipRRect(
                borderRadius: BorderRadius.circular(10),
                child: Container(
                  clipBehavior: Clip.hardEdge,
                  margin: const EdgeInsets.all(4),
                  padding: EdgeInsets.zero,
                  height: 90,
                  width: 90,
                  alignment: Alignment.topRight,
                  decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10),
                      border:
                          Border.all(color: context.colorScheme.surfaceVariant),
                      image: DecorationImage(
                          image: FileImage(File(widget.selectedMediaFileModel
                              .tumbnailsList[fileIndex])),
                          fit: BoxFit.cover)),
                  child: InkWell(
                    onTap: () {
                      setState(() {
                        widget.selectedMediaFileModel.selectedLocalFiles
                            .removeAt(fileIndex);
                        widget.selectedMediaFileModel.tumbnailsList
                            .removeAt(fileIndex);
                             if (widget.selectedMediaFileModel.selectedLocalFiles
                                .length <=
                            1) {
                          widget.callback();
                        }
                      });
                    },
                    child: Padding(
                      padding: const EdgeInsets.all(2.0),
                      child: ClipOval(
                        child: Container(
                          color: context.colorScheme.onSecondary,
                          height: 18,
                          width: 18,
                          child: Icon(
                            Icons.close,
                            color: context.colorScheme.onPrimary,
                            size: 14,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              );
            } else if (widget.selectedMediaFileModel.type == 'audio') {
              return ClipRRect(
                borderRadius: BorderRadius.circular(10),
                child: Stack(
                  alignment: Alignment.bottomCenter,
                  children: [
                    Container(
                      clipBehavior: Clip.hardEdge,
                      margin: const EdgeInsets.all(4),
                      padding: EdgeInsets.zero,
                      height: 90,
                      width: 90,
                      alignment: Alignment.topRight,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(
                            color: context.colorScheme.surfaceVariant),
                        color: AppColor.lightGray,
                      ),
                      child: InkWell(
                        onTap: () {
                          setState(() {
                            widget.selectedMediaFileModel.selectedLocalFiles
                                .removeAt(fileIndex);
                                  if (widget.selectedMediaFileModel.selectedLocalFiles
                                    .length <=
                                1) {
                              widget.callback();
                            }
                          });
                        },
                        child: Padding(
                          padding: const EdgeInsets.all(2.0),
                          child: ClipOval(
                            child: Container(
                              color: context.colorScheme.onSecondary,
                              height: 18,
                              width: 18,
                              child: Icon(
                                Icons.close,
                                color: context.colorScheme.onPrimary,
                                size: 14,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                    Transform.scale(
                        scale: 2,
                        child: const AppImage.asset(
                          AppImages.audioIcon,
                          width: 100,
                          height: 100,
                        )),
                    Container(
                        width: 80,
                        alignment: Alignment.bottomCenter,
                        padding: const EdgeInsets.only(bottom: 14),
                        child: Text(
                          basename(widget.selectedMediaFileModel
                              .selectedLocalFiles[fileIndex]),
                          style:
                              const TextStyle(overflow: TextOverflow.ellipsis),
                          maxLines: 2,
                        ))
                  ],
                ),
              );
            } else if (widget.selectedMediaFileModel.type == 'document') {
              return ClipRRect(
                borderRadius: BorderRadius.circular(10),
                child: Stack(
                  alignment: Alignment.bottomCenter,
                  children: [
                    Container(
                      clipBehavior: Clip.hardEdge,
                      margin: const EdgeInsets.all(4),
                      padding: EdgeInsets.zero,
                      height: 90,
                      width: 90,
                      alignment: Alignment.topRight,
                      decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(10),
                          border: Border.all(
                              color: context.colorScheme.surfaceVariant),
                          color: AppColor.lightGray,
                          image: const DecorationImage(
                              image: AssetImage('assets/document.png'),
                              fit: BoxFit.scaleDown,
                              scale: 2)),
                      child: InkWell(
                        onTap: () {
                          setState(() {
                            widget.selectedMediaFileModel.selectedLocalFiles
                                .removeAt(fileIndex);
                                if(widget.selectedMediaFileModel.selectedLocalFiles.length<=1){
                              widget.callback();
                                }
                               
                          });
                        },
                        child: Padding(
                          padding: const EdgeInsets.all(2.0),
                          child: ClipOval(
                            child: Container(
                              color: context.colorScheme.onSecondary,
                              height: 18,
                              width: 18,
                              child: Icon(
                                Icons.close,
                                color: context.colorScheme.onPrimary,
                                size: 14,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                    Container(
                      width: 80,
                        padding: const EdgeInsets.only(bottom: 14),
                           alignment: Alignment.bottomCenter,
                        child: Text(
                        basename(widget.selectedMediaFileModel
                              .selectedLocalFiles[fileIndex]),
                          style:
                              const TextStyle(overflow: TextOverflow.ellipsis),
                          maxLines: 1,
                        ))
                  ],
                ),
              );
            } else {
              return const SizedBox.shrink();
            }
          }),
    );
  }
}
