library chat_lib;

import 'dart:async';
import 'dart:convert';
import 'dart:core';
import 'dart:ffi';

import 'dart:io';

import 'package:beemz/common/custom_audio_player/custom_audio_player.dart';
import 'package:beemz/common/status_name.dart';
import 'package:beemz/constant/enums.dart';
import 'package:beemz/di/dependency.dart';
import 'package:beemz/generated/l10n.dart';
import 'package:beemz/ui/chat/business/business_chat_view.dart';
import 'package:beemz/ui/chat/flow_shadder.dart';
import 'package:beemz/ui/chat/global.dart';
import 'package:beemz/ui/chat/group/group_chat_view.dart';
import 'package:beemz/ui/chat/my_reaction_view.dart';
import 'package:beemz/ui/chat/normal/chat_view.dart';
import 'package:beemz/ui/chat/reply_message.dart';
import 'package:beemz/ui/chat/reply_new_message.dart';
import 'package:beemz/ui/chat/widgets/tag_element_widget.dart';
import 'package:beemz/ui/chat/widgets/tag_linkifier_widget.dart';
import 'package:beemz/ui/map_route/map_route_argument.dart';
import 'package:beemz/ui/map_route/map_route_view.dart';
import 'package:beemz/ui/my_location_map/my_location_map_argument.dart';
import 'package:beemz/ui/my_location_map/my_location_map_view.dart';
import 'package:beemz/ui/other_profile/other_profile_step_2/other_profile_step_2.dart';
import 'package:beemz/ui/other_profile/other_profile_view.dart';
import 'package:beemz/widgets/lottie.dart';
import 'package:blur/blur.dart';
import 'package:carousel_slider/carousel_slider.dart';
// import 'package:dart_emoji/dart_emoji.dart';
// import 'package:dart_extensions/dart_extensions.dart' as dart_extension;
import 'package:data/data.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_linkify/flutter_linkify.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:helpers/helpers.dart';
import 'package:intl/intl.dart';
import 'package:layout/layout.dart';
import 'package:lottie/lottie.dart';
import 'package:provider/provider.dart';
import 'package:resources/resources.dart';
import 'package:swipe_to/swipe_to.dart';
import 'package:vibration/vibration.dart';

import '../app_constant.dart';

part '../chat/chat_messages_list_view.dart';
part '../chat/chat_messages_view.dart';
part '../chat/record_button.dart';
