
import 'package:flutter_test/flutter_test.dart';
import 'package:commit_crew_project/Models/search_bar_page_model.dart';
import 'package:cloud_firestore/cloud_firestore.dart';


void main() {

  group('unit test to make sure ranking is set properly', () {

    test('Test for rating of Users',() {
      userDataHolder testUser = new userDataHolder(name: 'Tobias', profileImagePath: '', userId: 'xad171Sd'); 
      testUser.findRatingOfReletivity('tboias'); 
      double test3 = 4/6; 
      expect(testUser.rating, test3);

    }); 

    test('test for rating of Events', () {
      EventsDataHolder testEvent = new EventsDataHolder(creatorID: 'FartNugget', date: '12/22/25', description: 'stinky smelly area', 
        imageURL: '', location: '22 E St ', subtitle: 'dum dum', time: '12:22', title: 'FartSmellers'); 
        //tests if rating with name works
        testEvent.findRatingOfReletivity('stikSmellers', true, true);
        double test1 = 8/12;
        expect(testEvent.rating, test1);
        //rating with date
        testEvent.findRatingOfReletivity('12/12/23', true, true);
        test1 = 6/8;
        expect(testEvent.rating, test1);
        //changing the true false around
        testEvent.findRatingOfReletivity('12/12/23', true, false);
        test1 = 6/8;
        expect(testEvent.rating, test1);

        testEvent.findRatingOfReletivity('stikSmellers', true, false);
        test1 = 0;
        expect(testEvent.rating, test1);

        testEvent.findRatingOfReletivity('12/12/23', false, true);
        test1 = 0;
        expect(testEvent.rating, test1);

        testEvent.findRatingOfReletivity('stikSmellers', false, true);
        test1 = 8/12;
        expect(testEvent.rating, test1);
    });
    
    test('test for rating of Games', () {
      GamesDataHolder testGames = new GamesDataHolder(description: 'game is pretty hype', name: 'loony toons'); 
      testGames.findRatingOfReletivity('boony Toons');
      double test2 = 10/11;
      expect(testGames.rating, test2);
    });

    test('test for getting var from games', () {
      GamesDataHolder testGames = new GamesDataHolder(description: 'game is pretty hype', name: 'loony toons'); 

      expect(testGames.description, 'game is pretty hype');
      expect(testGames.name, 'loony toons'); 

    });

    test('test for getting var from events', () {
      EventsDataHolder testEvent = new EventsDataHolder(creatorID: 'FartNugget', date: '12/22/25', description: 'stinky smelly area', 
        imageURL: '', location: '22 E St', subtitle: 'dum dum', time: '12:22', title: 'FartSmellers'); 

      expect(testEvent.creatorID, 'FartNugget');
      expect(testEvent.date, '12/22/25'); 
      expect(testEvent.description, 'stinky smelly area'); 
      expect(testEvent.imageURL, '');
      expect(testEvent.location, '22 E St');
      expect(testEvent.subtitle, 'dum dum');
      expect(testEvent.time, '12:22');
      expect(testEvent.title, 'FartSmellers');

    });

    test('test for getting var from users', () {
      userDataHolder testUser = new userDataHolder(name: 'Tobias', profileImagePath: '', userId: 'xad171Sd');

      expect(testUser.name, 'Tobias');
      expect(testUser.profileImagePath, ''); 
      expect(testUser.userId, 'xad171Sd'); 
    });



    
  }
  );


}


