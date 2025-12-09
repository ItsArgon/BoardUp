import 'package:flutter_test/flutter_test.dart';
import 'package:commit_crew_project/Models/clubs_page_model.dart';
import 'package:cloud_firestore/cloud_firestore.dart';


void main () {
  test('test to see if data holder is working correctly', () {
    clubDataHolder testClub = new clubDataHolder(clubName: 'big bodied bandits', clubPicture: '', clubMembers: ['jerry', 'brodie', 'sam', 'bobby'], 
    maxClubMembers: 4, weeklyMeetUpDate: 'Modays', weeklyMeetUpTime: '11 pm', 
    owner: 'big bodied bobby', clubMeetupLocation: 'the krusty krab'); 

    expect(testClub.clubName, 'big bodied bandits'); 
    expect(testClub.clubPicture, '');
    expect(testClub.clubMembers, ['jerry', 'brodie', 'sam', 'bobby']);
    expect(testClub.maxClubMembers, 4);
    expect(testClub.weeklyMeetUpDate, 'Modays');
    expect(testClub.weeklyMeetUpTime, '11 pm');
    expect(testClub.owner, 'big bodied bobby');
    expect(testClub.clubMeetupLocation, 'the krusty krab');


  });

  test('check isAlreadyMember function', () {
    clubDataHolder testClub = new clubDataHolder(clubName: 'big bodied bandits', clubPicture: '', clubMembers: ['jerry', 'brodie', 'sam', 'bobby'], 
    maxClubMembers: 4, weeklyMeetUpDate: 'Modays', weeklyMeetUpTime: '11 pm', 
    owner: 'big bodied bobby', clubMeetupLocation: 'the krusty krab'); 

    ClubsPageModel testModel = new ClubsPageModel(); 

    expect(testModel.isAlreadyMember('jerry', testClub), true); 
    expect(testModel.isAlreadyMember('tom', testClub), false); 
    expect(testModel.isAlreadyMember('JERRY', testClub), false); 


  });

  test('check isOwner function', () {
    clubDataHolder testClub = new clubDataHolder(clubName: 'big bodied bandits', clubPicture: '', clubMembers: ['jerry', 'brodie', 'sam', 'bobby'], 
    maxClubMembers: 4, weeklyMeetUpDate: 'Modays', weeklyMeetUpTime: '11 pm', 
    owner: 'big bodied bobby', clubMeetupLocation: 'the krusty krab'); 

    ClubsPageModel testModel = new ClubsPageModel(); 

    expect(testModel.isOwner('big bodied bobby', testClub), true); 
    expect(testModel.isOwner('tom', testClub), false); 
    expect(testModel.isOwner('BIG BODIED BOBBY', testClub), false); 
  });
}