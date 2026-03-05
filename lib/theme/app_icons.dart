import 'package:iconsax/iconsax.dart';
import 'package:flutter/widgets.dart';

/// Design tokens for icons, sourced from the Risk Design System Figma file
/// (node 159-3839, "Section 1") — Vuesax Linear icon set.
///
/// Icons are aliased to [Iconsax] constants so all screens reference semantic
/// names rather than raw icon codes.  Every name here corresponds to a
/// `vuesax/linear/<name>` symbol in Figma.
///
/// Usage:
/// ```dart
/// Icon(AppIcons.home)
/// Icon(AppIcons.walletAdd, size: 24, color: AppColors.primaryBlue)
/// ```
abstract final class AppIcons {
  // ── Money & Wallet ────────────────────────────────────────────────────────

  static const IconData wallet          = Iconsax.wallet;
  static const IconData walletAdd       = Iconsax.wallet_add;
  static const IconData walletCheck     = Iconsax.wallet_check;
  static const IconData walletRemove    = Iconsax.wallet_remove;
  static const IconData walletMoney     = Iconsax.wallet_money;
  static const IconData emptyWallet     = Iconsax.empty_wallet;
  static const IconData receiptItem     = Iconsax.receipt_item;
  static const IconData receiptDiscount = Iconsax.receipt_discount;
  static const IconData receiptMinus    = Iconsax.receipt_minus;
  static const IconData receiptText     = Iconsax.receipt_text;
  static const IconData receipt         = Iconsax.receipt;
  static const IconData moneyRecieve    = Iconsax.money_recive;
  static const IconData moneySend       = Iconsax.money_send;
  static const IconData moneyAdd        = Iconsax.money_add;
  static const IconData moneyRemove     = Iconsax.money_remove;
  static const IconData moneyTime       = Iconsax.money_time;
  static const IconData money           = Iconsax.money;
  static const IconData moneyForbidden  = Iconsax.money_forbidden;
  static const IconData coin            = Iconsax.coin;
  static const IconData coin1           = Iconsax.coin_1;
  static const IconData cardAdd         = Iconsax.card_add;
  static const IconData cardRemove      = Iconsax.card_remove;
  static const IconData cardSend        = Iconsax.card_send;
  static const IconData cardReceive     = Iconsax.card_receive;
  static const IconData cardTick        = Iconsax.card_tick;
  static const IconData card            = Iconsax.card;
  static const IconData cardSlash       = Iconsax.card_slash;
  static const IconData bank            = Iconsax.bank;

  // ── Business & Analytics ─────────────────────────────────────────────────

  static const IconData chart           = Iconsax.chart;
  static const IconData chart1          = Iconsax.chart_1;
  static const IconData chart2          = Iconsax.chart_2;
  static const IconData chartSquare     = Iconsax.chart_square;
  static const IconData chartSuccess    = Iconsax.chart_success;
  static const IconData chartFail       = Iconsax.chart_fail;
  static const IconData presentionChart = Iconsax.presention_chart;
  static const IconData diagram         = Iconsax.diagram;
  static const IconData trend           = Iconsax.trend_up;
  static const IconData trendDown       = Iconsax.trend_down;
  static const IconData statusUp        = Iconsax.status_up;
  static const IconData barChart        = Iconsax.chart_21;
  static const IconData activity        = Iconsax.activity;
  static const IconData graph           = Iconsax.graph;
  static const IconData convertCard     = Iconsax.convert_card;

  // ── Users & People ────────────────────────────────────────────────────────

  static const IconData user            = Iconsax.user;
  static const IconData userAdd         = Iconsax.user_add;
  static const IconData userRemove      = Iconsax.user_remove;
  static const IconData userTick        = Iconsax.user_tick;
  static const IconData userEdit        = Iconsax.user_edit;
  static const IconData userSquare      = Iconsax.user_square;
  static const IconData userOctagon     = Iconsax.user_octagon;
  static const IconData userTag         = Iconsax.tag_user;
  static const IconData people          = Iconsax.people;
  static const IconData profile         = Iconsax.profile;
  static const IconData profileCircle   = Iconsax.profile_circle;
  static const IconData profileAdd      = Iconsax.profile_add;
  static const IconData profileRemove   = Iconsax.profile_remove;
  static const IconData profile2User    = Iconsax.profile_2user;

  // ── Security ──────────────────────────────────────────────────────────────

  static const IconData lock            = Iconsax.lock;
  static const IconData lock1           = Iconsax.lock_1;
  static const IconData lockCircle      = Iconsax.lock_circle;
  static const IconData lockSlash       = Iconsax.lock_slash;
  static const IconData unlock          = Iconsax.unlock;
  static const IconData shieldTick      = Iconsax.shield_tick;
  static const IconData shieldCross     = Iconsax.shield_cross;
  static const IconData shieldSearch    = Iconsax.shield_search;
  static const IconData shield          = Iconsax.shield;
  static const IconData key             = Iconsax.key;
  static const IconData keySquare       = Iconsax.key_square;
  static const IconData passwordCheck   = Iconsax.password_check;
  static const IconData fingerScan      = Iconsax.finger_scan;
  static const IconData eye             = Iconsax.eye;
  static const IconData eyeSlash        = Iconsax.eye_slash;

  // ── Navigation & Home ─────────────────────────────────────────────────────

  static const IconData home            = Iconsax.home;
  static const IconData home2           = Iconsax.home_2;
  static const IconData homeHashtag     = Iconsax.home_hashtag;
  static const IconData homeTrendUp     = Iconsax.home_trend_up;
  static const IconData arrowUp         = Iconsax.arrow_up;
  static const IconData arrowDown       = Iconsax.arrow_down;
  static const IconData arrowLeft       = Iconsax.arrow_left;
  static const IconData arrowRight      = Iconsax.arrow_right;
  static const IconData arrowSquare     = Iconsax.arrow_square;
  static const IconData arrowCircleLeft  = Iconsax.arrow_circle_left;
  static const IconData arrowCircleRight = Iconsax.arrow_circle_right;
  static const IconData arrowLeft2      = Iconsax.arrow_left_2;
  static const IconData arrowRight2     = Iconsax.arrow_right_2;
  static const IconData send            = Iconsax.send;
  static const IconData receive         = Iconsax.receive_square;
  static const IconData export          = Iconsax.export;
  static const IconData import          = Iconsax.import;

  // ── Notifications & Alerts ────────────────────────────────────────────────

  static const IconData notification       = Iconsax.notification;
  static const IconData notificationBing   = Iconsax.notification_bing;
  static const IconData notificationStatus = Iconsax.notification_status;
  static const IconData notificationFavorite = Iconsax.notification_favorite;
  static const IconData notificationCircle = Iconsax.notification_circle;
  static const IconData info             = Iconsax.info_circle;
  static const IconData warning          = Iconsax.warning_2;
  static const IconData danger           = Iconsax.danger;
  static const IconData closeCircle      = Iconsax.close_circle;
  static const IconData tickCircle       = Iconsax.tick_circle;
  static const IconData addCircle        = Iconsax.add_circle;
  static const IconData minusCircle      = Iconsax.minus_cirlce;

  // ── Search & Filter ───────────────────────────────────────────────────────

  static const IconData search          = Iconsax.search_normal;
  static const IconData searchFavorite  = Iconsax.search_favorite;
  static const IconData searchZoomIn    = Iconsax.search_zoom_in;
  static const IconData searchZoomOut   = Iconsax.search_zoom_out;
  static const IconData filter          = Iconsax.filter;
  static const IconData sort            = Iconsax.sort;
  static const IconData filterSquare    = Iconsax.filter_square;
  static const IconData filterSearch    = Iconsax.filter_search;

  // ── Content & Documents ───────────────────────────────────────────────────

  static const IconData document        = Iconsax.document;
  static const IconData documentText    = Iconsax.document_text;
  static const IconData documentCopy    = Iconsax.document_copy;
  static const IconData documentDownload = Iconsax.document_download;
  static const IconData documentUpload  = Iconsax.document_upload;
  static const IconData documentFavorite = Iconsax.document_favorite;
  static const IconData clipboardText   = Iconsax.clipboard_text;
  static const IconData clipboardTick   = Iconsax.clipboard_tick;
  static const IconData clipboardClose  = Iconsax.clipboard_close;
  static const IconData noteAdd         = Iconsax.note_add;
  static const IconData note            = Iconsax.note;
  static const IconData task            = Iconsax.task;
  static const IconData taskSquare      = Iconsax.task_square;
  static const IconData book            = Iconsax.book;
  static const IconData book1           = Iconsax.book_1;
  static const IconData bookmarkAdd     = Iconsax.bookmark_2;
  static const IconData bookmark        = Iconsax.bookmark;

  // ── Time & Calendar ───────────────────────────────────────────────────────

  static const IconData calendar        = Iconsax.calendar;
  static const IconData calendarTick    = Iconsax.calendar_tick;
  static const IconData calendarAdd     = Iconsax.calendar_add;
  static const IconData calendarRemove  = Iconsax.calendar_remove;
  static const IconData calendarSearch  = Iconsax.calendar_search;
  static const IconData calendarEdit    = Iconsax.calendar_edit;
  static const IconData clock           = Iconsax.clock;
  static const IconData timer           = Iconsax.timer;
  static const IconData timer1          = Iconsax.timer_1;

  // ── Settings & Controls ───────────────────────────────────────────────────

  static const IconData setting         = Iconsax.setting;
  static const IconData setting2        = Iconsax.setting_2;
  static const IconData setting3        = Iconsax.setting_3;
  static const IconData setting4        = Iconsax.setting_4;
  static const IconData menu            = Iconsax.menu;
  static const IconData moreCircle      = Iconsax.more_circle;
  static const IconData moreSquare      = Iconsax.more_square;
  static const IconData edit            = Iconsax.edit;
  static const IconData edit2           = Iconsax.edit_2;
  static const IconData trash           = Iconsax.trash;
  static const IconData addSquare       = Iconsax.add_square;
  static const IconData add             = Iconsax.add;
  static const IconData minus           = Iconsax.minus;
  static const IconData refresh         = Iconsax.refresh;
  static const IconData refreshCircle   = Iconsax.refresh_circle;
  static const IconData share           = Iconsax.share;
  static const IconData logout          = Iconsax.logout;
  static const IconData login           = Iconsax.login;
  static const IconData copy            = Iconsax.copy;
  static const IconData attach          = Iconsax.attach_circle;

  // ── Messages & Communication ──────────────────────────────────────────────

  static const IconData message         = Iconsax.message;
  static const IconData messageText     = Iconsax.message_text;
  static const IconData messageAdd      = Iconsax.message_add;
  static const IconData messageSearch   = Iconsax.message_search;
  static const IconData messages        = Iconsax.messages;
  static const IconData sms             = Iconsax.sms;
  static const IconData call            = Iconsax.call;
  static const IconData callReceived    = Iconsax.call_received;
  static const IconData callAdd         = Iconsax.call_add;
  static const IconData callCalling     = Iconsax.call_calling;

  // ── Location & Maps ───────────────────────────────────────────────────────

  static const IconData location        = Iconsax.location;
  static const IconData locationAdd     = Iconsax.location_add;
  static const IconData locationTick    = Iconsax.location_tick;
  static const IconData locationCross   = Iconsax.location_cross;
  static const IconData locationSlash   = Iconsax.location_slash;
  static const IconData global          = Iconsax.global;
  static const IconData globalSearch    = Iconsax.global_search;
  static const IconData map             = Iconsax.map;
  static const IconData directRight     = Iconsax.direct_right;

  // ── Building & Office ─────────────────────────────────────────────────────

  static const IconData building        = Iconsax.building;
  static const IconData buildings       = Iconsax.buildings;
  static const IconData hospital        = Iconsax.hospital;
  static const IconData shop            = Iconsax.shop;
  static const IconData shopAdd         = Iconsax.shop_add;
  static const IconData shoppingCart    = Iconsax.shopping_cart;
  static const IconData shoppingBag     = Iconsax.shopping_bag;

  // ── Devices & Tech ────────────────────────────────────────────────────────

  static const IconData mobile          = Iconsax.mobile;
  static const IconData monitor         = Iconsax.monitor;
  static const IconData monitorMobi     = Iconsax.monitor_mobbile;
  static const IconData cpu             = Iconsax.cpu;
  static const IconData wifi            = Iconsax.wifi;
  static const IconData bluetooth       = Iconsax.bluetooth;
  static const IconData printer         = Iconsax.printer;
  static const IconData scanBarcode     = Iconsax.scan_barcode;
  static const IconData scan            = Iconsax.scan;

  // ── Media & Image ─────────────────────────────────────────────────────────

  static const IconData camera          = Iconsax.camera;
  static const IconData gallery         = Iconsax.gallery;
  static const IconData galleryAdd      = Iconsax.gallery_add;
  static const IconData video           = Iconsax.video;
  static const IconData videoPlay       = Iconsax.video_play;
  static const IconData musicPlay       = Iconsax.music_play;
  static const IconData music           = Iconsax.music;
  static const IconData volumeUp        = Iconsax.volume_up;
  static const IconData volumeSlash     = Iconsax.volume_slash;
  static const IconData play            = Iconsax.play;
  static const IconData pause           = Iconsax.pause;
  static const IconData stop            = Iconsax.stop;

  // ── Feedback & Rating ─────────────────────────────────────────────────────

  static const IconData star            = Iconsax.star;
  static const IconData like            = Iconsax.like;
  static const IconData dislike         = Iconsax.dislike;
  static const IconData like1           = Iconsax.like_1;
  static const IconData heart           = Iconsax.heart;
  static const IconData heartAdd        = Iconsax.heart_add;
  static const IconData heartRemove     = Iconsax.heart_remove;
  static const IconData ranking         = Iconsax.ranking;
  static const IconData medal           = Iconsax.medal;
  static const IconData trophy          = Iconsax.medal_star;
  static const IconData cup             = Iconsax.cup;
}
