import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../constants/app_constants.dart';
import '../models/person_detail_model.dart';
import '../services/people_service.dart';

class PersonDetailScreen extends StatefulWidget {
  final int personId;
  final String personName;

  const PersonDetailScreen({
    super.key,
    required this.personId,
    required this.personName,
  });

  @override
  State<PersonDetailScreen> createState() => _PersonDetailScreenState();
}

class _PersonDetailScreenState extends State<PersonDetailScreen> {
  final PeopleService _service = PeopleService();
  PersonDetail? _detail;
  bool _isLoading = true;
  String? _error;
  bool _showFullBio = false;

  @override
  void initState() {
    super.initState();
    _loadDetail();
  }

  Future<void> _loadDetail() async {
    setState(() {
      _isLoading = true;
      _error = null;
    });
    try {
      final detail = await _service.getPersonDetail(widget.personId);
      setState(() {
        _detail = detail;
        _isLoading = false;
      });
    } catch (e) {
      setState(() {
        _error = e.toString();
        _isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0D1B2A),
      body: _isLoading
          ? const Center(
              child: CircularProgressIndicator(color: Color(0xFF01B4E4)),
            )
          : _error != null
              ? _buildError()
              : _buildDetail(),
    );
  }

  Widget _buildError() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(Icons.error_outline, color: Colors.redAccent, size: 60),
          const SizedBox(height: 16),
          const Text('Failed to load details',
              style: TextStyle(color: Colors.white, fontSize: 18)),
          const SizedBox(height: 8),
          Text(_error!,
              style: const TextStyle(color: Colors.white54),
              textAlign: TextAlign.center),
          const SizedBox(height: 20),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF01B4E4)),
            onPressed: _loadDetail,
            child:
                const Text('Retry', style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }

  Widget _buildDetail() {
    final d = _detail!;
    return CustomScrollView(
      slivers: [
        SliverAppBar(
          expandedHeight: 400,
          pinned: true,
          backgroundColor: const Color(0xFF0D1B2A),
          leading: IconButton(
            icon: const Icon(Icons.arrow_back_ios_new, color: Colors.white),
            onPressed: () => Navigator.pop(context),
          ),
          flexibleSpace: FlexibleSpaceBar(
            background: Stack(
              fit: StackFit.expand,
              children: [
                if (d.profilePath != null)
                  CachedNetworkImage(
                    imageUrl:
                        '${AppConstants.imageBaseUrlOriginal}${d.profilePath}',
                    fit: BoxFit.cover,
                    placeholder: (_, __) => Container(
                        color: const Color(0xFF1E2A3A)),
                    errorWidget: (_, __, ___) => Container(
                      color: const Color(0xFF1E2A3A),
                      child: const Icon(Icons.person,
                          size: 80, color: Colors.white30),
                    ),
                  )
                else
                  Container(
                    color: const Color(0xFF1E2A3A),
                    child: const Icon(Icons.person,
                        size: 100, color: Colors.white30),
                  ),
                // Gradient overlay
                const DecoratedBox(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [Colors.transparent, Color(0xFF0D1B2A)],
                      stops: [0.5, 1.0],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Name & department
                Text(
                  d.name,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 26,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8),
                if (d.knownForDepartment != null)
                  Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
                    decoration: BoxDecoration(
                      color: const Color(0xFF01B4E4).withOpacity(0.2),
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(
                          color: const Color(0xFF01B4E4), width: 0.5),
                    ),
                    child: Text(
                      d.knownForDepartment!,
                      style: const TextStyle(
                          color: Color(0xFF01B4E4),
                          fontWeight: FontWeight.w600),
                    ),
                  ),
                const SizedBox(height: 20),

                // Stats row
                Row(
                  children: [
                    _StatChip(
                        icon: Icons.trending_up,
                        label: 'Popularity',
                        value: d.popularity.toStringAsFixed(1),
                        color: Colors.amber),
                    const SizedBox(width: 12),
                    _StatChip(
                        icon: Icons.person,
                        label: 'Gender',
                        value: d.genderLabel,
                        color: const Color(0xFF01B4E4)),
                  ],
                ),
                const SizedBox(height: 20),

                // Personal info
                _buildInfoSection(d),
                const SizedBox(height: 20),

                // Biography
                if (d.biography != null && d.biography!.isNotEmpty) ...[
                  const Text(
                    'Biography',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 10),
                  GestureDetector(
                    onTap: () =>
                        setState(() => _showFullBio = !_showFullBio),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          d.biography!,
                          maxLines: _showFullBio ? null : 4,
                          overflow: _showFullBio
                              ? TextOverflow.visible
                              : TextOverflow.ellipsis,
                          style: const TextStyle(
                            color: Colors.white70,
                            fontSize: 14,
                            height: 1.6,
                          ),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          _showFullBio ? 'Show less' : 'Read more',
                          style: const TextStyle(
                            color: Color(0xFF01B4E4),
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
                const SizedBox(height: 20),

                // Also known as
                if (d.alsoKnownAs.isNotEmpty) ...[
                  const Text(
                    'Also Known As',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: d.alsoKnownAs
                        .take(6)
                        .map((name) => Chip(
                              label: Text(name,
                                  style: const TextStyle(
                                      color: Colors.white, fontSize: 12)),
                              backgroundColor: const Color(0xFF1E2A3A),
                              side: BorderSide.none,
                            ))
                        .toList(),
                  ),
                ],
                const SizedBox(height: 30),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildInfoSection(PersonDetail d) {
    final items = <_InfoItem>[];
    if (d.birthday != null)
      items.add(_InfoItem(Icons.cake, 'Birthday', d.birthday!));
    if (d.deathday != null)
      items.add(_InfoItem(Icons.history, 'Died', d.deathday!));
    if (d.placeOfBirth != null)
      items.add(_InfoItem(Icons.location_on, 'Born in', d.placeOfBirth!));
    if (d.imdbId != null)
      items.add(_InfoItem(Icons.movie, 'IMDB', d.imdbId!));

    if (items.isEmpty) return const SizedBox();

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFF1E2A3A),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        children: items
            .map((item) => Padding(
                  padding: const EdgeInsets.symmetric(vertical: 8),
                  child: Row(
                    children: [
                      Icon(item.icon,
                          color: const Color(0xFF01B4E4), size: 18),
                      const SizedBox(width: 12),
                      Text(item.label,
                          style: const TextStyle(
                              color: Colors.white54, fontSize: 13)),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          item.value,
                          style: const TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.w600,
                              fontSize: 13),
                          textAlign: TextAlign.right,
                        ),
                      ),
                    ],
                  ),
                ))
            .toList(),
      ),
    );
  }
}

class _InfoItem {
  final IconData icon;
  final String label;
  final String value;
  _InfoItem(this.icon, this.label, this.value);
}

class _StatChip extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  final Color color;

  const _StatChip(
      {required this.icon,
      required this.label,
      required this.value,
      required this.color});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: const Color(0xFF1E2A3A),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          children: [
            Icon(icon, color: color, size: 22),
            const SizedBox(height: 4),
            Text(value,
                style: TextStyle(
                    color: color,
                    fontWeight: FontWeight.bold,
                    fontSize: 15)),
            Text(label,
                style:
                    const TextStyle(color: Colors.white54, fontSize: 11)),
          ],
        ),
      ),
    );
  }
}
