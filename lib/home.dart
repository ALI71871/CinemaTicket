import 'package:flutter/material.dart';
import 'movie.dart';

class Home extends StatefulWidget {
  const Home({Key? key}) : super(key: key);

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  Movie selectedMovie = movieList.first;
  int currentVIPLevel = 0;
  int ticketCount = 1;


  bool purchaseMade = false;


  void updateMovie(Movie movie) {
    setState(() {
      selectedMovie = movie;
      purchaseMade = false;
    });
  }


  void updateVIP(int vip) {
    setState(() {
      currentVIPLevel = vip;
      purchaseMade = false;
    });
  }


  void updateTicketCount(String value) {
    setState(() {
      ticketCount = int.tryParse(value) ?? 1;
      purchaseMade = false;
    });
  }


  int get ticketPrice {
    if (currentVIPLevel == 0) return 10;
    if (currentVIPLevel == 1) return 15;
    return 20;
  }


  void buyTicket() {
    setState(() {
      purchaseMade = true;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Cinema Ticket'),
        centerTitle: true,
        backgroundColor: Colors.red[900],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Select Movie',
              style: TextStyle(fontSize: 18),
            ),

            MyDropdownMenuWidget(updateMovie: updateMovie),

            const SizedBox(height: 20),

            VIPWidget(
              movie: selectedMovie,
              updateVIP: updateVIP,
            ),

            const SizedBox(height: 20),

            const Text(
              "Number of Tickets:",
              style: TextStyle(fontSize: 18),
            ),

            const SizedBox(height: 10),

            TextField(
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                border: OutlineInputBorder(),

              ),
              onChanged: updateTicketCount,
            ),

            const SizedBox(height: 10),

            // Buy Ticket Button
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: buyTicket,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.black,
                  foregroundColor: Colors.white
                ),
                child: const Text(
                  'Buy Ticket',
                  style: TextStyle(fontSize: 18),

                ),
              ),
            ),

            const SizedBox(height: 20),


            if (purchaseMade) ...[
              Text(
                'Movie: ${selectedMovie.name} at ${selectedMovie.time}',
                style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              Text(
                'VIP Level: ${["Standard", "VIP", "Premium"][currentVIPLevel]}',
                style: const TextStyle(fontSize: 18),
              ),
              Text(
                'Tickets: $ticketCount',
                style: const TextStyle(fontSize: 18),
              ),
              Text(
                'Total Price: \$${ticketPrice * ticketCount}',
                style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
            ],

            const SizedBox(height: 20),

            const Text(
              'Thank You For Visiting Us',
              style: TextStyle(fontSize: 18),
            ),
          ],
        ),
      ),
    );
  }
}