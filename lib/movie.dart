import 'package:flutter/material.dart';

class Movie {
  String name;
  String time;

  Movie(this.name, this.time);
}


List<Movie> movieList = [
  Movie("Joker", "3:00 PM"),
  Movie("Fast and Furious", "4:30 PM"),
  Movie("Spider-Man: Across the Spider-Verse", "6:30 PM"),
  Movie("Mission: Impossible", "8:00 PM"),
];


class MyDropdownMenuWidget extends StatefulWidget {
  const MyDropdownMenuWidget({required this.updateMovie, Key? key})
      : super(key: key);

  final Function(Movie) updateMovie;

  @override
  State<MyDropdownMenuWidget> createState() => _MyDropdownMenuWidgetState();
}

class _MyDropdownMenuWidgetState extends State<MyDropdownMenuWidget> {
  @override
  Widget build(BuildContext context) {
    return DropdownMenu<Movie>(
      width: 210.0,
      initialSelection: movieList[0],
      onSelected: (movie) {
        widget.updateMovie(movie!);
      },
      dropdownMenuEntries: movieList
          .map<DropdownMenuEntry<Movie>>(
            (Movie movie) => DropdownMenuEntry(
          value: movie,
          label: movie.name,
        ),
      )
          .toList(),
    );
  }
}


class VIPWidget extends StatefulWidget {
  VIPWidget({
    required this.movie,
    required this.updateVIP,
    Key? key,
  }) : super(key: key);

  final Function(int) updateVIP;
  Movie movie;

  @override
  State<VIPWidget> createState() => VIPWidgetState();
}

class VIPWidgetState extends State<VIPWidget> {
  int _vipLevel = 0;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "VIP Options for: ${widget.movie.name}",
          style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 10),


        Row(
          children: [
            Radio(
              value: 0,
              groupValue: _vipLevel,
              onChanged: (value) {
                setState(() => _vipLevel = value as int);
                widget.updateVIP(_vipLevel);
              },
            ),
            const Text("Standard"),
          ],
        ),


        Row(
          children: [
            Radio(
              value: 1,
              groupValue: _vipLevel,
              onChanged: (value) {
                setState(() => _vipLevel = value as int);
                widget.updateVIP(_vipLevel);
              },
            ),
            const Text("VIP"),
          ],
        ),


        Row(
          children: [
            Radio(
              value: 2,
              groupValue: _vipLevel,
              onChanged: (value) {
                setState(() => _vipLevel = value as int);
                widget.updateVIP(_vipLevel);
              },
            ),
            const Text("Premium"),
          ],
        ),
      ],
    );
  }
}