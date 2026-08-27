import 'dart:async';

import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:gap/gap.dart';
import 'package:pinput/pinput.dart';
import 'package:provider/provider.dart';
import 'package:salon_booking_app/components/components.dart';
import 'package:salon_booking_app/core/core.dart';
import 'package:salon_booking_app/resources/resources.dart';
import 'package:salon_booking_app/ui/auth/components/header.dart';
import 'package:salon_booking_app/ui/auth/reset_password/reset_password.dart';
import 'package:salon_booking_app/ui/auth/role_selection/role_selection.dart';
import 'package:salon_booking_app/ui/components/app_scaffold.dart';
import 'package:salon_booking_app/utils/common_functions.dart';
import 'package:salon_booking_app/utils/enum.dart';

part 'verify_otp_provider.dart';
part 'verify_otp_screen.dart';
part 'components/otp_field.dart';