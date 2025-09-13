import '../models/user.dart';
import '../models/team.dart';
import '../models/player.dart';
import '../models/draft_pick.dart';

class DataService {
  static List<User> getUsers() {
    return [
      const User(
        id: '1',
        username: 'league_admin',
        name: 'League Administrator',
        userType: UserType.league,
      ),
      const User(
        id: '2',
        username: 'team1_manager',
        name: 'Phoenix Volleyball Manager',
        userType: UserType.team,
        teamId: 'team1',
        teamName: 'Phoenix Volleyball',
      ),
      const User(
        id: '3',
        username: 'team2_manager',
        name: 'Seattle Storm Manager',
        userType: UserType.team,
        teamId: 'team2',
        teamName: 'Seattle Storm',
      ),
      const User(
        id: '4',
        username: 'team3_manager',
        name: 'Miami Heat Manager',
        userType: UserType.team,
        teamId: 'team3',
        teamName: 'Miami Heat',
      ),
      const User(
        id: '5',
        username: 'team4_manager',
        name: 'Chicago Fire Manager',
        userType: UserType.team,
        teamId: 'team4',
        teamName: 'Chicago Fire',
      ),
      const User(
        id: '6',
        username: 'team5_manager',
        name: 'Boston Thunder Manager',
        userType: UserType.team,
        teamId: 'team5',
        teamName: 'Boston Thunder',
      ),
      const User(
        id: '7',
        username: 'team6_manager',
        name: 'LA Waves Manager',
        userType: UserType.team,
        teamId: 'team6',
        teamName: 'LA Waves',
      ),
      const User(
        id: '8',
        username: 'super_admin',
        name: 'System Administrator',
        userType: UserType.admin,
      ),
    ];
  }

  static List<Team> getTeams() {
    return [
      const Team(
        id: 'team1',
        name: 'Phoenix Volleyball',
        city: 'Phoenix',
        logo: '🔥',
        primaryColor: '#FF6B35',
        secondaryColor: '#FFA500',
        draftedPlayerIds: [],
        draftPosition: 1,
      ),
      const Team(
        id: 'team2',
        name: 'Seattle Storm',
        city: 'Seattle',
        logo: '⚡',
        primaryColor: '#2E8B57',
        secondaryColor: '#90EE90',
        draftedPlayerIds: [],
        draftPosition: 2,
      ),
      const Team(
        id: 'team3',
        name: 'Miami Heat',
        city: 'Miami',
        logo: '🌴',
        primaryColor: '#DC143C',
        secondaryColor: '#FFB6C1',
        draftedPlayerIds: [],
        draftPosition: 3,
      ),
      const Team(
        id: 'team4',
        name: 'Chicago Fire',
        city: 'Chicago',
        logo: '🔥',
        primaryColor: '#B22222',
        secondaryColor: '#FF4500',
        draftedPlayerIds: [],
        draftPosition: 4,
      ),
      const Team(
        id: 'team5',
        name: 'Boston Thunder',
        city: 'Boston',
        logo: '⚡',
        primaryColor: '#000080',
        secondaryColor: '#4169E1',
        draftedPlayerIds: [],
        draftPosition: 5,
      ),
      const Team(
        id: 'team6',
        name: 'LA Waves',
        city: 'Los Angeles',
        logo: '🌊',
        primaryColor: '#4682B4',
        secondaryColor: '#87CEEB',
        draftedPlayerIds: [],
        draftPosition: 6,
      ),
    ];
  }

  static List<Player> getPlayers() {
    return [
      const Player(
        id: 'player1',
        name: 'Sarah Johnson',
        position: 'Outside Hitter',
        height: 185,
        college: 'Stanford University',
        age: 22,
        country: 'USA',
        strengths: ['Powerful spike', 'Excellent serve', 'Leadership'],
        rating: 9.2,
      ),
      const Player(
        id: 'player2',
        name: 'Maria Rodriguez',
        position: 'Setter',
        height: 175,
        college: 'UCLA',
        age: 21,
        country: 'USA',
        strengths: ['Quick sets', 'Court vision', 'Consistent passing'],
        rating: 8.8,
      ),
      const Player(
        id: 'player3',
        name: 'Emily Chen',
        position: 'Middle Blocker',
        height: 190,
        college: 'Penn State',
        age: 23,
        country: 'USA',
        strengths: ['Dominant blocking', 'Quick attacks', 'Intimidating presence'],
        rating: 8.9,
      ),
      const Player(
        id: 'player4',
        name: 'Jessica Williams',
        position: 'Libero',
        height: 165,
        college: 'University of Texas',
        age: 20,
        country: 'USA',
        strengths: ['Exceptional digging', 'Consistent passing', 'Floor leadership'],
        rating: 8.5,
      ),
      const Player(
        id: 'player5',
        name: 'Anna Kowalski',
        position: 'Outside Hitter',
        height: 182,
        college: 'University of Nebraska',
        age: 22,
        country: 'Poland',
        strengths: ['Versatile attacking', 'Strong serve receive', 'Team chemistry'],
        rating: 8.7,
      ),
      const Player(
        id: 'player6',
        name: 'Sophie Laurent',
        position: 'Opposite Hitter',
        height: 188,
        college: 'University of Southern California',
        age: 24,
        country: 'France',
        strengths: ['Power hitting', 'Effective blocking', 'Clutch performance'],
        rating: 8.6,
      ),
      const Player(
        id: 'player7',
        name: 'Lisa Thompson',
        position: 'Middle Blocker',
        height: 186,
        college: 'University of Florida',
        age: 21,
        country: 'USA',
        strengths: ['Quick tempo', 'Solid blocking', 'Good footwork'],
        rating: 8.3,
      ),
      const Player(
        id: 'player8',
        name: 'Rachel Davis',
        position: 'Setter',
        height: 173,
        college: 'University of Minnesota',
        age: 22,
        country: 'USA',
        strengths: ['Creative setting', 'Strong serves', 'Game management'],
        rating: 8.4,
      ),
      const Player(
        id: 'player9',
        name: 'Megan Brown',
        position: 'Outside Hitter',
        height: 180,
        college: 'University of Washington',
        age: 23,
        country: 'USA',
        strengths: ['Consistent attacking', 'Good defense', 'Reliable passing'],
        rating: 8.2,
      ),
      const Player(
        id: 'player10',
        name: 'Amanda Wilson',
        position: 'Libero',
        height: 168,
        college: 'University of Hawaii',
        age: 20,
        country: 'USA',
        strengths: ['Outstanding defense', 'Accurate passing', 'Court awareness'],
        rating: 8.1,
      ),
      const Player(
        id: 'player11',
        name: 'Victoria Martinez',
        position: 'Opposite Hitter',
        height: 184,
        college: 'University of Colorado',
        age: 22,
        country: 'USA',
        strengths: ['Powerful spikes', 'Effective blocking', 'Mental toughness'],
        rating: 8.0,
      ),
      const Player(
        id: 'player12',
        name: 'Ashley Garcia',
        position: 'Middle Blocker',
        height: 187,
        college: 'University of Arizona',
        age: 21,
        country: 'USA',
        strengths: ['Quick attacks', 'Strong blocking', 'Good timing'],
        rating: 7.9,
      ),
    ];
  }

  static List<DraftPick> getDraftPicks() {
    final teams = getTeams();
    final picks = <DraftPick>[];
    
    for (int round = 1; round <= 2; round++) {
      for (int i = 0; i < teams.length; i++) {
        final pickNumber = (round - 1) * teams.length + i + 1;
        picks.add(
          DraftPick(
            id: 'pick_${round}_${i + 1}',
            round: round,
            pickNumber: pickNumber,
            teamId: teams[i].id,
          ),
        );
      }
    }
    
    return picks;
  }
}