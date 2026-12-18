import 'package:flutter/material.dart';

import '../theme/app_colors.dart';

/// Images from the Stitch project, bundled in assets/images.
abstract final class Img {
  static const _dir = 'assets/images';
  static const vespa = '$_dir/vespa.jpg';
  static const trek = '$_dir/trek.jpg';
  static const fuji = '$_dir/fuji.jpg';
  static const breville = '$_dir/breville.jpg';
  static const macbook = '$_dir/macbook.jpg';
  static const op1 = '$_dir/op1.jpg';
  static const avatar = '$_dir/avatar.jpg';
  static const onboarding1 = '$_dir/onboarding1.jpg';
  static const onboarding2 = '$_dir/onboarding2.jpg';
  static const onboarding3 = '$_dir/onboarding3.jpg';
}

class Seller {
  const Seller(this.name, this.initials, this.rating, this.reviews, this.since, {this.avatar, this.verified = true});
  final String name;
  final String initials;
  final double rating;
  final int reviews;
  final int since;
  final String? avatar;
  final bool verified;
}

class Listing {
  const Listing({
    required this.id,
    required this.title,
    required this.price,
    required this.location,
    required this.image,
    required this.seller,
    required this.specs,
    required this.description,
    this.bids,
    this.category = 'Vehicles',
    this.listedAgo = '2h ago',
  });

  final String id;
  final String title;
  final int price;
  final String location;
  final String image;
  final Seller seller;
  final List<(String, String)> specs;
  final String description;
  final String listedAgo;

  /// null means a fixed-price listing.
  final int? bids;
  final String category;

  bool get isFixed => bids == null;

  /// Listings posted by the signed-in user get owner actions instead of Bid/Buy.
  bool get isMine => seller.name == MockData.userName;
}
String money(num v, {bool cents = false}) {
  final neg = v < 0;
  final abs = v.abs();
  final whole = abs.truncate().toString();
  final buf = StringBuffer();
  for (var i = 0; i < whole.length; i++) {
    if (i > 0 && (whole.length - i) % 3 == 0) buf.write(',');
    buf.write(whole[i]);
  }
  var s = '\$$buf';
  if (cents) s += '.${((abs - abs.truncate()) * 100).round().toString().padLeft(2, '0')}';
  return neg ? '-$s' : s;
}

abstract final class MockData {
  static const userName = 'Elena Vance';

  static const me = Seller(userName, 'EV', 4.9, 42, 2021, avatar: Img.avatar);
  static const _sofia = Seller('Sofia Patel', 'SP', 4.8, 31, 2020);
  static const _liam = Seller('Liam Brooks', 'LB', 4.6, 18, 2022);
  static const _jordan = Seller('Jordan Lee', 'JL', 4.7, 25, 2019);
  static const _noah = Seller('Noah Kim', 'NK', 5.0, 9, 2024, verified: false);

  static const vespa = Listing(
    id: 'vespa',
    title: '2022 Vespa Primavera 150',
    price: 3650,
    location: 'Portland, OR',
    image: Img.vespa,
    bids: 6,
    seller: me,
    specs: [
      ('Year', '2022'),
      ('Mileage', '1,840 mi'),
      ('Condition', 'Like New'),
      ('Brand', 'Vespa'),
      ('Engine', '150cc 4-Stroke'),
      ('Title', 'Clean'),
    ],
    description:
        'Garage-kept 2022 Vespa Primavera 150 in Sage Green with only 1,840 miles. Recently completed the '
        '1,500-mile dealer service with fresh synthetic oil, brake inspection, and new rear tire.\n\n'
        "Includes factory color-matched top case, two original keys, owner's manual, and clean Oregon title in "
        'hand. Zero drops or scratches. Available for local inspection in Pearl District.',
  );
  static const trek = Listing(
    id: 'trek',
    title: '2021 Trek Checkpoint ALR 5',
    price: 1250,
    location: 'Seattle, WA',
    image: Img.trek,
    bids: 4,
    seller: _jordan,
    listedAgo: '5h ago',
    specs: [
      ('Year', '2021'),
      ('Frame size', '56 cm'),
      ('Condition', 'Excellent'),
      ('Brand', 'Trek'),
      ('Groupset', 'Shimano GRX 600'),
      ('Wheels', '700c tubeless'),
    ],
    description:
        'Aluminium gravel bike, ridden for two seasons and serviced every spring. New chain and bar tape in '
        'March; tubeless set-up with 40 mm tyres.\n\nComes with two bottle cages and the original reflectors. '
        'Test rides welcome in Capitol Hill.',
  );
  static const fuji = Listing(
    id: 'fuji',
    title: 'Fujifilm X-T5 + 23mm f/1.4',
    price: 1780,
    location: 'Austin, TX',
    image: Img.fuji,
    bids: 9,
    category: 'Electronics',
    seller: _sofia,
    listedAgo: '1d ago',
    specs: [
      ('Body', 'X-T5, silver'),
      ('Lens', 'XF 23mm f/1.4 R LM WR'),
      ('Condition', 'Like New'),
      ('Shutter count', '3,200'),
      ('Batteries', '2 included'),
      ('Box', 'Original'),
    ],
    description:
        'Barely used X-T5 with the second-generation 23mm f/1.4. Sensor is spotless and the screen has had a '
        'protector since day one.\n\nIncludes original box, strap, charger, and a spare battery.',
  );
  static const breville = Listing(
    id: 'breville',
    title: 'Breville Dual Boiler BES920',
    price: 940,
    location: 'Portland, OR',
    image: Img.breville,
    category: 'Electronics',
    seller: me,
    listedAgo: '3d ago',
    specs: [
      ('Model', 'BES920'),
      ('Condition', 'Very Good'),
      ('Boilers', 'Dual stainless'),
      ('Age', '3 years'),
      ('Descaled', 'Nov 2026'),
      ('Accessories', 'Tamper, jug'),
    ],
    description:
        'Reliable dual-boiler espresso machine, descaled last month. Pulls consistent shots with PID '
        'temperature control.\n\nIncludes 54 mm tamper, milk jug and single/double baskets. Local pickup only.',
  );
  static const macbook = Listing(
    id: 'macbook',
    title: 'MacBook Pro 14" M3 Pro',
    price: 1490,
    location: 'Seattle, WA',
    image: Img.macbook,
    bids: 3,
    category: 'Electronics',
    seller: _liam,
    listedAgo: '6h ago',
    specs: [
      ('Chip', 'M3 Pro 11-core'),
      ('Memory', '18 GB'),
      ('Storage', '512 GB SSD'),
      ('Battery cycles', '64'),
      ('Condition', 'Excellent'),
      ('Colour', 'Space Black'),
    ],
    description:
        'Lightly used 14-inch MacBook Pro with 64 battery cycles. No scratches or dents; always used with a '
        'sleeve.\n\nErased and ready to set up. Comes with the 70 W USB-C charger and original box.',
  );
  static const op1 = Listing(
    id: 'op1',
    title: 'Teenage Engineering OP-1 Field',
    price: 1520,
    location: 'Austin, TX',
    image: Img.op1,
    category: 'Electronics',
    seller: _noah,
    listedAgo: '2d ago',
    specs: [
      ('Model', 'OP-1 Field'),
      ('Condition', 'Excellent'),
      ('Firmware', 'Latest'),
      ('Battery', 'Full health'),
      ('Case', 'Soft case included'),
      ('Box', 'Original'),
    ],
    description:
        'Portable synth in excellent condition, used mostly at home. Includes the soft case, USB-C cable and '
        'original packaging.',
  );
  static const all = [vespa, trek, fuji, breville, macbook, op1];
  static const featured = [vespa, fuji];
  static const browse = [trek, macbook];
  static List<Listing> get mine => all.where((l) => l.isMine).toList();

  static const categories = <(String, IconData)>[
    ('Vehicles', Icons.directions_car_outlined),
    ('Electronics', Icons.devices_outlined),
    ('Property', Icons.apartment_outlined),
    ('Services', Icons.handyman_outlined),
  ];

  static const brands = <(String, IconData)>[
    ('Vespa', Icons.two_wheeler),
    ('Trek', Icons.pedal_bike),
    ('Fujifilm', Icons.photo_camera_outlined),
    ('Apple', Icons.laptop_mac),
  ];
}

enum Status {
  active('Active', AppColors.tertiaryContainer, AppColors.onTertiaryContainer),
  inProgress('In Progress', AppColors.tertiaryContainer, AppColors.onTertiaryContainer),
  shipped('Shipped', AppColors.tertiaryContainer, AppColors.onTertiaryContainer),
  completed('Completed', AppColors.successContainer, AppColors.onSuccessContainer),
  live('Live', AppColors.successContainer, AppColors.onSuccessContainer),
  accepted('Accepted', AppColors.successContainer, AppColors.onSuccessContainer),
  verified('Verified', AppColors.successContainer, AppColors.onSuccessContainer),
  cancelled('Cancelled', AppColors.errorContainer, AppColors.onErrorContainer),
  rejected('Rejected', AppColors.errorContainer, AppColors.onErrorContainer),
  pending('Pending', AppColors.warningContainer, AppColors.onWarningContainer),
  paymentDue('Payment Due', AppColors.warningContainer, AppColors.onWarningContainer),
  withdrawn('Withdrawn', AppColors.surfaceContainer, AppColors.onSurfaceVariant);

  const Status(this.label, this.bg, this.fg);
  final String label;
  final Color bg;
  final Color fg;
}

class Order {
  const Order(this.listing, this.status, this.amount, this.party, this.date);
  final Listing listing;
  final Status status;
  final int amount;
  final String party;
  final String date;
}

class Bid {
  const Bid(this.listing, this.title, this.subtitle, this.status, this.amount);
  final Listing listing;
  final String title;
  final String subtitle;
  final Status status;
  final double amount;

  /// Amount after the 5% platform fee.
  double get net => amount * 0.95;
}

class ChatPreview {
  ChatPreview({
    required this.name,
    required this.initials,
    required this.message,
    required this.time,
    this.unread = 0,
    this.avatar,
    this.online = false,
    this.read = false,
    Color? color,
  }) : color = color ?? AppColors.secondaryContainer;
  final String name;
  final String initials;
  final String message;
  final String time;
  final int unread;
  final String? avatar;
  final bool online;
  final bool read;
  final Color color;
}

class AppNotification {
  const AppNotification(this.icon, this.bg, this.fg, this.title, this.body, this.time,
      {this.unread = false});
  final IconData icon;
  final Color bg;
  final Color fg;
  final String title;
  final String body;
  final String time;
  final bool unread;
}

class Review {
  const Review(this.name, this.initials, this.date, this.rating, this.text, this.color);
  final String name;
  final String initials;
  final String date;
  final double rating;
  final String text;
  final Color color;
}

abstract final class ActivityData {
  static const orders = [
    Order(MockData.vespa, Status.active, 3500, 'Buyer: Marcus Chen', 'Dec 15, 2026'),
    Order(MockData.fuji, Status.completed, 1740, 'Seller: Sofia Patel', 'Dec 11, 2026'),
    Order(MockData.macbook, Status.cancelled, 1450, 'Seller: Liam Brooks', 'Dec 04, 2026'),
  ];

  static const bids = [
    Bid(MockData.trek, '2021 Trek Checkpoint ALR 5', 'Submitted 2h ago', Status.pending, 1200),
    Bid(MockData.fuji, 'Fujifilm X-T5 + 23mm f/1.4', 'Accepted Dec 14, 2026', Status.accepted, 1740),
    Bid(MockData.op1, 'OP-1 Field Synthesizer', 'Closed Dec 10, 2026', Status.rejected, 1350),
    Bid(MockData.macbook, 'MacBook Pro 14" M3 Pro', 'Withdrawn Dec 06, 2026', Status.withdrawn, 1400),
  ];

  // Getters (not const) so tinted colours follow the active colour scheme.
  static List<ChatPreview> get chats => [
    ChatPreview(
      name: 'Marcus Chen',
      initials: 'MC',
      message: 'Can I inspect the Vespa at 4pm?',
      time: '10:42 AM',
      unread: 2,
      avatar: Img.avatar,
      online: true,
    ),
    ChatPreview(
      name: 'Sofia Patel',
      initials: 'SP',
      message: 'Thanks! Camera arrived safely.',
      time: '9:18 AM',
      read: true,
    ),
    ChatPreview(
      name: 'Liam Brooks',
      initials: 'LB',
      message: 'Sent the shipping receipt PDF',
      time: 'Yesterday',
      unread: 1,
      color: AppColors.tertiaryContainer,
    ),
    ChatPreview(
      name: 'Amina Khalid',
      initials: 'AK',
      message: r'I can do $1,220 for the Trek bike.',
      time: 'Dec 12',
      color: AppColors.surfaceContainer,
    ),
  ];

  static List<AppNotification> get notificationsToday => [
    AppNotification(Icons.gavel, AppColors.bidContainer, AppColors.bidText, 'New bid received',
        r'Marcus Chen bid $3,500 on 2022 Vespa Primavera 150.', '12m ago',
        unread: true),
    AppNotification(Icons.verified_user_outlined, AppColors.successContainer, AppColors.success,
        'Escrow payment held', r'$3,710.00 is locked in BidWorks Escrow for Order #BW-8492.', '2h ago',
        unread: true),
  ];

  static const notificationsEarlier = [
    AppNotification(Icons.chat_bubble_outline, AppColors.surfaceLow, AppColors.onSurfaceVariant,
        'New message from Sofia Patel', 'Thanks! Camera arrived safely.', 'Yesterday'),
    AppNotification(Icons.badge_outlined, AppColors.tertiaryContainer, AppColors.onTertiaryContainer,
        'ID verification approved', 'Your Verified Seller badge is now active on all listings.',
        'Dec 11, 2026'),
  ];

  static List<Review> get reviews => [
    Review('Marcus Chen', 'MC', 'Dec 12, 2026', 5.0,
        'Super smooth handover! The camera was spotless, and Elena included the original box and extra battery.',
        AppColors.secondaryContainer),
    Review('Sofia Patel', 'SP', 'Nov 29, 2026', 5.0,
        'Great communication in chat and fast shipping. Escrow release worked seamlessly.',
        AppColors.tertiaryContainer),
  ];
}
