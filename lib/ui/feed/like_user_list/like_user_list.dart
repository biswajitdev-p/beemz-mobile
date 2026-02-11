import 'package:beemz/di/dependency.dart';
import 'package:beemz/generated/l10n.dart';
import 'package:data/data.dart';
import 'package:flutter/material.dart';
import 'package:helpers/helpers.dart';
import 'package:layout/layout.dart';
import 'package:resources/resources.dart';

class UserLikeList extends StatefulWidget {
  LikeUserData? likeUserData;
  VoidCallback onFollowUnfollow;
  VoidCallback onOtherProfile;

  UserLikeList(
      {super.key, required this.likeUserData, required this.onFollowUnfollow,required this.onOtherProfile});

  @override
  State<UserLikeList> createState() => _UserLikeListState();
}

class _UserLikeListState extends State<UserLikeList> {
  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: widget.onOtherProfile,
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            CircleAvatar(
              backgroundColor: AppColor.transparent,
              child: AppImage.circleNetwork(
                "${Singletons.I.environment.config.imageUrl}${widget.likeUserData?.userId != Singletons.I.pref.userData?.id ? widget.likeUserData?.userImage : Singletons.I.pref.userData?.profilePic}",
                size: 45,
                fit: BoxFit.cover,
              ),
            ),
            const Gap(20),
            Text(
              widget.likeUserData?.userId != Singletons.I.pref.userData?.id
                  ? (widget.likeUserData?.fullName ?? "").trim()
                  : (Singletons.I.pref.userData?.fullName ?? "").trim(),
              style: context.textTheme.displayLarge
                  ?.copyWith(fontWeight: FontWeight.w600),
            ),
            const Spacer(),
            InkWell(
              onTap: widget.onFollowUnfollow,
              child: Container(
                padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 12),
                decoration: BoxDecoration(
                    color: widget.likeUserData?.isFollow == 1 ||
                        widget.likeUserData?.userId ==
                                Singletons.I.pref.userData?.id
                        ? context.colorScheme.onSurface.withOpacity(0.1)
                        : context.colorScheme.primary,
                    border: Border.all(
                        color: widget.likeUserData?.isFollow == 1 ||
                            widget.likeUserData?.userId ==
                                    Singletons.I.pref.userData?.id
                            ? context.colorScheme.onSurface.withOpacity(0.1)
                            : context.colorScheme.primary),
                    borderRadius: BorderRadius.circular(8)),
                child: Text(
                  widget.likeUserData?.userId == Singletons.I.pref.userData?.id
                      ? S.of(context).you
                      : getStatusForName(widget.likeUserData?.isFollow ?? 0),
                  overflow: TextOverflow.ellipsis,
                  textAlign: TextAlign.center,
                  maxLines: 1,
                  style: context.textTheme.displayMedium?.copyWith(
                      color: widget.likeUserData?.isFollow == 1 ||
                              widget.likeUserData?.userId ==
                                  Singletons.I.pref.userData?.id
                          ? context.colorScheme.primary.withOpacity(0.8)
                          : context.colorScheme.background),
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
  String getStatusForName(int status) {
   // Log.debug("GetStatusCode: $status");
    var statusName = "";
    if (status == 0) {
      statusName = "follow";
    } else {
      statusName = "following";
    }
    return statusName;
  }
}
