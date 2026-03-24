import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import '../bloc/auth_cubit.dart';
import '../bloc/auth_state.dart';
import '../bloc/room_cubit.dart';
import '../bloc/room_state.dart';

class RoomPlaysScreen extends StatefulWidget {
  const RoomPlaysScreen({super.key});

  @override
  State<RoomPlaysScreen> createState() => _RoomPlaysScreenState();
}

class _RoomPlaysScreenState extends State<RoomPlaysScreen> {
  @override
  void initState() {
    super.initState();
    context.read<RoomCubit>().loadRooms();
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AuthCubit, AuthState>(
      builder: (context, authState) {
        return Scaffold(
          backgroundColor: const Color(0xFFD6EEFF),
          body: SafeArea(
            child: Column(
              children: [
                // ── TOP NAV BAR ──────────────────────────────────────────
                _TopNavBar(),

                // ── HEADER ───────────────────────────────────────────────
                Padding(
                  padding: const EdgeInsets.fromLTRB(20, 20, 20, 0),
                  child: Row(
                    children: [
                      Container(
                        width: 36,
                        height: 36,
                        decoration: BoxDecoration(
                          color: const Color(0xFF4A90E2).withOpacity(0.15),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: const Icon(
                          Icons.gamepad_rounded,
                          color: Color(0xFF4A90E2),
                          size: 22,
                        ),
                      ),
                      const SizedBox(width: 10),
                      const Text(
                        'Danh sách phòng chơi',
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.w700,
                          color: Color(0xFF1A2E44),
                        ),
                      ),
                    ],
                  ).animate().fadeIn(duration: 400.ms).slideY(begin: -0.2),
                ),

                const SizedBox(height: 16),

                // ── ACTION BUTTONS ────────────────────────────────────────
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Row(
                    children: [
                      Expanded(
                        child: _ActionButton(
                          icon: Icons.tag_rounded,
                          label: 'Vào bằng code',
                          onTap: () => _showJoinRoomDialog(context),
                          delay: 200,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: _ActionButton(
                          icon: Icons.add_circle_outline_rounded,
                          label: 'Tạo phòng mới',
                          onTap: () => _showCreateRoomDialog(context),
                          delay: 300,
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 12),

                // ── QUICK JOIN BUTTON ─────────────────────────────────────
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child:
                      SizedBox(
                            width: 140,
                            child: ElevatedButton(
                              onPressed: () => _showJoinRoomDialog(context),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: const Color(0xFF6FCF97),
                                foregroundColor: Colors.white,
                                padding: const EdgeInsets.symmetric(
                                  vertical: 12,
                                ),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(24),
                                ),
                                elevation: 0,
                              ),
                              child: const Text(
                                'Vào chơi',
                                style: TextStyle(
                                  fontSize: 15,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                          )
                          .animate(delay: 400.ms)
                          .fadeIn()
                          .scale(begin: Offset(0.9, 0.9)),
                ),

                const SizedBox(height: 16),

                // ── ROOM LIST ─────────────────────────────────────────────
                Expanded(
                  child: BlocBuilder<RoomCubit, RoomState>(
                    builder: (context, roomState) {
                      if (roomState.status == RoomStatus.loading &&
                          roomState.rooms.isEmpty) {
                        return const Center(child: CircularProgressIndicator());
                      }

                      if (roomState.status == RoomStatus.failure) {
                        return Center(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              const Icon(
                                Icons.error_outline,
                                size: 48,
                                color: Colors.red,
                              ),
                              const SizedBox(height: 16),
                              Text(
                                roomState.errorMessage ?? 'Đã có lỗi xảy ra',
                              ),
                              const SizedBox(height: 16),
                              ElevatedButton(
                                onPressed: () =>
                                    context.read<RoomCubit>().refresh(),
                                child: const Text('Thử lại'),
                              ),
                            ],
                          ),
                        );
                      }

                      if (roomState.rooms.isEmpty) {
                        return Center(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(
                                Icons.inbox_rounded,
                                size: 56,
                                color: Colors.blue.shade200,
                              ),
                              const SizedBox(height: 16),
                              const Text(
                                'Chưa có phòng chơi nào',
                                style: TextStyle(
                                  color: Color(0xFF5A7FA8),
                                  fontSize: 15,
                                ),
                              ),
                            ],
                          ),
                        );
                      }

                      return RefreshIndicator(
                        onRefresh: () =>
                            context.read<RoomCubit>().loadRooms(refresh: true),
                        child: ListView.separated(
                          padding: const EdgeInsets.fromLTRB(20, 4, 20, 24),
                          itemCount: roomState.rooms.length,
                          separatorBuilder: (_, __) =>
                              const SizedBox(height: 12),
                          itemBuilder: (context, index) {
                            final room = roomState.rooms[index];
                            return _RoomCard(
                              room: room,
                              index: index,
                              onTap: () =>
                                  context.read<RoomCubit>().joinRoom(room.code),
                            );
                          },
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  void _showJoinRoomDialog(BuildContext context) {
    // TODO: Implement join room dialog
  }

  void _showCreateRoomDialog(BuildContext context) {
    // TODO: Implement create room dialog
  }
}

// ── TOP NAV BAR ──────────────────────────────────────────────────────────────

class _TopNavBar extends StatelessWidget {
  const _TopNavBar();

  @override
  Widget build(BuildContext context) {
    final currentRoute = GoRouterState.of(context).uri.toString();

    final items = [
      _NavItem(icon: Icons.home_rounded, route: '/home'),
      _NavItem(icon: Icons.gamepad_rounded, route: '/roomplays'),
      _NavItem(icon: Icons.menu_book_rounded, route: '/topics'),
      _NavItem(icon: Icons.emoji_events_rounded, route: '/ranking'),
      _NavItem(icon: Icons.person_rounded, route: '/history'),
      _NavItem(icon: Icons.settings_rounded, route: '/settings'),
    ];

    return Container(
      margin: const EdgeInsets.fromLTRB(16, 12, 16, 0),
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.06),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: items.map((item) {
          final isActive =
              currentRoute == item.route ||
              (currentRoute.isEmpty && item.route == '/home');
          return GestureDetector(
            onTap: () => context.go(item.route),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: isActive ? const Color(0xFF4A90E2) : Colors.transparent,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(
                item.icon,
                size: 22,
                color: isActive ? Colors.white : const Color(0xFF9DB8D2),
              ),
            ),
          );
        }).toList(),
      ),
    ).animate().fadeIn(duration: 300.ms);
  }
}

class _NavItem {
  final IconData icon;
  final String route;
  const _NavItem({required this.icon, required this.route});
}

// ── ACTION BUTTON ─────────────────────────────────────────────────────────────

class _ActionButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;
  final int delay;

  const _ActionButton({
    required this.icon,
    required this.label,
    required this.onTap,
    required this.delay,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
          onTap: onTap,
          child: Container(
            padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 14),
            decoration: BoxDecoration(
              color: const Color(0xFF4A90E2),
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                BoxShadow(
                  color: const Color(0xFF4A90E2).withOpacity(0.3),
                  blurRadius: 8,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(icon, color: Colors.white, size: 18),
                const SizedBox(width: 6),
                Flexible(
                  child: Text(
                    label,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                    ),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
          ),
        )
        .animate(delay: delay.ms)
        .fadeIn(duration: 350.ms)
        .scale(begin: const Offset(0.9, 0.9), curve: Curves.easeOutBack);
  }
}

// ── ROOM CARD ─────────────────────────────────────────────────────────────────

class _RoomCard extends StatelessWidget {
  final dynamic room;
  final int index;
  final VoidCallback onTap;

  const _RoomCard({
    required this.room,
    required this.index,
    required this.onTap,
  });

  IconData _iconFromType(String iconType) {
    switch (iconType.toLowerCase()) {
      case 'technology':
        return Icons.computer_rounded;
      case 'movie':
        return Icons.videocam_rounded;
      case 'animal':
        return Icons.pets_rounded;
      case 'game':
        return Icons.gamepad_rounded;
      case 'travel':
        return Icons.flight_rounded;
      default:
        return Icons.extension_rounded;
    }
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
          onTap: onTap,
          child: Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.05),
                  blurRadius: 10,
                  offset: const Offset(0, 3),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Badge row
                if (room.isReady)
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: const Color(0xFF4A90E2).withOpacity(0.12),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: const Text(
                      'Sẵn sàng',
                      style: TextStyle(
                        color: Color(0xFF4A90E2),
                        fontSize: 11,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),

                const SizedBox(height: 12),

                // Center icon + info
                Row(
                  children: [
                    // Icon circle
                    Container(
                      width: 60,
                      height: 60,
                      decoration: BoxDecoration(
                        color: const Color(0xFFD6EEFF),
                        shape: BoxShape.circle,
                      ),
                      child: Icon(
                        _iconFromType(room.iconType),
                        size: 30,
                        color: const Color(0xFF4A90E2),
                      ),
                    ),

                    const SizedBox(width: 14),

                    // Name + code
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          if (room.name.isNotEmpty)
                            Text(
                              room.name,
                              style: const TextStyle(
                                fontSize: 15,
                                fontWeight: FontWeight.w700,
                                color: Color(0xFF1A2E44),
                              ),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                          const SizedBox(height: 4),
                          Row(
                            children: [
                              Icon(
                                Icons.tag_rounded,
                                size: 14,
                                color: Colors.grey.shade500,
                              ),
                              const SizedBox(width: 2),
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 8,
                                  vertical: 2,
                                ),
                                constraints: const BoxConstraints(
                                  maxWidth: 180,
                                ),
                                decoration: BoxDecoration(
                                  color: const Color(0xFFEAF4FF),
                                  borderRadius: BorderRadius.circular(6),
                                ),
                                child: Text(
                                  room.code,
                                  maxLines: 1,
                                  style: const TextStyle(
                                    fontSize: 12,
                                    fontWeight: FontWeight.w600,
                                    overflow: TextOverflow.ellipsis,
                                    color: Color(0xFF4A90E2),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 14),

                // Stats row
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 8,
                  ),
                  decoration: BoxDecoration(
                    color: const Color(0xFFF5FAFF),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.people_rounded,
                        size: 16,
                        color: Colors.grey.shade500,
                      ),
                      const SizedBox(width: 4),
                      Text(
                        room.playerCount,
                        style: TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w500,
                          color: Colors.grey.shade700,
                        ),
                      ),
                      Container(
                        margin: const EdgeInsets.symmetric(horizontal: 16),
                        width: 1,
                        height: 14,
                        color: Colors.grey.shade300,
                      ),
                      const Icon(
                        Icons.emoji_events_rounded,
                        size: 16,
                        color: Colors.amber,
                      ),
                      const SizedBox(width: 4),
                      Text(
                        room.points.toString(),
                        style: TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w500,
                          color: Colors.grey.shade700,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        )
        .animate(delay: (300 + index * 80).ms)
        .fadeIn(duration: 350.ms)
        .slideY(begin: 0.15, end: 0, curve: Curves.easeOut);
  }
}
