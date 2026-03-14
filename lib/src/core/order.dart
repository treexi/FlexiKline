// Copyright 2024 Andy.Zhao
//
// Licensed under the Apache License, Version 2.0 (the "License");
// you may not use this file except in compliance with the License.
// You may obtain a copy of the License at
//
//     https://www.apache.org/licenses/LICENSE-2.0
//
// Unless required by applicable law or agreed to in writing, software
// distributed under the License is distributed on an "AS IS" BASIS,
// WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
// See the License for the specific language governing permissions and
// limitations under the License.

import 'dart:ui';

import 'package:flutter/foundation.dart';

import '../extension/export.dart';
import '../framework/draw/overlay.dart';
import '../framework/export.dart';
import '../model/export.dart';
import '../utils/platform_util.dart';
import 'binding_base.dart';
import 'interface.dart';
import 'setting.dart';

/// 图形绘制
mixin OrderBinding
    on KlineBindingBase, SettingBinding
    implements IState, IDrawContext,IOrder{
  @override
  void initState() {
    super.initState();
    logd('initState cross');
  }

  @override
  void dispose() {
    super.dispose();
    logd('dispose cross');
    _repaintOrder.dispose();
  }

  final ValueNotifier<int> _repaintOrder = ValueNotifier(0);
  @override
  Listenable get repaintOrder => _repaintOrder;
  void _markRepaint() {
    _repaintOrder.value++;
  }

  //// Cross ////
  @override
  void markRepaintOrder({bool reset = false}) {
    _markRepaint();
  }
  
  @override
  void paintOrder(Canvas canvas, Size size) {
    // if (crossConfig.enable != true) return;
    //
    // if (isCrossing) {
    //   final offset = _offset;
    //   if (offset == null || offset.isInfinite) {
    //     return;
    //   }
    //
    //   CandleModel? model;
    //   if (crossConfig.showLatestTipsInBlank) {
    //     model = dxToCandle(offset.dx);
    //     // 如果当前model为空, 则根据offset.dx计算当前model是最新的, 还是最后的.
    //     if (model == null && !curKlineData.isEmpty) {
    //       if (offset.dx > startCandleDx) {
    //         model = curKlineData.latest;
    //       } else {
    //         model = curKlineData.list.last;
    //       }
    //     }
    //   }
    //
    //   /// 绘制Cross Line
    //   paintCrossLine(canvas, offset);
    //
    //   /// 绘制 Tooltip
    //
    //   ensurePaintObjectInstance();
    //
    //   for (var indicator in [mainIndicator, ...subRectIndicators]) {
    //     indicator.paintObject?.doOnCross(canvas, offset, model: model);
    //   }
    // }
  }


}
