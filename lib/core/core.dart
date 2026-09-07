import 'dart:async';
import 'dart:io';

import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:salon_booking_app/components/alert_message.dart';
import 'package:salon_booking_app/components/components.dart';
import 'package:salon_booking_app/generated/assets.gen.dart';
import 'package:salon_booking_app/resources/resources.dart';
import 'package:flutter/animation.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:in_app_update/in_app_update.dart';
import 'package:salon_booking_app/utils/enum.dart';
import 'package:salon_booking_app/utils/permission/enums.dart';
import 'package:upgrader/upgrader.dart';

part 'extensions/build_context_ext.dart';
part 'extensions/color_ext.dart';
part 'extensions/int_ext.dart';
part 'base/base_provider.dart';
part 'helper/alerts_helper.dart';
part 'helper/loading_handler.dart';
part 'helper/subscription_helper.dart';
part 'helper/in_app_update_helper.dart';
part 'extensions/enum_ext.dart';