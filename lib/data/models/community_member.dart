class CommunityMember {
  final String id;
  final String name;
  final String email;
  final String phone;
  final String neighborhood;
  final double rating;
  final int toolsShared;
  final int timesHelped;
  final String initials;

  const CommunityMember({
    required this.id,
    required this.name,
    this.email = '',
    this.phone = '',
    required this.neighborhood,
    required this.rating,
    required this.toolsShared,
    required this.timesHelped,
    required this.initials,
  });
}
