import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../utils/app_colors.dart';

class DraftBoardScreen extends StatefulWidget {
  const DraftBoardScreen({super.key});

  @override
  State<DraftBoardScreen> createState() => _DraftBoardScreenState();
}

class _DraftBoardScreenState extends State<DraftBoardScreen> {
  List<Map<String, dynamic>> players = [];
  Map<int, List<Map<String, dynamic>>> playersByRound = {};

  void _changePlayerRating(Map<String, dynamic> player) {
    final currentRating = player['rating'] as String;
    final filledStars = currentRating.split('★').length - 1;
    
    int nextStars = (filledStars % 5) + 1;
    String newRating = '★' * nextStars + '☆' * (5 - nextStars);
    
    setState(() {
      player['rating'] = newRating;
    });
  }

  @override
  void initState() {
    super.initState();
    _loadPlayers();
  }

  Future<void> _loadPlayers() async {
    try {
      final String data = await rootBundle.loadString('assets/draft_players.csv');
      final List<String> rows = data.split('\n');
      
      // Skip header row
      for (int i = 1; i < rows.length; i++) {
        final row = rows[i];
        if (row.trim().isNotEmpty) {
          final values = row.split(',');
          if (values.length >= 6) {
            final player = {
              'name': values[0],
              'position': values[1],
              'college': values[2],
              'height': values[3],
              'rating': values[4],
              'round': int.tryParse(values[5]) ?? 1,
            };
            players.add(player);
          }
        }
      }

      // Group players by round
      for (final player in players) {
        final round = player['round'] as int;
        if (!playersByRound.containsKey(round)) {
          playersByRound[round] = [];
        }
        playersByRound[round]!.add(player);
      }

      setState(() {});
    } catch (e) {
      // Error loading players - show empty state
      setState(() {});
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.scaffoldBackground,
      appBar: AppBar(
        title: Column(
          children: [
            const SizedBox(height: 8),
            // MLV Logo and Draft Portal
            Image.asset(
              'assets/images/MLVblack.png',
              height: 24,
              errorBuilder: (context, error, stackTrace) {
                return const Icon(
                  Icons.sports_volleyball,
                  size: 24,
                  color: AppColors.black,
                );
              },
            ),
            const SizedBox(height: 4),
            const Text(
              'Draft Portal',
              style: TextStyle(
                fontWeight: FontWeight.w400,
                fontSize: 12,
                color: AppColors.secondaryText,
              ),
            ),
            const SizedBox(height: 12),
            // Team Logo and Name
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              mainAxisSize: MainAxisSize.min,
              children: [
                Image.asset(
                  'assets/images/ATL.png',
                  height: 32,
                  width: 32,
                  errorBuilder: (context, error, stackTrace) {
                    return const Icon(
                      Icons.sports_volleyball,
                      size: 32,
                      color: AppColors.black,
                    );
                  },
                ),
                const SizedBox(width: 12),
                const Text(
                  'Atlanta Vibe',
                  style: TextStyle(
                    fontWeight: FontWeight.w500,
                    fontSize: 18,
                  ),
                ),
              ],
            ),
          ],
        ),
        centerTitle: true,
        backgroundColor: AppColors.white,
        foregroundColor: AppColors.black,
        elevation: 0,
        toolbarHeight: 100,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, size: 20),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Column(
        children: [
          // Draft Board Title
          const Padding(
            padding: EdgeInsets.all(24.0),
            child: Text(
              'Draft Board',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w500,
                color: AppColors.primaryText,
              ),
            ),
          ),
          // Draft Board Content
          Expanded(
            child: playersByRound.isEmpty
                ? const Center(
                    child: CircularProgressIndicator(
                      color: AppColors.black,
                    ),
                  )
                : SingleChildScrollView(
                    padding: const EdgeInsets.symmetric(horizontal: 24),
                    child: Column(
                      children: [
                        // Rounds 1-5
                        for (int round = 1; round <= 5; round++)
                          _buildRoundRow(round, playersByRound[round] ?? []),
                        // Overflow section for remaining players
                        _buildOverflowSection(),
                      ],
                    ),
                  ),
          ),
        ],
      ),
    );
  }

  Widget _buildRoundRow(int round, List<Map<String, dynamic>> players) {
    // Limit to 8 players per round
    final displayPlayers = players.take(8).toList();
    
    return Container(
      margin: const EdgeInsets.only(bottom: 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            decoration: BoxDecoration(
              color: AppColors.black,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Text(
              'Round $round',
              style: const TextStyle(
                color: AppColors.white,
                fontSize: 14,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
          const SizedBox(height: 12),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: displayPlayers
                  .map((player) => Container(
                        width: 200,
                        margin: const EdgeInsets.only(right: 12),
                        child: _buildPlayerCard(player),
                      ))
                  .toList(),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildOverflowSection() {
    // Get all players beyond the first 8 in each round
    List<Map<String, dynamic>> overflowPlayers = [];
    
    for (int round = 1; round <= 5; round++) {
      final roundPlayers = playersByRound[round] ?? [];
      if (roundPlayers.length > 8) {
        overflowPlayers.addAll(roundPlayers.skip(8));
      }
    }

    if (overflowPlayers.isEmpty) {
      return const SizedBox.shrink();
    }

    return _OverflowRow(
      players: overflowPlayers,
      onRatingChange: _changePlayerRating,
    );
  }

  Widget _buildPlayerCard(Map<String, dynamic> player) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.lightGrey,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            player['name'],
            style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w500,
              color: AppColors.primaryText,
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
          const SizedBox(height: 6),
          Text(
            player['position'],
            style: const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w500,
              color: AppColors.primaryText,
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
          const SizedBox(height: 3),
          Text(
            player['college'],
            style: const TextStyle(
              fontSize: 11,
              color: AppColors.secondaryText,
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
          const SizedBox(height: 3),
          Text(
            '${player['height']}cm',
            style: const TextStyle(
              fontSize: 11,
              color: AppColors.secondaryText,
            ),
          ),
          const SizedBox(height: 8),
          GestureDetector(
            onTap: () => _changePlayerRating(player),
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              decoration: BoxDecoration(
                color: AppColors.black,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Center(
                child: Text(
                  player['rating'],
                  style: const TextStyle(
                    color: AppColors.white,
                    fontSize: 10,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _OverflowRow extends StatefulWidget {
  final List<Map<String, dynamic>> players;
  final Function(Map<String, dynamic>) onRatingChange;

  const _OverflowRow({
    required this.players,
    required this.onRatingChange,
  });

  @override
  State<_OverflowRow> createState() => _OverflowRowState();
}

class _OverflowRowState extends State<_OverflowRow> {
  int _currentPage = 0;
  static const int _playersPerPage = 8;

  int get _totalPages => (widget.players.length / _playersPerPage).ceil();
  
  List<Map<String, dynamic>> get _currentPlayers {
    final startIndex = _currentPage * _playersPerPage;
    final endIndex = (startIndex + _playersPerPage).clamp(0, widget.players.length);
    return widget.players.sublist(startIndex, endIndex);
  }

  void _scrollLeft() {
    if (_currentPage > 0) {
      setState(() {
        _currentPage = (_currentPage - 1).clamp(0, _totalPages - 1);
      });
    }
  }

  void _scrollRight() {
    if (_currentPage < _totalPages - 1) {
      setState(() {
        _currentPage = (_currentPage + 1).clamp(0, _totalPages - 1);
      });
    }
  }

  void _changePlayerRating(Map<String, dynamic> player) {
    widget.onRatingChange(player);
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(top: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                decoration: BoxDecoration(
                  color: AppColors.secondaryText,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: const Text(
                  'Overflow',
                  style: TextStyle(
                    color: AppColors.white,
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
              const Spacer(),
              if (_totalPages > 1) ...[
                GestureDetector(
                  onTap: _currentPage > 0 ? _scrollLeft : null,
                  child: Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: _currentPage > 0 ? AppColors.black : AppColors.lightGrey,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Icon(
                      Icons.arrow_back_ios,
                      color: _currentPage > 0 ? AppColors.white : AppColors.secondaryText,
                      size: 16,
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                Text(
                  '${_currentPage + 1} / $_totalPages',
                  style: const TextStyle(
                    fontSize: 12,
                    color: AppColors.secondaryText,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(width: 8),
                GestureDetector(
                  onTap: _currentPage < _totalPages - 1 ? _scrollRight : null,
                  child: Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: _currentPage < _totalPages - 1 ? AppColors.black : AppColors.lightGrey,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Icon(
                      Icons.arrow_forward_ios,
                      color: _currentPage < _totalPages - 1 ? AppColors.white : AppColors.secondaryText,
                      size: 16,
                    ),
                  ),
                ),
              ],
            ],
          ),
          const SizedBox(height: 12),
          Center(
            child: SizedBox(
              height: 140,
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  for (int i = 0; i < 8; i++)
                    Container(
                      width: 200,
                      margin: EdgeInsets.only(right: i < 7 ? 12 : 0),
                      child: i < _currentPlayers.length
                          ? _buildPlayerCard(_currentPlayers[i])
                          : Container(
                              decoration: BoxDecoration(
                                color: AppColors.lightGrey.withValues(alpha: 0.3),
                                borderRadius: BorderRadius.circular(20),
                                border: Border.all(
                                  color: AppColors.lightGrey,
                                  style: BorderStyle.solid,
                                  width: 1,
                                ),
                              ),
                            ),
                    ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 24),
        ],
      ),
    );
  }

  Widget _buildPlayerCard(Map<String, dynamic> player) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.lightGrey,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            player['name'],
            style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w500,
              color: AppColors.primaryText,
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
          const SizedBox(height: 6),
          Text(
            player['position'],
            style: const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w500,
              color: AppColors.primaryText,
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
          const SizedBox(height: 3),
          Text(
            player['college'],
            style: const TextStyle(
              fontSize: 11,
              color: AppColors.secondaryText,
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
          const SizedBox(height: 3),
          Text(
            '${player['height']}cm',
            style: const TextStyle(
              fontSize: 11,
              color: AppColors.secondaryText,
            ),
          ),
          const SizedBox(height: 8),
          GestureDetector(
            onTap: () => _changePlayerRating(player),
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              decoration: BoxDecoration(
                color: AppColors.black,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Center(
                child: Text(
                  player['rating'],
                  style: const TextStyle(
                    color: AppColors.white,
                    fontSize: 10,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}